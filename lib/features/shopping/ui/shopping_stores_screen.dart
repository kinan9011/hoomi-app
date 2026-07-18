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
    final l10n = AppLocalizations.of(context)!;

    if (state.status == ShoppingStoresStatus.loading && state.stores.isEmpty) {
      return Scaffold(
        appBar: AppBar(title: Text(l10n.shoppingStoresTitle)),
        body: SafeArea(
          child: LoadingView(message: l10n.shoppingLoadingStores),
        ),
      );
    }

    if (state.status == ShoppingStoresStatus.failure && state.stores.isEmpty) {
      return Scaffold(
        appBar: AppBar(title: Text(l10n.shoppingStoresTitle)),
        body: SafeArea(
          child: ErrorView(
            message: l10n.shoppingStoresLoadFailure,
            onRetry: () =>
                ref.read(shoppingStoresControllerProvider.notifier).retry(),
            retryLabel: l10n.shoppingRetry,
          ),
        ),
      );
    }

    return Scaffold(
      appBar: AppBar(
        title: Text(l10n.shoppingStoresTitle),
      ),
      floatingActionButton: FloatingActionButton(
        tooltip: l10n.shoppingAddStore,
        onPressed: () => _showCreateStoreSheet(context, ref),
        child: const Icon(Icons.add),
      ),
      body: SafeArea(
        child: RefreshIndicator(
          onRefresh: () async {
            state;
          },
          child: state.stores.isEmpty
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
            : LayoutBuilder(
                builder: (context, constraints) {
                  final isDesktop = constraints.maxWidth >= 768;

                  if (isDesktop) {
                    return GridView.builder(
                      padding: const EdgeInsets.all(HoomiSpacing.md),
                      gridDelegate:
                          const SliverGridDelegateWithMaxCrossAxisExtent(
                            maxCrossAxisExtent: 400,
                            mainAxisExtent: 80,
                            crossAxisSpacing: HoomiSpacing.md,
                            mainAxisSpacing: HoomiSpacing.md,
                          ),
                      itemCount: state.stores.length,
                      itemBuilder: (_, i) => ShoppingStoreCard(
                        store: state.stores[i],
                        onTap: () => context.push(
                          Routes.shoppingStoreDetail_(id: state.stores[i].id),
                        ),
                      ),
                    );
                  }

                  return ListView.separated(
                    padding: const EdgeInsets.all(HoomiSpacing.md),
                    itemCount: state.stores.length,
                    itemBuilder: (_, i) => ShoppingStoreCard(
                      store: state.stores[i],
                      onTap: () => context.push(
                        Routes.shoppingStoreDetail_(id: state.stores[i].id),
                      ),
                    ),
                    separatorBuilder: (_, _) =>
                        const SizedBox(height: HoomiSpacing.sm),
                  );
                },
              ),
        ),
      ));
  }

  void _showCreateStoreSheet(BuildContext context, WidgetRef ref) {
    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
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
    final id = DateTime.now().microsecondsSinceEpoch.toString();
    setState(() {
      _aisles.add(StoreAisle(id: id, name: '', position: _aisles.length));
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
    final notifier = ref.read(shoppingStoresControllerProvider.notifier);
    await notifier.createStore(
      StoreCreate(
        name: _nameController.text.trim(),
        address: _addressController.text.trim(),
        description: _notesController.text.trim(),
        color: _color,
        aisles: _aisles.map((a) {
          final l10n = AppLocalizations.of(context)!;
          return a.name.trim().isEmpty
              ? a.copyWith(name: l10n.shoppingStoreAisleNumber(a.position + 1))
              : a;
        }).toList(),
      ),
    );
    if (!mounted) return;
    final state = ref.read(shoppingStoresControllerProvider);
    final l10n = AppLocalizations.of(context)!;

    if (state.mutationStatus == ShoppingMutationStatus.success) {
      Navigator.of(context).pop();
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text(l10n.shoppingStoreCreated)));
    } else {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text(l10n.shoppingStoreCreateError)));
    }
  }

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(shoppingStoresControllerProvider);
    final isSubmitting =
        state.mutationStatus == ShoppingMutationStatus.submitting;
    final l10n = AppLocalizations.of(context)!;
    final theme = Theme.of(context);
    final colors = theme.extension<HoomiColors>()!;

    return Center(
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 600),
        child: Container(
          margin: const EdgeInsets.only(top: kToolbarHeight),
          decoration: BoxDecoration(
            color: theme.scaffoldBackgroundColor,
            borderRadius: const BorderRadius.vertical(
              top: Radius.circular(HoomiSpacing.lg),
            ),
          ),
          child: Padding(
            padding: EdgeInsets.only(
              bottom: MediaQuery.of(context).viewInsets.bottom,
            ),
            child: SafeArea(
              child: Form(
                key: _formKey,
                child: SingleChildScrollView(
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
                            margin: const EdgeInsets.only(
                              bottom: HoomiSpacing.md,
                            ),
                            decoration: BoxDecoration(
                              color: colors.hairline,
                              borderRadius: BorderRadius.circular(
                                HoomiSpacing.radiusFull,
                              ),
                            ),
                          ),
                        ),
                        SectionHeader(label: l10n.shoppingStoreNew),
                        const SizedBox(height: HoomiSpacing.md),
                        TextFormField(
                          controller: _nameController,
                          decoration: InputDecoration(
                            labelText: l10n.shoppingStoreName,
                            hintText: l10n.shoppingStoreNameHint,
                          ),
                          textCapitalization: TextCapitalization.words,
                          validator: (v) => (v == null || v.trim().isEmpty)
                              ? l10n.shoppingStoreRequired
                              : null,
                        ),
                        const SizedBox(height: HoomiSpacing.sm),
                        TextFormField(
                          controller: _addressController,
                          decoration: InputDecoration(
                            labelText: l10n.shoppingStoreAddress,
                            hintText: l10n.shoppingStoreAddressHint,
                          ),
                          validator: (v) => (v == null || v.trim().isEmpty)
                              ? l10n.shoppingStoreRequired
                              : null,
                        ),
                        const SizedBox(height: HoomiSpacing.sm),
                        TextFormField(
                          controller: _notesController,
                          decoration: InputDecoration(
                            labelText: l10n.shoppingStoreNotes,
                            hintText: l10n.shoppingStoreNotesHint,
                          ),
                          maxLines: 2,
                          validator: (v) => null,
                        ),
                        const SizedBox(height: HoomiSpacing.md),
                        SectionHeader(label: l10n.shoppingStoreColor),
                        const SizedBox(height: HoomiSpacing.sm),
                        ShoppingColorPicker(
                          value: _color,
                          onChanged: (c) => setState(() => _color = c),
                        ),
                        const SizedBox(height: HoomiSpacing.md),
                        Row(
                          children: [
                            Expanded(
                              child: SectionHeader(
                                label: l10n.shoppingStoreAisles,
                              ),
                            ),
                            TextButton.icon(
                              icon: const Icon(Icons.add),
                              label: Text(l10n.shoppingStoreAddAisle),
                              onPressed: _addAisle,
                            ),
                          ],
                        ),
                        const SizedBox(height: HoomiSpacing.sm),
                        if (_aisles.isEmpty)
                          Padding(
                            padding: const EdgeInsets.symmetric(
                              vertical: HoomiSpacing.sm,
                            ),
                            child: Text(l10n.shoppingStoreNoAisles),
                          )
                        else
                          ..._aisles.asMap().entries.map(
                            (entry) => Padding(
                              padding: const EdgeInsets.symmetric(
                                vertical: HoomiSpacing.xs,
                              ),
                              child: Row(
                                children: [
                                  Expanded(
                                    child: TextFormField(
                                      initialValue: entry.value.name,
                                      decoration: InputDecoration(
                                        labelText: l10n
                                            .shoppingStoreAisleNumber(
                                              entry.value.position + 1,
                                            ),
                                      ),
                                      onChanged: (v) =>
                                          _renameAisle(entry.key, v),
                                    ),
                                  ),
                                  IconButton(
                                    icon: const Icon(Icons.delete_outline),
                                    tooltip: l10n.shoppingStoreAisleDelete,
                                    onPressed: () => _removeAisle(entry.key),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        const SizedBox(height: HoomiSpacing.xl),
                        Row(
                          children: [
                            Expanded(
                              child: OutlinedButton(
                                onPressed: isSubmitting
                                    ? null
                                    : () => Navigator.of(context).pop(),
                                child: Text(l10n.shoppingStoreDismiss),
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
                                          strokeWidth: 2,
                                        ),
                                      )
                                    : Text(l10n.shoppingStoreSave),
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
