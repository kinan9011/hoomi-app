import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/routing/app_router.dart';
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
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(
        title: Text(l10n.profileTitle),
        actions: [
          IconButton(
            icon: const Icon(Icons.edit_outlined),
            tooltip: l10n.editProfileAction,
            onPressed: () => context.push('/settings/edit-profile'),
          ),
        ],
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(HoomiSpacing.md),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const SizedBox(height: HoomiSpacing.lg),
              Center(child: ProfileAvatar(user: user, size: 80)),
              const SizedBox(height: HoomiSpacing.md),
              Center(
                child: Text(
                  user.name,
                  style: theme.textTheme.headlineSmall,
                  textAlign: TextAlign.center,
                ),
              ),
              const SizedBox(height: HoomiSpacing.xs),
              Center(
                child: Text(
                  user.email,
                  style: theme.textTheme.bodyMedium?.copyWith(
                    color: theme.colorScheme.onSurfaceVariant,
                  ),
                  textAlign: TextAlign.center,
                ),
              ),
              const SizedBox(height: HoomiSpacing.sm),
              const Center(child: TierBadge()),
              const SizedBox(height: HoomiSpacing.xl),
              ListTile(
                leading: const Icon(Icons.person_outline),
                title: Text(l10n.displayNameLabel),
                subtitle: Text(user.name),
              ),
              ListTile(
                leading: const Icon(Icons.email_outlined),
                title: Text(l10n.emailAddressLabel),
                subtitle: Text(user.email),
              ),
              const Divider(),
              ListTile(
                leading: const Icon(Icons.security_outlined),
                title: Text(l10n.securityTitle),
                trailing: const Icon(Icons.chevron_right),
                onTap: () => context.push(AppRoutes.profileSecurity),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
