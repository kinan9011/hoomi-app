import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/api/app_exception.dart';
import '../../../../core/logging/logs.dart';
import '../../../../core/theme/hoomi_colors.dart';
import '../../../../core/theme/hoomi_spacing.dart';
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
  return _showSheet(context, CreateHomeSheet(onDone: onDone));
}

/// Opens the "Join with invite code" sheet, prefilled with [code] (an
/// opened invite link). [onDone] runs after the joined home is active (it
/// reloads the collection).
Future<void> showJoinHomeSheet(
  BuildContext context, {
  required VoidCallback onDone,
  String? code,
}) {
  return _showSheet(context, JoinHomeSheet(onDone: onDone, initialCode: code));
}

Future<void> _showSheet(BuildContext context, Widget sheet) {
  return showModalBottomSheet<void>(
    context: context,
    isScrollControlled: true,
    useSafeArea: true,
    showDragHandle: true,
    builder: (_) => sheet,
  );
}

class CreateHomeSheet extends ConsumerStatefulWidget {
  const CreateHomeSheet({super.key, required this.onDone});

  final VoidCallback onDone;

  @override
  ConsumerState<CreateHomeSheet> createState() => _CreateHomeSheetState();
}

class _CreateHomeSheetState extends ConsumerState<CreateHomeSheet> {
  final _formKey = GlobalKey<FormState>();
  final _controller = TextEditingController();
  bool _saving = false;
  String? _error;

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    if (_saving || !_formKey.currentState!.validate()) return;
    final l10n = AppLocalizations.of(context)!;
    setState(() {
      _saving = true;
      _error = null;
    });
    try {
      final group = await ref
          .read(settingsRepositoryProvider)
          .createGroup(_controller.text.trim(), skipTenant: true);
      await activateHome(ref, group);
      if (!mounted) {
        // Sheet dismissed mid-request: the home is still ours, reload.
        widget.onDone();
        return;
      }
      _finish(context, l10n.dashboardNoHomeWelcome(group.name), widget.onDone);
    } catch (e, st) {
      printError(e, st, '[CreateHomeSheet] create failed');
      if (!mounted) return;
      setState(() {
        _saving = false;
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
      formKey: _formKey,
      title: l10n.dashboardNoHomeCreateAction,
      error: _error,
      saving: _saving,
      submitLabel: l10n.dashboardNoHomeCreateSubmit,
      onSubmit: _submit,
      field: TextFormField(
        key: const ValueKey('noHomeNameField'),
        controller: _controller,
        enabled: !_saving,
        autofocus: true,
        textCapitalization: TextCapitalization.sentences,
        textInputAction: TextInputAction.done,
        inputFormatters: [LengthLimitingTextInputFormatter(_maxHomeNameLength)],
        decoration: InputDecoration(
          labelText: l10n.dashboardNoHomeNameLabel,
          hintText: l10n.dashboardNoHomeNameHint,
          errorMaxLines: 3,
        ),
        validator: (v) =>
            (v ?? '').trim().isEmpty ? l10n.dashboardNoHomeNameRequired : null,
        onFieldSubmitted: (_) => _submit(),
      ),
    );
  }
}

class JoinHomeSheet extends ConsumerStatefulWidget {
  const JoinHomeSheet({super.key, required this.onDone, this.initialCode});

  final VoidCallback onDone;
  final String? initialCode;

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

  Future<void> _submit() async {
    if (_saving || !_formKey.currentState!.validate()) return;
    final token = parseInviteToken(_controller.text);
    if (token == null) return; // validator already rejected it
    final l10n = AppLocalizations.of(context)!;
    setState(() {
      _saving = true;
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
        _saving = false;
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
      formKey: _formKey,
      title: l10n.dashboardNoHomeJoinTitle,
      body: l10n.dashboardNoHomeJoinBody,
      error: _error,
      saving: _saving,
      submitLabel: l10n.dashboardNoHomeJoinSubmit,
      onSubmit: _submit,
      field: TextFormField(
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
          if ((v ?? '').trim().isEmpty) return l10n.dashboardNoHomeCodeRequired;
          if (parseInviteToken(v!) == null) {
            return l10n.dashboardNoHomeCodeInvalid;
          }
          return null;
        },
        onFieldSubmitted: (_) => _submit(),
      ),
    );
  }
}

/// Closes the sheet, greets the user and reloads the collection.
void _finish(BuildContext context, String message, VoidCallback onDone) {
  final messenger = ScaffoldMessenger.maybeOf(context);
  Navigator.of(context).pop();
  messenger?.showSnackBar(SnackBar(content: Text(message)));
  onDone();
}

/// Shared layout: title, optional body, one field, inline error, submit.
class _SheetBody extends StatelessWidget {
  const _SheetBody({
    required this.formKey,
    required this.title,
    required this.field,
    required this.error,
    required this.saving,
    required this.submitLabel,
    required this.onSubmit,
    this.body,
  });

  final GlobalKey<FormState> formKey;
  final String title;
  final String? body;
  final Widget field;
  final String? error;
  final bool saving;
  final String submitLabel;
  final VoidCallback onSubmit;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.extension<HoomiColors>()!;
    final l10n = AppLocalizations.of(context)!;

    return PopScope(
      // Back can't abandon a request halfway through.
      canPop: !saving,
      child: Padding(
        padding: EdgeInsetsDirectional.only(
          bottom: MediaQuery.viewInsetsOf(context).bottom,
        ),
        child: SingleChildScrollView(
          padding: const EdgeInsetsDirectional.fromSTEB(
            HoomiSpacing.lg,
            0,
            HoomiSpacing.lg,
            HoomiSpacing.lg,
          ),
          child: Form(
            key: formKey,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Semantics(
                  header: true,
                  child: Text(
                    title,
                    style: theme.textTheme.titleLarge?.copyWith(
                      color: colors.onSurface,
                    ),
                  ),
                ),
                if (body != null) ...[
                  const SizedBox(height: HoomiSpacing.sm),
                  Text(
                    body!,
                    style: theme.textTheme.bodyMedium?.copyWith(
                      color: colors.onSurfaceVariant,
                    ),
                  ),
                ],
                const SizedBox(height: HoomiSpacing.md),
                field,
                if (error != null) ...[
                  const SizedBox(height: HoomiSpacing.sm),
                  Semantics(
                    liveRegion: true,
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Icon(
                          Icons.error_outline,
                          size: 20,
                          color: colors.error,
                        ),
                        const SizedBox(width: HoomiSpacing.sm),
                        Expanded(
                          child: Text(
                            error!,
                            style: theme.textTheme.bodyMedium?.copyWith(
                              color: colors.error,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
                const SizedBox(height: HoomiSpacing.lg),
                FilledButton(
                  onPressed: saving ? null : onSubmit,
                  style: FilledButton.styleFrom(
                    minimumSize: const Size.fromHeight(48),
                  ),
                  child: saving
                      ? SizedBox.square(
                          dimension: 20,
                          child: CircularProgressIndicator(
                            strokeWidth: 2,
                            color: colors.onSurfaceVariant,
                            semanticsLabel: submitLabel,
                          ),
                        )
                      : Text(submitLabel, textAlign: TextAlign.center),
                ),
                const SizedBox(height: HoomiSpacing.sm),
                TextButton(
                  onPressed: saving ? null : () => Navigator.of(context).pop(),
                  style: TextButton.styleFrom(
                    minimumSize: const Size.fromHeight(48),
                  ),
                  child: Text(l10n.cancel),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
