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
        data: (user) => _ProfileBody(user: user),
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

    return SingleChildScrollView(
      padding: const EdgeInsets.symmetric(vertical: HoomiSpacing.lg),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          HoomiOneUiFocusBlock(
            semanticLabel: user.name.isNotEmpty ? user.name : user.email,
            child: Row(
              children: [
                ProfileAvatar(user: user, size: 88),
                const SizedBox(width: HoomiSpacing.lg),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        user.name,
                        style: HoomiOneUi.title(
                          context,
                        )?.copyWith(color: colors.ink),
                      ),
                      const SizedBox(height: HoomiSpacing.xs),
                      Text(
                        user.email,
                        style: HoomiOneUi.body(
                          context,
                        )?.copyWith(color: colors.inkMuted),
                      ),
                      const SizedBox(height: HoomiSpacing.sm),
                      const TierBadge(),
                    ],
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: HoomiSpacing.xl),
          SettingsCard(
            children: [
              SettingsTile(
                icon: Icons.person_outline,
                title: l10n.editProfileAction,
                onTap: () => context.go(Routes.settingsEditProfile_),
              ),
              SettingsTile(
                icon: Icons.lock_outline,
                title: l10n.securityTitle,
                onTap: () => context.push(Routes.profileSecurity_),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
