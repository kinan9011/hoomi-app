// AI consent sheet (Wave 7) — shown before every AI submission, never
// persisted as a stored preference. The backend has no consent endpoint at
// all (ai.md): the only server-side signals are `consent_json` on export
// jobs (unrelated capability) and the per-photo `ai_shareable` flag. This
// sheet's job is purely client-side honesty about what leaves Hoomi.

import 'package:flutter/material.dart';

import '../../../../core/theme/hoomi_glass.dart';
import '../../../../core/widgets/glass/glass.dart';
import '../../../../l10n/app_localizations.dart';

/// Shows the sheet and returns `true` only if the user explicitly taps
/// "Send". Dismissing the sheet (back gesture, tap outside, close) returns
/// `false` or `null` — both must be treated as "do not submit".
Future<bool> showWardrobeAiConsentSheet(
  BuildContext context, {
  required String providerLabel,
  required List<String> dataPoints,
}) async {
  final l10n = AppLocalizations.of(context)!;
  final result = await showGlassSheet<bool>(
    context,
    title: l10n.wardrobeAiConsentTitle,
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
    final g = context.glass;
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text(
          l10n.wardrobeAiConsentProvider(providerLabel),
          style: hText(context, 15, color: g.inkSoft),
        ),
        const SizedBox(height: 16),
        for (final point in dataPoints)
          Padding(
            padding: const EdgeInsets.only(bottom: 10),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Non-directional bullet: reads the same in RTL.
                ExcludeSemantics(
                  child: Icon(
                    Icons.check_circle_outline_rounded,
                    size: 20,
                    color: g.accent,
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(child: Text(point, style: hText(context, 15))),
              ],
            ),
          ),
        const SizedBox(height: 8),
        HButton(
          full: true,
          label: l10n.wardrobeAiConsentSend,
          onPressed: () => Navigator.of(context).pop(true),
        ),
        const SizedBox(height: 10),
        HButton.glass(
          full: true,
          label: l10n.cancel,
          onPressed: () => Navigator.of(context).pop(false),
        ),
      ],
    );
  }
}
