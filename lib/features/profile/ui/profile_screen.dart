import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/routing/app_router.dart';
import '../../../core/theme/hoomi_colors.dart';
import '../../../core/theme/hoomi_spacing.dart';
import '../../../core/widgets/error_view.dart';
import '../../../core/widgets/loading_view.dart';
import '../../../core/widgets/settings_card.dart';
import '../../../core/widgets/settings_tile.dart';
import '../../../l10n/app_localizations.dart';
import '../../auth/models/auth_models.dart';
import '../../payments/ui/widgets/tier_badge.dart';
import '../data/profile_controller.dart';
import 'widgets/profile_avatar.dart';

class ProfileScreen extends ConsumerWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final state = ref.watch(profileControllerProvider);

    return state.when(
      loading: () => Scaffold(
        body: LoadingView(
          message: l10n.profileLoading,
          semanticsLabel: l10n.profileLoading,
        ),
      ),
      error: (e, _) => Scaffold(
        body: ErrorView(
          message: l10n.profileError,
          retryLabel: l10n.profileRetry,
          onRetry: () => ref.read(profileControllerProvider.notifier).load(),
        ),
      ),
      data: (user) => _ProfileBody(user: user),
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

    return Scaffold(
      appBar: AppBar(
        title: Text(
          l10n.profileTitle,
          style: TextStyle(
            fontSize: 24,
            fontWeight: FontWeight.w700,
            color: colors.ink,
          ),
        ),
      ),
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 600),
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(HoomiSpacing.md),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  const SizedBox(height: HoomiSpacing.lg),
                  // Profile header
                  ProfileAvatar(user: user, size: 96),
                  const SizedBox(height: HoomiSpacing.md),
                  Text(
                    user.name,
                    style: TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.w700,
                      color: colors.ink,
                    ),
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: HoomiSpacing.xs),
                  Text(
                    user.email,
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w400,
                      color: colors.inkMuted,
                    ),
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: HoomiSpacing.sm),
                  const TierBadge(),
                  const SizedBox(height: HoomiSpacing.xl),
                  // Action tiles card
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
            ),
          ),
        ),
      ),
    );
  }
}
