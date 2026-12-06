import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';

import '../../../../core/logging/logs.dart';
import '../../../../core/theme/hoomi_colors.dart';
import '../../../../core/theme/hoomi_glass.dart';
import '../../../../core/theme/hoomi_spacing.dart';
import '../../../../core/widgets/glass/glass.dart';
import '../../../../core/widgets/hoomi_card.dart';
import '../../../../core/widgets/error_view.dart';
import '../../../../core/widgets/loading_view.dart';
import '../../../../core/widgets/meta_chip.dart';
import '../../../../l10n/app_localizations.dart';
import '../../../settings/models/settings_models.dart' show GroupRole;
import '../../controllers/collections_controller.dart';
import '../../data/admin_repository.dart';
import '../../models/admin_models.dart';
import 'admin_feedback.dart';

class CollectionListTile extends ConsumerStatefulWidget {
  const CollectionListTile({super.key, required this.collection});

  final AdminCollection collection;

  @override
  ConsumerState<CollectionListTile> createState() => _CollectionListTileState();
}

class _CollectionListTileState extends ConsumerState<CollectionListTile> {
  Future<List<MemberDetail>>? _membersFuture;

  /// The member whose removal or role change is running.
  String? _busyMemberId;

  void _loadMembers() {
    _membersFuture = ref
        .read(adminRepositoryProvider)
        .fetchCollectionMembers(widget.collection.id);
  }

  void _onExpansionChanged(bool expanded) {
    if (expanded && _membersFuture == null) setState(_loadMembers);
  }

  /// Reloads members and the collection list (member count).
  void _refreshAfterMemberChange() {
    setState(_loadMembers);
    ref.read(collectionsControllerProvider.notifier).load();
  }

  Future<void> _removeMember(MemberDetail member) async {
    final l10n = AppLocalizations.of(context)!;
    if (_busyMemberId != null) return;
    final confirmed = await confirmAdminAction(
      context,
      title: l10n.adminRemoveMemberTitle,
      body: l10n.adminRemoveMemberBody(_memberName(member)),
      confirmLabel: l10n.adminRemoveMemberAction,
      destructive: true,
    );
    if (!confirmed || !mounted) return;
    setState(() => _busyMemberId = member.userId);
    try {
      await ref
          .read(adminRepositoryProvider)
          .removeCollectionMember(widget.collection.id, member.userId);
      if (!mounted) return;
      showAdminSnackBar(context, l10n.adminMemberRemoved);
      _refreshAfterMemberChange();
    } catch (error, stackTrace) {
      printError(
        error,
        stackTrace,
        '[CollectionListTile] remove member failed',
      );
      if (mounted) showAdminSnackBar(context, l10n.adminRemoveMemberError);
    } finally {
      if (mounted) setState(() => _busyMemberId = null);
    }
  }

  Future<void> _changeRole(MemberDetail member) async {
    final l10n = AppLocalizations.of(context)!;
    if (_busyMemberId != null) return;
    final roleId = await showDialog<String>(
      context: context,
      builder: (_) => _RoleDialog(
        collectionId: widget.collection.id,
        memberName: _memberName(member),
        currentRoleId: member.roleId,
      ),
    );
    if (roleId == null || roleId == member.roleId || !mounted) return;
    setState(() => _busyMemberId = member.userId);
    try {
      await ref
          .read(adminRepositoryProvider)
          .updateCollectionMemberRole(
            widget.collection.id,
            member.userId,
            roleId,
          );
      if (!mounted) return;
      showAdminSnackBar(context, l10n.adminMemberRoleUpdated);
      setState(_loadMembers);
    } catch (error, stackTrace) {
      printError(error, stackTrace, '[CollectionListTile] role change failed');
      if (mounted) showAdminSnackBar(context, l10n.adminMemberRoleUpdateError);
    } finally {
      if (mounted) setState(() => _busyMemberId = null);
    }
  }

  Future<void> _confirmDelete() async {
    final l10n = AppLocalizations.of(context)!;
    final confirmed = await confirmAdminAction(
      context,
      title: l10n.adminDeleteCollectionNamedTitle(widget.collection.name),
      body: l10n.adminDeleteCollectionConfirm,
      confirmLabel: l10n.adminDelete,
      destructive: true,
    );
    if (!confirmed || !mounted) return;
    final ok = await ref
        .read(collectionsControllerProvider.notifier)
        .deleteCollection(widget.collection.id);
    if (!mounted) return;
    showAdminSnackBar(
      context,
      ok ? l10n.adminCollectionDeleted : l10n.adminCollectionActionError,
    );
  }

