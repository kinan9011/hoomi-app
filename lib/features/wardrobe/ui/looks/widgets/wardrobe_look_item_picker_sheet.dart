// Item picker for a look — used both to add a brand-new member (via the
// full-replace update path, since there is no dedicated "add" endpoint,
// see looks.md) and to swap an existing member for a different owned item.
// Excludes items already in the look so the same item can't be added
// twice by mistake.
//
// Loads its own item list (wardrobePickableItemsProvider), so it works even
// when the items screen was never opened. The position is not asked for:
// a new item goes after the last one, a swapped item keeps its place.

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../../core/theme/hoomi_spacing.dart';
import '../../../../../core/widgets/empty_state_view.dart';
import '../../../../../core/widgets/error_view.dart';
import '../../../../../core/widgets/loading_view.dart';
import '../../../../../l10n/app_localizations.dart';
import '../../../controllers/wardrobe_picker_providers.dart';
import '../../../models/wardrobe_core_models.dart';
import '../../../models/wardrobe_planning_models.dart';
import '../../items/wardrobe_item_format.dart';
import '../wardrobe_planning_labels.dart';

/// Guesses the look role from the item's wardrobe type so the common case
/// needs no extra tap (shoes -> footwear, bags/watches/jewellery ->
/// accessory). Clothing stays on the caller's default.
String? wardrobeSuggestedLookRole(String wardrobeType) =>
    switch (wardrobeType) {
      'shoes' => 'footwear',
      'accessory' || 'watch' || 'bag' || 'jewelry' || 'perfume' => 'accessory',
      _ => null,
    };

class WardrobeLookItemPickerSheet extends ConsumerStatefulWidget {
  const WardrobeLookItemPickerSheet({
    super.key,
    required this.excludedItemIds,
    this.initialRole,
    this.initialSlot,
    this.initialPosition,
    this.initialRequired = true,
  });

  final Set<String> excludedItemIds;
  final String? initialRole;
  final String? initialSlot;
  final int? initialPosition;
  final bool initialRequired;

  @override
  ConsumerState<WardrobeLookItemPickerSheet> createState() =>
      _WardrobeLookItemPickerSheetState();
}

class _WardrobeLookItemPickerSheetState
    extends ConsumerState<WardrobeLookItemPickerSheet> {
  String? _selectedItemId;
  late String _role;
  late bool _required;
  bool _roleTouched = false;
  final _slotController = TextEditingController();
  final _searchController = TextEditingController();
  String _query = '';

  @override
  void initState() {
    super.initState();
    _role = kWardrobeLookItemRoles.contains(widget.initialRole)
        ? widget.initialRole!
        : kWardrobeLookItemRoles.first;
    _roleTouched = widget.initialRole != null;
    _required = widget.initialRequired;
    _slotController.text = widget.initialSlot ?? '';
  }

  @override
  void dispose() {
    _slotController.dispose();
    _searchController.dispose();
    super.dispose();
  }

  void _select(WardrobeItem item) {
    setState(() {
      _selectedItemId = item.id;
      if (!_roleTouched) {
        _role =
            wardrobeSuggestedLookRole(item.attributes.wardrobeType) ??
            kWardrobeLookItemRoles.first;
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final itemsAsync = ref.watch(wardrobePickableItemsProvider);

    return DraggableScrollableSheet(
      initialChildSize: 0.9,
      minChildSize: 0.5,
      maxChildSize: 0.95,
      expand: false,
      builder: (context, scrollController) => Padding(
        padding: EdgeInsetsDirectional.only(
          start: HoomiSpacing.md,
          end: HoomiSpacing.md,
          top: HoomiSpacing.md,
          bottom: MediaQuery.of(context).viewInsets.bottom + HoomiSpacing.md,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Semantics(
              header: true,
              child: Text(
                l10n.wardrobeLookItemPickerTitle,
                style: Theme.of(
                  context,
                ).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w700),
              ),
            ),
            const SizedBox(height: HoomiSpacing.sm),
            TextField(
              controller: _searchController,
              onChanged: (value) =>
                  setState(() => _query = value.trim().toLowerCase()),
              decoration: InputDecoration(
                hintText: l10n.wardrobeLookItemSearchHint,
                prefixIcon: const Icon(Icons.search),
                isDense: true,
              ),
            ),
            const SizedBox(height: HoomiSpacing.sm),
            Expanded(
              child: itemsAsync.when(
                loading: () => LoadingView(
                  message: l10n.wardrobeLookItemPickerTitle,
                  semanticsLabel: l10n.wardrobeLookItemPickerTitle,
                ),
                error: (_, _) => ErrorView(
                  message: l10n.wardrobeItemsLoadError,
                  retryLabel: l10n.retry,
                  onRetry: () => ref.invalidate(wardrobePickableItemsProvider),
                ),
                data: (all) {
                  final available = all
                      .where(
                        (item) => !widget.excludedItemIds.contains(item.id),
                      )
                      .toList(growable: false);
                  if (available.isEmpty) {
                    return EmptyStateView(
                      icon: Icons.checkroom_outlined,
                      title: l10n.wardrobeLookItemPickerEmpty,
                    );
                  }
                  final visible = _query.isEmpty
                      ? available
                      : available
                            .where(
                              (item) =>
                                  item.name.toLowerCase().contains(_query),
                            )
                            .toList(growable: false);
                  if (visible.isEmpty) {
                    return EmptyStateView(
                      icon: Icons.search_off_outlined,
                      title: l10n.wardrobeLookItemPickerNoMatch,
                    );
                  }
                  return RadioGroup<String>(
                    groupValue: _selectedItemId,
                    onChanged: (value) {
                      final item = visible.firstWhere((i) => i.id == value);
                      _select(item);
                    },
                    child: ListView.builder(
                      controller: scrollController,
                      itemCount: visible.length,
                      itemBuilder: (context, index) {
                        final item = visible[index];
                        return RadioListTile<String>(
                          value: item.id,
                          title: Text(
                            item.name,
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                          ),
                          subtitle: Text(
                            wardrobeTypeLabel(
                              l10n,
                              item.attributes.wardrobeType,
                            ),
                          ),
                        );
                      },
                    ),
                  );
                },
              ),
            ),
            const SizedBox(height: HoomiSpacing.sm),
            DropdownButtonFormField<String>(
              initialValue: _role,
              isExpanded: true,
              decoration: InputDecoration(
                labelText: l10n.wardrobeLookItemRoleLabel,
              ),
              items: [
                for (final role in kWardrobeLookItemRoles)
                  DropdownMenuItem(
                    value: role,
                    child: Text(
                      wardrobeLookRoleLabel(l10n, role),
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
              ],
              onChanged: (value) => setState(() {
                _role = value ?? _role;
                _roleTouched = true;
              }),
            ),
            const SizedBox(height: HoomiSpacing.sm),
            TextField(
              controller: _slotController,
              maxLength: 80,
              decoration: InputDecoration(
                labelText: l10n.wardrobeLookItemSlotLabel,
                hintText: l10n.wardrobeLookItemSlotHint,
                counterText: '',
              ),
            ),
            SwitchListTile(
              contentPadding: EdgeInsets.zero,
              value: _required,
              onChanged: (value) => setState(() => _required = value),
              title: Text(l10n.wardrobeLookItemRequiredLabel),
              subtitle: Text(l10n.wardrobeLookItemRequiredHint),
            ),
            const SizedBox(height: HoomiSpacing.sm),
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
                        position: widget.initialPosition,
                        isRequired: _required,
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
