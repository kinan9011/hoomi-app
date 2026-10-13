// Rule-finding feedback for look saves: the "blocked by a rule" dialog with
// a force-save option (`force_save: true`, see looks.md) and the warning
// snackbar for saves that went through with warning-severity findings.

import 'package:flutter/material.dart';

import '../../../../../core/theme/hoomi_spacing.dart';
import '../../../../../l10n/app_localizations.dart';
import '../../../models/wardrobe_planning_models.dart';

/// The text to show for one finding: the rule's reason (`explanation`),
/// falling back to the server's subject summary.
String wardrobeFindingText(WardrobeRuleFinding finding) {
  final explanation = finding.explanation?.trim() ?? '';
  if (explanation.isNotEmpty) return explanation;
  return finding.subjectSummary?.trim() ?? '';
}

/// Shows the blocking findings and asks whether to save anyway. Resolves
/// to true only when the user picks "Save anyway".
Future<bool> showWardrobeLookBlockedDialog(
  BuildContext context,
  List<WardrobeRuleFinding> blocks,
) async {
  final l10n = AppLocalizations.of(context)!;
  final result = await showDialog<bool>(
    context: context,
    builder: (dialogContext) => AlertDialog(
      icon: Icon(
        Icons.block_outlined,
        color: Theme.of(dialogContext).colorScheme.error,
      ),
      title: Text(l10n.wardrobeLookBlockedTitle),
      content: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(l10n.wardrobeLookBlockedBody),
            for (final block in blocks)
              if (wardrobeFindingText(block).isNotEmpty)
                Padding(
                  padding: const EdgeInsetsDirectional.only(
                    top: HoomiSpacing.sm,
                  ),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Padding(
                        padding: EdgeInsetsDirectional.only(top: 2),
                        child: Icon(Icons.rule_outlined, size: 18),
                      ),
                      const SizedBox(width: HoomiSpacing.sm),
                      Expanded(child: Text(wardrobeFindingText(block))),
                    ],
                  ),
                ),
          ],
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(dialogContext).pop(false),
          child: Text(l10n.cancel),
        ),
        FilledButton(
          onPressed: () => Navigator.of(dialogContext).pop(true),
          child: Text(l10n.wardrobeLookSaveAnywayAction),
        ),
      ],
    ),
  );
  return result ?? false;
}

/// Snackbar copy for a save that raised warning-severity findings, or null
/// when there were none.
String? wardrobeLookWarningsMessage(
  AppLocalizations l10n,
  List<WardrobeRuleFinding> warnings,
) {
  if (warnings.isEmpty) return null;
  final details = warnings
      .map(wardrobeFindingText)
      .where((text) => text.isNotEmpty)
      .toSet()
      .join('\n');
  return details.isEmpty
      ? l10n.wardrobeLookWarningsTitle
      : '${l10n.wardrobeLookWarningsTitle}\n$details';
}
