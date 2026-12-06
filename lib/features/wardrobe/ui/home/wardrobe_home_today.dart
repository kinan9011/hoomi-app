// "Today's outfit" card on the Wardrobe home (`hoomi-screens3.jsx:244-248`).
//
// The suggestion is the first three pieces of `GET /wear/today` (the
// existing daily list, most-worn first — the same request the Today screen
// makes). "Wear this" logs a wear for each piece not yet worn today, the same
// call as the Today screen's "Wore it". The API has no re-suggest call, so
// the design's "Another idea" is omitted (D8).

import 'dart:async';

import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/routing/app_router.dart';
import '../../../../core/theme/hoomi_glass.dart';
import '../../../../core/websocket/websocket_event.dart';
import '../../../../core/widgets/glass/glass.dart';
import '../../../../l10n/app_localizations.dart';
import '../../../settings/controllers/active_group_notifier.dart';
import '../../controllers/wardrobe_dashboard_controller.dart';
import '../../controllers/wardrobe_item_covers_provider.dart';
import '../../controllers/wardrobe_items_controller.dart';
import '../../controllers/wardrobe_ws_reload.dart';
import '../../data/wardrobe_capabilities_provider.dart';
import '../../data/wardrobe_items_repository.dart';
import '../../data/wardrobe_offline_exceptions.dart';
import '../../models/wardrobe_core_models.dart';
import '../items/widgets/wardrobe_item_card.dart';

/// Read-only `GET /wear/today` for the home: today's outfit, the worn-today
/// count and each tile's "Worn N×". Rebuilds on a collection switch and
/// reloads when another device logs a wear (`item.mutation`).
final wardrobeHomeTodayProvider =
    FutureProvider.autoDispose<WardrobeTodayResponse>((ref) {
      ref.watch(activeGroupIdProvider.select((id) => id));
      final cancelToken = CancelToken();
      ref.onDispose(cancelToken.cancel);
      wardrobeReloadOnEvents(
        ref,
        (e) => e is WsEventItemUpdated,
        ref.invalidateSelf,
      );
      return ref
          .watch(wardrobeItemsRepositoryProvider)
          .fetchToday(cancelToken: cancelToken);
    });

/// Opens [location] from the Wardrobe home and reloads today's data when the
/// user comes back, so wears logged further down (Today, item detail,
/// calendar…) show on the card and "Wear this" can't log them twice.
Future<void> pushFromWardrobeHome(
  BuildContext context,
  WidgetRef ref,
  String location,
) async {
  await context.push(location);
  if (context.mounted) ref.invalidate(wardrobeHomeTodayProvider);
}

/// How many pieces make today's outfit.
const int kWardrobeOutfitSize = 3;

/// Logs a wear for each piece of [outfit] not yet worn today (the Today
/// screen's "Wore it" call), toasts the outcome and reloads today's data.
/// Shared by the Wardrobe home card and the Home "Today's outfit" widget.
Future<void> logOutfitWear(
  WidgetRef ref,
  BuildContext context,
  List<WardrobeTodayItem> outfit,
) async {
  final l10n = AppLocalizations.of(context)!;
  final repository = ref.read(wardrobeItemsRepositoryProvider);
  var queued = false;
  var failed = false;
  for (final item in outfit.where((i) => !i.isWornToday)) {
    try {
      await repository.logWear(item.itemId, const WardrobeWearRequest());
    } on WardrobeQueuedOfflineException {
      queued = true;
    } catch (_) {
      failed = true;
    }
  }
  if (!context.mounted) return;
  showHToast(
    context,
    failed
        ? l10n.wardrobeDetailWearLogError
        : queued
        ? l10n.wardrobeQueuedOffline
        : l10n.wardrobeHomeWearThisDone,
    icon: failed ? Icons.error_outline_rounded : Icons.check_circle_rounded,
  );
  ref.invalidate(wardrobeHomeTodayProvider);
  if (ref.exists(wardrobeDashboardControllerProvider)) {
    unawaited(ref.read(wardrobeDashboardControllerProvider.notifier).refresh());
  }
}

class WardrobeTodayOutfitSection extends ConsumerStatefulWidget {
  const WardrobeTodayOutfitSection({super.key});

  @override
  ConsumerState<WardrobeTodayOutfitSection> createState() =>
      _WardrobeTodayOutfitSectionState();
}

