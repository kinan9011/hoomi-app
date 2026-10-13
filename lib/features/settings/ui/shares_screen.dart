import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';

import '../../../core/permissions/auth_user_permissions.dart';
import '../../../core/theme/hoomi_spacing.dart';
import '../../../core/widgets/empty_state_view.dart';
import '../../../core/widgets/error_view.dart';
import '../../../core/widgets/loading_view.dart';
import '../../../core/widgets/responsive_scaffold.dart';
import '../../../l10n/app_localizations.dart';
import '../../auth/auth_controller.dart';
import '../../auth/ui/auth_error_banner.dart';
import '../controllers/shares_controller.dart';
import 'widgets/link_sheet.dart';
import 'widgets/settings_error_text.dart';
import 'widgets/share_list_tile.dart';

class SharesScreen extends ConsumerWidget {
  const SharesScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final state = ref.watch(sharesControllerProvider);
    final notifier = ref.read(sharesControllerProvider.notifier);
    final user = ref.watch(authControllerProvider).user;
    final canCreate = user?.can('shares:create') ?? false;
    final canDelete = user?.can('shares:delete') ?? false;

    return ResponsiveScaffold(
      appBar: AppBar(title: Text(l10n.sharesTitle)),
      floatingActionButton: canCreate
          ? FloatingActionButton.extended(
              onPressed: state.isCreating
                  ? null
                  : () => _createShare(context, ref),
              icon: const Icon(Icons.add_link),
              label: Text(l10n.shareCreate),
            )
          : null,
      body: Column(
        children: [
          if (state.sectionError != null)
            Padding(
              padding: const EdgeInsets.fromLTRB(
                HoomiSpacing.md,
                HoomiSpacing.sm,
                HoomiSpacing.md,
                0,
              ),
              child: AuthErrorBanner(
                message: settingsErrorText(l10n, state.sectionError),
              ),
            ),
          Expanded(
            child: RefreshIndicator(
              onRefresh: notifier.load,
              child: state.shares.when(
                loading: () => const LoadingView(),
                error: (error, _) => ErrorView(
                  message: settingsErrorText(
                    l10n,
                    error,
                    fallback: l10n.sharesLoadError,
                  ),
                  onRetry: notifier.load,
                ),
                data: (shares) {
                  if (shares.isEmpty) {
                    return EmptyStateView(
                      icon: Icons.link_off_outlined,
                      title: l10n.sharesEmpty,
                      subtitle: canCreate ? l10n.sharesEmptyHint : null,
                    );
                  }
                  return ListView.builder(
                    physics: const AlwaysScrollableScrollPhysics(),
                    padding: const EdgeInsetsDirectional.only(bottom: 96),
                    itemCount: shares.length,
                    itemBuilder: (_, i) =>
                        ShareListTile(share: shares[i], canDelete: canDelete),
                  );
                },
              ),
            ),
          ),
        ],
      ),
    );
  }

  Future<void> _createShare(BuildContext context, WidgetRef ref) async {
    final l10n = AppLocalizations.of(context)!;
    final expiry = await showModalBottomSheet<_Expiry>(
      context: context,
      isScrollControlled: true,
      useSafeArea: true,
      showDragHandle: true,
      builder: (_) => const _CreateShareSheet(),
    );
    if (expiry == null || !context.mounted) return;
    final share = await ref
        .read(sharesControllerProvider.notifier)
        .createShare(expiresAt: expiry.date);
    if (share == null || !context.mounted) return;
    await showLinkSheet(
      context,
      title: l10n.shareCreatedTitle,
      body: l10n.shareCreateScopeHint,
      link: serverLink(ref, 'shared/${share.shareToken}'),
      copiedMessage: l10n.shareLinkCopied,
    );
  }
}

/// The sheet's result: [date] null = never expires.
class _Expiry {
  const _Expiry(this.date);
  final DateTime? date;
}

class _CreateShareSheet extends StatefulWidget {
  const _CreateShareSheet();

  @override
  State<_CreateShareSheet> createState() => _CreateShareSheetState();
}

class _CreateShareSheetState extends State<_CreateShareSheet> {
  DateTime? _expiresAt;

  Future<void> _pickExpiry() async {
    final now = DateTime.now();
    final picked = await showDatePicker(
      context: context,
      initialDate: _expiresAt ?? now.add(const Duration(days: 30)),
      firstDate: now.add(const Duration(days: 1)),
      lastDate: now.add(const Duration(days: 365 * 5)),
    );
    // End of the picked day, so "expires on the 12th" covers the 12th.
    if (picked != null) {
      setState(
        () => _expiresAt = DateTime(
          picked.year,
          picked.month,
          picked.day,
          23,
          59,
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    final l10n = AppLocalizations.of(context)!;

    return SingleChildScrollView(
      padding: EdgeInsets.fromLTRB(
        HoomiSpacing.md,
        0,
        HoomiSpacing.md,
        HoomiSpacing.lg + MediaQuery.viewPaddingOf(context).bottom,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Semantics(
            header: true,
            child: Text(
              l10n.shareCreateTitle,
              style: theme.textTheme.titleMedium,
            ),
          ),
          const SizedBox(height: HoomiSpacing.xs),
          Text(
            l10n.shareCreateScopeHint,
            style: theme.textTheme.bodyMedium?.copyWith(
              color: colorScheme.onSurfaceVariant,
            ),
          ),
          const SizedBox(height: HoomiSpacing.sm),
          ListTile(
            contentPadding: EdgeInsets.zero,
            leading: Icon(
              Icons.event_outlined,
              color: colorScheme.onSurfaceVariant,
            ),
            title: Text(
              _expiresAt == null
                  ? l10n.shareNoExpiry
                  : l10n.shareExpiresOn(
                      DateFormat.yMMMd(l10n.localeName).format(_expiresAt!),
                    ),
            ),
            subtitle: Text(l10n.shareExpiryHint),
            trailing: _expiresAt != null
                ? IconButton(
                    icon: const Icon(Icons.close),
                    tooltip: l10n.shareClearExpiry,
                    onPressed: () => setState(() => _expiresAt = null),
                  )
                : const Icon(Icons.chevron_right),
            onTap: _pickExpiry,
          ),
          const SizedBox(height: HoomiSpacing.md),
          FilledButton.icon(
            onPressed: () => Navigator.of(context).pop(_Expiry(_expiresAt)),
            icon: const Icon(Icons.add_link),
            label: Text(l10n.shareCreate),
          ),
        ],
      ),
    );
  }
}
