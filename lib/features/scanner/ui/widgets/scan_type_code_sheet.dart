import 'package:flutter/material.dart';

import '../../../../core/theme/hoomi_glass.dart';
import '../../../../core/widgets/glass/glass.dart';
import '../../../../l10n/app_localizations.dart';

/// "Type the code" sheet (`hoomi-screens1.jsx:283-289`). Resolves with the
/// trimmed code on Look up, `null` on "Back to camera" / dismiss. It covers
/// the camera route, so the camera pauses while it is open.
Future<String?> showScanTypeCodeSheet(
  BuildContext context, {
  String? hint,
  String? submitLabel,
}) {
  final l10n = AppLocalizations.of(context)!;
  return showGlassSheet<String>(
    context,
    title: l10n.scanTypeTitle,
    builder: (_) => ScanTypeCodeForm(
      hint: hint,
      submitLabel: submitLabel,
      onCancel: (c) => Navigator.of(c).pop(),
      onSubmit: (c, code) => Navigator.of(c).pop(code),
    ),
  );
}

/// Body of [showScanTypeCodeSheet]: explainer, code field, "Back to camera"
/// and "Look up".
class ScanTypeCodeForm extends StatefulWidget {
  const ScanTypeCodeForm({
    super.key,
    required this.onCancel,
    required this.onSubmit,
    this.hint,
    this.submitLabel,
  });

  final void Function(BuildContext context) onCancel;
  final void Function(BuildContext context, String code) onSubmit;
  final String? hint;
  final String? submitLabel;

  @override
  State<ScanTypeCodeForm> createState() => _ScanTypeCodeFormState();
}

class _ScanTypeCodeFormState extends State<ScanTypeCodeForm> {
  final _controller = TextEditingController();
  bool _empty = false;

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _submit() {
    final code = _controller.text.trim();
    if (code.isEmpty) {
      setState(() => _empty = true);
      return;
    }
    widget.onSubmit(context, code);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final g = context.glass;
    final scale = MediaQuery.textScalerOf(context).scale(1);
    final back = HButton.glass(
      label: l10n.scanBackToCamera,
      full: true,
      onPressed: () => widget.onCancel(context),
    );
    final look = HButton(
      icon: Icons.search_rounded,
      label: widget.submitLabel ?? l10n.scannerManualEntrySubmit,
      full: true,
      onPressed: _submit,
    );
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(l10n.scanTypeBody, style: hText(context, 14.5, color: g.inkSoft)),
        const SizedBox(height: 14),
        HField(
          controller: _controller,
          autofocus: true,
          hint: widget.hint ?? l10n.scanTypePlaceholder,
          onChanged: (_) {
            if (_empty) setState(() => _empty = false);
          },
          onSubmitted: (_) => _submit(),
        ),
        if (_empty) ...[
          const SizedBox(height: 8),
          ScanFieldError(l10n.desktopLookupEmptyValidation),
        ],
        const SizedBox(height: 16),
        LayoutBuilder(
          builder: (context, c) => c.maxWidth / scale < 300
              ? Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [look, const SizedBox(height: 10), back],
                )
              : Row(
                  children: [
                    Expanded(child: back),
                    const SizedBox(width: 10),
                    Expanded(child: look),
                  ],
                ),
        ),
      ],
    );
  }
}

/// Danger text row under a code field (`ItemNew` validation,
/// `hoomi-screens1.jsx:142`).
class ScanFieldError extends StatelessWidget {
  const ScanFieldError(this.message, {super.key});

  final String message;

  @override
  Widget build(BuildContext context) {
    final fg = context.glass.danger.fg;
    return Semantics(
      liveRegion: true,
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(Icons.error_rounded, size: 18, color: fg),
          const SizedBox(width: 6),
          Expanded(
            child: Text(
              message,
              style: hText(context, 13.5, weight: FontWeight.w600, color: fg),
            ),
          ),
        ],
      ),
    );
  }
}
