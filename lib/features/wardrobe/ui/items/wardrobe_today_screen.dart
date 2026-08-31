// `/wardrobe/today` — today's wear count/list (Phase 3, task 8).

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';

import '../../../../core/routing/app_router.dart';
import '../../../../core/theme/hoomi_colors.dart';
import '../../../../core/theme/hoomi_spacing.dart';
import '../../../../core/widgets/empty_state_view.dart';
import '../../../../core/widgets/error_view.dart';
import '../../../../core/widgets/hoomi_card.dart';
import '../../../../core/widgets/loading_view.dart';
import '../../../../l10n/app_localizations.dart';
import '../../data/wardrobe_items_repository.dart';
import '../../models/wardrobe_core_models.dart';

enum _WardrobeTodayStatus { loading, loaded, failure }

class WardrobeTodayScreen extends ConsumerStatefulWidget {
  const WardrobeTodayScreen({super.key});

  @override
  ConsumerState<WardrobeTodayScreen> createState() =>
      _WardrobeTodayScreenState();
}

class _WardrobeTodayScreenState extends ConsumerState<WardrobeTodayScreen> {
  _WardrobeTodayStatus _status = _WardrobeTodayStatus.loading;
  List<WardrobeTodayItem> _items = const [];

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    setState(() => _status = _WardrobeTodayStatus.loading);
    try {
      final response = await ref
          .read(wardrobeItemsRepositoryProvider)
          .fetchToday();
      if (!mounted) return;
      setState(() {
        _items = response.items;
        _status = _WardrobeTodayStatus.loaded;
      });
    } catch (_) {
      if (!mounted) return;
      setState(() => _status = _WardrobeTodayStatus.failure);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;

    return Scaffold(
      appBar: AppBar(title: Text(l10n.wardrobeTodayAction)),
      body: RefreshIndicator(
        onRefresh: _load,
        child: switch (_status) {
          _WardrobeTodayStatus.loading => LoadingView(
            message: l10n.wardrobeTodayAction,
            semanticsLabel: l10n.wardrobeTodayAction,
          ),
          _WardrobeTodayStatus.failure => ErrorView(
            message: l10n.wardrobeTodayLoadError,
            retryLabel: l10n.retry,
            onRetry: _load,
          ),
          _WardrobeTodayStatus.loaded when _items.isEmpty => EmptyStateView(
            icon: Icons.today_outlined,
            title: l10n.wardrobeTodayEmptyTitle,
            subtitle: l10n.wardrobeTodayEmptyBody,
          ),
          _WardrobeTodayStatus.loaded => ListView.separated(
            physics: const AlwaysScrollableScrollPhysics(),
            padding: const EdgeInsets.all(HoomiSpacing.md),
            itemCount: _items.length,
            separatorBuilder: (_, _) => const SizedBox(height: HoomiSpacing.sm),
            itemBuilder: (context, index) {
              final item = _items[index];
              return _TodayItemCard(
                item: item,
                onTap: () =>
                    context.push(Routes.wardrobeItemDetail_(id: item.itemId)),
              );
            },
          ),
        },
      ),
    );
  }
}

class _TodayItemCard extends StatelessWidget {
  const _TodayItemCard({required this.item, required this.onTap});

  final WardrobeTodayItem item;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final theme = Theme.of(context);
    final colors = theme.extension<HoomiColors>()!;
    final locale = Localizations.localeOf(context).toString();

    return HoomiCard(
      onTap: onTap,
      child: Row(
        children: [
          Icon(Icons.checkroom_outlined, color: colors.accentDeep),
          const SizedBox(width: HoomiSpacing.md),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  item.name,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: theme.textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.w700,
                  ),
                ),
                Text(
                  l10n.wardrobeDetailWearTodayCount(item.timesWorn),
                  style: theme.textTheme.bodySmall?.copyWith(
                    color: colors.inkSoft,
                  ),
                ),
                if (item.lastWorn != null)
                  Text(
                    l10n.wardrobeTodayLastWorn(
                      DateFormat.yMMMd(
                        locale,
                      ).add_Hm().format(item.lastWorn!.toLocal()),
                    ),
                    style: theme.textTheme.bodySmall?.copyWith(
                      color: colors.inkSoft,
                    ),
                  ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
