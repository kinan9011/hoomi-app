// `/wardrobe/today` — the "at the closet" loop (Wave 5): one-tap wear log,
// move to laundry, snap a photo, without leaving the list. Owner-only
// actions (writes are `requireWardrobeOwner` server-side); members get the
// read-only list Phase 3 shipped.

import 'dart:async';

import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:image_picker/image_picker.dart';
import 'package:intl/intl.dart';

import '../../../../core/routing/app_router.dart';
import '../../../../core/theme/hoomi_colors.dart';
import '../../../../core/theme/hoomi_spacing.dart';
import '../../../../core/widgets/empty_state_view.dart';
import '../../../../core/widgets/error_view.dart';
import '../../../../core/widgets/hoomi_card.dart';
import '../../../../core/widgets/loading_view.dart';
import '../../../../l10n/app_localizations.dart';
import '../../data/wardrobe_capabilities_provider.dart';
import '../../data/wardrobe_items_repository.dart';
import '../../data/wardrobe_offline_exceptions.dart';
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

  // Session-local "logged today" set — the backend has no per-item flag on
  // this list (see `fetchToday`'s doc comment), only a lifetime count.
  final Set<String> _loggedToday = <String>{};
  final Set<String> _busyItemIds = <String>{};

  WardrobeItemsRepository get _repository =>
      ref.read(wardrobeItemsRepositoryProvider);

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    setState(() => _status = _WardrobeTodayStatus.loading);
    try {
      final response = await _repository.fetchToday();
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

  void _showSnackbar(String message) {
    if (!mounted) return;
    ScaffoldMessenger.of(context)
      ..clearSnackBars()
      ..showSnackBar(SnackBar(content: Text(message)));
  }

  Future<void> _logWear(String itemId) async {
    if (_busyItemIds.contains(itemId)) return;
    setState(() => _busyItemIds.add(itemId));
    final l10n = AppLocalizations.of(context)!;
    try {
      final result = await _repository.logWear(
        itemId,
        const WardrobeWearRequest(),
      );
      if (!mounted) return;
      setState(() {
        _loggedToday.add(itemId);
        _busyItemIds.remove(itemId);
      });
      _showSnackbar(
        result.idempotent
            ? l10n.wardrobeDetailWearLogIdempotent
            : l10n.wardrobeDetailWearLogSuccess,
      );
    } on WardrobeQueuedOfflineException {
      if (!mounted) return;
      setState(() {
        _loggedToday.add(itemId);
        _busyItemIds.remove(itemId);
      });
      _showSnackbar(l10n.wardrobeQueuedOffline);
    } catch (_) {
      if (!mounted) return;
      setState(() => _busyItemIds.remove(itemId));
      _showSnackbar(l10n.wardrobeDetailWearLogError);
    }
  }

  /// A move to the laundry basket sets status `in_laundry` and logs a
  /// passive wear in the same backend transaction — covers both "mark
  /// dirty" and "wore it" in one tap.
  Future<void> _moveToLaundry(String itemId) async {
    if (_busyItemIds.contains(itemId)) return;
    setState(() => _busyItemIds.add(itemId));
    final l10n = AppLocalizations.of(context)!;
    try {
      await _repository.moveItem(
        itemId,
        const WardrobeMoveRequest(pseudoLocation: 'laundry_basket'),
      );
      if (!mounted) return;
      setState(() {
        _loggedToday.add(itemId);
        _busyItemIds.remove(itemId);
      });
      _showSnackbar(l10n.wardrobeDetailMoveSuccess);
      unawaited(_load());
    } on WardrobeQueuedOfflineException {
      if (!mounted) return;
      setState(() {
        _loggedToday.add(itemId);
        _busyItemIds.remove(itemId);
      });
      _showSnackbar(l10n.wardrobeQueuedOffline);
    } catch (_) {
      if (!mounted) return;
      setState(() => _busyItemIds.remove(itemId));
      _showSnackbar(l10n.wardrobeDetailMoveError);
    }
  }

  Future<void> _snapPhoto(String itemId) async {
    final file = await ImagePicker().pickImage(
      source: ImageSource.camera,
      imageQuality: 85,
    );
    if (file == null || !mounted) return;
    if (_busyItemIds.contains(itemId)) return;
    setState(() => _busyItemIds.add(itemId));
    final l10n = AppLocalizations.of(context)!;
    try {
      final bytes = await file.readAsBytes();
      if (!mounted) return;
      await _repository.uploadPhoto(
        itemId,
        FormData.fromMap({
          'file': MultipartFile.fromBytes(bytes, filename: file.name),
        }),
      );
      if (!mounted) return;
      setState(() => _busyItemIds.remove(itemId));
      _showSnackbar(l10n.wardrobeDetailPhotoUploadSuccess);
    } catch (_) {
      if (!mounted) return;
      setState(() => _busyItemIds.remove(itemId));
      _showSnackbar(l10n.wardrobeDetailPhotoUploadError);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final canManage = ref.watch(wardrobeCapabilitiesProvider).canManageItems;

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
            itemCount: _items.length + 1,
            separatorBuilder: (_, _) => const SizedBox(height: HoomiSpacing.sm),
            itemBuilder: (context, index) {
              if (index == 0) {
                return Padding(
                  padding: const EdgeInsets.only(bottom: HoomiSpacing.xs),
                  child: Text(
                    l10n.wardrobeTodayWornCountLabel(_loggedToday.length),
                    style: Theme.of(context).textTheme.labelLarge,
                  ),
                );
              }
              final item = _items[index - 1];
              return _TodayItemCard(
                item: item,
                canManage: canManage,
                loggedToday: _loggedToday.contains(item.itemId),
                busy: _busyItemIds.contains(item.itemId),
                onTap: () =>
                    context.push(Routes.wardrobeItemDetail_(id: item.itemId)),
                onWear: () => _logWear(item.itemId),
                onLaundry: () => _moveToLaundry(item.itemId),
                onSnapPhoto: () => _snapPhoto(item.itemId),
              );
            },
          ),
        },
      ),
    );
  }
}

