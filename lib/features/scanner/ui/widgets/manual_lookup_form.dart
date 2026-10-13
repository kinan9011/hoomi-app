import 'package:flutter/material.dart';

import '../../../../core/theme/hoomi_spacing.dart';
import '../../../../l10n/app_localizations.dart';

/// Full-width manual code entry used wherever the camera is not available
/// (desktop/web, permission denied, camera error).
///
/// Stacks vertically so long translations never squeeze the field or the
/// buttons into a one-letter-per-line column.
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
  final _formKey = GlobalKey<FormState>();

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    if (widget.busy || !(_formKey.currentState?.validate() ?? false)) return;
    await widget.onLookup(_controller.text.trim());
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;

    return Form(
      key: _formKey,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        mainAxisSize: MainAxisSize.min,
        children: [
          TextFormField(
            controller: _controller,
            textInputAction: TextInputAction.search,
            autocorrect: false,
            enableSuggestions: false,
            decoration: InputDecoration(
              labelText: widget.hintText ?? l10n.scannerManualEntryHint,
              prefixIcon: const Icon(Icons.keyboard_outlined),
            ),
            validator: (value) => value == null || value.trim().isEmpty
                ? l10n.desktopLookupEmptyValidation
                : null,
            onFieldSubmitted: (_) => _submit(),
          ),
          const SizedBox(height: HoomiSpacing.md),
          FilledButton.icon(
            onPressed: widget.busy ? null : _submit,
            icon: widget.busy
                ? const SizedBox.square(
                    dimension: 18,
                    child: CircularProgressIndicator(strokeWidth: 2),
                  )
                : const Icon(Icons.search),
            label: Text(
              widget.submitLabel ?? l10n.desktopLookupButton,
              textAlign: TextAlign.center,
            ),
          ),
        ],
      ),
    );
  }
}
