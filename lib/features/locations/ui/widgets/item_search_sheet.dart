import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/logging/logs.dart';
import '../../../../core/theme/hoomi_spacing.dart';
import '../../../../core/widgets/empty_state_view.dart';
import '../../../../core/widgets/loading_view.dart';
import '../../../../l10n/app_localizations.dart';
import '../../../items/data/items_repository.dart';
import '../../../items/models/item_models.dart';
import '../../models/location_models.dart';

Future<ItemTreeNode?> showItemSearchSheet(
  BuildContext context, {
  required String locationId,
}) {
  return showModalBottomSheet<ItemTreeNode?>(
    context: context,
    isScrollControlled: true,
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
  List<ItemSummary> _results = [];
  bool _loading = false;

  Future<void> _search(String query) async {
    setState(() {
      _query = query;
      _loading = true;
    });
    try {
      final repo = ref.read(itemsRepositoryProvider);
      final page = await repo.fetchItems(
        ItemsQuery(
          search: query,
          pageSize: 25,
          locationIds: [widget.locationId],
        ),
      );
      if (mounted) {
        setState(() {
          _results = page.items;
          _loading = false;
        });
      }
    } catch (e) {
      printLog('[ItemSearchSheet] _search failed: $e');
      if (mounted) {
        setState(() => _loading = false);
      }
    }
  }

  @override
  void initState() {
    super.initState();
    _search('');
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return Padding(
      padding: EdgeInsets.fromLTRB(
        HoomiSpacing.md,
        HoomiSpacing.lg,
        HoomiSpacing.md,
        MediaQuery.viewInsetsOf(context).bottom + HoomiSpacing.lg,
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            l10n.locationsItemSearchTitle,
            style: Theme.of(context).textTheme.titleLarge,
          ),
          const SizedBox(height: HoomiSpacing.sm),
          TextField(
            decoration: InputDecoration(
              hintText: l10n.locationsItemSearchHint,
              prefixIcon: const Icon(Icons.search),
              isDense: true,
              border: const OutlineInputBorder(),
            ),
            onChanged: _search,
          ),
          const SizedBox(height: HoomiSpacing.sm),
          if (_loading)
            const Padding(
              padding: EdgeInsets.symmetric(vertical: HoomiSpacing.md),
              child: LoadingView(),
            )
          else if (_results.isEmpty && _query.isNotEmpty)
            Padding(
              padding: const EdgeInsets.symmetric(vertical: HoomiSpacing.md),
              child: EmptyStateView(
                icon: Icons.search_off,
                title: l10n.locationsItemSearchEmpty,
              ),
            )
          else
            Flexible(
              child: ListView.builder(
                shrinkWrap: true,
                itemCount: _results.length,
                itemBuilder: (context, index) {
                  final item = _results[index];
                  return ListTile(
                    title: Text(item.name),
                    onTap: () {
                      Navigator.of(
                        context,
                      ).pop(ItemTreeNode(id: item.id, name: item.name));
                    },
                  );
                },
              ),
            ),
        ],
      ),
    );
  }
}
