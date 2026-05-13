import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/theme/hoomi_spacing.dart';
import '../../../core/widgets/hoomi_card.dart';
import '../../../l10n/app_localizations.dart';
import '../auth_controller.dart';
import '../models/auth_models.dart';

class AuthenticatedPlaceholderScreen extends ConsumerWidget {
  const AuthenticatedPlaceholderScreen({super.key, required this.user});

  final AuthUser user;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;

    return Scaffold(
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 420),
            child: Padding(
              padding: const EdgeInsets.all(HoomiSpacing.lg),
              child: HoomiCard(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Text(
                      user.name,
                      style: Theme.of(context).textTheme.headlineSmall,
                    ),
                    const SizedBox(height: HoomiSpacing.xs),
                    Text(
                      user.email,
                      style: Theme.of(context).textTheme.bodyLarge,
                    ),
                    const SizedBox(height: HoomiSpacing.lg),
                    Text(
                      l10n.authenticatedHeading,
                      style: Theme.of(context).textTheme.titleLarge,
                    ),
                    const SizedBox(height: HoomiSpacing.sm),
                    Text(
                      l10n.authenticatedBody,
                      style: Theme.of(context).textTheme.bodyMedium,
                    ),
                    const SizedBox(height: HoomiSpacing.lg),
                    OutlinedButton(
                      onPressed: () {
                        ref.read(authControllerProvider.notifier).logout();
                      },
                      child: Text(l10n.signOutOfHoomi),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
