import 'package:flutter/material.dart';

import '../../../../core/widgets/glass/glass.dart';
import '../../../../l10n/app_localizations.dart';
import 'scan_type_code_sheet.dart';

/// Full-width manual code entry used wherever the camera is not available
/// (desktop/web spool lookup).
///
/// Stacks vertically so long translations never squeeze the field or the
/// button.
class ManualLookupForm extends StatefulWidget {
  const ManualLookupForm({
    super.key,
    required this.onLookup,
    this.hintText,
    this.submitLabel,
    this.busy = false,
  });

  final Future<void> Function(String value) onLookup;
  final String? hintText;
  final String? submitLabel;
  final bool busy;

  @override
  State<ManualLookupForm> createState() => _ManualLookupFormState();
}

class _ManualLookupFormState extends State<ManualLookupForm> {
  final _controller = TextEditingController();
  bool _empty = false;

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    if (widget.busy) return;
    final value = _controller.text.trim();
    if (value.isEmpty) {
      setState(() => _empty = true);
      return;
    }
    await widget.onLookup(value);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      mainAxisSize: MainAxisSize.min,
      children: [
        HField(
          controller: _controller,
          icon: Icons.keyboard_rounded,
          hint: widget.hintText ?? l10n.scannerManualEntryHint,
          onChanged: (_) {
            if (_empty) setState(() => _empty = false);
          },
          onSubmitted: (_) => _submit(),
        ),
        if (_empty) ...[
          const SizedBox(height: 8),
          ScanFieldError(l10n.desktopLookupEmptyValidation),
        ],
        const SizedBox(height: 12),
        HButton(
          icon: widget.busy
              ? Icons.hourglass_top_rounded
              : Icons.search_rounded,
          label: widget.submitLabel ?? l10n.desktopLookupButton,
          full: true,
          onPressed: widget.busy ? null : _submit,
        ),
      ],
    );
  }
}
