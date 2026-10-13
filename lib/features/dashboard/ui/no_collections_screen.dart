import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/theme/hoomi_colors.dart';
import '../../../core/theme/hoomi_spacing.dart';
import '../../../l10n/app_localizations.dart';
import '../../auth/auth_controller.dart';
import 'widgets/no_home_sheets.dart';

/// Empty state shown when the signed-in user's home (collection) can't be
/// shown: either they belong to none, or loading it failed.
///
/// Offers to create a home (`POST /groups`) or join one with an invite code
/// or link (`POST /groups/invitations/{token}`), each in a bottom sheet. On
/// success the new home becomes the active group (as in the group switcher)
/// and [onRetry] reloads the collection, so the dashboard replaces this
/// screen. Retry (primary when [loadFailed]) and Sign out stay available.
///
/// Create/join are sent without `X-Tenant`: the active group is usually the
/// one that just failed to load.
class NoCollectionsScreen extends ConsumerWidget {
  const NoCollectionsScreen({
    super.key,
    required this.onRetry,
    this.loadFailed = false,
  });

  /// Reloads the collection.
  final VoidCallback onRetry;

  /// True when the fetch failed (offline, 5xx…) rather than returning
  /// "no home".
  final bool loadFailed;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = Theme.of(context);
    final colors = theme.extension<HoomiColors>()!;
    final l10n = AppLocalizations.of(context)!;
    const tall = Size.fromHeight(48);

    final retryButton = loadFailed
        ? FilledButton.icon(
            onPressed: onRetry,
            icon: const Icon(Icons.refresh),
            label: Text(l10n.retry, textAlign: TextAlign.center),
            style: FilledButton.styleFrom(minimumSize: tall),
          )
        : TextButton.icon(
            onPressed: onRetry,
            icon: const Icon(Icons.refresh),
            label: Text(l10n.retry, textAlign: TextAlign.center),
            style: TextButton.styleFrom(minimumSize: tall),
          );
    final createButton = loadFailed
        ? OutlinedButton.icon(
            onPressed: () => showCreateHomeSheet(context, onDone: onRetry),
            icon: const Icon(Icons.add_home_outlined),
            label: Text(
              l10n.dashboardNoHomeCreateAction,
              textAlign: TextAlign.center,
            ),
            style: OutlinedButton.styleFrom(minimumSize: tall),
          )
        : FilledButton.icon(
            onPressed: () => showCreateHomeSheet(context, onDone: onRetry),
            icon: const Icon(Icons.add_home_outlined),
            label: Text(
              l10n.dashboardNoHomeCreateAction,
              textAlign: TextAlign.center,
            ),
            style: FilledButton.styleFrom(minimumSize: tall),
          );
    final joinButton = OutlinedButton.icon(
      onPressed: () => showJoinHomeSheet(context, onDone: onRetry),
      icon: const Icon(Icons.group_add_outlined),
      label: Text(l10n.dashboardNoHomeJoinAction, textAlign: TextAlign.center),
      style: OutlinedButton.styleFrom(minimumSize: tall),
    );

    return Center(
      // Scrolls on short landscape screens / large text instead of
      // overflowing.
      child: SingleChildScrollView(
        padding: const EdgeInsetsDirectional.symmetric(
          horizontal: HoomiSpacing.lg,
          vertical: HoomiSpacing.xl,
        ),
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 480),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Icon(
                loadFailed
                    ? Icons.cloud_off_outlined
                    : Icons.home_work_outlined,
                size: 48,
                color: colors.primary,
              ),
              const SizedBox(height: HoomiSpacing.md),
              Semantics(
                header: true,
                child: Text(
                  loadFailed
                      ? l10n.dashboardHomeLoadErrorTitle
                      : l10n.dashboardNoHomeTitle,
                  style: theme.textTheme.headlineSmall?.copyWith(
                    color: colors.onSurface,
                  ),
                  textAlign: TextAlign.center,
                ),
              ),
              const SizedBox(height: HoomiSpacing.sm),
              Text(
                loadFailed
                    ? l10n.dashboardHomeLoadErrorBody
                    : l10n.dashboardNoHomeBody,
                style: theme.textTheme.bodyMedium?.copyWith(
                  color: colors.onSurfaceVariant,
                ),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: HoomiSpacing.lg),
              // Load failed: retrying is the likely fix, so it leads. No
              // home: creating or joining one is.
              if (loadFailed) ...[
                retryButton,
                const SizedBox(height: HoomiSpacing.sm),
              ],
              createButton,
              const SizedBox(height: HoomiSpacing.sm),
              joinButton,
              if (!loadFailed) ...[
                const SizedBox(height: HoomiSpacing.sm),
                retryButton,
              ],
              const SizedBox(height: HoomiSpacing.sm),
              TextButton(
                onPressed: () =>
                    ref.read(authControllerProvider.notifier).logout(),
                style: TextButton.styleFrom(minimumSize: tall),
                child: Text(l10n.dashboardSignOut, textAlign: TextAlign.center),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
