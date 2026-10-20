import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';

import '../../../core/theme/hoomi_glass.dart';
import '../../../core/widgets/glass/glass.dart';
import '../../../l10n/app_localizations.dart';

/// Glass sheet listing all desktop keyboard shortcuts (a centred dialog from
/// 900 px). Platform-aware: shows "Cmd" on macOS, "Ctrl" elsewhere.
///
/// The widget is the sheet body; open it with [KeyboardShortcutsDialog.show].
class KeyboardShortcutsDialog extends StatelessWidget {
  const KeyboardShortcutsDialog({super.key});

  /// Opens the keyboard shortcuts help sheet. The frame draws the title and
  /// the close button.
  static void show(BuildContext context) {
    showGlassSheet<void>(
      context,
      title: AppLocalizations.of(context)!.shortcutsTitle,
      builder: (_) => const KeyboardShortcutsDialog(),
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final isMac = defaultTargetPlatform == TargetPlatform.macOS;
    final mod = isMac ? 'Cmd' : 'Ctrl';

    final shortcuts = <(List<String> keys, String description)>[
      (['$mod+N'], l10n.shortcutsNew),
      (['$mod+S'], l10n.shortcutsSave),
      (['$mod+F', '$mod+K'], l10n.shortcutsSearch),
      (['$mod+/'], l10n.shortcutsHelp),
      (['Esc'], l10n.shortcutsEscape),
    ];

    return GlassList(
      children: [
        for (final (keys, description) in shortcuts)
          _ShortcutRow(keys: keys, description: description),
      ],
    );
  }
}

class _ShortcutRow extends StatelessWidget {
  const _ShortcutRow({required this.keys, required this.description});

  final List<String> keys;
  final String description;

  @override
  Widget build(BuildContext context) {
    return MergeSemantics(
      child: ConstrainedBox(
        constraints: const BoxConstraints(minHeight: 52),
        child: Padding(
          padding: const EdgeInsetsDirectional.symmetric(
            vertical: 10,
            horizontal: 4,
          ),
          child: Row(
            children: [
              Expanded(child: Text(description, style: hText(context, 15))),
              const SizedBox(width: 12),
              Wrap(
                spacing: 6,
                runSpacing: 6,
                crossAxisAlignment: WrapCrossAlignment.center,
                children: [for (final key in keys) _Kbd(label: key)],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// Key cap chip (`kbd`, `hoomi-core.jsx:325`).
class _Kbd extends StatelessWidget {
  const _Kbd({required this.label});

  final String label;

  @override
  Widget build(BuildContext context) {
    final g = context.glass;
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
      decoration: BoxDecoration(
        color: g.field,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: g.hair),
      ),
      child: Text(
        label,
        // Key names read left-to-right in every locale.
        textDirection: TextDirection.ltr,
        style: hText(context, 12, weight: FontWeight.w700, color: g.inkSoft),
      ),
    );
  }
}
