import 'package:flutter/material.dart';

import '../../../../core/api/app_exception.dart';
import '../../../../core/theme/hoomi_glass.dart';
import '../../../../core/widgets/filter_controls.dart';
import '../../../../core/widgets/glass/glass.dart';
import '../../../../core/widgets/one_ui.dart';
import '../../../../l10n/app_localizations.dart';

/// Localized text for a failed admin request. Raw backend text is never shown:
/// it is English-only and may leak internals.
String adminErrorText(AppLocalizations l10n, Object? error, String fallback) {
  if (error is ForbiddenException) return l10n.adminErrorForbidden;
  if (error is NetworkException) return l10n.adminErrorOffline;
  return fallback;
}

/// Validates an optional (or [required]) http/https URL with a host.
String? validateAdminUrl(
  String? value,
  AppLocalizations l10n, {
  bool required = false,
}) {
  final text = value?.trim() ?? '';
  if (text.isEmpty) return required ? l10n.requiredFieldError : null;
  final uri = Uri.tryParse(text);
  final ok =
      uri != null &&
      (uri.isScheme('http') || uri.isScheme('https')) &&
      uri.host.isNotEmpty;
  return ok ? null : l10n.validHttpsUrlError;
}

void showAdminSnack(BuildContext context, String message) {
  ScaffoldMessenger.of(context)
    ..hideCurrentSnackBar()
    ..showSnackBar(SnackBar(content: Text(message)));
}

/// Asks before throwing away unsaved edits. Resolves true to discard.
Future<bool> confirmAdminDiscard(BuildContext context) async {
  final l10n = AppLocalizations.of(context)!;
  final result = await showDialog<bool>(
    context: context,
    builder: (dialogContext) => AlertDialog(
      icon: const Icon(Icons.edit_note_outlined),
      title: Text(l10n.adminUnsavedTitle),
      content: Text(l10n.adminUnsavedBody),
      actions: [
        HButton.ghost(
          label: l10n.adminKeepEditing,
          onPressed: () => Navigator.pop(dialogContext, false),
        ),
        HButton(
          label: l10n.adminDiscard,
          onPressed: () => Navigator.pop(dialogContext, true),
        ),
      ],
    ),
  );
  return result ?? false;
}

/// Confirmation for destructive actions. Resolves true to proceed.
Future<bool> confirmAdminDanger(
  BuildContext context, {
  required String title,
  required String body,
  required String action,
  IconData icon = Icons.warning_amber_rounded,
}) async {
  final l10n = AppLocalizations.of(context)!;
  final result = await showDialog<bool>(
    context: context,
    builder: (dialogContext) => AlertDialog(
      icon: Icon(icon, color: dialogContext.glass.danger.fg),
      title: Text(title),
      content: Text(body),
      actions: [
        HButton.ghost(
          label: l10n.cancel,
          onPressed: () => Navigator.pop(dialogContext, false),
        ),
        HButton.danger(
          label: action,
          onPressed: () => Navigator.pop(dialogContext, true),
        ),
      ],
    ),
  );
  return result ?? false;
}

/// True while any [AdminUnsavedGuard] holds unsaved edits. [AdminShell]'s
/// side menu uses `context.go`, which bypasses [PopScope], so it checks this.
final adminUnsavedChanges = ValueNotifier<bool>(false);

/// Asks before leaving when an admin form has unsaved edits.
Future<bool> confirmAdminLeave(BuildContext context) async =>
    !adminUnsavedChanges.value || await confirmAdminDiscard(context);

/// Blocks back navigation while [dirty] and asks before discarding.
class AdminUnsavedGuard extends StatefulWidget {
  const AdminUnsavedGuard({
    super.key,
    required this.dirty,
    required this.child,
  });

  final bool dirty;
  final Widget child;

  @override
  State<AdminUnsavedGuard> createState() => _AdminUnsavedGuardState();
}

class _AdminUnsavedGuardState extends State<AdminUnsavedGuard> {
  bool _leaving = false;

  @override
  void initState() {
    super.initState();
    adminUnsavedChanges.value = widget.dirty;
  }

  @override
  void didUpdateWidget(AdminUnsavedGuard oldWidget) {
    super.didUpdateWidget(oldWidget);
    adminUnsavedChanges.value = widget.dirty;
  }

  @override
  void dispose() {
    adminUnsavedChanges.value = false;
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return PopScope(
      canPop: !widget.dirty || _leaving,
      onPopInvokedWithResult: (didPop, _) async {
        if (didPop) return;
        final navigator = Navigator.of(context);
        if (!await confirmAdminDiscard(context) || !mounted) return;
        setState(() => _leaving = true);
        WidgetsBinding.instance.addPostFrameCallback((_) {
          if (mounted) navigator.maybePop();
        });
      },
      child: widget.child,
    );
  }
}

/// Sticky save bar for admin forms: an unsaved-changes hint with Discard, and
/// a primary Save that is disabled until something changed. Wraps instead of
/// squeezing at narrow widths or large text.
class AdminSaveBar extends StatelessWidget {
  const AdminSaveBar({
    super.key,
    required this.dirty,
    required this.saving,
    required this.onSave,
    this.onDiscard,
    this.saveLabel,
  });

  final bool dirty;
  final bool saving;
  final VoidCallback onSave;
  final VoidCallback? onDiscard;
  final String? saveLabel;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final g = context.glass;

