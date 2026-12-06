import 'dart:async';
import 'dart:ui';

import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/logging/logs.dart';
import '../../../core/notifications/notification_service.dart';
import '../../../core/routing/generated/manifest.dart';
import '../../../core/websocket/websocket_event.dart';
import '../../../core/websocket/websocket_provider.dart';
import '../../../l10n/app_localizations.dart';
import '../../settings/data/locale_notifier.dart';
import 'printing_attention_controller.dart';
import 'printing_filaments_controller.dart';
import 'printing_label_presets_controller.dart';
import 'printing_manufacturers_controller.dart';
import 'printing_printers_controller.dart';
import 'printing_settings_controller.dart';
import 'printing_spool_detail_controller.dart';
import 'printing_spools_controller.dart';

/// Phase 92: surfaces server-pushed `printing.spool.low` and
/// `printing.spool.empty` events as local notifications.
///
/// The provider is side-effecting: as long as something watches it
/// (the adaptive shell does), it subscribes to the WS event stream and
/// shows a local notification for each spool event. Notification copy
/// uses the server-supplied `filamentName` + `percentRemaining`, localized
/// via the user's chosen language (no BuildContext here). The server's `filamentName` is
/// the spool's display name as the user entered it (divergences.md:
/// computed once per event, stable for the spool's lifetime).
///
/// Phase 151: also handles `printing.spool.updated` events. When the
/// server signals that a spool flipped to `autoArchived=true` while the
/// group's `autoArchiveEmpty` setting is true, the event payload is
/// forwarded to a registered snackbar handler so the UI can surface a
/// localized confirmation. The handler is registered by the printing
/// dashboard screen via [printingAutoArchiveSnackbarHandler] — we
/// dispatch through a top-level function pointer to keep this listener
/// free of widget dependencies (no BuildContext available here).
///
/// Phase 154: extends the handler map to cover all 16 new durable
/// printing.* topics from backend v1.3 § DOC-02 (filament, manufacturer,
/// spool, printer, settings, label-preset CRUD). The class name
/// historically named "spool" but it is now the printing-feature WS
/// listener; the public provider name is unchanged to avoid churn.
/// Each new topic invalidates the matching Riverpod list/detail
/// provider — controllers' own auto-load covers the refetch.
class PrintingSpoolEventState {
  const PrintingSpoolEventState({this.initialized = false});
  final bool initialized;
}

/// Top-level handler invoked when an auto-archive transition is detected.
/// Set by the printing dashboard when it builds (it owns the
/// ScaffoldMessenger). The handler receives the spool name so it can
/// localize the snackbar text via `AppLocalizations`.
typedef AutoArchiveSnackbarHandler = void Function(String spoolName);

AutoArchiveSnackbarHandler? printingAutoArchiveSnackbarHandler;

