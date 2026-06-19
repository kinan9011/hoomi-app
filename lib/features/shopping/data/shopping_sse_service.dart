import 'dart:async';
import 'dart:convert';
import 'dart:math';
import 'dart:typed_data';

import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/api/dio_provider.dart';
import '../../../core/api/pantry_api_paths.dart';
import '../../../core/logging/logs.dart';
import '../models/shopping_models.dart';

// ─── Riverpod Providers ───────────────────────────────────────────────────────

/// Provides a [ShoppingSSEService] instance per [listId].
/// Automatically connects on creation and disposes on removal.
final shoppingSSEServiceProvider =
    Provider.autoDispose.family<ShoppingSSEService, String>((ref, listId) {
  final service =
      ShoppingSSEService(dio: ref.watch(dioProvider), listId: listId);
  service.connect();
  ref.onDispose(service.dispose);
  return service;
});

/// Exposes the SSE event stream per [listId] as a [StreamProvider].
final shoppingSSEProvider =
    StreamProvider.autoDispose.family<ShoppingSSEEvent, String>((ref, listId) {
  final service = ref.watch(shoppingSSEServiceProvider(listId));
  return service.events;
});

// ─── ShoppingSSEService ───────────────────────────────────────────────────────

/// Manages an HTTP SSE connection to the shopping list real-time endpoint.
///
/// Features:
/// - Connects to [PantryApiPaths.shoppingListSse] via Dio [ResponseType.stream].
/// - Parses `data:` lines from chunked SSE responses using a [StringBuffer]
///   accumulator to handle chunk boundaries that split mid-line.
/// - Auto-reconnects with exponential backoff capped at [_maxBackoffSeconds].
/// - Exposes a broadcast [Stream<ShoppingSSEEvent>] via [events].
///
/// T-56-03: JSON decode wrapped in try-catch; malformed lines are discarded.
/// T-56-04: Exponential backoff with [_intentionalClose] guard.
class ShoppingSSEService {
  ShoppingSSEService({required this.dio, required this.listId});

  /// Dio instance (provided by [dioProvider]; carries auth interceptor).
  final Dio dio;

  /// The shopping list ID to subscribe to.
  final String listId;

  static const int _maxBackoffSeconds = 60;

  final _controller = StreamController<ShoppingSSEEvent>.broadcast();

  bool _disposed = false;
  bool _intentionalClose = false;
  int _attempts = 0;
  Timer? _reconnectTimer;
  StreamSubscription<Uint8List>? _subscription;
  bool _connected = false;

  // ─── Public API ──────────────────────────────────────────────────────────────

  /// Whether the SSE stream is currently connected.
  bool get isConnected => _connected;

  /// Broadcast stream of typed [ShoppingSSEEvent] objects.
  Stream<ShoppingSSEEvent> get events => _controller.stream;

  // ─── Lifecycle ───────────────────────────────────────────────────────────────

  /// Connect (or reconnect) to the SSE endpoint.
  void connect() {
    if (_disposed) return;

    _intentionalClose = false;
    _subscription?.cancel();
    _reconnectTimer?.cancel();

    _doConnect();
  }

  /// Gracefully disconnect, cancelling any pending reconnection.
  void disconnect() {
    _intentionalClose = true;
    _reconnectTimer?.cancel();
    _subscription?.cancel();
    _subscription = null;
    _connected = false;
  }

  /// Release all resources. The service cannot be used after dispose.
  void dispose() {
    _disposed = true;
    disconnect();
    _controller.close();
  }

  // ─── Internal ────────────────────────────────────────────────────────────────

  Future<void> _doConnect() async {
    if (_disposed) return;

    // StringBuffer declared here so it resets on every reconnect attempt.
    final buffer = StringBuffer();

    try {
      final response = await dio.get<ResponseBody>(
        PantryApiPaths.shoppingListSse(listId),
        options: Options(
          responseType: ResponseType.stream,
          headers: {
            'Accept': 'text/event-stream',
            'Cache-Control': 'no-cache',
          },
        ),
      );

      _connected = true;
      _attempts = 0;
      printLog('[ShoppingSSEService] connected to list $listId');

      _subscription = response.data!.stream.cast<Uint8List>().listen(
        (Uint8List chunk) {
          // Append decoded chunk to buffer.
          buffer.write(utf8.decode(chunk, allowMalformed: true));

          // Split on newlines; keep incomplete trailing segment in buffer.
          final raw = buffer.toString();
          final lines = raw.split('\n');

          // If content does not end with '\n' the last element is incomplete.
          final incomplete = raw.endsWith('\n') ? '' : lines.removeLast();

          // Clear buffer and re-seed with the incomplete fragment.
          buffer.clear();
          if (incomplete.isNotEmpty) {
            buffer.write(incomplete);
          }

          for (final line in lines) {
            _processLine(line.trimRight());
          }
        },
        onError: (Object error) {
          _connected = false;
          printError(error, null, '[ShoppingSSEService] stream error');
          if (!_intentionalClose) {
            _scheduleReconnect();
          }
        },
        onDone: () {
          _connected = false;
          if (!_intentionalClose && !_disposed) {
            _scheduleReconnect();
          }
        },
        cancelOnError: true,
      );
    } on DioException catch (e) {
      _connected = false;
      printError(e, e.stackTrace, '[ShoppingSSEService] connection error');
      if (!_intentionalClose && !_disposed) {
        _scheduleReconnect();
      }
    }
  }

  /// Parse a single SSE line and emit a [ShoppingSSEEvent] if valid.
  /// T-56-03: Malformed JSON is caught, logged, and discarded.
  void _processLine(String line) {
    if (!line.startsWith('data:')) return;

    final payload = line.substring(5).trim();
    if (payload.isEmpty) return;

    try {
      final json = jsonDecode(payload) as Map<String, dynamic>;
      final event = ShoppingSSEEvent.fromJson(json);
      _controller.add(event);
    } catch (e) {
      printLog('[ShoppingSSEService] failed to parse SSE line: $e');
    }
  }

  /// Schedule a reconnect with exponential backoff.
  /// T-56-04: Delay = min(2^attempts, 60) seconds; [_intentionalClose] guard.
  void _scheduleReconnect() {
    if (_disposed) return;

    _reconnectTimer?.cancel();

    final delaySec = min(pow(2, _attempts).toInt(), _maxBackoffSeconds);
    _attempts++;
    printLog(
      '[ShoppingSSEService] reconnect in ${delaySec}s (attempt $_attempts)',
    );

    _reconnectTimer = Timer(Duration(seconds: delaySec), _doConnect);
  }
}
