import 'package:flutter/material.dart';

import '../../../../core/theme/hoomi_glass.dart';
import '../../../../core/widgets/glass/glass.dart';
import '../../../../l10n/app_localizations.dart';
import '../../../auth/ui/auth_fields.dart';
import '../../models/migration_models.dart';

/// Label above a glass text field (same look as the auth forms).
class ImportField extends StatelessWidget {
  const ImportField({
    super.key,
    required this.label,
    required this.controller,
    this.hint,
    this.obscure = false,
    this.keyboardType,
    this.validator,
    this.enabled = true,
    this.autofillHints,
    this.onChanged,
    this.suffixIcon,
  });

  final String label;
  final TextEditingController controller;
  final String? hint;
  final bool obscure;
  final TextInputType? keyboardType;
  final String? Function(String?)? validator;
  final bool enabled;
  final Iterable<String>? autofillHints;
  final ValueChanged<String>? onChanged;
  final Widget? suffixIcon;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        AuthFieldLabel(label),
        TextFormField(
          controller: controller,
          enabled: enabled,
          obscureText: obscure,
          keyboardType: keyboardType,
          autocorrect: false,
          enableSuggestions: false,
          autofillHints: autofillHints,
          validator: validator,
          onChanged: onChanged,
          style: authFieldStyle(context, enabled: enabled),
          decoration: authFieldDecoration(
            context,
            hintText: hint,
            suffixIcon: suffixIcon,
          ),
        ),
      ],
    );
  }
}

/// Card with a title row and children, used for each import step.
class ImportSection extends StatelessWidget {
  const ImportSection({
    super.key,
    required this.icon,
    required this.title,
    required this.children,
  });

  final IconData icon;
  final String title;
  final List<Widget> children;

  @override
  Widget build(BuildContext context) {
    final g = context.glass;
    return GlassCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            children: [
              ExcludeSemantics(child: Icon(icon, color: g.accent)),
              const SizedBox(width: 12),
              Expanded(
                child: Semantics(
                  header: true,
                  child: Text(
                    title,
                    style: hText(context, 17, weight: FontWeight.w800),
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          ...children,
        ],
      ),
    );
  }
}

/// Muted paragraph.
class ImportNote extends StatelessWidget {
  const ImportNote(this.text, {super.key, this.color});

  final String text;
  final Color? color;

  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsetsDirectional.only(bottom: 12),
    child: Text(
      text,
      style: hText(context, 14.5, color: color ?? context.glass.inkSoft),
    ),
  );
}

/// What went wrong, in words. [detail] is Hoomi's own message when it has one.
String migrationErrorText(
  AppLocalizations l10n,
  MigrationError error,
  String? detail,
) => switch (error) {
  MigrationError.unreachable => l10n.migrationErrorUnreachable,
  MigrationError.unauthorized => l10n.migrationErrorUnauthorized,
  MigrationError.notRecognised => l10n.migrationErrorNotRecognised,
  MigrationError.fileRead => l10n.migrationErrorFileRead,
  MigrationError.nothingToImport => l10n.migrationErrorNothing,
  MigrationError.server =>
    detail == null || detail.isEmpty ? l10n.migrationErrorServer : detail,
};

/// Error card with an optional retry.
class ImportErrorCard extends StatelessWidget {
  const ImportErrorCard({
    super.key,
    required this.error,
    this.detail,
    this.onRetry,
  });

  final MigrationError error;
  final String? detail;
  final VoidCallback? onRetry;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final g = context.glass;
    return GlassCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Icon(Icons.error_outline_rounded, color: g.danger.fg),
              const SizedBox(width: 12),
              Expanded(
                child: Semantics(
                  liveRegion: true,
                  child: Text(
                    migrationErrorText(l10n, error, detail),
                    style: hText(context, 15, color: g.danger.fg),
                  ),
                ),
              ),
            ],
          ),
          if (onRetry != null) ...[
            const SizedBox(height: 12),
            Align(
              alignment: AlignmentDirectional.centerStart,
              child: HButton.tonal(
                icon: Icons.refresh_rounded,
                label: l10n.migrationRetry,
                onPressed: onRetry,
              ),
            ),
          ],
        ],
      ),
    );
  }
}

/// Asks before credentials go to a plain `http://` server. True = send.
Future<bool> confirmInsecureUrl(BuildContext context, String url) async {
  final l10n = AppLocalizations.of(context)!;
  final ok = await showGlassSheet<bool>(
    context,
    title: l10n.migrationInsecureTitle,
    builder: (sheet) => Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        ImportNote(l10n.migrationInsecureBody(url)),
        HButton(
          full: true,
          icon: Icons.lock_open_rounded,
          label: l10n.migrationInsecureConfirm,
          onPressed: () => Navigator.of(sheet).pop(true),
        ),
        const SizedBox(height: 8),
        HButton.ghost(
          full: true,
          label: l10n.commonCancel,
          onPressed: () => Navigator.of(sheet).pop(false),
        ),
      ],
    ),
  );
  return ok ?? false;
}
