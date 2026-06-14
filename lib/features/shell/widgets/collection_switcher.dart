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
    final groupName = ref.watch(activeGroupNotifierProvider)?.name ?? '';
    final l10n = AppLocalizations.of(context)!;

    return Semantics(
      label: l10n.semanticsSwitchCollection,
      button: true,
      child: GestureDetector(
        onTap: () => _showGroupSwitcher(context),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Flexible(
              child: Text(
                groupName,
                overflow: TextOverflow.ellipsis,
                style: Theme.of(context).textTheme.titleMedium,
              ),
            ),
            const Icon(Icons.expand_more, size: 18),
          ],
        ),
      ),
    );
  }

  Future<void> _showGroupSwitcher(BuildContext context) async {
    await showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(
          top: Radius.circular(HoomiSpacing.radiusXl),
        ),
      ),
      builder: (_) => const GroupSwitcherSheet(),
    );
  }
}
