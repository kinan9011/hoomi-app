import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';

import '../../../core/theme/hoomi_spacing.dart';
import '../../../core/widgets/empty_state_view.dart';
import '../../../core/widgets/loading_view.dart';
import '../../../l10n/app_localizations.dart';
import '../../auth/ui/auth_error_banner.dart';
import '../controllers/shares_controller.dart';
import 'widgets/share_list_tile.dart';
import '../../../core/widgets/responsive_scaffold.dart';

class SharesScreen extends ConsumerWidget {
  const SharesScreen({
    super.key,
    // this.showAppBar = true,
  });

  // final bool showAppBar;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    final state = ref.watch(sharesControllerProvider);
    final notifier = ref.read(sharesControllerProvider.notifier);

    return ResponsiveScaffold(
      // appBar: showAppBar ? _buildAppBar(context) : null,
      // When optional app bar support is enabled, keep this title and create
      // action single-source.
      appBar: AppBar(title: Text(l10n.sharesTitle)),
      floatingActionButton: FloatingActionButton(
        onPressed: () => _createShare(context, ref),
        tooltip: l10n.shareCreate,
        backgroundColor: colorScheme.primary,
        foregroundColor: colorScheme.onPrimary,
        child: const Icon(Icons.add),
      ),
      body: Column(
        children: [
          if (state.sectionError != null)
            AuthErrorBanner(message: l10n.settingsActionError),
          Expanded(
            child: RefreshIndicator(
              onRefresh: () async => notifier.load(),
              child: state.shares.when(
                loading: () => const LoadingView(),
                error: (e, _) => Center(
                  child: AuthErrorBanner(message: l10n.sharesLoadError),
                ),
                data: (shares) {
                  if (shares.isEmpty) {
                    return EmptyStateView(
                      icon: Icons.link_off_outlined,
                      title: l10n.sharesEmpty,
                      subtitle: l10n.sharesEmptyHint,
                      action: FilledButton.icon(
                        onPressed: () => _createShare(context, ref),
                        icon: const Icon(Icons.add),
                        label: Text(l10n.shareCreate),
                      ),
                    );
                  }
                  return ListView.builder(
                    physics: const AlwaysScrollableScrollPhysics(),
                    padding: const EdgeInsetsDirectional.only(bottom: 80),
                    itemCount: shares.length,
                    itemBuilder: (_, i) => ShareListTile(share: shares[i]),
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
    await showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (_) => _CreateShareSheet(
        onConfirm: (expiresAt) async {
          Navigator.of(context).pop();
          await ref
              .read(sharesControllerProvider.notifier)
              .createShare(expiresAt: expiresAt);
        },
      ),
    );
  }
}

class _CreateShareSheet extends StatefulWidget {
  const _CreateShareSheet({required this.onConfirm});

  final Future<void> Function(DateTime? expiresAt) onConfirm;

  @override
  State<_CreateShareSheet> createState() => _CreateShareSheetState();
}

class _CreateShareSheetState extends State<_CreateShareSheet> {
  DateTime? _expiresAt;
  bool _isSubmitting = false;

  Future<void> _pickExpiry() async {
    final picked = await showDatePicker(
      context: context,
      initialDate: DateTime.now().add(const Duration(days: 30)),
      firstDate: DateTime.now(),
      lastDate: DateTime.now().add(const Duration(days: 365 * 5)),
    );
    if (picked != null) setState(() => _expiresAt = picked);
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    final textTheme = theme.textTheme;
    final l10n = AppLocalizations.of(context)!;

    return Container(
      decoration: BoxDecoration(
        color: colorScheme.surface,
        borderRadius: const BorderRadius.vertical(
          top: Radius.circular(HoomiSpacing.radiusXl),
        ),
      ),
      padding: EdgeInsetsDirectional.fromSTEB(
        HoomiSpacing.md,
        HoomiSpacing.sm,
        HoomiSpacing.md,
        MediaQuery.viewInsetsOf(context).bottom + HoomiSpacing.md,
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          // Drag handle
          Center(
            child: Container(
              width: 40,
              height: 4,
              margin: const EdgeInsetsDirectional.only(bottom: HoomiSpacing.md),
              decoration: BoxDecoration(
                color: colorScheme.outlineVariant,
                borderRadius: BorderRadius.circular(2),
              ),
            ),
          ),
          Text(
            l10n.shareCreateTitle,
            style: textTheme.titleMedium?.copyWith(
              fontWeight: FontWeight.w700,
              color: colorScheme.onSurface,
            ),
          ),
          const SizedBox(height: HoomiSpacing.md),
          // Expiry picker tile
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
              style: textTheme.bodyMedium?.copyWith(
                color: colorScheme.onSurface,
              ),
            ),
            subtitle: Text(l10n.shareExpiryHint),
            trailing: _expiresAt != null
                ? IconButton(
                    icon: Icon(
                      Icons.close,
                      size: 18,
                      color: colorScheme.onSurfaceVariant,
                    ),
                    onPressed: () => setState(() => _expiresAt = null),
                  )
                : null,
            onTap: _isSubmitting ? null : _pickExpiry,
          ),
          const SizedBox(height: HoomiSpacing.md),
          FilledButton(
            onPressed: _isSubmitting
                ? null
                : () async {
                    setState(() => _isSubmitting = true);
                    await widget.onConfirm(_expiresAt);
                  },
            child: _isSubmitting
                ? const SizedBox(
                    width: 20,
                    height: 20,
                    child: CircularProgressIndicator(
                      strokeWidth: 2,
                      color: Colors.white,
                    ),
                  )
                : Text(l10n.shareCreate),
          ),
        ],
      ),
    );
  }
}
