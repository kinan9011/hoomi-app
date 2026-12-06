import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/theme/hoomi_glass.dart';
import '../../../core/widgets/glass/glass.dart';
import '../../../l10n/app_localizations.dart';
import '../../auth/auth_controller.dart';
import 'widgets/no_home_sheets.dart';

/// Empty state shown when the signed-in user's home (collection) can't be
/// shown: either they belong to none, or loading it failed.
///
/// No home: "Name your home" (`hoomi-screens2.jsx:401-405`, the design's
/// last onboarding step, which needs a session) with the name field and
/// Create (`POST /groups`), then a glass card offering to join with an
/// invite code or link (`POST /groups/invitations/{token}`) in a sheet.
/// Load failed: the error with a primary Retry, Create in a sheet and the
/// same join card. On success the new home becomes the active group (as in
/// the group switcher) and [onRetry] reloads the collection, so the
/// dashboard replaces this screen. Retry and Sign out stay available.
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
    final g = context.glass;
    final l10n = AppLocalizations.of(context)!;

    final retry = loadFailed
        ? HButton(
            full: true,
            icon: Icons.refresh_rounded,
            label: l10n.retry,
            onPressed: onRetry,
          )
        : HButton.ghost(
            full: true,
            icon: Icons.refresh_rounded,
            label: l10n.retry,
            onPressed: onRetry,
          );

    return Center(
      // Scrolls on short landscape screens / large text instead of
      // overflowing.
      child: SingleChildScrollView(
        padding: const EdgeInsetsDirectional.symmetric(
          horizontal: 20,
          vertical: 24,
        ),
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 480),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Semantics(
                header: true,
                child: Text(
                  loadFailed
                      ? l10n.dashboardHomeLoadErrorTitle
                      : l10n.noHomeTitle,
                  style: hText(
                    context,
                    28,
                    weight: FontWeight.w800,
                    height: 1.15,
                    letterSpacing: -0.6,
                  ),
                ),
              ),
              const SizedBox(height: 6),
              Text(
                loadFailed
                    ? l10n.dashboardHomeLoadErrorBody
                    : l10n.noHomeSubtitle,
                style: hText(context, 15.5, color: g.inkSoft, height: 1.4),
              ),
              const SizedBox(height: 18),
              // Load failed: retrying is the likely fix, so it leads. No
              // home: naming a new one is.
              if (loadFailed) ...[
                retry,
                const SizedBox(height: 10),
                HButton.tonal(
                  full: true,
                  icon: Icons.add_home_rounded,
                  label: l10n.dashboardNoHomeCreateAction,
                  onPressed: () =>
                      showCreateHomeSheet(context, onDone: onRetry),
                ),
              ] else
                CreateHomeSheet(inline: true, onDone: onRetry),
              const SizedBox(height: 18),
              _JoinCard(
                onJoin: () => showJoinHomeSheet(context, onDone: onRetry),
              ),
              const SizedBox(height: 18),
              if (!loadFailed) ...[retry, const SizedBox(height: 4)],
              HButton.ghost(
                full: true,
                icon: Icons.logout_rounded,
                label: l10n.dashboardSignOut,
                onPressed: () =>
                    ref.read(authControllerProvider.notifier).logout(),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// "Got an invite from someone?" glass card with a tonal Join
/// (`hoomi-screens2.jsx:405`). The button moves under the text at large
/// text sizes so the copy keeps a readable width.
class _JoinCard extends StatelessWidget {
  const _JoinCard({required this.onJoin});

  final VoidCallback onJoin;

  @override
  Widget build(BuildContext context) {
    final g = context.glass;
    final l10n = AppLocalizations.of(context)!;
    final big = MediaQuery.textScalerOf(context).scale(1) * g.textScale > 1.3;
    final join = HButton.tonal(
      icon: Icons.group_add_rounded,
      label: l10n.noHomeJoin,
      tooltip: l10n.dashboardNoHomeJoinAction,
      onPressed: onJoin,
    );
    final text = Text(
      l10n.noHomeInvitePrompt,
      style: hText(context, 14.5, color: g.inkSoft, height: 1.4),
    );
    final icon = ExcludeSemantics(
      child: Icon(Icons.group_add_rounded, size: 26, color: g.accentText),
    );
    return GlassCard(
      padding: const EdgeInsets.all(14),
      child: big
          ? Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    icon,
                    const SizedBox(width: 12),
                    Expanded(child: text),
                  ],
                ),
                const SizedBox(height: 12),
                Align(alignment: AlignmentDirectional.centerEnd, child: join),
              ],
            )
          : Row(
              children: [
                icon,
                const SizedBox(width: 12),
                Expanded(child: text),
                const SizedBox(width: 12),
                join,
              ],
            ),
    );
  }
}
