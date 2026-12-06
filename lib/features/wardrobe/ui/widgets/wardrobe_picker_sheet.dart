// Searchable bottom-sheet pickers for wardrobe items and looks, shared by the
// trip pack list ("Add items", "Add from Look") and the wishlist fulfil flow.
//
// Each sheet loads its own data (see wardrobe_picker_providers.dart), so it
// works even when the items/looks screens were never opened, and it has real
// loading, error (with retry), empty and no-match states.

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/theme/hoomi_glass.dart';
import '../../../../core/theme/hoomi_spacing.dart';
import '../../../../core/widgets/empty_state_view.dart';
import '../../../../core/widgets/error_view.dart';
import '../../../../core/widgets/glass/glass.dart';
import '../../../../core/widgets/loading_view.dart';
import '../../../../l10n/app_localizations.dart';
import '../../../_shared/module_definitions.dart';
import '../../controllers/wardrobe_picker_providers.dart';
import '../../models/wardrobe_core_models.dart';
import '../items/wardrobe_item_format.dart';

/// Opens the item picker. Returns the chosen item ids (one id unless
/// [multiSelect]), or null when dismissed. Items in [excludeIds] are hidden.
Future<List<String>?> showWardrobeItemPicker(
  BuildContext context, {
  required String title,
  bool multiSelect = false,
  Set<String> excludeIds = const <String>{},
}) {
  return showGlassSheet<List<String>>(
    context,
    title: title,
    tall: true,
    builder: (_) => _PickerSheet(
      multiSelect: multiSelect,
      excludeIds: excludeIds,
      kind: _PickerKind.items,
    ),
  );
}

/// Opens the look picker. Returns the chosen look id, or null.
Future<String?> showWardrobeLookPicker(
  BuildContext context, {
  required String title,
}) async {
  final picked = await showGlassSheet<List<String>>(
    context,
    title: title,
    tall: true,
    builder: (_) =>
        const _PickerSheet(multiSelect: false, kind: _PickerKind.looks),
  );
  return (picked == null || picked.isEmpty) ? null : picked.first;
}

enum _PickerKind { items, looks }

class _Entry {
  const _Entry({required this.id, required this.title, this.subtitle});

  final String id;
  final String title;
  final String? subtitle;

  bool matches(String query) {
    if (query.isEmpty) return true;
    return title.toLowerCase().contains(query) ||
        (subtitle?.toLowerCase().contains(query) ?? false);
  }
}

class _PickerSheet extends ConsumerStatefulWidget {
  const _PickerSheet({
    required this.multiSelect,
    required this.kind,
    this.excludeIds = const <String>{},
  });

  final bool multiSelect;
  final _PickerKind kind;
  final Set<String> excludeIds;

  @override
  ConsumerState<_PickerSheet> createState() => _PickerSheetState();
}

class _PickerSheetState extends ConsumerState<_PickerSheet> {
  final _searchController = TextEditingController();
  final Set<String> _selected = <String>{};
  String _query = '';

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  AsyncValue<List<_Entry>> _entries(AppLocalizations l10n) {
    switch (widget.kind) {
      case _PickerKind.items:
        return ref
            .watch(wardrobePickableItemsProvider)
            .whenData(
              (items) => [
                for (final item in items)
                  if (!widget.excludeIds.contains(item.id))
                    _Entry(
                      id: item.id,
                      title: item.name,
                      subtitle: _itemSubtitle(l10n, item.attributes),
                    ),
              ],
            );
      case _PickerKind.looks:
        return ref
            .watch(wardrobePickableLooksProvider)
            .whenData(
              (looks) => [
                for (final look in looks)
                  _Entry(
                    id: look.id,
                    title: (look.name?.trim().isNotEmpty ?? false)
                        ? look.name!.trim()
                        : l10n.wardrobePickerUnnamedLook,
                    subtitle: [
                      if (look.occasion != null)
                        formatWardrobeEnumValue(look.occasion!),
                      if (look.season != null)
                        formatWardrobeEnumValue(look.season!),
                    ].join(' · '),
                  ),
              ],
            );
    }
  }

