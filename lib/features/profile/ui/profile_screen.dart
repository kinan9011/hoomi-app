import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/routing/app_router.dart';
import '../../../core/theme/hoomi_colors.dart';
import '../../../core/theme/hoomi_spacing.dart';
import '../../../core/widgets/error_view.dart';
import '../../../core/widgets/loading_view.dart';
import '../../../core/widgets/one_ui.dart';
import '../../../core/widgets/responsive_scaffold.dart';
import '../../../core/widgets/settings_card.dart';
import '../../../core/widgets/settings_tile.dart';
import '../../../l10n/app_localizations.dart';
import '../../auth/models/auth_models.dart';
import '../../payments/ui/widgets/tier_badge.dart';
import '../data/profile_controller.dart';
import 'widgets/profile_avatar.dart';
import '../../../core/env.dart';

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

    return ResponsiveScaffold(
      maxContentWidth: HoomiOneUi.detailMaxContentWidth,
      // appBar: showAppBar ? _buildAppBar(context) : null,
      // When optional app bar support is enabled, keep this title and
      // navigation treatment single-source.
      appBar: AppBar(title: Text(l10n.profileTitle)),
      body: state.when(
        loading: () => LoadingView(
          message: l10n.profileLoading,
          semanticsLabel: l10n.profileLoading,
        ),
        error: (e, _) => ErrorView(
          message: l10n.profileError,
          retryLabel: l10n.profileRetry,
          onRetry: () => ref.read(profileControllerProvider.notifier).load(),
        ),
        data: (user) => RefreshIndicator(
          onRefresh: ref.read(profileControllerProvider.notifier).load,
          child: _ProfileBody(user: user),
        ),
      ),
    );
  }
}

class _ProfileBody extends StatelessWidget {
  const _ProfileBody({required this.user});

  final AuthUser user;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final colors = Theme.of(context).extension<HoomiColors>()!;

    return LayoutBuilder(
      builder: (context, constraints) {
        final expanded = constraints.maxWidth >= 840;
        final identity = _IdentityBlock(user: user, colors: colors);
        final actions = SettingsCard(
          children: [
            SettingsTile(
              icon: Icons.person_outline,
              title: l10n.editProfileAction,
              subtitle: l10n.profileEditDescription,
              onTap: () => context.push(Routes.settingsEditProfile_),
            ),
            SettingsTile(
              icon: Icons.password_outlined,
              title: l10n.changePasswordTileLabel,
              subtitle: l10n.profileChangePasswordDescription,
              onTap: () => context.push(Routes.settingsChangePassword_),
            ),
            SettingsTile(
              icon: Icons.lock_outline,
              title: l10n.securityTitle,
              subtitle: l10n.profileSecurityDescription,
              onTap: () => context.push(Routes.profileSecurity_),
            ),
          ],
        );

        return SingleChildScrollView(
          physics: const AlwaysScrollableScrollPhysics(),
          padding: const EdgeInsets.symmetric(vertical: HoomiSpacing.md),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              // When optional app bar support is enabled, hide this page header so the
              // title and navigation action remain single-source.
              HoomiOneUiViewingHeader(
                title: l10n.profileTitle,
                subtitle: l10n.profilePageDescription,
              ),
              const SizedBox(height: HoomiSpacing.md),
              expanded
                  ? Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Expanded(flex: 5, child: identity),
                        const SizedBox(width: HoomiSpacing.xl),
                        Expanded(flex: 4, child: actions),
                      ],
                    )
                  : Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        identity,
                        const SizedBox(height: HoomiSpacing.xl),
                        actions,
                      ],
                    ),
            ],
          ),
        );
      },
    );
  }
}

class _IdentityBlock extends StatelessWidget {
  const _IdentityBlock({required this.user, required this.colors});

  final AuthUser user;
  final HoomiColors colors;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final displayName = user.name.trim();
    final semanticName = displayName.isEmpty ? user.email : displayName;

    return HoomiOneUiFocusBlock(
      semanticLabel: l10n.profileAccountOverviewSemantics(
        semanticName,
        user.email,
      ),
      child: LayoutBuilder(
        builder: (context, constraints) {
          final stack =
              constraints.maxWidth < 420 || HoomiOneUi.isLargeText(context);
          final details = Column(
            crossAxisAlignment: stack
                ? CrossAxisAlignment.center
                : CrossAxisAlignment.start,
            children: [
              Text(
                displayName.isEmpty ? user.email : displayName,
                textAlign: stack ? TextAlign.center : TextAlign.start,
                style: HoomiOneUi.title(
                  context,
                )?.copyWith(color: colors.ink, fontWeight: FontWeight.w600),
              ),
              if (displayName.isNotEmpty) ...[
                const SizedBox(height: HoomiSpacing.xs),
                Text(
                  user.email,
                  textAlign: stack ? TextAlign.center : TextAlign.start,
                  style: HoomiOneUi.body(
                    context,
                  )?.copyWith(color: colors.inkMuted),
                ),
              ],
              if (Env.paymentsEnabled) ...[
                const SizedBox(height: HoomiSpacing.md),
                const TierBadge(),
              ],
            ],
          );

          if (stack) {
            return Column(
              children: [
                ExcludeSemantics(child: ProfileAvatar(user: user, size: 88)),
                const SizedBox(height: HoomiSpacing.lg),
                details,
              ],
            );
          }

          return Row(
            children: [
              ExcludeSemantics(child: ProfileAvatar(user: user, size: 88)),
              const SizedBox(width: HoomiSpacing.lg),
              Expanded(child: details),
            ],
          );
        },
      ),
    );
  }
}
