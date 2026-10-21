import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/api/app_exception.dart';
import '../../../../core/logging/logs.dart';
import '../../../../core/theme/hoomi_glass.dart';
import '../../../../core/widgets/glass/glass.dart';
import '../../../../l10n/app_localizations.dart';
import '../../../settings/controllers/active_group_notifier.dart';
import '../../../settings/data/settings_repository.dart';
import '../../../settings/models/settings_models.dart';

/// Backend limit on a group name (`ent` schema `MaxLen(255)`).
const _maxHomeNameLength = 255;

/// Raw invite tokens are 16 random bytes in unpadded base32 (26 chars,
/// `A-Z2-7`), so upper-casing a typed code is lossless.
final _base32Token = RegExp(r'^[A-Za-z2-7]{26}$');

/// Path segments that precede the token in an invite link. The app copies
/// `<baseUrl>/invite/<token>` (settings › invites); the web app copies
/// `<origin>?token=<token>`, handled via the query parameter.
const _inviteSegments = {'invite', 'invites', 'invitation', 'invitations'};

/// Pulls the invite token out of [input]: a bare code, or a pasted invite
/// link (`…/invite/<token>` or `…?token=<token>`). Returns null when [input]
/// is empty or a link without a token.
String? parseInviteToken(String input) {
  final text = input.trim();
  if (text.isEmpty) return null;

  final looksLikeLink =
      text.contains('/') || text.contains('?') || text.contains('://');
  if (looksLikeLink) {
    final uri = Uri.tryParse(text);
    if (uri == null) return null;
    final query = uri.queryParameters['token']?.trim();
    if (query != null && query.isNotEmpty) return _normalizeToken(query);
    final segments = uri.pathSegments.where((s) => s.isNotEmpty).toList();
    final at = segments.indexWhere(
      (s) => _inviteSegments.contains(s.toLowerCase()),
    );
    if (at >= 0 && at + 1 < segments.length) {
      return _normalizeToken(segments[at + 1]);
    }
    return null;
  }

  if (text.contains(RegExp(r'\s'))) return null;
  return _normalizeToken(text);
}

String _normalizeToken(String token) {
  final t = token.trim();
  return _base32Token.hasMatch(t) ? t.toUpperCase() : t;
}

/// Makes [group] the active home the same way the group switcher does
/// ([ActiveGroupNotifier.setGroup]: state + `X-Tenant` + persisted id).
///
/// Accepting an invite returns only `{id, name}`, so the full group (with
/// its currency) is fetched afterwards; failing that is not fatal.
Future<void> activateHome(WidgetRef ref, GroupInfo group) async {
  final notifier = ref.read(activeGroupNotifierProvider.notifier);
  await notifier.setGroup(group);
  if (group.currency.isNotEmpty) return;
  try {
    final groups = await ref.read(settingsRepositoryProvider).fetchAllGroups();
    for (final g in groups) {
      if (g.id == group.id) {
        await notifier.setGroup(g);
        return;
      }
    }
  } catch (e, st) {
    printError(e, st, '[activateHome] fetching joined home failed');
  }
}

/// 403 `collection_limit_reached` / `member_limit_reached` (D11); the paid
/// plan limit may come without a code, so its text is checked too.
bool _isLimitError(Object e) =>
    e is ForbiddenException &&
    ((e.code ?? '').endsWith('limit_reached') ||
        e.message.toLowerCase().contains('limit'));

/// Opens the "Create a home" sheet. [onDone] runs after the new home is
/// active (it reloads the collection).
Future<void> showCreateHomeSheet(
  BuildContext context, {
  required VoidCallback onDone,
}) {
  return _showSheet(
    context,
    AppLocalizations.of(context)!.dashboardNoHomeCreateAction,
    (dismissible) => CreateHomeSheet(onDone: onDone, dismissible: dismissible),
  );
}

/// Opens the "Join with invite code" sheet, prefilled with [code] (an
/// opened invite link). [onDone] runs after the joined home is active (it
/// reloads the collection).
Future<void> showJoinHomeSheet(
  BuildContext context, {
  required VoidCallback onDone,
  String? code,
}) {
  return _showSheet(
    context,
    AppLocalizations.of(context)!.dashboardNoHomeJoinTitle,
    (dismissible) => JoinHomeSheet(
      onDone: onDone,
      initialCode: code,
      dismissible: dismissible,
    ),
  );
}

