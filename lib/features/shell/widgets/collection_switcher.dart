import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/theme/hoomi_glass.dart';
import '../../../core/widgets/glass/glass.dart';
import '../../../l10n/app_localizations.dart';
import '../../settings/controllers/active_group_notifier.dart';
import 'group_switcher_sheet.dart';

/// Tappable group name title for AdaptiveShell AppBar.
class CollectionSwitcherTitle extends ConsumerWidget {
  const CollectionSwitcherTitle({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final g = context.glass;
    // Before the group loads (cold start, offline) show a neutral label
    // instead of a lone chevron.
    final name = ref.watch(activeGroupNotifierProvider)?.name.trim() ?? '';
    final groupName = name.isEmpty ? l10n.settingsSectionCollection : name;

    return Semantics(
      label: l10n.semanticsSwitchCollection,
      value: groupName,
      button: true,
      // InkWell + 48dp min height: the bare text row was a ~24dp tap target
      // with no press feedback.
      child: InkWell(
        borderRadius: BorderRadius.circular(12),
        onTap: () => showGroupSwitcher(context),
        child: ConstrainedBox(
          constraints: const BoxConstraints(
            minHeight: kMinInteractiveDimension,
          ),
          child: Padding(
            padding: const EdgeInsetsDirectional.symmetric(horizontal: 4),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Flexible(
                  child: Text(
                    groupName,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: hText(context, 16, weight: FontWeight.w700),
                  ),
                ),
                const SizedBox(width: 2),
                Icon(Icons.expand_more_rounded, size: 20, color: g.inkSoft),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
