import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/env.dart';
import '../../../../core/logging/logs.dart';
import '../../../../core/theme/hoomi_spacing.dart';
import '../../../../core/widgets/empty_state_view.dart';
import '../../../../core/widgets/error_view.dart';
import '../../../../core/widgets/loading_view.dart';
import '../../../../l10n/app_localizations.dart';
import '../../../items/data/items_repository.dart';
import '../../../items/models/item_models.dart';
import '../../models/location_models.dart';

/// Lets the user pick one item stored in [locationId] (floor plan markers).
Future<ItemTreeNode?> showItemSearchSheet(
  BuildContext context, {
  required String locationId,
}) {
  return showModalBottomSheet<ItemTreeNode?>(
    context: context,
    isScrollControlled: true,
    useSafeArea: true,
    showDragHandle: true,
    shape: const RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(
        top: Radius.circular(HoomiSpacing.radiusLg),
      ),
    ),
    builder: (context) => _ItemSearchSheetContent(locationId: locationId),
  );
}

class _ItemSearchSheetContent extends ConsumerStatefulWidget {
  const _ItemSearchSheetContent({required this.locationId});

  final String locationId;

  @override
  ConsumerState<_ItemSearchSheetContent> createState() =>
      _ItemSearchSheetContentState();
}

class _ItemSearchSheetContentState
    extends ConsumerState<_ItemSearchSheetContent> {
  String _query = '';
  List<ItemSummary> _results = const [];
  bool _loading = true;
  Object? _error;
  Timer? _debounce;
  int _requestId = 0;

  @override
  void initState() {
    super.initState();
    _search('');
  }

  @override
  void dispose() {
    _debounce?.cancel();
    super.dispose();
  }

  void _onChanged(String value) {
    _debounce?.cancel();
    _debounce = Timer(
      const Duration(milliseconds: Env.searchDebounceMsec),
      () => _search(value.trim()),
    );
  }

  Future<void> _search(String query) async {
    // Only the newest request may update the list; slower, older answers
    // would otherwise overwrite the results for what the user typed last.
    final requestId = ++_requestId;
    setState(() {
      _query = query;
      _loading = true;
      _error = null;
    });
    try {
      final page = await ref
          .read(itemsRepositoryProvider)
          .fetchItems(
            ItemsQuery(
              search: query,
              pageSize: 50,
              locationIds: [widget.locationId],
            ),
          );
      if (!mounted || requestId != _requestId) return;
      setState(() {
        _results = page.items;
        _loading = false;
      });
    } catch (e) {
      printLog('[ItemSearchSheet] _search failed: $e');
      if (!mounted || requestId != _requestId) return;
      setState(() {
        _loading = false;
        _error = e;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final maxHeight = MediaQuery.sizeOf(context).height * 0.85;
    return ConstrainedBox(
      constraints: BoxConstraints(maxHeight: maxHeight),
      child: Padding(
        padding: EdgeInsetsDirectional.fromSTEB(
          HoomiSpacing.md,
          0,
          HoomiSpacing.md,
          MediaQuery.viewInsetsOf(context).bottom + HoomiSpacing.md,
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(
              l10n.locationsItemSearchTitle,
              style: Theme.of(context).textTheme.titleLarge,
            ),
            const SizedBox(height: HoomiSpacing.sm),
            TextField(
              autofocus: false,
              textInputAction: TextInputAction.search,
              decoration: InputDecoration(
                hintText: l10n.locationsItemSearchHint,
                prefixIcon: const Icon(Icons.search),
                border: const OutlineInputBorder(),
              ),
              onChanged: _onChanged,
              onSubmitted: (value) {
                _debounce?.cancel();
                _search(value.trim());
              },
            ),
            const SizedBox(height: HoomiSpacing.sm),
            Flexible(child: _buildBody(l10n)),
          ],
        ),
      ),
    );
  }

  Widget _buildBody(AppLocalizations l10n) {
    if (_loading && _results.isEmpty) {
      return const Padding(
        padding: EdgeInsets.symmetric(vertical: HoomiSpacing.lg),
        child: LoadingView(),
      );
    }
    if (_error != null) {
      return SingleChildScrollView(
        child: ErrorView(
          message: l10n.itemSearchSheetError,
          retryLabel: l10n.commonRetry,
          onRetry: () => _search(_query),
        ),
      );
    }
    if (_results.isEmpty) {
      return SingleChildScrollView(
        child: EmptyStateView(
          icon: _query.isEmpty ? Icons.inventory_2_outlined : Icons.search_off,
          title: _query.isEmpty
              ? l10n.itemSearchSheetNoItems
              : l10n.locationsItemSearchEmpty,
        ),
      );
    }
    return Stack(
      children: [
        ListView.builder(
          shrinkWrap: true,
          itemCount: _results.length,
          itemBuilder: (context, index) {
            final item = _results[index];
            return ListTile(
              minTileHeight: 48,
              leading: const Icon(Icons.inventory_2_outlined),
              title: Text(
                item.name,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
              ),
              onTap: () => Navigator.of(
                context,
              ).pop(ItemTreeNode(id: item.id, name: item.name)),
            );
          },
        ),
        if (_loading)
          const PositionedDirectional(
            top: 0,
            start: 0,
            end: 0,
            child: LinearProgressIndicator(minHeight: 2),
          ),
      ],
    );
  }
}