class _TodayItemCard extends StatelessWidget {
  const _TodayItemCard({
    required this.item,
    required this.canManage,
    required this.loggedToday,
    required this.busy,
    required this.onTap,
    required this.onWear,
    required this.onLaundry,
    required this.onSnapPhoto,
  });

  final WardrobeTodayItem item;
  final bool canManage;
  final bool loggedToday;
  final bool busy;
  final VoidCallback onTap;
  final VoidCallback onWear;
  final VoidCallback onLaundry;
  final VoidCallback onSnapPhoto;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final theme = Theme.of(context);
    final colors = theme.extension<HoomiColors>()!;
    final locale = Localizations.localeOf(context).toString();

    return HoomiCard(
      onTap: onTap,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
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
                      l10n.wardrobeTodayWornLifetimeCount(item.timesWorn),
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
              if (busy)
                const SizedBox.square(
                  dimension: 20,
                  child: CircularProgressIndicator(strokeWidth: 2),
                )
              else if (loggedToday)
                Icon(Icons.check_circle, color: colors.success),
            ],
          ),
          if (canManage) ...[
            const SizedBox(height: HoomiSpacing.sm),
            Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                IconButton(
                  tooltip: l10n.wardrobeTodayWearAction,
                  icon: const Icon(Icons.checkroom),
                  onPressed: (busy || loggedToday) ? null : onWear,
                ),
                IconButton(
                  tooltip: l10n.wardrobeTodayLaundryAction,
                  icon: const Icon(Icons.local_laundry_service_outlined),
                  onPressed: busy ? null : onLaundry,
                ),
                IconButton(
                  tooltip: l10n.wardrobeTodaySnapPhotoAction,
                  icon: const Icon(Icons.camera_alt_outlined),
                  onPressed: busy ? null : onSnapPhoto,
                ),
              ],
            ),
          ],
        ],
      ),
    );
  }
}