class PrintingSpoolEventListener
    extends StateNotifier<PrintingSpoolEventState> {
  PrintingSpoolEventListener(this._ref)
    : super(const PrintingSpoolEventState()) {
    _plugin = FlutterLocalNotificationsPlugin();
    _init();
    _sub = _ref.listen<AsyncValue<WsEvent>>(
      wsEventStreamProvider,
      (_, next) => next.whenData(_onEvent),
      fireImmediately: true,
    );
  }

  final Ref _ref;
  late final FlutterLocalNotificationsPlugin _plugin;
  ProviderSubscription<AsyncValue<WsEvent>>? _sub;

  static const _channel = AndroidNotificationChannel(
    'printing_spool_events',
    'Printing spool alerts',
    description: 'Low-stock and empty-spool alerts from the 3D Printing module',
    importance: Importance.high,
  );

  Future<void> _init() async {
    try {
      await _plugin.initialize(
        settings: const InitializationSettings(
          android: AndroidInitializationSettings('ic_stat_hoomi'),
          iOS: DarwinInitializationSettings(
            requestAlertPermission: false,
            requestBadgePermission: false,
            requestSoundPermission: false,
          ),
        ),
        // Without this a tap on our local notification goes nowhere. Same
        // handler (and route validation) as the app's other notifications.
        onDidReceiveNotificationResponse: (response) => NotificationService
            .instance
            .handleNotificationTap(response.payload),
      );
      await _plugin
          .resolvePlatformSpecificImplementation<
            AndroidFlutterLocalNotificationsPlugin
          >()
          ?.createNotificationChannel(_channel);
      state = const PrintingSpoolEventState(initialized: true);
    } catch (e) {
      printLog('[PrintingSpoolEventListener] init failed: $e');
    }
  }

  void _onEvent(WsEvent event) {
    event.mapOrNull(
      printingSpoolLow: _onSpoolLow,
      printingSpoolEmpty: _onSpoolEmpty,
      printingSpoolUpdated: _onSpoolUpdated,
      printingUsageReview: _onUsageReview,
      // Phase 154: 16 new durable topics invalidate their matching
      // Riverpod providers. Controllers handle the actual refetch via
      // their auto-load factories (printing_*_controller.dart providers
      // chain `..load()` / `..refresh()` on construction).
      printingFilamentCreated: (_) =>
          _ref.invalidate(printingFilamentsControllerProvider),
      printingFilamentUpdated: (_) =>
          _ref.invalidate(printingFilamentsControllerProvider),
      printingFilamentDeleted: (_) =>
          _ref.invalidate(printingFilamentsControllerProvider),
      printingManufacturerCreated: (_) =>
          _ref.invalidate(printingManufacturersControllerProvider),
      printingManufacturerUpdated: (_) =>
          _ref.invalidate(printingManufacturersControllerProvider),
      printingManufacturerDeleted: (_) =>
          _ref.invalidate(printingManufacturersControllerProvider),
      printingSpoolCreated: (_) => _reloadSpools(),
      printingSpoolDeleted: (_) => _reloadSpools(),
      printingSpoolBatch: _onSpoolBatch,
      printingPrinterCreated: (_) =>
          _ref.invalidate(printingPrintersControllerProvider),
      printingPrinterUpdated: (_) =>
          _ref.invalidate(printingPrintersControllerProvider),
      printingPrinterDeleted: (_) =>
          _ref.invalidate(printingPrintersControllerProvider),
      printingSettingsUpdated: (_) =>
          _ref.invalidate(printingSettingsControllerProvider),
      printingLabelPresetCreated: (_) =>
          _ref.invalidate(printingLabelPresetsControllerProvider),
      printingLabelPresetUpdated: (_) =>
          _ref.invalidate(printingLabelPresetsControllerProvider),
      printingLabelPresetDeleted: (_) =>
          _ref.invalidate(printingLabelPresetsControllerProvider),
    );
  }

  /// Aggregate handler for `printing.spool.batch`. One list invalidation +
  /// one invalidation per detail-family id, regardless of `action`. The
  /// action field is server-tagged for traceability; the local cache diff
  /// is reconstructed on next read by the controller's auto-load.
  void _onSpoolBatch(WsEventPrintingSpoolBatch e) {
    _reloadSpools();
    for (final id in e.ids) {
      _ref.invalidate(printingSpoolDetailControllerProvider(id));
    }
  }

  /// The user's chosen language, else the device language, else English.
  AppLocalizations get _l10n {
    final code =
        (_ref.read(localeNotifierProvider) ??
                PlatformDispatcher.instance.locale)
            .languageCode;
    final supported = AppLocalizations.supportedLocales.any(
      (l) => l.languageCode == code,
    );
    return lookupAppLocalizations(Locale(supported ? code : 'en'));
  }

  Future<void> _onSpoolLow(WsEventPrintingSpoolLow e) async {
    final l10n = _l10n;
    await _show(
      id: _idFor(e.spoolId, kind: 0),
      title: l10n.printingNotifSpoolLowTitle,
      body: l10n.printingNotifSpoolLowBody(
        e.filamentName,
        e.percentRemaining.toStringAsFixed(0),
      ),
    );
  }

  Future<void> _onSpoolEmpty(WsEventPrintingSpoolEmpty e) async {
    final l10n = _l10n;
    await _show(
      id: _idFor(e.spoolId, kind: 1),
      title: l10n.printingNotifSpoolEmptyTitle,
      body: l10n.printingNotifSpoolEmptyBody(e.filamentName),
    );
  }

  /// A print needs the user: refresh the attention lists and tell them. For
  /// `review` the server already charged a spool, so its numbers moved too.
  Future<void> _onUsageReview(WsEventPrintingUsageReview e) async {
    _ref.invalidate(printingAttentionProvider);
    if (e.kind == 'review') _reloadSpools();
    final l10n = _l10n;
    await _show(
      id: _idFor('${e.printerId}|${e.jobName}', kind: 2),
      title: l10n.printingNotifUsageReviewTitle,
      body: l10n.printingNotifUsageReviewBody(
        e.printerName,
        e.jobName,
        e.reason,
      ),
      payload: Routes.printingAttention_,
    );
  }

  /// Reloads the spool list in place. Invalidating it would rebuild the
  /// controller and drop the user's search, archived and type filters.
  void _reloadSpools() {
    if (_ref.exists(printingSpoolsControllerProvider)) {
      unawaited(_ref.read(printingSpoolsControllerProvider.notifier).load());
    }
  }

  /// Phase 151: detect auto-archive transition and forward to the snackbar
  /// handler if one is registered. Fires only when:
  ///   previousAutoArchived=false AND autoArchived=true AND autoArchiveEmpty=true
  ///
  /// Also refreshes the list and an open detail screen: this is the event
  /// for weight changes made elsewhere (printer auto-tracking, other users).
  void _onSpoolUpdated(WsEventPrintingSpoolUpdated e) {
    _reloadSpools();
    final detail = printingSpoolDetailControllerProvider(e.spoolId);
    if (_ref.exists(detail)) unawaited(_ref.read(detail.notifier).refresh());
    if (e.previousAutoArchived || !e.autoArchived || !e.autoArchiveEmpty) {
      return;
    }
    final handler = printingAutoArchiveSnackbarHandler;
    if (handler == null) return;
    handler(e.filamentName);
  }

  int _idFor(String spoolId, {required int kind}) {
    return (spoolId.hashCode * 31 + kind) & 0x7fffffff;
  }

  Future<void> _show({
    required int id,
    required String title,
    required String body,
    String? payload,
  }) async {
    try {
      await _plugin.show(
        id: id,
        title: title,
        body: body,
        notificationDetails: const NotificationDetails(
          android: AndroidNotificationDetails(
            'printing_spool_events',
            'Printing spool alerts',
            channelDescription:
                'Low-stock and empty-spool alerts from the 3D Printing module',
            importance: Importance.high,
            priority: Priority.high,
          ),
          iOS: DarwinNotificationDetails(),
        ),
        payload: payload,
      );
    } catch (e) {
      printLog('[PrintingSpoolEventListener] show failed: $e');
    }
  }

  @override
  void dispose() {
    _sub?.close();
    super.dispose();
  }
}

/// Side-effecting provider. Watching it (or `ref.read`ing it) keeps the
/// subscription alive for the life of the watcher.
final printingSpoolEventListenerProvider =
    StateNotifierProvider<PrintingSpoolEventListener, PrintingSpoolEventState>((
      ref,
    ) {
      return PrintingSpoolEventListener(ref);
    });
