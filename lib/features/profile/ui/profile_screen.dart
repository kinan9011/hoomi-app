import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/env.dart';
import '../../../core/routing/app_router.dart';
import '../../../core/theme/hoomi_glass.dart';
import '../../../core/widgets/error_view.dart';
import '../../../core/widgets/glass/glass.dart';
import '../../../core/widgets/loading_view.dart';
import '../../../l10n/app_localizations.dart';
import '../../auth/models/auth_models.dart';
import '../../payments/ui/widgets/tier_badge.dart';
import '../../settings/controllers/active_group_notifier.dart';
import '../../shell/widgets/glass_top_bar.dart';
import '../data/profile_controller.dart';
import 'widgets/profile_avatar.dart';
import 'widgets/security_method_card.dart';

/// `/profile`: identity card (the More profile card, enlarged) and the three
/// account actions (Hub / settings pattern).
class ProfileScreen extends ConsumerWidget {
  const ProfileScreen({
    super.key,
    // this.showAppBar = true,
  });

  // final bool showAppBar;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final state = ref.watch(profileControllerProvider);

    // The screen draws its own glass top bar (the route is standalone), kept
    // in loading / error too so the user is never stuck:
    // appBar: showAppBar ? _buildAppBar(context) : null,
    Widget withBar(Widget body) => Scaffold(
      backgroundColor: Colors.transparent,
      body: Column(
        children: [
          shellTopBar(context, title: l10n.profileTitle, actions: const []),
          Expanded(child: body),
        ],
      ),
    );

    return state.when(
      loading: () => withBar(
        LoadingView(
          message: l10n.profileLoading,
          semanticsLabel: l10n.profileLoading,
        ),
      ),
      error: (e, _) => withBar(
        ErrorView(
          message: l10n.profileError,
          retryLabel: l10n.profileRetry,
          onRetry: () => ref.read(profileControllerProvider.notifier).load(),
        ),
      ),
      data: (user) => Scaffold(
        backgroundColor: Colors.transparent,
        body: GlassScreen(
          top: shellTopBar(context, actions: const []),
          onRefresh: ref.read(profileControllerProvider.notifier).load,
          children: [
            BigTitle(
              title: l10n.profileTitle,
              subtitle: l10n.profilePageDescription,
            ),
            _IdentityCard(user: user),
            const SizedBox(height: 16),
            GlassList(
              children: [
                HRow(
                  leading: const ProfileIconSquare(Icons.person_outline),
                  title: Text(l10n.editProfileAction),
                  subtitle: Text(l10n.profileEditDescription),
                  trailing: const _Chevron(),
                  onTap: () => context.push(Routes.settingsEditProfile_),
                ),
                HRow(
                  divider: true,
                  leading: const ProfileIconSquare(Icons.password_outlined),
                  title: Text(l10n.changePasswordTileLabel),
                  subtitle: Text(l10n.profileChangePasswordDescription),
                  trailing: const _Chevron(),
                  onTap: () => context.push(Routes.settingsChangePassword_),
                ),
                HRow(
                  divider: true,
                  leading: const ProfileIconSquare(Icons.lock_outline),
                  title: Text(l10n.securityTitle),
                  subtitle: Text(l10n.profileSecurityDescription),
                  trailing: const _Chevron(),
                  onTap: () => context.push(Routes.profileSecurity_),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _Chevron extends StatelessWidget {
  const _Chevron();

  @override
  Widget build(BuildContext context) => Icon(
    Icons.chevron_right_rounded,
    color: context.glass.inkMuted,
    size: 22,
  );
}

/// More's profile card, enlarged: 72 px accent avatar, name, email and
/// "collection · role", plus the plan badge when payments are on.
class _IdentityCard extends ConsumerWidget {
  const _IdentityCard({required this.user});

  final AuthUser user;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final g = context.glass;
    final displayName = user.name.trim();
    final semanticName = displayName.isEmpty ? user.email : displayName;
    final collection = ref.watch(
      activeGroupNotifierProvider.select((group) => group?.name.trim() ?? ''),
    );
    final scope = [
      if (collection.isNotEmpty) collection,
      if (user.groupRole.trim().isNotEmpty) user.groupRole.trim(),
    ].join(' · ');

    return Semantics(
      container: true,
      label: l10n.profileAccountOverviewSemantics(semanticName, user.email),
      child: ExcludeSemantics(
        child: GlassCard(
          padding: const EdgeInsets.all(20),
          child: LayoutBuilder(
            builder: (context, constraints) {
              // In a narrow card or at large text the avatar stacks above the text.
              final stack =
                  constraints.maxWidth < 280 ||
                  MediaQuery.textScalerOf(context).scale(1) > 1.4;
              final align = stack
                  ? CrossAxisAlignment.center
                  : CrossAxisAlignment.start;
              final textAlign = stack ? TextAlign.center : TextAlign.start;
              final details = Column(
                crossAxisAlignment: align,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    displayName.isEmpty ? user.email : displayName,
                    textAlign: textAlign,
                    style: hText(context, 22, weight: FontWeight.w800),
                  ),
                  if (displayName.isNotEmpty) ...[
                    const SizedBox(height: 2),
                    Text(
                      user.email,
                      textAlign: textAlign,
                      style: hText(context, 14.5, color: g.inkSoft),
                    ),
                  ],
                  if (scope.isNotEmpty) ...[
                    const SizedBox(height: 2),
                    Text(
                      scope,
                      textAlign: textAlign,
                      style: hText(
                        context,
                        13.5,
                        weight: FontWeight.w700,
                        color: g.accentText,
                      ),
                    ),
                  ],
                  if (Env.paymentsEnabled) ...[
                    const SizedBox(height: 10),
                    const TierBadge(),
                  ],
                ],
              );
              final avatar = ProfileAvatar(user: user, size: 72);
              if (stack) {
                return Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [avatar, const SizedBox(height: 14), details],
                );
              }
              return Row(
                children: [
                  avatar,
                  const SizedBox(width: 16),
                  Expanded(child: details),
                ],
              );
            },
          ),
        ),
      ),
    );
  }
}