  static String _memberName(MemberDetail m) =>
      m.userName.trim().isEmpty ? m.userEmail : m.userName;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    final hoomiColors = theme.extension<HoomiColors>();
    final l10n = AppLocalizations.of(context)!;
    final collection = widget.collection;
    final isDeleting = ref.watch(
      collectionsControllerProvider.select(
        (state) => state.deletingId == collection.id,
      ),
    );
    final owners = collection.owners.isEmpty
        ? l10n.adminCollectionOwnerUnknown
        : collection.owners.join(', ');
    final created = DateFormat.yMMMd(
      l10n.localeName,
    ).format(collection.createdAt.toLocal());
    final mutedSmall = theme.textTheme.bodySmall?.copyWith(
      color: colorScheme.onSurfaceVariant,
    );

    return HoomiCard(
      padding: EdgeInsets.zero,
      child: ExpansionTile(
        // Expand affordance on the start side; trailing holds delete.
        controlAffinity: ListTileControlAffinity.leading,
        shape: const Border(),
        collapsedShape: const Border(),
        title: Text(
          collection.name,
          style: theme.textTheme.bodyLarge,
          maxLines: 2,
          overflow: TextOverflow.ellipsis,
        ),
        subtitle: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              l10n.adminCollectionMetadata(
                owners,
                l10n.adminCollectionMemberCount(collection.memberCount),
              ),
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
              style: mutedSmall,
            ),
            Text(l10n.adminCollectionCreatedOn(created), style: mutedSmall),
            if (collection.require2fa) ...[
              const SizedBox(height: HoomiSpacing.xs),
              HoomiStatusPill(
                icon: Icons.verified_user_outlined,
                label: l10n.adminCollectionRequires2fa,
                color: hoomiColors?.info ?? colorScheme.primary,
              ),
            ],
          ],
        ),
        trailing: isDeleting
            ? const SizedBox.square(
                dimension: 48,
                child: Center(
                  child: SizedBox.square(
                    dimension: 20,
                    child: CircularProgressIndicator(strokeWidth: 2),
                  ),
                ),
              )
            : IconButton(
                icon: const Icon(Icons.delete_outline),
                color: context.glass.danger.fg,
                tooltip: l10n.adminDeleteCollection,
                onPressed: _confirmDelete,
              ),
        onExpansionChanged: _onExpansionChanged,
        childrenPadding: const EdgeInsetsDirectional.only(
          bottom: HoomiSpacing.sm,
        ),
        children: [
          FutureBuilder<List<MemberDetail>>(
            future: _membersFuture,
            builder: (context, snapshot) {
              if (snapshot.connectionState == ConnectionState.waiting &&
                  !snapshot.hasData) {
                return const Padding(
                  padding: EdgeInsets.all(HoomiSpacing.md),
                  child: LoadingView(),
                );
              }
              if (snapshot.hasError) {
                return Padding(
                  padding: const EdgeInsets.all(HoomiSpacing.md),
                  child: ErrorView(
                    message: l10n.adminCollectionMembersLoadError,
                    retryLabel: l10n.retry,
                    onRetry: () => setState(_loadMembers),
                  ),
                );
              }
              final members = snapshot.data ?? const <MemberDetail>[];
              if (members.isEmpty) {
                return Padding(
                  padding: const EdgeInsets.all(HoomiSpacing.md),
                  child: Text(
                    l10n.adminCollectionMembersEmpty,
                    style: mutedSmall,
                  ),
                );
              }
              return Column(
                children: [
                  for (final m in members)
                    _MemberTile(
                      key: ValueKey(m.userId),
                      member: m,
                      busy: _busyMemberId == m.userId,
                      onRemove: () => _removeMember(m),
                      onChangeRole: () => _changeRole(m),
                    ),
                ],
              );
            },
          ),
        ],
      ),
    );
  }
}

enum _MemberAction { changeRole, remove }

class _MemberTile extends StatelessWidget {
  const _MemberTile({
    super.key,
    required this.member,
    required this.busy,
    required this.onRemove,
    required this.onChangeRole,
  });

