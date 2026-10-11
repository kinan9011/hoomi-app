// `/wardrobe/shares` (Wave 6) — owner share list: label, created date,
// status (active/expired/revoked). List is readable by any member
// (shares.md); revoke is owner-only. `item_count` is always 0 in this list
// response server-side (a documented backend defect, see CONTRACT.md), so
// it is deliberately not shown on the row.

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';

import '../../../../core/api/dio_provider.dart';
import '../../../../core/widgets/empty_state_view.dart';
import '../../../../core/widgets/error_view.dart';
import '../../../../core/widgets/loading_view.dart';
import '../../../../l10n/app_localizations.dart';
import '../../controllers/wardrobe_shares_controller.dart';
import '../../data/wardrobe_capabilities_provider.dart';
import '../../models/wardrobe_transfer_models.dart';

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
      ref.read(wardrobeSharesControllerProvider.notifier).load();
    });
  }

  String _status(WardrobeShare share, AppLocalizations l10n) {
    if (share.isRevoked) return l10n.wardrobeShareStatusRevoked;
    if (share.isExpired) return l10n.wardrobeShareStatusExpired;
    return l10n.wardrobeShareStatusActive;
  }

  Future<void> _copyLink(BuildContext context, String token) async {
    final baseUrl = ref.read(dioProvider).options.baseUrl;
    await Clipboard.setData(
      ClipboardData(text: '$baseUrl/wardrobe/share/$token'),
    );
    if (!context.mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(AppLocalizations.of(context)!.shareLinkCopied)),
    );
  }

  Future<void> _confirmRevoke(BuildContext context, WardrobeShare share) async {
    final l10n = AppLocalizations.of(context)!;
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
            onPressed: () => Navigator.of(dialogContext).pop(true),
            child: Text(l10n.wardrobeShareRevokeAction),
          ),
        ],
      ),
    );
    if (confirmed != true || !mounted) return;
    await ref
        .read(wardrobeSharesControllerProvider.notifier)
        .revokeShare(share.id);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final state = ref.watch(wardrobeSharesControllerProvider);
    final capabilities = ref.watch(wardrobeCapabilitiesProvider);
    final locale = Localizations.localeOf(context).toString();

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
                onRetry: () =>
                    ref.read(wardrobeSharesControllerProvider.notifier).load(),
              );
            }
            if (state.shares.isEmpty) {
              return EmptyStateView(
                icon: Icons.link_off_outlined,
                title: l10n.wardrobeSharesEmpty,
              );
            }
            return RefreshIndicator(
              onRefresh: () =>
                  ref.read(wardrobeSharesControllerProvider.notifier).load(),
              child: ListView.builder(
                physics: const AlwaysScrollableScrollPhysics(),
                itemCount: state.shares.length,
                itemBuilder: (context, index) {
                  final share = state.shares[index];
                  final createdAt = DateTime.tryParse(share.createdAt);
                  return ListTile(
                    title: Text(share.recipientLabel),
                    subtitle: Text(
                      '${_status(share, l10n)}'
                      '${createdAt != null ? ' · ${DateFormat.yMMMd(locale).format(createdAt)}' : ''}',
                    ),
                    trailing: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        IconButton(
                          tooltip: l10n.copyLinkTooltip,
                          icon: const Icon(Icons.copy_outlined),
                          onPressed: () => _copyLink(context, share.shareToken),
                        ),
                        if (capabilities.canManageSharing && !share.isRevoked)
                          IconButton(
                            tooltip: l10n.wardrobeShareRevokeAction,
                            icon: const Icon(Icons.link_off_outlined),
                            onPressed: () => _confirmRevoke(context, share),
                          ),
                      ],
                    ),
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
