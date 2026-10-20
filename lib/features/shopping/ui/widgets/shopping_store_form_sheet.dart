import 'dart:math' as math;
import 'dart:ui' show ImageFilter;

import 'package:flutter/foundation.dart' show listEquals;
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/theme/hoomi_glass.dart';
import '../../../../core/theme/hoomi_spacing.dart';
import '../../../../core/widgets/fold_aware_pane.dart';
import '../../../../core/widgets/glass/glass.dart';
import '../../../../core/widgets/section_header.dart';
import '../../../../l10n/app_localizations.dart';
import '../../data/shopping_stores_controller.dart';
import '../../models/shopping_models.dart';
import 'shopping_color_picker.dart';

// Backend column limits (DetailsMixin name/description, store.address).
const _nameMaxLength = 255;
const _addressMaxLength = 500;
const _notesMaxLength = 1000;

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
  late Map<String, List<String>> _categoryMap;
  late final String _initialColor;
  late final List<StoreAisle> _initialAisles;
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
    final normalized = normalizeStoreAisles(
      store?.aisles ?? const <StoreAisle>[],
      store?.aisleCategoryMap ?? const <String, List<String>>{},
    );
    _aisles = normalized.aisles;
    _categoryMap = normalized.categoryMap;
    _initialColor = _color;
    _initialAisles = _aisles;
  }

  @override
  void dispose() {
    _nameController.dispose();
    _addressController.dispose();
    _notesController.dispose();
    super.dispose();
  }

  bool get _isDirty {
    final store = widget.store;
    return _nameController.text != (store?.name ?? '') ||
        _addressController.text != (store?.address ?? '') ||
        _notesController.text != (store?.description ?? '') ||
        _color != _initialColor ||
        !listEquals(_aisles, _initialAisles);
  }

  Future<void> _confirmDiscard() async {
    final l10n = AppLocalizations.of(context)!;
    final navigator = Navigator.of(context);
    final discard = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: Text(l10n.shoppingDiscardChangesTitle),
        content: Text(l10n.shoppingDiscardChangesBody),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(dialogContext).pop(false),
            child: Text(l10n.shoppingKeepEditing),
          ),
          FilledButton(
            onPressed: () => Navigator.of(dialogContext).pop(true),
            child: Text(l10n.shoppingDiscard),
          ),
        ],
      ),
    );
    if (discard == true && mounted) navigator.pop();
  }

  void _addAisle() {
    setState(() {
      _aisles = <StoreAisle>[
        ..._aisles,
        StoreAisle(id: newStoreAisleId(), name: '', position: _aisles.length),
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
      for (var i = 0; i < aisles.length; i++) aisles[i].copyWith(position: i),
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

  /// Drops mappings of aisles removed in this edit.
  Map<String, List<String>> _filteredCategoryMap(List<StoreAisle> aisles) {
    final validIds = {for (final aisle in aisles) aisle.id};
    return <String, List<String>>{
      for (final entry in _categoryMap.entries)
        if (validIds.contains(entry.key))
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

    final notifier = ref.read(shoppingStoresControllerProvider.notifier);
    final store = widget.store;
    final bool succeeded;
    if (store == null) {
      succeeded =
          await notifier.createStore(
            StoreCreate(
              name: _nameController.text.trim(),
              address: _addressController.text.trim(),
              description: _notesController.text.trim(),
              color: _color,
              aisles: aisles,
            ),
          ) !=
          null;
    } else {
      succeeded = await notifier.updateStore(
        store.id,
        StoreUpdate(
          name: _nameController.text.trim(),
          address: _addressController.text.trim(),
          description: _notesController.text.trim(),
          color: _color,
          aisles: aisles,
          aisleCategoryMap: _filteredCategoryMap(aisles),
        ),
      );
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
    final l10n = AppLocalizations.of(context)!;

    // Text edits don't rebuild the sheet, so re-check dirtiness on each one.
    return ListenableBuilder(
      listenable: Listenable.merge([
        _nameController,
        _addressController,
        _notesController,
      ]),
      builder: (context, child) {
        final dirty = _isDirty;
        return PopScope(
          canPop: !dirty,
          onPopInvokedWithResult: (didPop, _) {
            if (!didPop) _confirmDiscard();
          },
          // The sheet's drag-to-close pops without asking PopScope, so a
          // dirty form claims the drag and asks instead.
          child: GestureDetector(
            onVerticalDragEnd: dirty
                ? (details) {
                    if ((details.primaryVelocity ?? 0) > 0) {
                      Navigator.of(context).maybePop();
                    }
                  }
                : null,
            child: child,
          ),
        );
      },
      child: ShoppingSheetFrame(
        maxWidth: 680,
        title: widget.isEditing
            ? l10n.shoppingEditStoreTitle
            : l10n.shoppingStoreNew,
        closeLabel: l10n.shoppingDismiss,
        onClose: _submitting ? null : () => Navigator.of(context).maybePop(),
        busy: _submitting,
        footer: _SheetActions(
          cancelLabel: l10n.shoppingStoreDismiss,
          saveLabel: l10n.shoppingStoreSave,
          isSubmitting: _submitting,
          onCancel: () => Navigator.of(context).maybePop(),
          onSave: _submit,
        ),
        body: Form(
          key: _formKey,
          autovalidateMode: AutovalidateMode.onUserInteraction,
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
                key: ValueKey(aisle.id),
                aisle: aisle,
                index: index,
                enabled: !_submitting,
                onChanged: (value) => _renameAisle(index, value),
                onDelete: () => _removeAisle(index),
              );
            },
          ),
        ),
      ),
    );
  }
}

/// Glass bottom-sheet frame shared by the store form and the category map:
/// blurred glass surface, handle, title row with a close button, a scrolling
/// [body] and a pinned [footer]. Hosted in a transparent modal sheet.
class ShoppingSheetFrame extends StatelessWidget {
  const ShoppingSheetFrame({
    super.key,
    required this.title,
    required this.closeLabel,
    required this.onClose,
    required this.body,
    required this.footer,
    this.subtitle,
    this.busy = false,
    this.maxWidth = 680,
  });

  final String title;
  final String? subtitle;
  final String closeLabel;
  final VoidCallback? onClose;
  final Widget body;
  final Widget footer;
  final bool busy;
  final double maxWidth;

  @override
  Widget build(BuildContext context) {
    final mediaQuery = MediaQuery.of(context);
    final g = context.glass;
    final radius = BorderRadius.vertical(top: Radius.circular(g.radius + 8));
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
                maxWidth: maxWidth,
                maxHeight: availableHeight,
              ),
              child: Semantics(
                scopesRoute: true,
                namesRoute: true,
                explicitChildNodes: true,
                label: title,
                child: ClipRRect(
                  borderRadius: radius,
                  child: BackdropFilter(
                    filter: ImageFilter.blur(
                      sigmaX: g.sheetBlur,
                      sigmaY: g.sheetBlur,
                    ),
                    child: DecoratedBox(
                      decoration: g.sheet.copyWith(
                        borderRadius: radius,
                        boxShadow: const [],
                      ),
                      child: Material(
                        type: MaterialType.transparency,
                        child: Column(
                          children: [
                            _SheetHeader(
                              title: title,
                              subtitle: subtitle,
                              closeLabel: closeLabel,
                              onClose: onClose,
                            ),
                            if (busy)
                              const LinearProgressIndicator(minHeight: 2)
                            else
                              Divider(height: 1, color: g.hair),
                            Expanded(child: body),
                            Divider(height: 1, color: g.hair),
                            footer,
                          ],
                        ),
                      ),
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

class _SheetHeader extends StatelessWidget {
  const _SheetHeader({
    required this.title,
    required this.subtitle,
    required this.closeLabel,
    required this.onClose,
  });

  final String title;
  final String? subtitle;
  final String closeLabel;
  final VoidCallback? onClose;

  @override
  Widget build(BuildContext context) {
    final g = context.glass;

    return Padding(
      padding: const EdgeInsetsDirectional.fromSTEB(18, 10, 14, 12),
      child: Column(
        children: [
          Container(
            width: 40,
            height: 5,
            decoration: BoxDecoration(
              color: g.hair,
              borderRadius: BorderRadius.circular(9),
            ),
          ),
          const SizedBox(height: 10),
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Semantics(
                      header: true,
                      child: Text(
                        title,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        style: hText(context, 21, weight: FontWeight.w800),
                      ),
                    ),
                    if (subtitle != null) ...[
                      const SizedBox(height: 4),
                      Text(
                        subtitle!,
                        style: hText(context, 14, color: g.inkSoft),
                      ),
                    ],
                  ],
                ),
              ),
              const SizedBox(width: 10),
              HIconButton(
                icon: Icons.close_rounded,
                label: closeLabel,
                size: 44,
                onPressed: onClose,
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
    final g = context.glass;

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
          inputFormatters: [LengthLimitingTextInputFormatter(_nameMaxLength)],
          validator: (value) => value == null || value.trim().isEmpty
              ? l10n.shoppingStoreRequired
              : null,
        ),
        const SizedBox(height: HoomiSpacing.sm),
        // Optional: the backend accepts an empty address and many stores
        // (online shops, the corner market) do not need one.
        TextFormField(
          controller: addressController,
          decoration: InputDecoration(
            labelText: l10n.shoppingStoreAddressOptional,
            hintText: l10n.shoppingStoreAddressHint,
          ),
          textCapitalization: TextCapitalization.words,
          textInputAction: TextInputAction.next,
          inputFormatters: [
            LengthLimitingTextInputFormatter(_addressMaxLength),
          ],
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
          inputFormatters: [LengthLimitingTextInputFormatter(_notesMaxLength)],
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
              style: TextButton.styleFrom(
                foregroundColor: g.accentText,
                minimumSize: const Size(44, 44),
              ),
              icon: const Icon(Icons.add_rounded),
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
              style: hText(context, 14, color: g.inkSoft),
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
    final g = context.glass;

    return Padding(
      padding: const EdgeInsetsDirectional.only(bottom: HoomiSpacing.sm),
      child: DecoratedBox(
        decoration: BoxDecoration(
          color: g.field,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: g.hair),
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
                  child: Icon(Icons.drag_handle_rounded, color: g.inkMuted),
                ),
              ),
              Expanded(
                child: TextFormField(
                  key: ValueKey('aisle-field-${aisle.id}'),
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
                icon: Icon(Icons.delete_outline_rounded, color: g.danger.fg),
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
          final cancelButton = HButton.glass(
            full: true,
            label: cancelLabel,
            onPressed: isSubmitting ? null : onCancel,
          );
          final saveButton = HButton(
            full: true,
            label: saveLabel,
            onPressed: isSubmitting ? null : onSave,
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