  String? _itemSubtitle(
    AppLocalizations l10n,
    WardrobeItemAttributes attributes,
  ) {
    final parts = <String>[];
    if (attributes.wardrobeType.isNotEmpty) {
      parts.add(wardrobeTypeLabel(l10n, attributes.wardrobeType));
    }
    final category = attributes.category;
    if (category != null && category.isNotEmpty) {
      parts.add(formatWardrobeEnumValue(category));
    }
    final color = attributes.primaryColor;
    if (color != null && color.isNotEmpty) {
      parts.add(formatWardrobeEnumValue(color));
    }
    return parts.isEmpty ? null : parts.join(' · ');
  }

  void _retry() {
    switch (widget.kind) {
      case _PickerKind.items:
        ref.invalidate(wardrobePickableItemsProvider);
      case _PickerKind.looks:
        ref.invalidate(wardrobePickableLooksProvider);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final g = context.glass;
    final entries = _entries(l10n);
    final isItems = widget.kind == _PickerKind.items;
    // The glass sheet frame scrolls its content, so the list gets a bounded
    // height of its own.
    final listHeight = (MediaQuery.sizeOf(context).height * 0.45).clamp(
      220.0,
      460.0,
    );
    final tone = g.modTone(HoomiModule.wardrobe.hue);

    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        HField(
          controller: _searchController,
          hint: l10n.search,
          icon: Icons.search_rounded,
          onChanged: (value) =>
              setState(() => _query = value.trim().toLowerCase()),
        ),
        const SizedBox(height: HoomiSpacing.sm),
        SizedBox(
          height: listHeight,
          child: entries.when(
            loading: () => const Center(child: LoadingView()),
            error: (_, _) => Center(
              child: ErrorView(
                message: isItems
                    ? l10n.wardrobePickerItemsLoadError
                    : l10n.wardrobePickerLooksLoadError,
                retryLabel: l10n.retry,
                onRetry: _retry,
              ),
            ),
            data: (all) {
              if (all.isEmpty) {
                return ListView(
                  children: [
                    EmptyStateView(
                      icon: isItems
                          ? Icons.checkroom_outlined
                          : Icons.style_outlined,
                      title: isItems
                          ? l10n.wardrobePickerItemsEmpty
                          : l10n.wardrobeTripPackFromLookEmpty,
                    ),
                  ],
                );
              }
              final visible = all
                  .where((e) => e.matches(_query))
                  .toList(growable: false);
              if (visible.isEmpty) {
                return ListView(
                  children: [
                    EmptyStateView(
                      icon: Icons.search_off_rounded,
                      title: l10n.wardrobeSearchNoResultsTitle,
                      subtitle: l10n.wardrobeSearchNoResultsBody,
                    ),
                  ],
                );
              }
              return ListView.builder(
                itemCount: visible.length,
                itemBuilder: (context, index) {
                  final entry = visible[index];
                  final selected = _selected.contains(entry.id);
                  return Semantics(
                    selected: widget.multiSelect ? selected : null,
                    child: HRow(
                      divider: index > 0,
                      leading: Container(
                        width: 40,
                        height: 40,
                        decoration: BoxDecoration(
                          color: tone.bg,
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Icon(
                          isItems
                              ? Icons.checkroom_rounded
                              : Icons.style_rounded,
                          size: 22,
                          color: tone.fg,
                        ),
                      ),
                      title: Text(entry.title),
                      subtitle:
                          (entry.subtitle == null || entry.subtitle!.isEmpty)
                          ? null
                          : Text(
                              entry.subtitle!,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                            ),
                      trailing: widget.multiSelect
                          ? Icon(
                              selected
                                  ? Icons.check_circle_rounded
                                  : Icons.radio_button_unchecked_rounded,
                              color: selected ? g.accent : g.inkMuted,
                            )
                          : null,
                      onTap: widget.multiSelect
                          ? () => setState(() {
                              if (!_selected.add(entry.id)) {
                                _selected.remove(entry.id);
                              }
                            })
                          : () => Navigator.of(context).pop([entry.id]),
                    ),
                  );
                },
              );
            },
          ),
        ),
        if (widget.multiSelect) ...[
          const SizedBox(height: HoomiSpacing.md),
          HButton(
            full: true,
            icon: Icons.add_rounded,
            label: l10n.wardrobePickerAddSelected(_selected.length),
            onPressed: _selected.isEmpty
                ? null
                : () => Navigator.of(
                    context,
                  ).pop(_selected.toList(growable: false)),
          ),
        ],
      ],
    );
  }
}