  final MemberDetail member;
  final bool busy;
  final VoidCallback onRemove;
  final VoidCallback onChangeRole;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final l10n = AppLocalizations.of(context)!;
    final name = member.userName.trim().isEmpty
        ? member.userEmail
        : member.userName;
    final g = context.glass;
    return Padding(
      padding: const EdgeInsetsDirectional.symmetric(horizontal: 12),
      child: HRow(
        divider: true,
        leading: ExcludeSemantics(
          child: Container(
            width: 36,
            height: 36,
            alignment: Alignment.center,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: g.accentSoft,
            ),
            child: Text(
              name.isNotEmpty ? name[0].toUpperCase() : '?',
              style: hText(
                context,
                15,
                weight: FontWeight.w800,
                color: g.accentText,
              ),
            ),
          ),
        ),
        title: Text(name, maxLines: 1, overflow: TextOverflow.ellipsis),
        subtitle: Text(
          l10n.adminMemberEmailRole(member.userEmail, member.roleName),
          maxLines: 2,
          overflow: TextOverflow.ellipsis,
        ),
        trailing: busy
            ? const SizedBox.square(
                dimension: 48,
                child: Center(
                  child: SizedBox.square(
                    dimension: 20,
                    child: CircularProgressIndicator(strokeWidth: 2),
                  ),
                ),
              )
            : PopupMenuButton<_MemberAction>(
                tooltip: l10n.moreOptions,
                icon: const Icon(Icons.more_vert),
                onSelected: (action) => switch (action) {
                  _MemberAction.changeRole => onChangeRole(),
                  _MemberAction.remove => onRemove(),
                },
                itemBuilder: (_) => [
                  PopupMenuItem(
                    value: _MemberAction.changeRole,
                    child: Row(
                      children: [
                        const Icon(Icons.badge_outlined),
                        const SizedBox(width: HoomiSpacing.sm),
                        Flexible(child: Text(l10n.adminMemberChangeRole)),
                      ],
                    ),
                  ),
                  PopupMenuItem(
                    value: _MemberAction.remove,
                    child: Row(
                      children: [
                        Icon(
                          Icons.person_remove_outlined,
                          color: theme.colorScheme.error,
                        ),
                        const SizedBox(width: HoomiSpacing.sm),
                        Flexible(
                          child: Text(
                            l10n.adminRemoveMemberAction,
                            style: TextStyle(color: theme.colorScheme.error),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
      ),
    );
  }
}

/// Lists the collection's roles; pops the chosen role id.
class _RoleDialog extends ConsumerStatefulWidget {
  const _RoleDialog({
    required this.collectionId,
    required this.memberName,
    required this.currentRoleId,
  });

  final String collectionId;
  final String memberName;
  final String currentRoleId;

  @override
  ConsumerState<_RoleDialog> createState() => _RoleDialogState();
}

class _RoleDialogState extends ConsumerState<_RoleDialog> {
  late Future<List<GroupRole>> _roles;
  late String _selected = widget.currentRoleId;

  @override
  void initState() {
    super.initState();
    _load();
  }

  void _load() {
    _roles = ref
        .read(adminRepositoryProvider)
        .fetchCollectionRoles(widget.collectionId);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return AlertDialog(
      title: Text(l10n.adminMemberChangeRoleTitle(widget.memberName)),
      scrollable: true,
      content: FutureBuilder<List<GroupRole>>(
        future: _roles,
        builder: (context, snapshot) {
          if (snapshot.connectionState != ConnectionState.done) {
            return const Padding(
              padding: EdgeInsets.all(HoomiSpacing.md),
              child: LoadingView(),
            );
          }
          if (snapshot.hasError) {
            return ErrorView(
              message: l10n.adminRolesLoadError,
              retryLabel: l10n.retry,
              onRetry: () => setState(_load),
            );
          }
          final roles = snapshot.data ?? const <GroupRole>[];
          return RadioGroup<String>(
            groupValue: _selected,
            onChanged: (value) {
              if (value != null) setState(() => _selected = value);
            },
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                for (final role in roles)
                  RadioListTile<String>(
                    value: role.id,
                    contentPadding: EdgeInsets.zero,
                    title: Text(role.name),
                    subtitle: role.description.trim().isEmpty
                        ? null
                        : Text(role.description),
                  ),
              ],
            ),
          );
        },
      ),
      actions: [
        HButton.ghost(
          label: l10n.cancel,
          onPressed: () => Navigator.pop(context),
        ),
        HButton(
          label: l10n.adminSaveChanges,
          onPressed: _selected == widget.currentRoleId
              ? null
              : () => Navigator.pop(context, _selected),
        ),
      ],
    );
  }
}
