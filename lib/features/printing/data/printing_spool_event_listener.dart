import 'dart:async';

import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/logging/logs.dart';
import '../../../core/websocket/websocket_event.dart';
import '../../../core/websocket/websocket_provider.dart';

/// Phase 92: surfaces server-pushed `printing.spool.low` and
/// `printing.spool.empty` events as local notifications.
///
/// The provider is side-effecting: as long as something watches it
/// (the adaptive shell does), it subscribes to the WS event stream and
/// shows a local notification for each spool event. Notification copy
/// uses the server-supplied `filamentName` + `percentRemaining`; titles
/// are short English labels because the listener has no BuildContext
/// to resolve localized strings from. The server's `filamentName` is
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
          android: AndroidInitializationSettings('@mipmap/ic_launcher'),
          iOS: DarwinInitializationSettings(
            requestAlertPermission: false,
            requestBadgePermission: false,
            requestSoundPermission: false,
          ),
        ),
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
    );
  }

  Future<void> _onSpoolLow(WsEventPrintingSpoolLow e) async {
    final pct = e.percentRemaining.toStringAsFixed(0);
    await _show(
      id: _idFor(e.spoolId, kind: 0),
      title: 'Spool low',
      body: '${e.filamentName}: $pct% remaining',
    );
  }

  Future<void> _onSpoolEmpty(WsEventPrintingSpoolEmpty e) async {
    await _show(
      id: _idFor(e.spoolId, kind: 1),
      title: 'Spool empty',
      body: '${e.filamentName} is empty',
    );
  }

  /// Phase 151: detect auto-archive transition and forward to the snackbar
  /// handler if one is registered. Fires only when:
  ///   previousAutoArchived=false AND autoArchived=true AND autoArchiveEmpty=true
  void _onSpoolUpdated(WsEventPrintingSpoolUpdated e) {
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
        payload: null,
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
