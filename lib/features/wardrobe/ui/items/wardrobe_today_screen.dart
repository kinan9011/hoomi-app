// `/wardrobe/today` — the "at the closet" loop (Wave 5): one-tap wear log,
// move to laundry, snap a photo, without leaving the list. Owner-only
// actions (writes are `requireWardrobeOwner` server-side); members get the
// read-only list Phase 3 shipped. Glass redesign (Wave 10): glass rows with
// labelled HButtons; results show as glass toasts.
//
// `GET /wear/today` lists every active item, most-worn first. An item counts
// as worn today when its `last_worn` falls on the local day (or it was
// logged in this session and the reload has not landed yet).

import 'dart:async';

import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:image_picker/image_picker.dart';
import 'package:intl/intl.dart';

import '../../../../core/routing/app_router.dart';
import '../../../../core/theme/hoomi_glass.dart';
import '../../../../core/widgets/empty_state_view.dart';
import '../../../../core/widgets/error_view.dart';
import '../../../../core/widgets/glass/glass.dart';
import '../../../../core/widgets/loading_view.dart';
import '../../../../l10n/app_localizations.dart';
import '../../../shell/widgets/glass_top_bar.dart';
import '../../controllers/wardrobe_dashboard_controller.dart';
import '../../data/wardrobe_capabilities_provider.dart';
import '../../data/wardrobe_items_repository.dart';
import '../../data/wardrobe_offline_exceptions.dart';
import '../../models/wardrobe_core_models.dart';
import '../home/wardrobe_home_today.dart';

enum _WardrobeTodayStatus { loading, loaded, failure }

/// Wardrobe module hue (`HoomiModule.wardrobe`).
const double _wardrobeHue = 335;

class WardrobeTodayScreen extends ConsumerStatefulWidget {
  const WardrobeTodayScreen({super.key});

  @override
  ConsumerState<WardrobeTodayScreen> createState() =>
      _WardrobeTodayScreenState();
}

class _WardrobeTodayScreenState extends ConsumerState<WardrobeTodayScreen> {
  _WardrobeTodayStatus _status = _WardrobeTodayStatus.loading;
  List<WardrobeTodayItem> _items = const [];

  // Session-local "logged today" set — covers the gap until the reload
  // brings back the new `worn_today_count`.
  final Set<String> _loggedToday = <String>{};
  final Set<String> _busyItemIds = <String>{};

  WardrobeItemsRepository get _repository =>
      ref.read(wardrobeItemsRepositoryProvider);

  @override
  void initState() {
    super.initState();
    _load();
  }

  /// Shows the full-screen spinner only on the first load; pull-to-refresh
  /// and post-action reloads keep the list on screen.
  Future<void> _load() async {
    if (_items.isEmpty) {
      setState(() => _status = _WardrobeTodayStatus.loading);
    }
    try {
      final response = await _repository.fetchToday();
      if (!mounted) return;
      setState(() {
        _items = response.items;
        _status = _WardrobeTodayStatus.loaded;
      });
    } catch (_) {
      if (!mounted) return;
      if (_items.isEmpty) {
        setState(() => _status = _WardrobeTodayStatus.failure);
      } else {
        _toast(
          AppLocalizations.of(context)!.wardrobeTodayLoadError,
          error: true,
        );
      }
    }
  }

  bool _isWornToday(WardrobeTodayItem item) =>
      _loggedToday.contains(item.itemId) || item.isWornToday;

  /// Keeps the Wardrobe home's today's outfit / "worn today" count and the
  /// dashboard summary current (also after an offline-queued write).
  void _refreshDashboard() {
    ref.invalidate(wardrobeHomeTodayProvider);
    if (ref.exists(wardrobeDashboardControllerProvider)) {
      unawaited(
        ref.read(wardrobeDashboardControllerProvider.notifier).refresh(),
      );
    }
  }

