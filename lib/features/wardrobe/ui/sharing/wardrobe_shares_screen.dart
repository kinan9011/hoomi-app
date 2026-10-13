// `/wardrobe/shares` (Wave 6) — owner share list: recipient label, status
// (active/expired/revoked), item count, created and expiry dates in local
// time. Owner-only: the list carries live tokens and 403s for members
// (WR52), so a member sees an owner-only state and nothing is fetched.
// Shares are created from the wardrobe's multi-select ("Share").

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';

import '../../../../core/theme/hoomi_colors.dart';
import '../../../../core/theme/hoomi_spacing.dart';
import '../../../../core/widgets/empty_state_view.dart';
import '../../../../core/widgets/error_view.dart';
import '../../../../core/widgets/loading_view.dart';
import '../../../../l10n/app_localizations.dart';
import '../../controllers/wardrobe_shares_controller.dart';
import '../../data/wardrobe_capabilities_provider.dart';
import '../../models/wardrobe_transfer_models.dart';
import 'wardrobe_share_link.dart';

enum _ShareAction { share, revoke }

class WardrobeSharesScreen extends ConsumerStatefulWidget {
  const WardrobeSharesScreen({super.key});

  @override
  ConsumerState<WardrobeSharesScreen> createState() =>
      _WardrobeSharesScreenState();
}

class _WardrobeSharesScreenState extends ConsumerState<WardrobeSharesScreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      if (!ref.read(wardrobeCapabilitiesProvider).canManageSharing) return;
      ref.read(wardrobeSharesControllerProvider.notifier).load();
    });
  }

  Future<void> _confirmRevoke(BuildContext context, WardrobeShare share) async {
    final l10n = AppLocalizations.of(context)!;
    final messenger = ScaffoldMessenger.of(context);
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: Text(l10n.wardrobeShareRevokeConfirmTitle),
        content: Text(
          l10n.wardrobeShareRevokeConfirmBody(share.recipientLabel),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(dialogContext).pop(false),
            child: Text(l10n.cancel),
          ),
          FilledButton(
            style: FilledButton.styleFrom(
              backgroundColor: Theme.of(dialogContext).colorScheme.error,
              foregroundColor: Theme.of(dialogContext).colorScheme.onError,
            ),
            onPressed: () => Navigator.of(dialogContext).pop(true),
            child: Text(l10n.wardrobeShareRevokeAction),
          ),
        ],
      ),
    );
    if (confirmed != true || !mounted) return;
    final ok = await ref
        .read(wardrobeSharesControllerProvider.notifier)
        .revokeShare(share.id);
    messenger
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          content: Text(
            ok ? l10n.wardrobeShareRevokedToast : l10n.wardrobeShareRevokeError,
          ),
        ),
      );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final canManage = ref.watch(wardrobeCapabilitiesProvider).canManageSharing;
    if (!canManage) {
      return Scaffold(
        appBar: AppBar(title: Text(l10n.wardrobeSharesTitle)),
        body: EmptyStateView(
          icon: Icons.lock_outline,
          title: l10n.wardrobeOwnerOnlyTitle,
        ),
      );
    }
    final state = ref.watch(wardrobeSharesControllerProvider);
    final notifier = ref.read(wardrobeSharesControllerProvider.notifier);

    return Scaffold(
      appBar: AppBar(title: Text(l10n.wardrobeSharesTitle)),
      body: SafeArea(
        child: Builder(
          builder: (context) {
            if (state.loading && state.shares.isEmpty) {
              return const LoadingView();
            }
            if (state.error != null && state.shares.isEmpty) {
              return ErrorView(
                message: l10n.wardrobeSharesLoadError,
                onRetry: notifier.load,
              );
            }
            return RefreshIndicator(
              onRefresh: notifier.load,
              child: LayoutBuilder(
                builder: (context, constraints) {
                  if (state.shares.isEmpty) {
                    return ListView(
                      physics: const AlwaysScrollableScrollPhysics(),
                      children: [
                        SizedBox(
                          height: constraints.maxHeight,
                          child: EmptyStateView(
                            icon: Icons.link_off_outlined,
                            title: l10n.wardrobeSharesEmpty,
                            subtitle: l10n.wardrobeSharesEmptyHint,
                          ),
                        ),
                      ],
                    );
                  }
                  final width = constraints.maxWidth;
                  final side = width > 752
                      ? (width - 720) / 2
                      : HoomiSpacing.md;
                  return ListView.separated(
                    physics: const AlwaysScrollableScrollPhysics(),
                    padding: EdgeInsets.symmetric(
                      horizontal: side,
                      vertical: HoomiSpacing.md,
                    ),
                    itemCount: state.shares.length,
                    separatorBuilder: (_, _) =>
                        const SizedBox(height: HoomiSpacing.sm),
                    itemBuilder: (context, index) {
                      final share = state.shares[index];
                      return _ShareCard(
                        share: share,
                        canManage: canManage,
                        onRevoke: () => _confirmRevoke(context, share),
                      );
                    },
                  );
                },
              ),
            );
          },
        ),
      ),
    );
  }
}

