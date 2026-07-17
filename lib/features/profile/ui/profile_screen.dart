import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/routing/app_router.dart';
import '../../../core/theme/hoomi_colors.dart';
import '../../../core/theme/hoomi_spacing.dart';
import '../../../core/widgets/error_view.dart';
import '../../../core/widgets/loading_view.dart';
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
            fontSize: 28,
            fontWeight: FontWeight.w700,
            color: colors.ink,
          ),
        ),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(HoomiSpacing.md),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              const SizedBox(height: HoomiSpacing.lg),
              // Profile header
              ProfileAvatar(user: user, size: 80),
              const SizedBox(height: HoomiSpacing.md),
              Text(
                user.name,
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.w700,
                  color: colors.ink,
                ),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: HoomiSpacing.xs),
              Text(
                user.email,
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w400,
                  color: colors.inkMuted,
                ),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: HoomiSpacing.sm),
              const TierBadge(),
              const SizedBox(height: HoomiSpacing.lg),
              // Action tiles card
              Card(
                color: colors.surfaceAlt,
                elevation: 0,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(HoomiSpacing.radiusMd),
                ),
                child: Column(
                  children: [
                    ListTile(
                      leading: Container(
                        width: 40,
                        height: 40,
                        decoration: BoxDecoration(
                          color: colors.accentSoft,
                          borderRadius: BorderRadius.circular(
                            HoomiSpacing.radiusMd,
                          ),
                        ),
                        child: Icon(
                          Icons.person_outline,
                          color: colors.accent,
                          size: 20,
                        ),
                      ),
                      title: Text(
                        l10n.editProfileAction,
                        style: const TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w400,
                        ),
                      ),
                      trailing: Icon(
                        Icons.chevron_right,
                        color: colors.inkSoft,
                        size: 20,
                      ),
                      onTap: () => context.push('/settings/edit-profile'),
                    ),
                    Divider(height: 1, color: colors.hairlineSoft),
                    ListTile(
                      leading: Container(
                        width: 40,
                        height: 40,
                        decoration: BoxDecoration(
                          color: colors.accentSoft,
                          borderRadius: BorderRadius.circular(
                            HoomiSpacing.radiusMd,
                          ),
                        ),
                        child: Icon(
                          Icons.lock_outline,
                          color: colors.accent,
                          size: 20,
                        ),
                      ),
                      title: Text(
                        l10n.securityTitle,
                        style: const TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w400,
                        ),
                      ),
                      trailing: Icon(
                        Icons.chevron_right,
                        color: colors.inkSoft,
                        size: 20,
                      ),
                      onTap: () => context.push(Routes.profileSecurity_),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