  void _toast(String message, {bool error = false}) {
    if (!mounted) return;
    showHToast(
      context,
      message,
      icon: error ? Icons.error_outline_rounded : Icons.check_circle_rounded,
    );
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
      _toast(
        result.idempotent
            ? l10n.wardrobeDetailWearLogIdempotent
            : l10n.wardrobeDetailWearLogSuccess,
      );
      _refreshDashboard();
      unawaited(_load());
    } on WardrobeQueuedOfflineException {
      if (!mounted) return;
      setState(() {
        _loggedToday.add(itemId);
        _busyItemIds.remove(itemId);
      });
      _toast(l10n.wardrobeQueuedOffline);
      _refreshDashboard();
    } catch (_) {
      if (!mounted) return;
      setState(() => _busyItemIds.remove(itemId));
      _toast(l10n.wardrobeDetailWearLogError, error: true);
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
      _toast(l10n.wardrobeDetailMoveSuccess);
      _refreshDashboard();
      unawaited(_load());
    } on WardrobeQueuedOfflineException {
      if (!mounted) return;
      setState(() {
        _loggedToday.add(itemId);
        _busyItemIds.remove(itemId);
      });
      _toast(l10n.wardrobeQueuedOffline);
      _refreshDashboard();
    } catch (_) {
      if (!mounted) return;
      setState(() => _busyItemIds.remove(itemId));
      _toast(l10n.wardrobeDetailMoveError, error: true);
    }
  }

  Future<void> _snapPhoto(String itemId) async {
    final XFile? file;
    try {
      file = await ImagePicker().pickImage(
        source: ImageSource.camera,
        imageQuality: 85,
      );
    } catch (_) {
      // No camera (desktop/web) or permission denied.
      if (mounted) {
        _toast(
          AppLocalizations.of(context)!.wardrobeTodayCameraError,
          error: true,
        );
      }
      return;
    }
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
      _toast(l10n.wardrobeDetailPhotoUploadSuccess);
    } catch (_) {
      if (!mounted) return;
      setState(() => _busyItemIds.remove(itemId));
      _toast(l10n.wardrobeDetailPhotoUploadError, error: true);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final canManage = ref.watch(wardrobeCapabilitiesProvider).canManageItems;

    return Scaffold(
      backgroundColor: Colors.transparent,
      appBar: shellTopBar(context, title: l10n.wardrobeTodayAction),
      body: BackdropGroup(
        child: RefreshIndicator(
          onRefresh: _load,
          child: switch (_status) {
            _WardrobeTodayStatus.loading => _ScrollableFill(
              child: LoadingView(
                message: l10n.wardrobeTodayAction,
                semanticsLabel: l10n.wardrobeTodayAction,
              ),
            ),
            _WardrobeTodayStatus.failure => _ScrollableFill(
              child: ErrorView(
                message: l10n.wardrobeTodayLoadError,
                retryLabel: l10n.retry,
                onRetry: _load,
              ),
            ),
            // The list holds every item, so empty means an empty wardrobe.
            _WardrobeTodayStatus.loaded when _items.isEmpty => _ScrollableFill(
              child: EmptyStateView(
                icon: Icons.checkroom_outlined,
                title: l10n.wardrobeItemsEmptyTitle,
                subtitle: l10n.wardrobeItemsEmptyBody,
                actionLabel: canManage ? l10n.wardrobeAddItemAction : null,
                actionIcon: canManage ? Icons.add_rounded : null,
                onAction: canManage
                    ? () => context.push(Routes.wardrobeItemNew_)
                    : null,
              ),
            ),
            _WardrobeTodayStatus.loaded => Align(
              alignment: Alignment.topCenter,
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 840),
                child: ListView.separated(
                  physics: const AlwaysScrollableScrollPhysics(),
                  padding: const EdgeInsets.fromLTRB(16, 4, 16, 40),
                  itemCount: _items.length + 1,
                  separatorBuilder: (_, _) => const SizedBox(height: 10),
                  itemBuilder: (context, index) {
                    if (index == 0) {
                      return Padding(
                        padding: const EdgeInsetsDirectional.fromSTEB(
                          4,
                          0,
                          4,
                          4,
                        ),
                        child: Semantics(
                          liveRegion: true,
                          child: Text(
                            l10n.wardrobeTodayWornCountLabel(
                              _items.where(_isWornToday).length,
                            ),
                            style: hText(
                              context,
                              15,
                              weight: FontWeight.w700,
                              color: context.glass.inkSoft,
                            ),
                          ),
                        ),
                      );
                    }
                    final item = _items[index - 1];
                    return _TodayItemCard(
                      item: item,
                      canManage: canManage,
                      loggedToday: _isWornToday(item),
                      justLogged: _loggedToday.contains(item.itemId),
                      busy: _busyItemIds.contains(item.itemId),
                      onTap: () => context.push(
                        Routes.wardrobeItemDetail_(id: item.itemId),
                      ),
                      onWear: () => _logWear(item.itemId),
                      onLaundry: () => _moveToLaundry(item.itemId),
                      onSnapPhoto: () => _snapPhoto(item.itemId),
                    );
                  },
                ),
              ),
            ),
          },
        ),
      ),
    );
  }
}

