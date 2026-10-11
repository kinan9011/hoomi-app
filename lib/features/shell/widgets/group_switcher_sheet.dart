import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/logging/logs.dart';
import '../../../core/theme/hoomi_spacing.dart';
import '../../../l10n/app_localizations.dart';
import '../../settings/controllers/active_group_notifier.dart';
import '../../settings/data/settings_repository.dart';
import '../../settings/models/settings_models.dart';

class GroupSwitcherSheet extends ConsumerStatefulWidget {
  const GroupSwitcherSheet({super.key});

  @override
  ConsumerState<GroupSwitcherSheet> createState() => _GroupSwitcherSheetState();
}

class _GroupSwitcherSheetState extends ConsumerState<GroupSwitcherSheet> {
  List<GroupInfo>? _groups;
  String? _error;
  bool _loading = true;

  @override
  void initState() {
    super.initState();
    _loadGroups();
  }

  Future<void> _loadGroups() async {
    try {
      final repo = ref.read(settingsRepositoryProvider);
      final groups = await repo.fetchAllGroups();
      if (mounted) {
        setState(() {
          _groups = groups;
          _loading = false;
        });
      }
    } catch (e) {
      printError(e, null, '[GroupSwitcherSheet] _loadGroups failed');
      if (mounted) {
        setState(() {
          _error = e.toString();
          _loading = false;
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final activeGroupId = ref.watch(activeGroupIdProvider);

    return SafeArea(
      top: false,
      child: Container(
        padding: const EdgeInsets.only(bottom: HoomiSpacing.lg),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const SizedBox(height: HoomiSpacing.sm),
            Container(
              width: 40,
              height: 4,
              decoration: BoxDecoration(
                color: Theme.of(context).colorScheme.outlineVariant,
                borderRadius: BorderRadius.circular(2),
              ),
            ),
            const SizedBox(height: HoomiSpacing.md),
            Text(
              l10n.groupSwitcherTitle,
              style: Theme.of(context).textTheme.titleMedium,
            ),
            const SizedBox(height: HoomiSpacing.sm),
            if (_loading)
              const Padding(
                padding: EdgeInsets.all(HoomiSpacing.lg),
                child: CircularProgressIndicator.adaptive(),
              )
            else if (_error != null)
              Padding(
                padding: const EdgeInsets.all(HoomiSpacing.md),
                child: Text(l10n.groupLoadError),
              )
            else if (_groups == null || _groups!.isEmpty)
              Padding(
                padding: const EdgeInsets.all(HoomiSpacing.md),
                child: Text(l10n.groupNoOthers),
              )
            else
              ..._groups!.map(
                (group) => ListTile(
                  leading: Icon(
                    Icons.check,
                    color: group.id == activeGroupId
                        ? Theme.of(context).colorScheme.primary
                        : Colors.transparent,
                  ),
                  title: Text(group.name),
                  onTap: () {
                    ref
                        .read(activeGroupNotifierProvider.notifier)
                        .setGroup(group);
                    Navigator.of(context).pop();
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text(l10n.groupSwitchedSuccess(group.name)),
                      ),
                    );
                  },
                ),
              ),
          ],
        ),
      ),
    );
  }
}