/// Glass sheet that can't be dismissed while its request is in flight
/// (the content flips [ValueNotifier.value] to false while saving).
Future<void> _showSheet(
  BuildContext context,
  String title,
  Widget Function(ValueNotifier<bool> dismissible) sheet,
) async {
  final dismissible = ValueNotifier<bool>(true);
  try {
    await showGlassSheet<void>(
      context,
      title: title,
      dismissible: dismissible,
      builder: (_) => sheet(dismissible),
    );
  } finally {
    dismissible.dispose();
  }
}

/// "Create a home": name field and Create, shown in [showCreateHomeSheet]
/// or [inline] on the no-home screen ("Name your home", no Cancel; on
/// success it only greets and runs [onDone]).
class CreateHomeSheet extends ConsumerStatefulWidget {
  const CreateHomeSheet({
    super.key,
    required this.onDone,
    this.inline = false,
    this.dismissible,
  });

  final VoidCallback onDone;
  final bool inline;

  /// The sheet's dismiss switch (see [showGlassSheet]); false while saving.
  final ValueNotifier<bool>? dismissible;

  @override
  ConsumerState<CreateHomeSheet> createState() => _CreateHomeSheetState();
}

class _CreateHomeSheetState extends ConsumerState<CreateHomeSheet> {
  final _controller = TextEditingController();
  bool _saving = false;
  String? _error;

  @override
  void initState() {
    super.initState();
    _controller.addListener(_limitLength);
  }