/// Lets a non-list state (loading/error/empty) fill the viewport while
/// staying scrollable, so pull-to-refresh still works.
class _ScrollableFill extends StatelessWidget {
  const _ScrollableFill({required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) => SingleChildScrollView(
        physics: const AlwaysScrollableScrollPhysics(),
        child: ConstrainedBox(
          constraints: BoxConstraints(minHeight: constraints.maxHeight),
          child: Center(child: child),
        ),
      ),
    );
  }
}

class _TodayItemCard extends StatelessWidget {
  const _TodayItemCard({
    required this.item,
    required this.canManage,
    required this.loggedToday,
    required this.justLogged,
    required this.busy,
    required this.onTap,
    required this.onWear,
    required this.onLaundry,
    required this.onSnapPhoto,
  });

  final WardrobeTodayItem item;
  final bool canManage;
  final bool loggedToday;
  final bool justLogged;
  final bool busy;
  final VoidCallback onTap;
  final VoidCallback onWear;
  final VoidCallback onLaundry;
  final VoidCallback onSnapPhoto;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final g = context.glass;
    final locale = Localizations.localeOf(context).toString();

    return GlassCard(
      padding: const EdgeInsets.fromLTRB(14, 4, 14, 14),
      onTap: onTap,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          HRow(
            leading: const HThumb(
              icon: Icons.checkroom_outlined,
              hue: _wardrobeHue,
              size: 50,
            ),
            title: Text(item.name, maxLines: 1),
            subtitle: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(l10n.wardrobeTodayWornLifetimeCount(item.timesWorn)),
                if (item.lastWorn != null)
                  Text(
                    l10n.wardrobeTodayLastWorn(
                      DateFormat.yMMMd(
                        locale,
                      ).add_Hm().format(item.lastWorn!.toLocal()),
                    ),
                  ),
              ],
            ),
            trailing: busy
                ? const SizedBox.square(
                    dimension: 20,
                    child: CircularProgressIndicator(strokeWidth: 2),
                  )
                : loggedToday
                ? Icon(
                    Icons.check_circle,
                    color: g.ok.fg,
                    semanticLabel: l10n.wardrobeDetailWearLogSuccess,
                  )
                : null,
          ),
          if (canManage) ...[
            const SizedBox(height: 6),
            // Labelled actions (not bare icons) so first-time users know
            // what each does; Wrap keeps them readable on narrow screens.
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: [
                HButton(
                  icon: Icons.checkroom,
                  label: l10n.wardrobeTodayWearAction,
                  // Guards a double tap; a second wear later today is still
                  // possible from the item detail screen.
                  onPressed: (busy || justLogged) ? null : onWear,
                ),
                HButton.tonal(
                  icon: Icons.local_laundry_service_outlined,
                  label: l10n.wardrobeTodayLaundryAction,
                  onPressed: busy ? null : onLaundry,
                ),
                HButton.glass(
                  icon: Icons.camera_alt_outlined,
                  label: l10n.wardrobeTodaySnapPhotoAction,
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
