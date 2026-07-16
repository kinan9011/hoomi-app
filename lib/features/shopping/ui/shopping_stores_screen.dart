import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/routing/app_router.dart';
import '../../../core/theme/hoomi_colors.dart';
import '../../../core/theme/hoomi_spacing.dart';
import '../../../core/widgets/empty_state_view.dart';
import '../../../core/widgets/error_view.dart';
import '../../../core/widgets/loading_view.dart';
import '../../../core/widgets/section_header.dart';
import '../../../l10n/app_localizations.dart';
import '../data/shopping_lists_controller.dart' show ShoppingMutationStatus;
import '../data/shopping_stores_controller.dart';
import '../models/shopping_models.dart';
import 'widgets/shopping_color_picker.dart';
import 'widgets/shopping_store_card.dart';

class ShoppingStoresScreen extends ConsumerWidget {
  const ShoppingStoresScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(shoppingStoresControllerProvider);
    final colors = Theme.of(context).extension<HoomiColors>()!;

    if (state.status == ShoppingStoresStatus.loading && state.stores.isEmpty) {
      final l10n = AppLocalizations.of(context)!;
      return Scaffold(
        appBar: AppBar(title: Text(l10n.shoppingStoresTitle)),
        body: LoadingView(message: l10n.shoppingLoadingStores),
      );
    }

    if (state.status == ShoppingStoresStatus.failure && state.stores.isEmpty) {
      final l10n = AppLocalizations.of(context)!;
      return Scaffold(
        appBar: AppBar(title: Text(l10n.shoppingStoresTitle)),
        body: ErrorView(
          message: 'Could not load stores. Check your connection and try again.',
          onRetry: () =>
              ref.read(shoppingStoresControllerProvider.notifier).retry(),
          retryLabel: 'Retry',
        ),
      );
    }

    final l10n = AppLocalizations.of(context)!;
    return Scaffold(
      appBar: AppBar(
        title: Text(l10n.shoppingStoresTitle),
        actions: [
          IconButton(
            icon: const Icon(Icons.add),
            tooltip: l10n.shoppingAddStore,
            onPressed: () => _showCreateStoreSheet(context, ref),
          ),
        ],
      ),
      body: state.stores.isEmpty
          ? Center(
              child: EmptyStateView(
                icon: Icons.store_outlined,
                title: l10n.shoppingNoStoresTitle,
                subtitle: l10n.shoppingNoStoresSubtitle,
                action: FilledButton.icon(
                  onPressed: () => _showCreateStoreSheet(context, ref),
                  icon: const Icon(Icons.add),
                  label: Text(l10n.shoppingAddStore),
                ),
              ),
            )
          : ListView.separated(
              itemCount: state.stores.length,
              itemBuilder: (_, i) => ShoppingStoreCard(
                store: state.stores[i],
                onTap: () => context
                    .push(Routes.shoppingStoreDetail_(id: state.stores[i].id)),
              ),
              separatorBuilder: (_, _) => Divider(
                height: 1,
                color: colors.hairlineSoft,
              ),
            ),
    );
  }

  void _showCreateStoreSheet(BuildContext context, WidgetRef ref) {
    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      builder: (_) => const _ShoppingStoreCreateSheet(),
    );
  }
}

class _ShoppingStoreCreateSheet extends ConsumerStatefulWidget {
  const _ShoppingStoreCreateSheet();

  @override
  ConsumerState<_ShoppingStoreCreateSheet> createState() =>
      _ShoppingStoreCreateSheetState();
}