  /// [HField] has no length limit; cut longer input like a formatter would.
  void _limitLength() {
    final text = _controller.text;
    if (text.length <= _maxHomeNameLength) return;
    _controller.value = TextEditingValue(
      text: text.substring(0, _maxHomeNameLength),
      selection: const TextSelection.collapsed(offset: _maxHomeNameLength),
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _setSaving(bool saving) {
    _saving = saving;
    widget.dismissible?.value = !saving;
  }

  Future<void> _submit() async {
    if (_saving) return;
    final l10n = AppLocalizations.of(context)!;
    final name = _controller.text.trim();
    if (name.isEmpty) {
      setState(() => _error = l10n.dashboardNoHomeNameRequired);
      return;
    }
    setState(() {
      _setSaving(true);
      _error = null;
    });
    try {
      final group = await ref
          .read(settingsRepositoryProvider)
          .createGroup(name, skipTenant: true);
      await activateHome(ref, group);
      if (!mounted) {
        // Sheet dismissed mid-request: the home is still ours, reload.
        widget.onDone();
        return;
      }
      _finish(
        context,
        l10n.dashboardNoHomeWelcome(group.name),
        widget.onDone,
        pop: !widget.inline,
      );
      if (widget.inline && mounted) setState(() => _setSaving(false));
    } catch (e, st) {
      printError(e, st, '[CreateHomeSheet] create failed');
      if (!mounted) return;
      setState(() {
        _setSaving(false);
        _error = switch (e) {
          _ when _isLimitError(e) => l10n.dashboardNoHomeCreateLimit,
          NetworkException() => l10n.dashboardNoHomeOffline,
          _ => l10n.dashboardNoHomeCreateError,
        };
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return _SheetBody(
      error: _error,
      saving: _saving,
      submitLabel: l10n.dashboardNoHomeCreateSubmit,
      submitIcon: Icons.add_home_rounded,
      onSubmit: _submit,
      cancel: !widget.inline,
      field: HField(
        key: const ValueKey('noHomeNameField'),
        controller: _controller,
        icon: Icons.home_rounded,
        hint: l10n.dashboardNoHomeNameHint,
        autofocus: !widget.inline,
        onSubmitted: (_) => _submit(),
      ),
    );
  }
}

/// "Join a home": invite code or link field and Join.
class JoinHomeSheet extends ConsumerStatefulWidget {
  const JoinHomeSheet({
    super.key,
    required this.onDone,
    this.initialCode,
    this.dismissible,
  });

  final VoidCallback onDone;
  final String? initialCode;

  /// The sheet's dismiss switch (see [showGlassSheet]); false while saving.
  final ValueNotifier<bool>? dismissible;

  @override
  ConsumerState<JoinHomeSheet> createState() => _JoinHomeSheetState();
}

class _JoinHomeSheetState extends ConsumerState<JoinHomeSheet> {
  final _formKey = GlobalKey<FormState>();
  late final _controller = TextEditingController(text: widget.initialCode);
  bool _saving = false;
  String? _error;

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _setSaving(bool saving) {
    _saving = saving;
    widget.dismissible?.value = !saving;
  }

  Future<void> _submit() async {
    if (_saving || !_formKey.currentState!.validate()) return;
    final token = parseInviteToken(_controller.text);
    if (token == null) return; // validator already rejected it
    final l10n = AppLocalizations.of(context)!;
    setState(() {
      _setSaving(true);
      _error = null;
    });
    try {
      final group = await ref
          .read(settingsRepositoryProvider)
          .acceptInvitation(token, skipTenant: true);
      await activateHome(ref, group);
      if (!mounted) {
        // Sheet dismissed mid-request: the home is still ours, reload.
        widget.onDone();
        return;
      }
      _finish(context, l10n.dashboardNoHomeWelcome(group.name), widget.onDone);
    } catch (e, st) {
      printError(e, st, '[JoinHomeSheet] accept failed');
      if (!mounted) return;
      setState(() {
        _setSaving(false);
        _error = switch (e) {
          AppException(code: 'invitation_expired') =>
            l10n.dashboardNoHomeJoinExpired,
          AppException(code: 'invitation_used_up') =>
            l10n.dashboardNoHomeJoinUsedUp,
          AppException(code: 'already_member') =>
            l10n.dashboardNoHomeJoinAlreadyMember,
          NotFoundException() ||
          ValidationException() => l10n.dashboardNoHomeJoinNotFound,
          _ when _isLimitError(e) => l10n.dashboardNoHomeJoinFull,
          NetworkException() => l10n.dashboardNoHomeOffline,
          _ => l10n.dashboardNoHomeJoinUnusable,
        };
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return _SheetBody(
      body: l10n.dashboardNoHomeJoinBody,
      error: _error,
      saving: _saving,
      submitLabel: l10n.dashboardNoHomeJoinSubmit,
      submitIcon: Icons.group_add_rounded,
      onSubmit: _submit,
      field: Form(
        key: _formKey,
        child: TextFormField(
          key: const ValueKey('noHomeCodeField'),
          controller: _controller,
          enabled: !_saving,
          autofocus: true,
          autocorrect: false,
          enableSuggestions: false,
          keyboardType: TextInputType.url,
          textInputAction: TextInputAction.done,
          // Codes and links are left-to-right even in an RTL locale.
          textDirection: TextDirection.ltr,
          decoration: InputDecoration(
            labelText: l10n.dashboardNoHomeCodeLabel,
            errorMaxLines: 3,
          ),
          validator: (v) {
            if ((v ?? '').trim().isEmpty) {
              return l10n.dashboardNoHomeCodeRequired;
            }
            if (parseInviteToken(v!) == null) {
              return l10n.dashboardNoHomeCodeInvalid;
            }
            return null;
          },
          onFieldSubmitted: (_) => _submit(),
        ),
      ),
    );
  }
}

/// Greets the user (glass toast) and reloads the collection; [pop] closes
/// the sheet first.
void _finish(
  BuildContext context,
  String message,
  VoidCallback onDone, {
  bool pop = true,
}) {
  // The sheet's context goes away with the pop; toast via the navigator.
  final navigator = Navigator.of(context);
  if (pop) navigator.pop();
  showHToast(navigator.context, message);
  onDone();
}

/// Shared layout: optional body, one field, inline error, submit and (in a
/// sheet) Cancel. The sheet frame draws the title.
class _SheetBody extends StatelessWidget {
  const _SheetBody({
    required this.field,
    required this.error,
    required this.saving,
    required this.submitLabel,
    required this.submitIcon,
    required this.onSubmit,
    this.body,
    this.cancel = true,
  });

  final String? body;
  final Widget field;
  final String? error;
  final bool saving;
  final String submitLabel;
  final IconData submitIcon;
  final VoidCallback onSubmit;
  final bool cancel;

  @override
  Widget build(BuildContext context) {
    final g = context.glass;
    final l10n = AppLocalizations.of(context)!;

    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        if (body != null) ...[
          Text(body!, style: hText(context, 15, color: g.inkSoft, height: 1.4)),
          const SizedBox(height: 14),
        ],
        field,
        if (error != null) ...[
          const SizedBox(height: 10),
          Semantics(
            liveRegion: true,
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Icon(Icons.error_rounded, size: 20, color: g.danger.fg),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(
                    error!,
                    style: hText(context, 14.5, color: g.danger.fg),
                  ),
                ),
              ],
            ),
          ),
        ],
        const SizedBox(height: 18),
        HButton(
          key: const ValueKey('noHomeSubmit'),
          full: true,
          icon: submitIcon,
          label: submitLabel,
          loading: saving,
          onPressed: onSubmit,
        ),
        if (cancel) ...[
          const SizedBox(height: 8),
          HButton.ghost(
            full: true,
            label: l10n.cancel,
            onPressed: saving ? null : () => Navigator.of(context).pop(),
          ),
        ],
      ],
    );
  }
}
