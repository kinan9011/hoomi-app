import 'package:flutter/material.dart';

import '../../../../core/theme/hoomi_spacing.dart';
import '../../../../core/widgets/empty_state_view.dart';
import '../../../../l10n/app_localizations.dart';
import 'manual_lookup_form.dart';

/// Manual-entry scanner body for platforms without camera scanning
/// (desktop, web). Also reused under the permission / camera-error headers.
class DesktopScannerFallback extends StatelessWidget {
  const DesktopScannerFallback({
    super.key,
    required this.onLookup,
    this.header,
    this.hintText,
    this.submitLabel,
    this.busy = false,
  });

  final Future<void> Function(String value) onLookup;

  /// Replaces the default "camera scanning is available on mobile" header.
  final Widget? header;
  final String? hintText;
  final String? submitLabel;
  final bool busy;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;

    return Center(
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(HoomiSpacing.lg),
        keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 560),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            mainAxisSize: MainAxisSize.min,
            children: [
              header ??
                  EmptyStateView(
                    icon: Icons.qr_code_scanner_outlined,
                    title: l10n.desktopScannerTitle,
                    subtitle: l10n.desktopScannerBody,
                    padding: EdgeInsets.zero,
                  ),
              const SizedBox(height: HoomiSpacing.lg),
              ManualLookupForm(
                onLookup: onLookup,
                hintText: hintText,
                submitLabel: submitLabel,
                busy: busy,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