class _WardrobeTodayOutfitSectionState
    extends ConsumerState<WardrobeTodayOutfitSection> {
  bool _busy = false;

  Future<void> _wear(List<WardrobeTodayItem> outfit) async {
    setState(() => _busy = true);
    await logOutfitWear(ref, context, outfit);
    if (mounted) setState(() => _busy = false);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final g = context.glass;
    final today = ref.watch(wardrobeHomeTodayProvider);
    final canManage = ref.watch(
      wardrobeCapabilitiesProvider.select((c) => c.canManageItems),
    );

    if (today.hasError && !today.hasValue) {
      return Padding(
        padding: const EdgeInsets.only(top: 16),
        child: GlassCard(
          padding: const EdgeInsetsDirectional.fromSTEB(16, 8, 8, 8),
          child: Row(
            children: [
              Icon(Icons.error_outline_rounded, color: g.danger.fg),
              const SizedBox(width: 10),
              Expanded(
                child: Text(
                  l10n.wardrobeDashboardLoadError,
                  style: hText(context, 14.5, weight: FontWeight.w600),
                ),
              ),
              TextButton(
                onPressed: () => ref.invalidate(wardrobeHomeTodayProvider),
                child: Text(l10n.retry),
              ),
            ],
          ),
        ),
      );
    }
    final response = today.valueOrNull;
    // Loading, or an empty wardrobe (the list's empty state says so).
    if (response == null || response.items.isEmpty) {
      return const SizedBox.shrink();
    }

    final outfit = response.items.take(kWardrobeOutfitSize).toList();
    final allWorn = outfit.every((i) => i.isWornToday);
    final itemsById = {
      for (final item in ref.watch(wardrobeItemsControllerProvider).items)
        item.id: item,
    };
    final covers =
        ref.watch(wardrobeItemCoversProvider).valueOrNull ??
        const <String, String>{};

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        SecTitle(
          title: l10n.wardrobeHomeTodaysOutfit,
          actionLabel: l10n.wardrobeTodayWornCountLabel(
            response.wornTodayTotal,
          ),
          onAction: () =>
              pushFromWardrobeHome(context, ref, Routes.wardrobeToday_),
        ),
        GlassCard(
          padding: const EdgeInsets.all(14),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  for (var i = 0; i < kWardrobeOutfitSize; i++) ...[
                    if (i > 0) const SizedBox(width: 8),
                    Expanded(
                      child: i < outfit.length
                          ? _OutfitTile(
                              item: outfit[i],
                              source: itemsById[outfit[i].itemId],
                              coverUrl: covers[outfit[i].itemId],
                              onTap: () => pushFromWardrobeHome(
                                context,
                                ref,
                                Routes.wardrobeItemDetail_(
                                  id: outfit[i].itemId,
                                ),
                              ),
                            )
                          : const SizedBox.shrink(),
                    ),
                  ],
                ],
              ),
              if (canManage) ...[
                const SizedBox(height: 12),
                allWorn
                    ? HButton.tonal(
                        icon: Icons.check_rounded,
                        label: l10n.wardrobeHomeOutfitWornToday,
                        full: true,
                      )
                    : HButton(
                        icon: Icons.check_rounded,
                        label: l10n.wardrobeHomeWearThis,
                        full: true,
                        loading: _busy,
                        onPressed: _busy ? null : () => _wear(outfit),
                      ),
              ],
            ],
          ),
        ),
      ],
    );
  }
}

class _OutfitTile extends StatelessWidget {
  const _OutfitTile({
    required this.item,
    this.source,
    this.coverUrl,
    required this.onTap,
  });

  final WardrobeTodayItem item;
  final WardrobeItem? source;
  final String? coverUrl;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      button: true,
      label: item.name,
      excludeSemantics: true,
      child: Pressable(
        onTap: onTap,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            WardrobeCoverImage(
              coverUrl: coverUrl,
              height: 96,
              fallback: WardrobeSwatch(
                color: source?.attributes.primaryColor,
                wardrobeType: source?.attributes.wardrobeType,
                height: 96,
              ),
            ),
            const SizedBox(height: 6),
            Text(
              item.name,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
              style: hText(context, 13, weight: FontWeight.w700),
            ),
          ],
        ),
      ),
    );
  }
}
