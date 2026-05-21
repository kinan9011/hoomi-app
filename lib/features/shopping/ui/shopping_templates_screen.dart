import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/theme/hoomi_spacing.dart';
import '../../../core/widgets/empty_state_view.dart';
import '../../../core/widgets/error_view.dart';
import '../../../core/widgets/loading_view.dart';
import '../../../features/settings/data/appearance_notifier.dart';
import '../data/shopping_lists_controller.dart';
import '../data/shopping_repository.dart';
import '../models/shopping_models.dart';
import 'widgets/shopping_template_card.dart';

/// Provider for the full templates list (separate resource from lists).
final shoppingTemplatesProvider =
    FutureProvider.autoDispose<List<ShoppingTemplateOut>>((ref) {
  return ref.read(shoppingRepositoryProvider).fetchTemplates();
});

class ShoppingTemplatesScreen extends ConsumerWidget {
  const ShoppingTemplatesScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final density = ref.watch(appearanceNotifierProvider).density;
    final templatesAsync = ref.watch(shoppingTemplatesProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Templates'),
      ),
      body: templatesAsync.when(
        loading: () => const LoadingView(message: 'Loading templates...'),
        error: (_, __) => ErrorView(
          message: 'Could not load templates. Try again.',
          retryLabel: 'Retry',
          onRetry: () => ref.invalidate(shoppingTemplatesProvider),
        ),
        data: (templates) {
          if (templates.isEmpty) {
            return EmptyStateView(
              icon: Icons.receipt_long_outlined,
              title: 'No templates yet',
              subtitle:
                  'Complete a list and save it as a template to reuse it.',
              action: TextButton(
                onPressed: () => context.pop(),
                child: const Text('Go to lists'),
              ),
            );
          }
          return RefreshIndicator(
            onRefresh: () async => ref.invalidate(shoppingTemplatesProvider),
            child: ListView.separated(
              padding: EdgeInsets.all(density.cardPad),
              itemCount: templates.length,
              separatorBuilder: (_, __) =>
                  SizedBox(height: density.gap),
              itemBuilder: (context, i) {
                final t = templates[i];
                return ShoppingTemplateCard(
                  template: t,
                  onUse: () {
                    ref
                        .read(shoppingListsControllerProvider.notifier)
                        .createListFromTemplate(t.id);
                    context.pop();
                  },
                );
              },
            ),
          );
        },
      ),
    );
  }
}
