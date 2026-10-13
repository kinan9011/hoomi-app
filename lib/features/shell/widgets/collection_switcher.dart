import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/theme/hoomi_spacing.dart';
import '../../../l10n/app_localizations.dart';
import '../../settings/controllers/active_group_notifier.dart';
import 'group_switcher_sheet.dart';

/// Tappable group name title for AdaptiveShell AppBar.
class CollectionSwitcherTitle extends ConsumerWidget {
  const CollectionSwitcherTitle({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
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
        borderRadius: BorderRadius.circular(HoomiSpacing.radiusMd),
        onTap: () => _showGroupSwitcher(context),
        child: ConstrainedBox(
          constraints: const BoxConstraints(
            minHeight: kMinInteractiveDimension,
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Flexible(
                child: Text(
                  groupName,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: Theme.of(context).textTheme.titleMedium,
                ),
              ),
              const Icon(Icons.expand_more, size: 18),
            ],
          ),
        ),
      ),
    );
  }

  Future<void> _showGroupSwitcher(BuildContext context) async {
    await showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      useSafeArea: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(
          top: Radius.circular(HoomiSpacing.radiusXl),
        ),
      ),
      builder: (_) => const GroupSwitcherSheet(),
    );
  }
}
