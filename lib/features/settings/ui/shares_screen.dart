import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart' show DateFormat;

import '../../../core/permissions/auth_user_permissions.dart';
import '../../../core/theme/hoomi_glass.dart';
import '../../../core/widgets/empty_state_view.dart';
import '../../../core/widgets/error_view.dart';
import '../../../core/widgets/glass/glass.dart';
import '../../../core/widgets/loading_view.dart';
import '../../../l10n/app_localizations.dart';
import '../../auth/auth_controller.dart';
import '../../auth/ui/auth_error_banner.dart';
import '../../shell/widgets/glass_top_bar.dart';
import '../controllers/shares_controller.dart';
import 'widgets/link_sheet.dart';
import 'widgets/settings_error_text.dart';
import 'widgets/settings_row_icon.dart';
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

    return Scaffold(
      backgroundColor: Colors.transparent,
      floatingActionButton: canCreate
          ? HFab(
              icon: Icons.add_link_rounded,
              label: l10n.shareCreate,
              onPressed: () {
                if (!state.isCreating) _createShare(context, ref);
              },
            )
          : null,
      body: GlassScreen(
        top: shellTopBar(context),
        onRefresh: notifier.load,
        children: [
          BigTitle(title: l10n.sharesTitle),
          if (state.sectionError != null) ...[
            AuthErrorBanner(
              message: settingsErrorText(l10n, state.sectionError),
            ),
            const SizedBox(height: 12),
          ],
          ...state.shares.when(
            loading: () => [const SizedBox(height: 320, child: LoadingView())],
            error: (error, _) => [
              ErrorView(
                message: settingsErrorText(
                  l10n,
                  error,
                  fallback: l10n.sharesLoadError,
                ),
                onRetry: notifier.load,
              ),
            ],
            data: (shares) => [
              if (shares.isEmpty)
                EmptyStateView(
                  icon: Icons.link_off_outlined,
                  title: l10n.sharesEmpty,
                  subtitle: canCreate ? l10n.sharesEmptyHint : null,
                )
              else
                GlassList(
                  children: [
                    for (final share in shares)
                      ShareListTile(
                        key: ValueKey(share.id),
                        share: share,
                        canDelete: canDelete,
                      ),
                  ],
                ),
              // Keeps the last row clear of the FAB.
              if (canCreate) const SizedBox(height: 72),
            ],
          ),
        ],
      ),
    );
  }

  Future<void> _createShare(BuildContext context, WidgetRef ref) async {
    final l10n = AppLocalizations.of(context)!;
    final expiry = await showGlassSheet<_Expiry>(
      context,
      title: l10n.shareCreateTitle,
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
    final g = context.glass;
    final l10n = AppLocalizations.of(context)!;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text(
          l10n.shareCreateScopeHint,
          style: hText(context, 14.5, color: g.inkSoft),
        ),
        const SizedBox(height: 12),
        HRow(
          leading: const SettingsRowIcon(Icons.event_outlined),
          title: Text(
            _expiresAt == null
                ? l10n.shareNoExpiry
                : l10n.shareExpiresOn(
                    DateFormat.yMMMd(l10n.localeName).format(_expiresAt!),
                  ),
          ),
          subtitle: Text(l10n.shareExpiryHint),
          trailing: _expiresAt != null
              ? HIconButton(
                  icon: Icons.close_rounded,
                  label: l10n.shareClearExpiry,
                  onPressed: () => setState(() => _expiresAt = null),
                )
              : Icon(
                  Directionality.of(context) == TextDirection.rtl
                      ? Icons.chevron_left_rounded
                      : Icons.chevron_right_rounded,
                  color: g.inkMuted,
                ),
          onTap: _pickExpiry,
        ),
        const SizedBox(height: 18),
        HButton(
          full: true,
          icon: Icons.add_link_rounded,
          label: l10n.shareCreate,
          onPressed: () => Navigator.of(context).pop(_Expiry(_expiresAt)),
        ),
      ],
    );
  }
}
