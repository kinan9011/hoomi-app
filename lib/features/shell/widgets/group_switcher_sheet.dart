import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/logging/logs.dart';
import '../../../core/theme/hoomi_spacing.dart';
import '../../../l10n/app_localizations.dart';
import '../../dashboard/ui/widgets/no_home_sheets.dart';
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
  bool _failed = false;
  bool _loading = true;

  @override
  void initState() {
    super.initState();
    _loadGroups();
  }

  Future<void> _loadGroups() async {
    setState(() {
      _loading = true;
      _failed = false;
    });
    try {
      final groups = await ref
          .read(settingsRepositoryProvider)
          .fetchAllGroups();
      if (!mounted) return;
      // The server orders by name, case-insensitive (SS1).
      setState(() {
        _groups = groups;
        _loading = false;
      });
    } catch (e, st) {
      printError(e, st, '[GroupSwitcherSheet] _loadGroups failed');
      if (!mounted) return;
      setState(() {
        _failed = true;
        _loading = false;
      });
    }
  }

  void _select(GroupInfo group, String? activeGroupId) {
    final navigator = Navigator.of(context);
    if (group.id == activeGroupId) {
      navigator.pop();
      return;
    }
    // Grab the messenger before pop: this sheet's context goes away with it.
    final messenger = ScaffoldMessenger.of(context);
    final l10n = AppLocalizations.of(context)!;
    ref.read(activeGroupNotifierProvider.notifier).setGroup(group);
    navigator.pop();
    messenger.showSnackBar(
      SnackBar(content: Text(l10n.groupSwitchedSuccess(group.name))),
    );
  }

  /// Closes this sheet and opens [open] on the navigator, whose context
  /// outlives the sheet. Create/join make the new home active themselves.
  void _openFollowUp(Future<void> Function(BuildContext) open) {
    final navigator = Navigator.of(context);
    navigator.pop();
    open(navigator.context);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final theme = Theme.of(context);
    final activeGroupId = ref.watch(activeGroupIdProvider);
    final groups = _groups ?? const <GroupInfo>[];

    final Widget body;
    if (_loading) {
      body = const Padding(
        padding: EdgeInsets.all(HoomiSpacing.lg),
        child: Center(child: CircularProgressIndicator.adaptive()),
      );
    } else if (_failed) {
      body = Padding(
        padding: const EdgeInsets.all(HoomiSpacing.md),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(l10n.groupLoadError, textAlign: TextAlign.center),
            const SizedBox(height: HoomiSpacing.sm),
            OutlinedButton.icon(
              key: const Key('groupSwitcher.retry'),
              onPressed: _loadGroups,
              icon: const Icon(Icons.refresh),
              label: Text(l10n.commonRetry),
            ),
          ],
        ),
      );
    } else if (groups.isEmpty) {
      body = Padding(
        padding: const EdgeInsets.all(HoomiSpacing.md),
        child: Text(l10n.groupNoOthers, textAlign: TextAlign.center),
      );
    } else {
      // Flexible + shrinkWrap: short lists hug their content, long ones
      // scroll instead of overflowing the sheet.
      body = Flexible(
        child: ListView(
          shrinkWrap: true,
          children: [
            for (final group in groups)
              ListTile(
                selected: group.id == activeGroupId,
                leading: const Icon(Icons.home_work_outlined),
                title: Text(
                  group.name,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),
                trailing: group.id == activeGroupId
                    ? Icon(Icons.check, color: theme.colorScheme.primary)
                    : null,
                onTap: () => _select(group, activeGroupId),
              ),
          ],
        ),
      );
    }

    return SafeArea(
      top: false,
      child: Padding(
        padding: const EdgeInsets.only(bottom: HoomiSpacing.sm),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const SizedBox(height: HoomiSpacing.sm),
            Container(
              width: 40,
              height: 4,
              decoration: BoxDecoration(
                color: theme.colorScheme.outlineVariant,
                borderRadius: BorderRadius.circular(2),
              ),
            ),
            const SizedBox(height: HoomiSpacing.md),
            Text(l10n.groupSwitcherTitle, style: theme.textTheme.titleMedium),
            const SizedBox(height: HoomiSpacing.sm),
            body,
            const Divider(height: HoomiSpacing.md),
            ListTile(
              key: const Key('groupSwitcher.create'),
              leading: const Icon(Icons.add_home_outlined),
              title: Text(l10n.dashboardNoHomeCreateAction),
              onTap: () => _openFollowUp(
                (ctx) => showCreateHomeSheet(ctx, onDone: () {}),
              ),
            ),
            ListTile(
              key: const Key('groupSwitcher.join'),
              leading: const Icon(Icons.group_add_outlined),
              title: Text(l10n.dashboardNoHomeJoinAction),
              onTap: () =>
                  _openFollowUp((ctx) => showJoinHomeSheet(ctx, onDone: () {})),
            ),
          ],
        ),
      ),
    );
  }
}
