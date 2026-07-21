import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/routing/app_router.dart';
import '../../../../core/theme/hoomi_spacing.dart';
import '../../../../core/widgets/empty_state_view.dart';
import '../../../../l10n/app_localizations.dart';

class DesktopScannerFallback extends StatefulWidget {
  const DesktopScannerFallback({super.key, required this.onLookup});

  final Future<void> Function(String value) onLookup;

  @override
  State<DesktopScannerFallback> createState() => _DesktopScannerFallbackState();
}

class _DesktopScannerFallbackState extends State<DesktopScannerFallback> {
  final _controller = TextEditingController();
  final _formKey = GlobalKey<FormState>();

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;

    return Center(
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(HoomiSpacing.xl),
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 560),
          child: Column(
            children: [
              EmptyStateView(
                icon: Icons.qr_code_scanner_outlined,
                title: l10n.desktopScannerTitle,
                subtitle: l10n.desktopScannerBody,
              ),
              const SizedBox(height: HoomiSpacing.lg),
              Form(
                key: _formKey,
                child: Column(
                  children: [
                    TextFormField(
                      controller: _controller,
                      validator: (value) =>
                          value == null || value.trim().isEmpty
                          ? l10n.desktopLookupEmptyValidation
                          : null,
                    ),
                    const SizedBox(height: HoomiSpacing.md),
                    FilledButton(
                      onPressed: () async {
                        if (!_formKey.currentState!.validate()) {
                          return;
                        }
                        await widget.onLookup(_controller.text.trim());
                      },
                      child: Text(l10n.desktopLookupButton),
                    ),
                    const SizedBox(height: HoomiSpacing.sm),
                    OutlinedButton.icon(
                      onPressed: () =>
                          context.push(Routes.printingScanPrinting_),
                      icon: const Icon(Icons.qr_code_scanner),
                      label: Text(l10n.printingScanSpoolFallbackAction),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
