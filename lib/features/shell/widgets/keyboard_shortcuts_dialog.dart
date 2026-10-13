import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';

import '../../../core/theme/hoomi_spacing.dart';
import '../../../l10n/app_localizations.dart';

/// Alert dialog listing all desktop keyboard shortcuts.
/// Platform-aware: shows "Cmd" on macOS, "Ctrl" elsewhere.
class KeyboardShortcutsDialog extends StatelessWidget {
  const KeyboardShortcutsDialog({super.key});

  /// Opens the keyboard shortcuts help dialog.
  static void show(BuildContext context) {
    showDialog<void>(
      context: context,
      builder: (_) => const KeyboardShortcutsDialog(),
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final isMac = defaultTargetPlatform == TargetPlatform.macOS;
    final mod = isMac ? 'Cmd' : 'Ctrl';

    final shortcuts = <(String badge, String description)>[
      ('$mod+N', l10n.shortcutsNew),
      ('$mod+S', l10n.shortcutsSave),
      ('$mod+F / $mod+K', l10n.shortcutsSearch),
      ('$mod+/', l10n.shortcutsHelp),
      ('Esc', l10n.shortcutsEscape),
    ];

    return AlertDialog(
      title: Text(
        l10n.shortcutsTitle,
        style: Theme.of(
          context,
        ).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.w600),
      ),
      scrollable: true,
      content: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 400),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: shortcuts
              .map(
                (s) => Padding(
                  padding: const EdgeInsets.symmetric(
                    vertical: HoomiSpacing.xs,
                  ),
                  child: Row(
                    children: [
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: HoomiSpacing.xs,
                          vertical: HoomiSpacing.xs,
                        ),
                        decoration: BoxDecoration(
                          color: Theme.of(
                            context,
                          ).colorScheme.surfaceContainerHighest,
                          borderRadius: BorderRadius.circular(
                            HoomiSpacing.radiusXs,
                          ),
                        ),
                        child: Text(
                          s.$1,
                          style: const TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                      const SizedBox(width: HoomiSpacing.md),
                      Expanded(
                        child: Text(
                          s.$2,
                          style: Theme.of(context).textTheme.bodyLarge,
                        ),
                      ),
                    ],
                  ),
                ),
              )
              .toList(),
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(context).pop(),
          child: Text(l10n.shortcutsClose),
        ),
      ],
    );
  }
}
