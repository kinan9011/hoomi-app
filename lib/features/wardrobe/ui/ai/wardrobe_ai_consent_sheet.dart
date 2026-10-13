// AI consent sheet (Wave 7) — shown before every AI submission, never
// persisted as a stored preference. The backend has no consent endpoint at
// all (ai.md): the only server-side signals are `consent_json` on export
// jobs (unrelated capability) and the per-photo `ai_shareable` flag. This
// sheet's job is purely client-side honesty about what leaves Hoomi.

import 'package:flutter/material.dart';

import '../../../../core/theme/hoomi_spacing.dart';
import '../../../../l10n/app_localizations.dart';

/// Shows the sheet and returns `true` only if the user explicitly taps
/// "Send". Dismissing the sheet (back gesture, tap outside) returns `false`
/// or `null` — both must be treated as "do not submit".
Future<bool> showWardrobeAiConsentSheet(
  BuildContext context, {
  required String providerLabel,
  required List<String> dataPoints,
}) async {
  final result = await showModalBottomSheet<bool>(
    context: context,
    isScrollControlled: true,
    showDragHandle: true,
    builder: (_) => _WardrobeAiConsentSheet(
      providerLabel: providerLabel,
      dataPoints: dataPoints,
    ),
  );
  return result ?? false;
}

class _WardrobeAiConsentSheet extends StatelessWidget {
  const _WardrobeAiConsentSheet({
    required this.providerLabel,
    required this.dataPoints,
  });

  final String providerLabel;
  final List<String> dataPoints;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return SafeArea(
      child: SingleChildScrollView(
        padding: const EdgeInsetsDirectional.fromSTEB(
          HoomiSpacing.md,
          0,
          HoomiSpacing.md,
          HoomiSpacing.md,
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(
              l10n.wardrobeAiConsentTitle,
              style: Theme.of(context).textTheme.titleMedium,
            ),
            const SizedBox(height: HoomiSpacing.xs),
            Text(
              l10n.wardrobeAiConsentProvider(providerLabel),
              style: Theme.of(context).textTheme.bodyMedium,
            ),
            const SizedBox(height: HoomiSpacing.md),
            for (final point in dataPoints)
              Padding(
                padding: const EdgeInsets.only(bottom: HoomiSpacing.xs),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Non-directional bullet: reads the same in RTL.
                    const ExcludeSemantics(
                      child: Icon(Icons.check_circle_outline, size: 20),
                    ),
                    const SizedBox(width: HoomiSpacing.xs),
                    Expanded(child: Text(point)),
                  ],
                ),
              ),
            const SizedBox(height: HoomiSpacing.md),
            OverflowBar(
              alignment: MainAxisAlignment.end,
              spacing: HoomiSpacing.sm,
              overflowSpacing: HoomiSpacing.sm,
              overflowAlignment: OverflowBarAlignment.end,
              children: [
                OutlinedButton(
                  onPressed: () => Navigator.of(context).pop(false),
                  child: Text(l10n.cancel),
                ),
                FilledButton(
                  onPressed: () => Navigator.of(context).pop(true),
                  child: Text(l10n.wardrobeAiConsentSend),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
