import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/theme/appearance_notifier.dart';
import '../../../core/theme/hoomi_colors.dart';
import '../../../core/theme/hoomi_spacing.dart';
import '../../../core/widgets/empty_state_view.dart';
import '../../../core/widgets/error_view.dart';
import '../../../core/widgets/loading_view.dart';
import '../../../l10n/app_localizations.dart';
import '../data/shopping_lists_controller.dart';
import '../models/shopping_models.dart';
import 'widgets/shopping_list_card.dart';

class ShoppingTemplatesScreen extends ConsumerStatefulWidget {
  const ShoppingTemplatesScreen({super.key});

  @override
  ConsumerState<ShoppingTemplatesScreen> createState() =>
      _ShoppingTemplatesScreenState();
}

class _ShoppingTemplatesScreenState
    extends ConsumerState<ShoppingTemplatesScreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final state = ref.read(shoppingListsControllerProvider);
      if (state.status == ShoppingListsStatus.initial) {
        ref.read(shoppingListsControllerProvider.notifier).load();
      }
    });
  }

  Future<void> _useTemplate(ShoppingListOut template) async {
    final messenger = ScaffoldMessenger.of(context);
    await ref
        .read(shoppingListsControllerProvider.notifier)
        .createFromTemplate(template.id);
    if (!mounted) return;
    final state = ref.read(shoppingListsControllerProvider);
    if (state.createStatus == ShoppingMutationStatus.success) {
      messenger.showSnackBar(
        SnackBar(content: Text('Created list from "${template.name}"')),
      );
    } else if (state.createStatus == ShoppingMutationStatus.failure) {
      messenger.showSnackBar(
        const SnackBar(content: Text('Could not create list. Try again.')),
      );
    }
  }

  Future<void> _confirmDelete(ShoppingListOut template) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Delete template?'),
        content: Text(
          'This will permanently remove "${template.name}". '
          'Lists already created from it are unaffected.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(false),
            child: const Text('Cancel'),
          ),
          FilledButton(
            onPressed: () => Navigator.of(ctx).pop(true),
            child: const Text('Delete'),
          ),
        ],
      ),
    );
    if (confirmed != true || !mounted) return;
    final messenger = ScaffoldMessenger.of(context);
    await ref
        .read(shoppingListsControllerProvider.notifier)
        .deleteList(template.id);
    if (!mounted) return;
    final state = ref.read(shoppingListsControllerProvider);
    if (state.deleteStatus == ShoppingMutationStatus.success) {
      messenger.showSnackBar(
        const SnackBar(content: Text('Template deleted')),
      );
    } else if (state.deleteStatus == ShoppingMutationStatus.failure) {
      messenger.showSnackBar(
        const SnackBar(content: Text('Could not delete. Try again.')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final state = ref.watch(shoppingListsControllerProvider);
    final controller = ref.read(shoppingListsControllerProvider.notifier);
    final colors = Theme.of(context).extension<HoomiColors>()!;
    final density = ref.watch(appearanceNotifierProvider).density;

    final templates = state.items.where((l) => l.isTemplate).toList();

    if (state.status == ShoppingListsStatus.loading && state.items.isEmpty) {
      return Scaffold(
        appBar: AppBar(title: Text(l10n.shoppingTemplatesTitle)),
        body: const SafeArea(
          child: LoadingView(message: 'Loading templates...'),
        ),
      );
    }

    if (state.status == ShoppingListsStatus.failure && state.items.isEmpty) {
      return Scaffold(
        appBar: AppBar(title: Text(l10n.shoppingTemplatesTitle)),
        body: SafeArea(
          child: ErrorView(
            message:
                'Could not load templates. Check your connection and try again.',
            retryLabel: 'Retry',
            onRetry: controller.retry,
          ),
        ),
      );
    }

    return Scaffold(
      appBar: AppBar(title: Text(l10n.shoppingTemplatesTitle)),
      body: SafeArea(
        child: templates.isEmpty
            ? Center(
                child: EmptyStateView(
                  icon: Icons.dashboard_customize_outlined,
                  title: 'No templates yet',
                  subtitle:
                      'Open any shopping list and tap "Save as template" '
                      'to create reusable starter lists.',
                ),
              )
            : RefreshIndicator(
                onRefresh: controller.refresh,
                child: ListView.separated(
                  padding: EdgeInsets.all(density.cardPad),
                  itemCount: templates.length,
                  separatorBuilder: (_, _) =>
                      Divider(height: 1, color: colors.hairlineSoft),
                  itemBuilder: (_, i) {
                    final t = templates[i];
                    return Dismissible(
                      key: ValueKey('template-${t.id}'),
                      direction: DismissDirection.endToStart,
                      background: Container(
                        alignment: Alignment.centerRight,
                        padding: EdgeInsets.symmetric(
                          horizontal: density.cardPad,
                        ),
                        color: colors.danger,
                        child: const Icon(
                          Icons.delete_outline,
                          color: Colors.white,
                        ),
                      ),
                      confirmDismiss: (_) async {
                        await _confirmDelete(t);
                        return false;
                      },
                      child: ShoppingListCard(
                        list: t,
                        onTap: () => _useTemplate(t),
                      ),
                    );
                  },
                ),
              ),
      ),
    );
  }
}
