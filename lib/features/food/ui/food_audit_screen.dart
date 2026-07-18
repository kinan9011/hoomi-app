import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';

import '../../../core/theme/hoomi_colors.dart';
import '../../../core/theme/hoomi_spacing.dart';
import '../../../core/widgets/empty_state_view.dart';
import '../../../core/widgets/error_view.dart';
import '../../../core/widgets/loading_view.dart';
import '../data/food_audit_controller.dart';

class FoodAuditScreen extends ConsumerWidget {
  const FoodAuditScreen({super.key, this.itemId});

  final String? itemId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(foodAuditControllerProvider);
    final controller = ref.read(foodAuditControllerProvider.notifier);
    final colors = Theme.of(context).extension<HoomiColors>()!;

    return Scaffold(
      appBar: AppBar(
        title: Text(itemId != null ? 'Item audit log' : 'Food audit log'),
      ),
      body: SafeArea(
        child: RefreshIndicator(
          onRefresh: controller.refresh,
          child: Builder(
          builder: (_) {
            if (state.isLoading && state.entries.isEmpty) {
              return const LoadingView(message: 'Loading audit log...');
            }
            if (state.error != null && state.entries.isEmpty) {
              return ErrorView(
                message: 'Could not load audit log.',
                onRetry: controller.load,
              );
            }
            if (state.entries.isEmpty) {
              return const EmptyStateView(
                icon: Icons.history_outlined,
                title: 'No audit entries yet.',
              );
            }
            return ListView.separated(
              padding: const EdgeInsets.all(HoomiSpacing.md),
              itemCount: state.entries.length + (state.hasMore ? 1 : 0),
              separatorBuilder: (_, __) =>
                  Divider(height: 1, color: colors.hairlineSoft),
              itemBuilder: (_, i) {
                if (i >= state.entries.length) {
                  return Padding(
                    padding: const EdgeInsets.all(HoomiSpacing.md),
                    child: Center(
                      child: state.isLoadingMore
                          ? const CircularProgressIndicator()
                          : TextButton(
                              onPressed: controller.loadMore,
                              child: const Text('Load more'),
                            ),
                    ),
                  );
                }
                final entry = state.entries[i];
                return ListTile(
                  title: Text(
                    entry.action,
                    style: const TextStyle(fontWeight: FontWeight.w600),
                  ),
                  subtitle: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        '${entry.itemName} • ${entry.quantity} ${entry.unit.name}',
                      ),
                      Text(
                        '${entry.categoryName} → ${entry.locationName}',
                        style: Theme.of(context).textTheme.bodySmall,
                      ),
                    ],
                  ),
                  trailing: Text(
                    entry.createdAt != null
                        ? DateFormat('MMM d, HH:mm').format(entry.createdAt!)
                        : '',
                    style: Theme.of(context).textTheme.bodySmall,
                  ),
                );
              },
            );
          },
        ),
      ),
      ),
    );
  }
}
