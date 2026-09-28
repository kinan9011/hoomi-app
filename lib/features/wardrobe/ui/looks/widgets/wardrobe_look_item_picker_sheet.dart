// Item picker for a look — used both to add a brand-new member (via the
// full-replace update path, since there is no dedicated "add" endpoint,
// see looks.md) and to swap an existing member for a different owned item.
// Excludes items already in the look so the same item can't be added
// twice by mistake.

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../../core/theme/hoomi_spacing.dart';
import '../../../../../core/widgets/empty_state_view.dart';
import '../../../../../l10n/app_localizations.dart';
import '../../../controllers/wardrobe_items_controller.dart';
import '../../../models/wardrobe_planning_models.dart';
import '../../items/wardrobe_item_format.dart';

const List<String> kWardrobeLookItemRoles = [
  'top',
  'bottom',
  'outerwear',
  'footwear',
  'accessory',
  'onesie',
  'other',
];

class WardrobeLookItemPickerSheet extends ConsumerStatefulWidget {
  const WardrobeLookItemPickerSheet({
    super.key,
    required this.excludedItemIds,
    this.initialRole,
    this.initialSlot,
    this.initialPosition,
  });

  final Set<String> excludedItemIds;
  final String? initialRole;
  final String? initialSlot;
  final int? initialPosition;

  @override
  ConsumerState<WardrobeLookItemPickerSheet> createState() =>
      _WardrobeLookItemPickerSheetState();
}

class _WardrobeLookItemPickerSheetState
    extends ConsumerState<WardrobeLookItemPickerSheet> {
  String? _selectedItemId;
  late String _role;
  final _slotController = TextEditingController();
  final _positionController = TextEditingController();

  @override
  void initState() {
    super.initState();
    _role = widget.initialRole ?? kWardrobeLookItemRoles.first;
    _slotController.text = widget.initialSlot ?? '';
    _positionController.text = widget.initialPosition?.toString() ?? '';
  }

  @override
  void dispose() {
    _slotController.dispose();
    _positionController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final items = ref
        .watch(wardrobeItemsControllerProvider)
        .items
        .where((item) => !widget.excludedItemIds.contains(item.id))
        .toList(growable: false);

    return DraggableScrollableSheet(
      initialChildSize: 0.85,
      minChildSize: 0.5,
      maxChildSize: 0.95,
      expand: false,
      builder: (context, scrollController) => Padding(
        padding: EdgeInsets.only(
          left: HoomiSpacing.md,
          right: HoomiSpacing.md,
          top: HoomiSpacing.md,
          bottom: MediaQuery.of(context).viewInsets.bottom + HoomiSpacing.md,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(
              l10n.wardrobeLookItemPickerTitle,
              style: Theme.of(
                context,
              ).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w700),
            ),
            const SizedBox(height: HoomiSpacing.sm),
            Expanded(
              child: items.isEmpty
                  ? EmptyStateView(
                      icon: Icons.checkroom_outlined,
                      title: l10n.wardrobeLookItemPickerEmpty,
                    )
                  : RadioGroup<String>(
                      groupValue: _selectedItemId,
                      onChanged: (value) =>
                          setState(() => _selectedItemId = value),
                      child: ListView.builder(
                        controller: scrollController,
                        itemCount: items.length,
                        itemBuilder: (context, index) {
                          final item = items[index];
                          return RadioListTile<String>(
                            value: item.id,
                            title: Text(item.name),
                            subtitle: Text(
                              wardrobeTypeLabel(
                                l10n,
                                item.attributes.wardrobeType,
                              ),
                            ),
                          );
                        },
                      ),
                    ),
            ),
            const SizedBox(height: HoomiSpacing.sm),
            DropdownButtonFormField<String>(
              initialValue: _role,
              decoration: InputDecoration(
                labelText: l10n.wardrobeLookItemRoleLabel,
              ),
              items: [
                for (final role in kWardrobeLookItemRoles)
                  DropdownMenuItem(
                    value: role,
                    child: Text(formatWardrobeEnumValue(role)),
                  ),
              ],
              onChanged: (value) => setState(() => _role = value ?? _role),
            ),
            const SizedBox(height: HoomiSpacing.sm),
            Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: _slotController,
                    decoration: InputDecoration(
                      labelText: l10n.wardrobeLookItemSlotLabel,
                    ),
                  ),
                ),
                const SizedBox(width: HoomiSpacing.sm),
                SizedBox(
                  width: 96,
                  child: TextField(
                    controller: _positionController,
                    keyboardType: TextInputType.number,
                    decoration: InputDecoration(
                      labelText: l10n.wardrobeLookItemPositionLabel,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: HoomiSpacing.md),
            FilledButton(
              onPressed: _selectedItemId == null
                  ? null
                  : () => Navigator.of(context).pop(
                      WardrobeLookItemInput(
                        itemId: _selectedItemId!,
                        role: _role,
                        slot: _slotController.text.trim().isEmpty
                            ? null
                            : _slotController.text.trim(),
                        position: int.tryParse(_positionController.text.trim()),
                      ),
                    ),
              child: Text(l10n.save),
            ),
          ],
        ),
      ),
    );
  }
}