class _ShareCard extends ConsumerWidget {
  const _ShareCard({
    required this.share,
    required this.canManage,
    required this.onRevoke,
  });

  final WardrobeShare share;
  final bool canManage;
  final VoidCallback onRevoke;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final theme = Theme.of(context);
    final locale = Localizations.localeOf(context).toString();
    final dateTime = DateFormat.yMMMd(locale).add_jm();
    final date = DateFormat.yMMMd(locale);
    final active = !share.isRevoked && !share.isExpired;

    String? format(String? raw, DateFormat formatter) {
      final parsed = raw == null ? null : DateTime.tryParse(raw);
      return parsed == null ? null : formatter.format(parsed.toLocal());
    }

    final created = format(share.createdAt, date);
    final expires = format(share.expiresAt, dateTime);
    final revoked = format(share.revokedAt, dateTime);
    final String lifetime;
    if (share.isRevoked) {
      lifetime = revoked == null
          ? l10n.wardrobeShareStatusRevoked
          : l10n.wardrobeShareRevokedOn(revoked);
    } else if (expires == null) {
      lifetime = l10n.wardrobeShareNeverExpires;
    } else if (share.isExpired) {
      lifetime = l10n.wardrobeShareExpiredOn(expires);
    } else {
      lifetime = l10n.wardrobeShareExpiresOn(expires);
    }

    final link = wardrobeShareLinkFor(ref, share.shareToken);
    final showRevoke = canManage && !share.isRevoked;

    return Card(
      margin: EdgeInsets.zero,
      child: Padding(
        padding: const EdgeInsetsDirectional.fromSTEB(
          HoomiSpacing.md,
          HoomiSpacing.sm,
          HoomiSpacing.xs,
          HoomiSpacing.sm,
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              child: MergeSemantics(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      share.recipientLabel,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: theme.textTheme.titleMedium,
                    ),
                    const SizedBox(height: HoomiSpacing.xs),
                    _StatusPill(share: share),
                    const SizedBox(height: HoomiSpacing.xs),
                    Text(
                      [
                        l10n.wardrobeShareItemCount(share.itemCount),
                        lifetime,
                        if (created != null)
                          l10n.wardrobeShareCreatedOn(created),
                      ].join(' · '),
                      style: theme.textTheme.bodySmall?.copyWith(
                        color: theme.colorScheme.onSurfaceVariant,
                      ),
                    ),
                  ],
                ),
              ),
            ),
            if (active)
              IconButton(
                tooltip: l10n.copyLinkTooltip,
                icon: const Icon(Icons.copy_outlined),
                onPressed: () => copyWardrobeShareLink(context, link),
              ),
            if (active || showRevoke)
              PopupMenuButton<_ShareAction>(
                tooltip: l10n.wardrobeShareMoreActions(share.recipientLabel),
                onSelected: (action) {
                  switch (action) {
                    case _ShareAction.share:
                      shareWardrobeShareLink(context, link);
                    case _ShareAction.revoke:
                      onRevoke();
                  }
                },
                itemBuilder: (_) => [
                  if (active)
                    PopupMenuItem(
                      value: _ShareAction.share,
                      child: ListTile(
                        contentPadding: EdgeInsets.zero,
                        leading: const Icon(Icons.share_outlined),
                        title: Text(l10n.wardrobeShareShareLinkAction),
                      ),
                    ),
                  if (showRevoke)
                    PopupMenuItem(
                      value: _ShareAction.revoke,
                      child: ListTile(
                        contentPadding: EdgeInsets.zero,
                        leading: Icon(
                          Icons.link_off_outlined,
                          color: theme.colorScheme.error,
                        ),
                        title: Text(
                          l10n.wardrobeShareRevokeAction,
                          style: TextStyle(color: theme.colorScheme.error),
                        ),
                      ),
                    ),
                ],
              ),
          ],
        ),
      ),
    );
  }
}

class _StatusPill extends StatelessWidget {
  const _StatusPill({required this.share});

  final WardrobeShare share;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final theme = Theme.of(context);
    final (label, tone) = share.isRevoked
        ? (l10n.wardrobeShareStatusRevoked, theme.colorScheme.error)
        : share.isExpired
        ? (l10n.wardrobeShareStatusExpired, theme.colorScheme.outline)
        : (
            l10n.wardrobeShareStatusActive,
            theme.extension<HoomiColors>()?.success ??
                theme.colorScheme.primary,
          );
    return Container(
      padding: const EdgeInsetsDirectional.symmetric(
        horizontal: HoomiSpacing.sm,
        vertical: 2,
      ),
      decoration: BoxDecoration(
        color: tone.withValues(alpha: 0.12),
        borderRadius: BorderRadius.circular(HoomiSpacing.radiusFull),
      ),
      child: Text(
        label,
        style: theme.textTheme.labelMedium?.copyWith(
          color: theme.colorScheme.onSurface,
        ),
      ),
    );
  }
}
