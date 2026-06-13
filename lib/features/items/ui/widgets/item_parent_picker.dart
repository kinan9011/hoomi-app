import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/env.dart';
import '../../../../core/logging/logs.dart';
import '../../../../core/theme/hoomi_spacing.dart';
import '../../../../l10n/app_localizations.dart';
import '../../data/items_repository.dart';
import '../../models/item_models.dart';

class ItemParentPicker extends ConsumerStatefulWidget {
  const ItemParentPicker({
    super.key,
    required this.onSelect,
    this.currentParentId,
    this.excludeItemId,
  });

  final void Function(String id, String name) onSelect;
  final String? currentParentId;
  final String? excludeItemId;

  @override
  ConsumerState<ItemParentPicker> createState() => _ItemParentPickerState();
}

class _ItemParentPickerState extends ConsumerState<ItemParentPicker> {
  final TextEditingController _searchController = TextEditingController();
  List<ItemSummary> _items = [];
  bool _loading = true;
  String _error = '';
  Timer? _debounce;

  @override
  void initState() {
    super.initState();
    _load('');
  }

  @override
  void dispose() {
    _debounce?.cancel();
    _searchController.dispose();
    super.dispose();
  }

  void _onSearchChanged(String v) {
    _debounce?.cancel();
    _debounce = Timer(Duration(milliseconds: environment['SEARCH_DEBOUNCE_MSEC'] as int), () => _load(v));
  }

  Future<void> _load(String query) async {
    setState(() {
      _loading = true;
      _error = '';
    });

    try {
      final result = await ref
          .read(itemsRepositoryProvider)
          .fetchItems(ItemsQuery(search: query, pageSize: 50));
      if (mounted) {
        setState(() {
          _items = result.items;
          _loading = false;
        });
      }
    } catch (e) {
      printLog('[ItemParentPicker] _load failed: $e');
      if (mounted) {
        setState(() {
          _error = e.toString();
          _loading = false;
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final theme = Theme.of(context);

    return DraggableScrollableSheet(
      initialChildSize: 0.6,
      minChildSize: 0.4,
      maxChildSize: 0.9,
      expand: false,
      builder: (context, scrollController) {
        return Column(
          children: [
            // Drag handle
            Center(
              child: Container(
                width: 32,
                height: 4,
                margin: const EdgeInsets.symmetric(vertical: HoomiSpacing.sm),
                decoration: BoxDecoration(
                  color: theme.colorScheme.outlineVariant,
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
            ),
            // Title
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: HoomiSpacing.md),
              child: Align(
                alignment: AlignmentDirectional.centerStart,
                child: Text(
                  l10n.itemFormSelectParentTitle,
                  style: theme.textTheme.titleMedium,
                ),
              ),
            ),
            const SizedBox(height: HoomiSpacing.sm),
            // Search field
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: HoomiSpacing.md),
              child: TextField(
                controller: _searchController,
                decoration: InputDecoration(
                  prefixIcon: const Icon(Icons.search),
                  hintText: l10n.itemFormParentSearchHint,
                  border: const OutlineInputBorder(),
                ),
                onChanged: _onSearchChanged,
              ),
            ),
            const SizedBox(height: HoomiSpacing.sm),
            // Content
            Expanded(
              child: _buildContent(l10n, scrollController),
            ),
          ],
        );
      },
    );
  }

  Widget _buildContent(
    AppLocalizations l10n,
    ScrollController scrollController,
  ) {
    if (_loading) {
      return const Center(
        child: CircularProgressIndicator(strokeWidth: 2),
      );
    }

    if (_error.isNotEmpty) {
      return Center(child: Text(_error));
    }

    if (_items.isEmpty) {
      return Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              l10n.itemFormParentSearchEmpty,
              style: Theme.of(context).textTheme.bodyMedium,
            ),
            const SizedBox(height: HoomiSpacing.sm),
            Text(
              l10n.itemFormParentSearchEmptyBody,
              style: Theme.of(context).textTheme.bodySmall,
            ),
          ],
        ),
      );
    }

    return ListView.builder(
      controller: scrollController,
      itemCount: _items.length,
      itemBuilder: (context, index) {
        final item = _items[index];
        if (item.id == widget.excludeItemId) return const SizedBox.shrink();
        return ListTile(
          title: Text(item.name),
          subtitle: item.location != null ? Text(item.location!.name) : null,
          selected: item.id == widget.currentParentId,
          onTap: () {
            widget.onSelect(item.id, item.name);
            Navigator.of(context).pop();
          },
        );
      },
    );
  }
}
