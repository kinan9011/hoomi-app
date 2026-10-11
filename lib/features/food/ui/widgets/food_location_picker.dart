import 'package:flutter/material.dart';

import '../../../../core/theme/hoomi_spacing.dart';
import '../../../../l10n/app_localizations.dart';
import '../../../locations/models/location_models.dart';

class FoodLocationPicker extends StatelessWidget {
  const FoodLocationPicker({
    super.key,
    required this.locations,
    required this.selectedLocationId,
    required this.onSelected,
  });

  final List<LocationSummary> locations;
  final String? selectedLocationId;
  final ValueChanged<String?> onSelected;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final selected = selectedLocationId == null
        ? null
        : locations
              .where((location) => location.id == selectedLocationId)
              .firstOrNull;
    final name = selected?.name ?? l10n.foodLocationNone;

    return Semantics(
      label: l10n.foodSelectLocation,
      button: true,
      child: InkWell(
        onTap: () => _show(context),
        borderRadius: BorderRadius.circular(HoomiSpacing.radiusMd),
        child: InputDecorator(
          decoration: InputDecoration(
            labelText: l10n.location,
            suffixIcon: const Icon(Icons.expand_more),
          ),
          child: Text(
            name,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: Theme.of(context).textTheme.bodyLarge,
          ),
        ),
      ),
    );
  }

  Future<void> _show(BuildContext context) async {
    final isWide = MediaQuery.sizeOf(context).width >= 720;
    final _LocationPickerResult? result;

    if (isWide) {
      result = await showDialog<_LocationPickerResult>(
        context: context,
        builder: (dialogContext) => Dialog(
          clipBehavior: Clip.antiAlias,
          child: SizedBox(
            width: 560,
            height: 620,
            child: _LocationSheet(
              locations: locations,
              selectedLocationId: selectedLocationId,
              showDragHandle: false,
            ),
          ),
        ),
      );
    } else {
      result = await showModalBottomSheet<_LocationPickerResult>(
        context: context,
        isScrollControlled: true,
        useSafeArea: true,
        shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(
            top: Radius.circular(HoomiSpacing.radiusXl),
          ),
        ),
        builder: (_) => SizedBox(
          height: MediaQuery.sizeOf(context).height * 0.78,
          child: _LocationSheet(
            locations: locations,
            selectedLocationId: selectedLocationId,
          ),
        ),
      );
    }

    if (result != null) onSelected(result.id);
  }
}

class _LocationPickerResult {
  const _LocationPickerResult(this.id);

  final String? id;
}

class _LocationSheet extends StatefulWidget {
  const _LocationSheet({
    required this.locations,
    required this.selectedLocationId,
    this.showDragHandle = true,
  });

  final List<LocationSummary> locations;
  final String? selectedLocationId;
  final bool showDragHandle;

  @override
  State<_LocationSheet> createState() => _LocationSheetState();
}

class _LocationSheetState extends State<_LocationSheet> {
  final _searchController = TextEditingController();
  String _query = '';

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final colorScheme = Theme.of(context).colorScheme;
    final normalizedQuery = _query.trim().toLowerCase();
    final filtered = normalizedQuery.isEmpty
        ? widget.locations
        : widget.locations
              .where(
                (location) =>
                    location.name.toLowerCase().contains(normalizedQuery) ||
                    (location.description ?? '').toLowerCase().contains(
                      normalizedQuery,
                    ),
              )
              .toList(growable: false);

    return SafeArea(
      top: false,
      child: Padding(
        padding: const EdgeInsets.fromLTRB(
          HoomiSpacing.md,
          HoomiSpacing.sm,
          HoomiSpacing.md,
          HoomiSpacing.md,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            if (widget.showDragHandle) ...[
              Center(
                child: Container(
                  width: 36,
                  height: 4,
                  decoration: BoxDecoration(
                    color: colorScheme.outlineVariant,
                    borderRadius: BorderRadius.circular(
                      HoomiSpacing.radiusFull,
                    ),
                  ),
                ),
              ),
              const SizedBox(height: HoomiSpacing.md),
            ] else
              const SizedBox(height: HoomiSpacing.sm),
            Row(
              children: [
                Expanded(
                  child: Text(
                    l10n.location,
                    style: Theme.of(context).textTheme.titleLarge?.copyWith(
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
                IconButton(
                  tooltip: l10n.commonClose,
                  onPressed: () => Navigator.of(context).pop(),
                  icon: const Icon(Icons.close),
                ),
              ],
            ),
            const SizedBox(height: HoomiSpacing.sm),
            TextField(
              controller: _searchController,
              autofocus: !widget.showDragHandle,
              textInputAction: TextInputAction.search,
              decoration: InputDecoration(
                hintText: l10n.foodLocationSearchHint,
                prefixIcon: const Icon(Icons.search),
                suffixIcon: _query.isEmpty
                    ? null
                    : IconButton(
                        tooltip: l10n.foodSearchClearTooltip,
                        onPressed: () {
                          _searchController.clear();
                          setState(() => _query = '');
                        },
                        icon: const Icon(Icons.close),
                      ),
              ),
              onChanged: (value) => setState(() => _query = value),
            ),
            const SizedBox(height: HoomiSpacing.sm),
            Expanded(
              child: ListView(
                keyboardDismissBehavior:
                    ScrollViewKeyboardDismissBehavior.onDrag,
                children: [
                  _LocationOption(
                    name: l10n.foodLocationNone,
                    icon: Icons.block_outlined,
                    selected: widget.selectedLocationId == null,
                    onTap: () => _select(null),
                  ),
                  const Divider(height: 1),
                  if (filtered.isEmpty && normalizedQuery.isNotEmpty)
                    Padding(
                      padding: const EdgeInsets.all(HoomiSpacing.lg),
                      child: Text(
                        l10n.foodLocationsEmpty,
                        textAlign: TextAlign.center,
                        style: TextStyle(color: colorScheme.onSurfaceVariant),
                      ),
                    )
                  else
                    for (var index = 0; index < filtered.length; index++) ...[
                      if (index > 0) const Divider(height: 1),
                      _LocationOption(
                        name: filtered[index].name,
                        description: filtered[index].description,
                        icon: Icons.place_outlined,
                        selected:
                            widget.selectedLocationId == filtered[index].id,
                        onTap: () => _select(filtered[index].id),
                      ),
                    ],
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _select(String? id) {
    Navigator.of(context).pop(_LocationPickerResult(id));
  }
}

class _LocationOption extends StatelessWidget {
  const _LocationOption({
    required this.name,
    required this.icon,
    required this.selected,
    required this.onTap,
    this.description,
  });

  final String name;
  final String? description;
  final IconData icon;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final hasDescription =
        description != null && description!.trim().isNotEmpty;
    return ListTile(
      leading: CircleAvatar(
        backgroundColor: selected
            ? colorScheme.primaryContainer
            : colorScheme.surfaceContainerHighest,
        foregroundColor: selected
            ? colorScheme.onPrimaryContainer
            : colorScheme.onSurfaceVariant,
        child: Icon(icon),
      ),
      title: Text(name, maxLines: 1, overflow: TextOverflow.ellipsis),
      subtitle: hasDescription
          ? Text(description!, maxLines: 2, overflow: TextOverflow.ellipsis)
          : null,
      trailing: AnimatedSwitcher(
        duration: const Duration(milliseconds: 160),
        child: selected
            ? Icon(
                Icons.check_circle,
                key: const ValueKey(true),
                color: colorScheme.primary,
              )
            : const SizedBox.shrink(key: ValueKey(false)),
      ),
      selected: selected,
      onTap: onTap,
    );
  }
}
