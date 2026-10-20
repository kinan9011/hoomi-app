import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/logging/logs.dart';
import '../../../core/theme/hoomi_glass.dart';
import '../../../core/widgets/glass/glass.dart';
import '../../../l10n/app_localizations.dart';
import '../../dashboard/ui/widgets/no_home_sheets.dart';
import '../../settings/controllers/active_group_notifier.dart';
import '../../settings/data/settings_repository.dart';
import '../../settings/models/settings_models.dart';

/// Opens the collection switcher in a glass sheet (a centred dialog from
/// 900 px). The frame draws the title, handle and close button.
Future<void> showGroupSwitcher(BuildContext context) {
  final l10n = AppLocalizations.of(context)!;
  return showGlassSheet<void>(
    context,
    title: l10n.groupSwitcherTitle,
    builder: (_) => const GroupSwitcherSheet(),
  );
}

/// Body of the collection switcher: the user's collections (active one
/// checked) plus "create" and "join" rows. Open it with [showGroupSwitcher];
/// the sheet frame scrolls it, so it is a plain [Column].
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
    // This sheet's context goes away with the pop; the navigator's context
    // outlives it and still reaches the ScaffoldMessenger and theme.
    final toastContext = navigator.context;
    final message = AppLocalizations.of(
      context,
    )!.groupSwitchedSuccess(group.name);
    ref.read(activeGroupNotifierProvider.notifier).setGroup(group);
    navigator.pop();
    if (toastContext.mounted) showHToast(toastContext, message);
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
    final g = context.glass;
    final activeGroupId = ref.watch(activeGroupIdProvider);
    final groups = _groups ?? const <GroupInfo>[];

    final Widget body;
    if (_loading) {
      body = const Padding(
        padding: EdgeInsets.all(24),
        child: Center(child: CircularProgressIndicator.adaptive()),
      );
    } else if (_failed) {
      body = Padding(
        padding: const EdgeInsets.symmetric(vertical: 16),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              l10n.groupLoadError,
              textAlign: TextAlign.center,
              style: hText(context, 15, color: g.inkSoft),
            ),
            const SizedBox(height: 12),
            HButton.glass(
              key: const Key('groupSwitcher.retry'),
              icon: Icons.refresh_rounded,
              label: l10n.commonRetry,
              onPressed: _loadGroups,
            ),
          ],
        ),
      );
    } else if (groups.isEmpty) {
      body = Padding(
        padding: const EdgeInsets.symmetric(vertical: 16),
        child: Text(
          l10n.groupNoOthers,
          textAlign: TextAlign.center,
          style: hText(context, 15, color: g.inkSoft),
        ),
      );
    } else {
      body = GlassList(
        children: [
          for (final group in groups)
            _GroupRow(
              group: group,
              active: group.id == activeGroupId,
              onTap: () => _select(group, activeGroupId),
            ),
        ],
      );
    }

    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        body,
        const SizedBox(height: 14),
        GlassList(
          children: [
            HRow(
              key: const Key('groupSwitcher.create'),
              leading: const _RowGlyph(icon: Icons.add_home_rounded),
              title: Text(l10n.dashboardNoHomeCreateAction),
              onTap: () => _openFollowUp(
                (ctx) => showCreateHomeSheet(ctx, onDone: () {}),
              ),
            ),
            HRow(
              key: const Key('groupSwitcher.join'),
              leading: const _RowGlyph(icon: Icons.group_add_rounded),
              title: Text(l10n.dashboardNoHomeJoinAction),
              onTap: () =>
                  _openFollowUp((ctx) => showJoinHomeSheet(ctx, onDone: () {})),
            ),
          ],
        ),
      ],
    );
  }
}

class _GroupRow extends StatelessWidget {
  const _GroupRow({
    required this.group,
    required this.active,
    required this.onTap,
  });

  final GroupInfo group;
  final bool active;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final g = context.glass;
    return Semantics(
      selected: active,
      inMutuallyExclusiveGroup: true,
      child: HRow(
        leading: const _RowGlyph(icon: Icons.home_work_rounded),
        title: Text(group.name, maxLines: 2, overflow: TextOverflow.ellipsis),
        trailing: active
            ? Icon(Icons.check_rounded, color: g.accentText)
            : null,
        onTap: onTap,
      ),
    );
  }
}

/// Small accent-soft square holding a row's icon (Hub row pattern).
class _RowGlyph extends StatelessWidget {
  const _RowGlyph({required this.icon});

  final IconData icon;

  @override
  Widget build(BuildContext context) {
    final g = context.glass;
    return Container(
      width: 40,
      height: 40,
      decoration: BoxDecoration(
        color: g.accentSoft,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Icon(icon, size: 22, color: g.accentText),
    );
  }
}
