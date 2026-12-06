import 'package:flutter/material.dart';

import '../../../../core/theme/hoomi_glass.dart';
import '../../../../core/widgets/glass/glass.dart';
import '../../../../l10n/app_localizations.dart';
import 'manual_lookup_form.dart';
import 'scan_top_bar.dart';

/// Manual-entry scanner page for platforms without camera scanning, used by
/// the spool scanner (the item scanner shows `DeskScanner` instead): a
/// [ScanTopBar] with [title] and one glass card with the explainer and the
/// [ManualLookupForm].
class DesktopScannerFallback extends StatelessWidget {
  const DesktopScannerFallback({
    super.key,
    required this.title,
    required this.closeTooltip,
    required this.onClose,
    required this.onLookup,
    this.hintText,
    this.submitLabel,
    this.busy = false,
  });

  final String title;
  final String closeTooltip;
  final VoidCallback onClose;
  final Future<void> Function(String value) onLookup;
  final String? hintText;
  final String? submitLabel;
  final bool busy;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final g = context.glass;

    return Scaffold(
      backgroundColor: Colors.transparent,
      body: GlassScreen(
        bottomBar: false,
        top: ScanTopBar(
          title: title,
          closeTooltip: closeTooltip,
          onClose: onClose,
        ),
        children: [
          Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 560),
              child: GlassCard(
                padding: const EdgeInsets.all(22),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Text(
                      l10n.desktopScannerTitle,
                      style: hText(context, 18, weight: FontWeight.w800),
                    ),
                    const SizedBox(height: 6),
                    Text(
                      l10n.desktopScannerBody,
                      style: hText(context, 14.5, color: g.inkSoft),
                    ),
                    const SizedBox(height: 14),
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
          ),
        ],
      ),
    );
  }
}
