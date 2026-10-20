// `/wardrobe/shares` (Wave 6) — owner share list: recipient label, status
// (active/expired/revoked), item count, created and expiry dates in local
// time. Owner-only: the list carries live tokens and 403s for members
// (WR52), so a member sees an owner-only state and nothing is fetched.
// Shares are created from the wardrobe's multi-select ("Share").

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';

import '../../../../core/theme/hoomi_glass.dart';
import '../../../../core/widgets/confirm_delete_sheet.dart';
import '../../../../core/widgets/empty_state_view.dart';
import '../../../../core/widgets/error_view.dart';
import '../../../../core/widgets/glass/glass.dart';
import '../../../../core/widgets/loading_view.dart';
import '../../../../l10n/app_localizations.dart';
import '../../../_shared/module_definitions.dart';
import '../../../shell/widgets/glass_top_bar.dart';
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
    final confirmed = await ConfirmDeleteSheet.show(
      context,
      icon: Icons.link_off_outlined,
      title: l10n.wardrobeShareRevokeConfirmTitle,
      description: l10n.wardrobeShareRevokeConfirmBody(share.recipientLabel),
      destructiveLabel: l10n.wardrobeShareRevokeAction,
      keepLabel: l10n.cancel,
    );
    if (!confirmed || !mounted) return;
    final ok = await ref
        .read(wardrobeSharesControllerProvider.notifier)
        .revokeShare(share.id);
    if (!mounted) return;
    showHToast(
      this.context,
      ok ? l10n.wardrobeShareRevokedToast : l10n.wardrobeShareRevokeError,
      icon: ok ? Icons.check_circle_rounded : Icons.error_outline_rounded,
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final canManage = ref.watch(wardrobeCapabilitiesProvider).canManageSharing;
    final top = shellTopBar(context);
    final title = BigTitle(
      title: l10n.wardrobeSharesTitle,
      module: HoomiModule.wardrobe,
    );
    if (!canManage) {
      return Scaffold(
        backgroundColor: Colors.transparent,
        body: GlassScreen(
          top: top,
          children: [
            title,
            EmptyStateView(
              icon: Icons.lock_outline,
              title: l10n.wardrobeOwnerOnlyTitle,
            ),
          ],
        ),
      );
    }
    final state = ref.watch(wardrobeSharesControllerProvider);
    final notifier = ref.read(wardrobeSharesControllerProvider.notifier);

    final List<Widget> body;
    if (state.loading && state.shares.isEmpty) {
      body = const [SizedBox(height: 320, child: LoadingView())];
    } else if (state.error != null && state.shares.isEmpty) {
      body = [
        ErrorView(
          message: l10n.wardrobeSharesLoadError,
          onRetry: notifier.load,
        ),
      ];
    } else if (state.shares.isEmpty) {
      body = [
        EmptyStateView(
          icon: Icons.link_off_outlined,
          title: l10n.wardrobeSharesEmpty,
          subtitle: l10n.wardrobeSharesEmptyHint,
        ),
      ];
    } else {
      body = [
        for (final share in state.shares)
          Padding(
            padding: const EdgeInsets.only(bottom: 12),
            child: _ShareCard(
              share: share,
              canManage: canManage,
              onRevoke: () => _confirmRevoke(context, share),
            ),
          ),
      ];
    }

    return Scaffold(
      backgroundColor: Colors.transparent,
      body: GlassScreen(
        top: top,
        onRefresh: notifier.load,
        children: [title, ...body],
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
    final g = context.glass;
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
    final (statusLabel, statusTone) = share.isRevoked
        ? (l10n.wardrobeShareStatusRevoked, HTone.danger)
        : share.isExpired
        ? (l10n.wardrobeShareStatusExpired, HTone.warn)
        : (l10n.wardrobeShareStatusActive, HTone.ok);

    return GlassCard(
      padding: const EdgeInsetsDirectional.fromSTEB(16, 12, 8, 12),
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
                    style: hText(context, 16, weight: FontWeight.w800),
                  ),
                  const SizedBox(height: 6),
                  HPill(label: statusLabel, tone: statusTone),
                  const SizedBox(height: 6),
                  Text(
                    [
                      l10n.wardrobeShareItemCount(share.itemCount),
                      lifetime,
                      if (created != null) l10n.wardrobeShareCreatedOn(created),
                    ].join(' · '),
                    style: hText(context, 13.5, color: g.inkSoft),
                  ),
                ],
              ),
            ),
          ),
          if (active)
            HIconButton(
              icon: Icons.copy_outlined,
              label: l10n.copyLinkTooltip,
              onPressed: () => copyWardrobeShareLink(context, link),
            ),
          if (active || showRevoke)
            Padding(
              padding: const EdgeInsetsDirectional.only(start: 6),
              child: PopupMenuButton<_ShareAction>(
                tooltip: l10n.wardrobeShareMoreActions(share.recipientLabel),
                icon: const Icon(Icons.more_horiz_rounded),
                style: IconButton.styleFrom(
                  backgroundColor: g.bar.color,
                  side: BorderSide(color: g.rim),
                  fixedSize: const Size.square(44),
                ),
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
                          color: g.danger.fg,
                        ),
                        title: Text(
                          l10n.wardrobeShareRevokeAction,
                          style: TextStyle(color: g.danger.fg),
                        ),
                      ),
                    ),
                ],
              ),
            ),
        ],
      ),
    );
  }
}