    return HoomiOneUiBottomActionBar(
      maxWidth: 720,
      child: Wrap(
        alignment: WrapAlignment.end,
        crossAxisAlignment: WrapCrossAlignment.center,
        spacing: HoomiOneUi.internalPadding,
        runSpacing: 8,
        children: [
          if (dirty && !saving) ...[
            Semantics(
              liveRegion: true,
              child: Text(
                l10n.adminUnsavedTitle,
                style: hText(context, 14, color: g.inkSoft),
              ),
            ),
            if (onDiscard != null)
              HButton.ghost(label: l10n.adminDiscard, onPressed: onDiscard),
          ],
          ConstrainedBox(
            constraints: const BoxConstraints(minWidth: 160),
            child: HButton(
              label: saveLabel ?? l10n.adminSaveChanges,
              loading: saving,
              onPressed: dirty && !saving ? onSave : null,
            ),
          ),
        ],
      ),
    );
  }
}

/// A settings row with a glass switch (`HRow` + `HToggle`); the whole row
/// toggles. A null [onChanged] dims and locks it.
class AdminToggleRow extends StatelessWidget {
  const AdminToggleRow({
    super.key,
    required this.title,
    required this.value,
    required this.onChanged,
    this.subtitle,
    this.leading,
    this.divider = false,
  });

  final String title;
  final String? subtitle;
  final Widget? leading;
  final bool value;
  final ValueChanged<bool>? onChanged;
  final bool divider;

  @override
  Widget build(BuildContext context) {
    final change = onChanged;
    // The toggle dims itself when disabled; the text and icon dim here.
    Widget dim(Widget child) =>
        change == null ? Opacity(opacity: 0.5, child: child) : child;
    // Screen readers: the switch says the title, the help text follows as
    // the hint ("Title, switch, on, help"), each read once.
    return MergeSemantics(
      child: Semantics(
        hint: subtitle,
        child: HRow(
          divider: divider,
          leading: leading == null ? null : dim(leading!),
          title: dim(ExcludeSemantics(child: Text(title))),
          subtitle: subtitle == null
              ? null
              : dim(ExcludeSemantics(child: Text(subtitle!))),
          onTap: change == null ? null : () => change(!value),
          trailing: HToggle(
            value: value,
            semanticLabel: title,
            enabled: change != null,
            onChanged: change ?? (_) {},
          ),
        ),
      ),
    );
  }
}

/// One option of a single-choice group (the glass replacement for a radio
/// tile): a check disc, title and help text. A null [onTap] dims and locks it.
class AdminChoiceRow extends StatelessWidget {
  const AdminChoiceRow({
    super.key,
    required this.title,
    required this.selected,
    required this.onTap,
    this.subtitle,
    this.divider = false,
  });

  final String title;
  final String? subtitle;
  final bool selected;
  final VoidCallback? onTap;
  final bool divider;

  @override
  Widget build(BuildContext context) {
    final g = context.glass;
    return Opacity(
      opacity: onTap == null ? 0.5 : 1,
      child: Semantics(
        inMutuallyExclusiveGroup: true,
        checked: selected,
        child: HRow(
          divider: divider,
          title: Text(title),
          subtitle: subtitle == null ? null : Text(subtitle!),
          onTap: onTap,
          trailing: Container(
            width: 26,
            height: 26,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: selected ? g.accent : Colors.transparent,
              border: Border.all(
                color: selected ? g.accent : g.inkMuted,
                width: 2,
              ),
            ),
            child: selected
                ? Icon(Icons.check_rounded, size: 16, color: g.accentInk)
                : null,
          ),
        ),
      ),
    );
  }
}

/// Switch between the pages of a two-page admin form (Branding, Backup):
/// the 48 px glass segmented control, icon-only (with tooltips) when the
/// labels would not fit.
class AdminTabSwitch extends StatelessWidget {
  const AdminTabSwitch({
    super.key,
    required this.labels,
    required this.icons,
    required this.selected,
    required this.onSelect,
  }) : assert(labels.length == icons.length);

  final List<String> labels;
  final List<IconData> icons;
  final int selected;
  final ValueChanged<int> onSelect;

  /// Whether every labelled segment fits [room] at the ambient text size
  /// (segment chrome: 14 + 14 padding, 20 icon, 6 gap; 2 px frame and gaps).
  bool _labelsFit(BuildContext context, double room) {
    var total = 4.0 + 2.0 * (labels.length - 1);
    for (final label in labels) {
      final painter = TextPainter(
        text: TextSpan(
          text: label,
          style: hText(context, 13.5, weight: FontWeight.w700),
        ),
        textDirection: Directionality.of(context),
        textScaler: MediaQuery.textScalerOf(context),
        maxLines: 1,
      )..layout();
      total += painter.width + 54;
      painter.dispose();
    }
    return total <= room;
  }

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, c) => Align(
        alignment: AlignmentDirectional.centerStart,
        child: HoomiViewToggle<int>(
          showLabels: _labelsFit(context, c.maxWidth),
          selected: selected,
          onChanged: onSelect,
          options: [
            for (var i = 0; i < labels.length; i++)
              HoomiViewOption(value: i, icon: icons[i], label: labels[i]),
          ],
        ),
      ),
    );
  }
}