class _ShoppingStoreCreateSheetState
    extends ConsumerState<_ShoppingStoreCreateSheet> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _addressController = TextEditingController();
  final _notesController = TextEditingController();
  String _color = '#FF7043';
  final List<StoreAisle> _aisles = <StoreAisle>[];

  @override
  void dispose() {
    _nameController.dispose();
    _addressController.dispose();
    _notesController.dispose();
    super.dispose();
  }

  void _addAisle() {
    // ponytail: stable unique IDs so PUT persistence maps name <-> id correctly.
    final id =
        DateTime.now().microsecondsSinceEpoch.toString();
    setState(() {
      _aisles.add(
        StoreAisle(id: id, name: 'New aisle', position: _aisles.length),
      );
    });
  }

  void _renameAisle(int index, String name) {
    setState(() {
      _aisles[index] = _aisles[index].copyWith(name: name);
    });
  }

  void _removeAisle(int index) {
    setState(() {
      _aisles.removeAt(index);
      for (var i = 0; i < _aisles.length; i++) {
        _aisles[i] = _aisles[i].copyWith(position: i);
      }
    });
  }

  Future<void> _submit() async {
    if (!(_formKey.currentState?.validate() ?? false)) return;
    final notifier =
        ref.read(shoppingStoresControllerProvider.notifier);
    await notifier.createStore(
      StoreCreate(
        name: _nameController.text.trim(),
        address: _addressController.text.trim(),
        description: _notesController.text.trim(),
        color: _color,
        aisles: _aisles,
      ),
    );
    if (!mounted) return;
    final state = ref.read(shoppingStoresControllerProvider);
    if (state.mutationStatus == ShoppingMutationStatus.success) {
      Navigator.of(context).pop();
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Store created')),
      );
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
            content: Text('Could not save store. Try again.')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(shoppingStoresControllerProvider);
    final isSubmitting =
        state.mutationStatus == ShoppingMutationStatus.submitting;

    return Padding(
      padding: EdgeInsets.only(
        bottom: MediaQuery.of(context).viewInsets.bottom,
      ),
      child: SafeArea(
        child: Form(
          key: _formKey,
          child: Padding(
            padding: const EdgeInsets.all(HoomiSpacing.md),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Center(
                  child: Container(
                    width: 40,
                    height: 4,
                    margin:
                        const EdgeInsets.only(bottom: HoomiSpacing.md),
                    decoration: BoxDecoration(
                      color: Theme.of(context)
                          .extension<HoomiColors>()!
                          .hairline,
                      borderRadius:
                          BorderRadius.circular(HoomiSpacing.radiusFull),
                    ),
                  ),
                ),
                const SectionHeader(label: 'New Store'),
                const SizedBox(height: HoomiSpacing.md),
                TextFormField(
                  controller: _nameController,
                  decoration: const InputDecoration(
                    labelText: 'Store name',
                    hintText: 'e.g. Carrefour',
                  ),
                  textCapitalization: TextCapitalization.words,
                  validator: (v) =>
                      (v == null || v.trim().isEmpty) ? 'Required' : null,
                ),
                const SizedBox(height: HoomiSpacing.sm),
                TextFormField(
                  controller: _addressController,
                  decoration: const InputDecoration(
                    labelText: 'Address',
                    hintText: 'e.g. 123 Main St',
                  ),
                  validator: (v) =>
                      (v == null || v.trim().isEmpty) ? 'Required' : null,
                ),
                const SizedBox(height: HoomiSpacing.sm),
                TextFormField(
                  controller: _notesController,
                  decoration: const InputDecoration(
                    labelText: 'Notes',
                    hintText: 'Optional notes',
                  ),
                  maxLines: 2,
                  validator: (v) => null,
                ),
                const SizedBox(height: HoomiSpacing.md),
                const SectionHeader(label: 'Color'),
                const SizedBox(height: HoomiSpacing.sm),
                ShoppingColorPicker(
                  value: _color,
                  onChanged: (c) => setState(() => _color = c),
                ),
                const SizedBox(height: HoomiSpacing.md),
                Row(
                  children: [
                    const Expanded(child: SectionHeader(label: 'Aisles')),
                    TextButton.icon(
                      icon: const Icon(Icons.add),
                      label: const Text('Add'),
                      onPressed: _addAisle,
                    ),
                  ],
                ),
                const SizedBox(height: HoomiSpacing.sm),
                if (_aisles.isEmpty)
                  const Padding(
                    padding: EdgeInsets.symmetric(vertical: HoomiSpacing.sm),
                    child: Text(
                      'No aisles. Tap "Add" to create one.',
                    ),
                  )
                else
                  ..._aisles.asMap().entries.map(
                        (entry) => Padding(
                          padding: const EdgeInsets.symmetric(
                              vertical: HoomiSpacing.xs),
                          child: Row(
                            children: [
                              Expanded(
                                child: TextFormField(
                                  initialValue: entry.value.name,
                                  decoration: InputDecoration(
                                    labelText:
                                        'Aisle ${entry.value.position + 1}',
                                  ),
                                  onChanged: (v) =>
                                      _renameAisle(entry.key, v),
                                ),
                              ),
                              IconButton(
                                icon: const Icon(Icons.delete_outline),
                                tooltip: 'Delete',
                                onPressed: () => _removeAisle(entry.key),
                              ),
                            ],
                          ),
                        ),
                      ),
                const SizedBox(height: HoomiSpacing.md),
                Row(
                  children: [
                    Expanded(
                      child: OutlinedButton(
                        onPressed: isSubmitting
                            ? null
                            : () => Navigator.of(context).pop(),
                        child: const Text('Dismiss'),
                      ),
                    ),
                    const SizedBox(width: HoomiSpacing.sm),
                    Expanded(
                      child: FilledButton(
                        onPressed: isSubmitting ? null : _submit,
                        child: isSubmitting
                            ? const SizedBox(
                                width: 18,
                                height: 18,
                                child: CircularProgressIndicator(
                                    strokeWidth: 2),
                              )
                            : const Text('Save'),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
