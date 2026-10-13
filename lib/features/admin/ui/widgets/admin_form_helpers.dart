import 'package:flutter/material.dart';

import '../../../../core/api/app_exception.dart';
import '../../../../core/theme/hoomi_colors.dart';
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
        TextButton(
          onPressed: () => Navigator.pop(dialogContext, false),
          child: Text(l10n.adminKeepEditing),
        ),
        FilledButton(
          onPressed: () => Navigator.pop(dialogContext, true),
          child: Text(l10n.adminDiscard),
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
    builder: (dialogContext) {
      final theme = Theme.of(dialogContext);
      final danger =
          theme.extension<HoomiColors>()?.danger ?? theme.colorScheme.error;
      return AlertDialog(
        icon: Icon(icon, color: danger),
        title: Text(title),
        content: Text(body),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext, false),
            child: Text(l10n.cancel),
          ),
          FilledButton(
            style: FilledButton.styleFrom(
              backgroundColor: danger,
              foregroundColor: theme.colorScheme.onError,
            ),
            onPressed: () => Navigator.pop(dialogContext, true),
            child: Text(action),
          ),
        ],
      );
    },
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
/// a Save button that is disabled until something changed. Wraps instead of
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
    final colorScheme = Theme.of(context).colorScheme;
    final label = saveLabel ?? l10n.adminSaveChanges;

    final save = FilledButton(
      onPressed: dirty && !saving ? onSave : null,
      child: saving
          ? Semantics(
              label: label,
              child: SizedBox.square(
                dimension: 20,
                child: CircularProgressIndicator(
                  strokeWidth: 2,
                  color: colorScheme.onSurface.withValues(alpha: 0.38),
                ),
              ),
            )
          : Text(label),
    );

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
                style: HoomiOneUi.subList(
                  context,
                )?.copyWith(color: colorScheme.onSurfaceVariant),
              ),
            ),
            if (onDiscard != null)
              TextButton(onPressed: onDiscard, child: Text(l10n.adminDiscard)),
          ],
          ConstrainedBox(
            constraints: const BoxConstraints(minWidth: 160, minHeight: 48),
            child: save,
          ),
        ],
      ),
    );
  }
}
