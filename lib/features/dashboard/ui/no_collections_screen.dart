import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../core/routing/app_router.dart';
import '../../../core/theme/hoomi_colors.dart';
import '../../../core/theme/hoomi_spacing.dart';

/// Empty-state screen shown when the authenticated user belongs to no
/// collection. Provides CTAs to create a collection or join one via invite.
///
/// Implements SCR-03 (D-09 / D-10 / D-11 / D-12).
class NoCollectionsScreen extends StatelessWidget {
  const NoCollectionsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.extension<HoomiColors>()!;
    return Padding(
      padding: const EdgeInsets.symmetric(
        horizontal: HoomiSpacing.lg,
        vertical: HoomiSpacing.xl3,
      ),
      child: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(Icons.home_work_outlined, size: 48, color: colors.primary),
            const SizedBox(height: HoomiSpacing.sm),
            Text(
              'No home found',
              style: theme.textTheme.headlineLarge?.copyWith(color: colors.onSurface),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: HoomiSpacing.sm),
            Text(
              "You don't belong to any collection yet. "
              'Create one or ask someone to invite you.',
              style: theme.textTheme.bodyMedium?.copyWith(
                color: colors.onSurfaceVariant,
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: HoomiSpacing.lg),
            Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: () =>
                        context.push(AppRoutes.settingsCollection),
                    child: const Text('Create Collection'),
                  ),
                ),
                const SizedBox(height: HoomiSpacing.sm),
                SizedBox(
                  width: double.infinity,
                  child: OutlinedButton(
                    onPressed: () =>
                        context.push(AppRoutes.settingsInvites),
                    child: const Text('Join with Invite'),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
