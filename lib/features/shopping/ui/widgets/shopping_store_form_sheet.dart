import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/theme/hoomi_colors.dart';
import '../../../../core/theme/hoomi_spacing.dart';
import '../../../../core/widgets/section_header.dart';
import '../../../../l10n/app_localizations.dart';
import '../../data/shopping_lists_controller.dart' show ShoppingMutationStatus;
import '../../data/shopping_stores_controller.dart';
import '../../models/shopping_models.dart';
import 'shopping_color_picker.dart';
import '../../../../core/widgets/fold_aware_pane.dart';

class ShoppingStoreFormSheet extends ConsumerStatefulWidget {
  const ShoppingStoreFormSheet.create({super.key}) : store = null;

  const ShoppingStoreFormSheet.edit({super.key, required this.store});

  final StoreOut? store;

  bool get isEditing => store != null;

  @override
  ConsumerState<ShoppingStoreFormSheet> createState() =>
      _ShoppingStoreFormSheetState();
}

class _ShoppingStoreFormSheetState
    extends ConsumerState<ShoppingStoreFormSheet> {
  final _formKey = GlobalKey<FormState>();
  late final TextEditingController _nameController;
  late final TextEditingController _addressController;
  late final TextEditingController _notesController;
  late String _color;
  late List<StoreAisle> _aisles;
  bool _submitting = false;

  @override
  void initState() {
    super.initState();
    final store = widget.store;
    _nameController = TextEditingController(text: store?.name ?? '');
    _addressController = TextEditingController(text: store?.address ?? '');
    _notesController = TextEditingController(text: store?.description ?? '');
    _color = store == null || store.color.isEmpty
        ? ShoppingColorPicker.swatches.first
        : store.color;
    _aisles = List<StoreAisle>.of(store?.aisles ?? const <StoreAisle>[]);
  }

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
      _aisles = <StoreAisle>[
        ..._aisles,
        StoreAisle(id: id, name: '', position: _aisles.length),
      ];
    });
  }

  void _renameAisle(int index, String name) {
    setState(() {
      _aisles = <StoreAisle>[
        for (var i = 0; i < _aisles.length; i++)
          if (i == index) _aisles[i].copyWith(name: name) else _aisles[i],
      ];
    });
  }

  void _removeAisle(int index) {
    setState(() {
      final next = List<StoreAisle>.of(_aisles)..removeAt(index);
      _aisles = _renumberAisles(next);
    });
  }

  void _reorderAisle(int oldIndex, int newIndex) {
    if (oldIndex < newIndex) {
      newIndex -= 1;
    }
    if (oldIndex == newIndex) return;

    setState(() {
      final next = List<StoreAisle>.of(_aisles);
      final moved = next.removeAt(oldIndex);
      next.insert(newIndex, moved);
      _aisles = _renumberAisles(next);
    });
  }

  List<StoreAisle> _renumberAisles(List<StoreAisle> aisles) {
    return <StoreAisle>[
      for (var i = 0; i < aisles.length; i++)
        aisles[i].copyWith(position: i),
    ];
  }

  List<StoreAisle> _normalizedAisles(AppLocalizations l10n) {
    return <StoreAisle>[
      for (var i = 0; i < _aisles.length; i++)
        _aisles[i].copyWith(
          name: _aisles[i].name.trim().isEmpty
              ? l10n.shoppingStoreAisleNumber(i + 1)
              : _aisles[i].name.trim(),
          position: i,
        ),
    ];
  }

  Map<String, List<String>> _filteredCategoryMap(
    StoreOut store,
    List<StoreAisle> aisles,
  ) {
    final validAisleKeys = aisles
        .map((aisle) => aisle.id ?? aisle.name)
        .toSet();
    return <String, List<String>>{
      for (final entry in store.aisleCategoryMap.entries)
        if (validAisleKeys.contains(entry.key))
          entry.key: List<String>.of(entry.value),
    };
  }

  Future<void> _submit() async {
    if (_submitting || !(_formKey.currentState?.validate() ?? false)) return;

    final l10n = AppLocalizations.of(context)!;
    final messenger = ScaffoldMessenger.of(context);
    final navigator = Navigator.of(context);
    final aisles = _normalizedAisles(l10n);

    setState(() => _submitting = true);

    var succeeded = false;
    try {
      final notifier = ref.read(shoppingStoresControllerProvider.notifier);
      final store = widget.store;
      if (store == null) {
        await notifier.createStore(
          StoreCreate(
            name: _nameController.text.trim(),
            address: _addressController.text.trim(),
            description: _notesController.text.trim(),
            color: _color,
            aisles: aisles,
          ),
        );
      } else {
        await notifier.updateStore(
          store.id,
          StoreUpdate(
            name: _nameController.text.trim(),
            address: _addressController.text.trim(),
            description: _notesController.text.trim(),
            color: _color,
            aisles: aisles,
            aisleCategoryMap: _filteredCategoryMap(store, aisles),
          ),
        );
      }

      if (!mounted) return;
      succeeded =
          ref.read(shoppingStoresControllerProvider).mutationStatus ==
          ShoppingMutationStatus.success;
    } catch (_) {
      succeeded = false;
    }

    if (!mounted) return;
    if (succeeded) {
      navigator.pop();
      messenger.showSnackBar(
        SnackBar(
          content: Text(
            widget.isEditing
                ? l10n.shoppingStoreUpdated
                : l10n.shoppingStoreCreated,
          ),
        ),
      );
      return;
    }

    setState(() => _submitting = false);
    messenger.showSnackBar(
      SnackBar(
        content: Text(
          widget.isEditing
              ? l10n.shoppingStoreUpdateFailed
              : l10n.shoppingStoreCreateError,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final mediaQuery = MediaQuery.of(context);
    final theme = Theme.of(context);
    final colors = theme.extension<HoomiColors>()!;
    final l10n = AppLocalizations.of(context)!;
    final availableHeight = math.max(
      0.0,
      math.min(
        mediaQuery.size.height * 0.92,
        mediaQuery.size.height -
            mediaQuery.viewInsets.bottom -
            mediaQuery.padding.top -
            HoomiSpacing.md,
      ),
    );

    return HoomiFoldAwarePane(
      child: Padding(
        padding: EdgeInsets.only(bottom: mediaQuery.viewInsets.bottom),
        child: SafeArea(
          top: false,
          child: Align(
            alignment: Alignment.bottomCenter,
            child: ConstrainedBox(
              constraints: BoxConstraints(
                maxWidth: 680,
                maxHeight: availableHeight,
              ),
              child: Material(
                color: theme.scaffoldBackgroundColor,
                clipBehavior: Clip.antiAlias,
                shape: const RoundedRectangleBorder(
                  borderRadius: BorderRadius.vertical(
                    top: Radius.circular(HoomiSpacing.lg),
                  ),
                ),
                child: Form(
                  key: _formKey,
                  autovalidateMode: AutovalidateMode.onUserInteraction,
                  child: Column(
                    children: [
                      _SheetHeader(
                        title: widget.isEditing
                            ? l10n.shoppingEditStoreTitle
                            : l10n.shoppingStoreNew,
                        closeLabel: l10n.shoppingDismiss,
                        onClose: _submitting
                            ? null
                            : () => Navigator.of(context).pop(),
                      ),
                      Divider(height: 1, color: colors.hairlineSoft),
                      Expanded(
                        child: ReorderableListView.builder(
                          buildDefaultDragHandles: false,
                          padding: const EdgeInsets.fromLTRB(
                            HoomiSpacing.md,
                            HoomiSpacing.md,
                            HoomiSpacing.md,
                            HoomiSpacing.lg,
                          ),
                          header: _StoreFields(
                            nameController: _nameController,
                            addressController: _addressController,
                            notesController: _notesController,
                            color: _color,
                            onColorChanged: (value) {
                              setState(() => _color = value);
                            },
                            onAddAisle: _submitting ? null : _addAisle,
                            hasAisles: _aisles.isNotEmpty,
                          ),
                          itemCount: _aisles.length,
                          onReorder: _submitting ? (_, _) {} : _reorderAisle,
                          itemBuilder: (context, index) {
                            final aisle = _aisles[index];
                            return _EditableAisleRow(
                              key: ValueKey(aisle.id ?? 'aisle-$index'),
                              aisle: aisle,
                              index: index,
                              enabled: !_submitting,
                              onChanged: (value) => _renameAisle(index, value),
                              onDelete: () => _removeAisle(index),
                            );
                          },
                        ),
                      ),
                      Divider(height: 1, color: colors.hairlineSoft),
                      _SheetActions(
                        cancelLabel: l10n.shoppingStoreDismiss,
                        saveLabel: l10n.shoppingStoreSave,
                        isSubmitting: _submitting,
                        onCancel: () => Navigator.of(context).pop(),
                        onSave: _submit,
                      ),
                    ],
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

class _SheetHeader extends StatelessWidget {
  const _SheetHeader({
    required this.title,
    required this.closeLabel,
    required this.onClose,
  });

  final String title;
  final String closeLabel;
  final VoidCallback? onClose;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.extension<HoomiColors>()!;

    return Padding(
      padding: const EdgeInsetsDirectional.fromSTEB(
        HoomiSpacing.md,
        HoomiSpacing.sm,
        HoomiSpacing.sm,
        HoomiSpacing.sm,
      ),
      child: Column(
        children: [
          Container(
            width: 40,
            height: 4,
            decoration: BoxDecoration(
              color: colors.hairline,
              borderRadius: BorderRadius.circular(HoomiSpacing.radiusFull),
            ),
          ),
          const SizedBox(height: HoomiSpacing.sm),
          Row(
            children: [
              Expanded(
                child: Text(
                  title,
                  style: theme.textTheme.headlineSmall?.copyWith(
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
              IconButton(
                onPressed: onClose,
                tooltip: closeLabel,
                icon: const Icon(Icons.close),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _StoreFields extends StatelessWidget {
  const _StoreFields({
    required this.nameController,
    required this.addressController,
    required this.notesController,
    required this.color,
    required this.onColorChanged,
    required this.onAddAisle,
    required this.hasAisles,
  });

  final TextEditingController nameController;
  final TextEditingController addressController;
  final TextEditingController notesController;
  final String color;
  final ValueChanged<String> onColorChanged;
  final VoidCallback? onAddAisle;
  final bool hasAisles;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final theme = Theme.of(context);
    final colors = theme.extension<HoomiColors>()!;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        TextFormField(
          controller: nameController,
          decoration: InputDecoration(
            labelText: l10n.shoppingStoreName,
            hintText: l10n.shoppingStoreNameHint,
          ),
          textCapitalization: TextCapitalization.words,
          textInputAction: TextInputAction.next,
          validator: (value) => value == null || value.trim().isEmpty
              ? l10n.shoppingStoreRequired
              : null,
        ),
        const SizedBox(height: HoomiSpacing.sm),
        TextFormField(
          controller: addressController,
          decoration: InputDecoration(
            labelText: l10n.shoppingStoreAddress,
            hintText: l10n.shoppingStoreAddressHint,
          ),
          textCapitalization: TextCapitalization.words,
          textInputAction: TextInputAction.next,
          validator: (value) => value == null || value.trim().isEmpty
              ? l10n.shoppingStoreRequired
              : null,
        ),
        const SizedBox(height: HoomiSpacing.sm),
        TextFormField(
          controller: notesController,
          decoration: InputDecoration(
            labelText: l10n.shoppingStoreNotes,
            hintText: l10n.shoppingStoreNotesHint,
          ),
          textCapitalization: TextCapitalization.sentences,
          textInputAction: TextInputAction.newline,
          minLines: 2,
          maxLines: 4,
        ),
        const SizedBox(height: HoomiSpacing.lg),
        SectionHeader(label: l10n.shoppingStoreColor),
        const SizedBox(height: HoomiSpacing.sm),
        ShoppingColorPicker(value: color, onChanged: onColorChanged),
        const SizedBox(height: HoomiSpacing.lg),
        Row(
          children: [
            Expanded(child: SectionHeader(label: l10n.shoppingStoreAisles)),
            TextButton.icon(
              onPressed: onAddAisle,
              icon: const Icon(Icons.add),
              label: Text(l10n.shoppingStoreAddAisle),
            ),
          ],
        ),
        if (!hasAisles)
          Padding(
            padding: const EdgeInsetsDirectional.only(
              top: HoomiSpacing.sm,
              bottom: HoomiSpacing.md,
            ),
            child: Text(
              l10n.shoppingStoreNoAisles,
              style: theme.textTheme.bodyMedium?.copyWith(
                color: colors.inkMuted,
              ),
            ),
          )
        else
          const SizedBox(height: HoomiSpacing.xs),
      ],
    );
  }
}

class _EditableAisleRow extends StatelessWidget {
  const _EditableAisleRow({
    super.key,
    required this.aisle,
    required this.index,
    required this.enabled,
    required this.onChanged,
    required this.onDelete,
  });

  final StoreAisle aisle;
  final int index;
  final bool enabled;
  final ValueChanged<String> onChanged;
  final VoidCallback onDelete;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final colors = Theme.of(context).extension<HoomiColors>()!;

    return Padding(
      padding: const EdgeInsetsDirectional.only(bottom: HoomiSpacing.sm),
      child: DecoratedBox(
        decoration: BoxDecoration(
          color: colors.surface,
          borderRadius: BorderRadius.circular(HoomiSpacing.radiusMd),
          border: Border.all(color: colors.hairlineSoft),
        ),
        child: Padding(
          padding: const EdgeInsetsDirectional.fromSTEB(
            HoomiSpacing.xs,
            HoomiSpacing.xs,
            HoomiSpacing.xs,
            HoomiSpacing.xs,
          ),
          child: Row(
            children: [
              ReorderableDragStartListener(
                index: index,
                enabled: enabled,
                child: SizedBox(
                  width: 48,
                  height: 48,
                  child: Icon(Icons.drag_handle, color: colors.inkMuted),
                ),
              ),
              Expanded(
                child: TextFormField(
                  key: ValueKey('aisle-field-${aisle.id ?? index}'),
                  initialValue: aisle.name,
                  enabled: enabled,
                  decoration: InputDecoration(
                    labelText: l10n.shoppingStoreAisleNumber(index + 1),
                    border: InputBorder.none,
                    filled: false,
                  ),
                  textCapitalization: TextCapitalization.words,
                  textInputAction: TextInputAction.next,
                  onChanged: onChanged,
                ),
              ),
              IconButton(
                onPressed: enabled ? onDelete : null,
                tooltip: l10n.shoppingStoreAisleDelete,
                icon: Icon(Icons.delete_outline, color: colors.danger),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _SheetActions extends StatelessWidget {
  const _SheetActions({
    required this.cancelLabel,
    required this.saveLabel,
    required this.isSubmitting,
    required this.onCancel,
    required this.onSave,
  });

  final String cancelLabel;
  final String saveLabel;
  final bool isSubmitting;
  final VoidCallback onCancel;
  final VoidCallback onSave;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(HoomiSpacing.md),
      child: LayoutBuilder(
        builder: (context, constraints) {
          final compact = constraints.maxWidth < 420;
          final cancelButton = OutlinedButton(
            onPressed: isSubmitting ? null : onCancel,
            child: Text(cancelLabel),
          );
          final saveButton = FilledButton(
            onPressed: isSubmitting ? null : onSave,
            child: isSubmitting
                ? const SizedBox.square(
                    dimension: 18,
                    child: CircularProgressIndicator(strokeWidth: 2),
                  )
                : Text(saveLabel),
          );

          if (compact) {
            return Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                saveButton,
                const SizedBox(height: HoomiSpacing.sm),
                cancelButton,
              ],
            );
          }

          return Row(
            children: [
              Expanded(child: cancelButton),
              const SizedBox(width: HoomiSpacing.sm),
              Expanded(child: saveButton),
            ],
          );
        },
      ),
    );
  }
}
