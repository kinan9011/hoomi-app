import 'dart:async';
import 'dart:convert';
import 'dart:math';

import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/api/dio_provider.dart';
import '../../../core/api/pantry_api_paths.dart';
import '../../../core/logging/logs.dart';
import '../../../core/pantry/pantry_enums.dart';
import '../models/shopping_models.dart';

// ─── Riverpod Providers ───────────────────────────────────────────────────────

/// Provides a [ShoppingSSEService] instance per [listId].
/// Automatically connects on creation and disposes on removal.
final shoppingSSEServiceProvider = Provider.autoDispose
    .family<ShoppingSSEService, String>((ref, listId) {
      final service = ShoppingSSEService(
        dio: ref.watch(dioProvider),
        listId: listId,
        readActiveToken: () async => ref.read(activeAuthTokenProvider),
      );
      service.connect();
      ref.onDispose(service.dispose);
      return service;
    });

/// Exposes the SSE event stream per [listId] as a [StreamProvider].
final shoppingSSEProvider = StreamProvider.autoDispose
    .family<ShoppingSSEEvent, String>((ref, listId) {
      final service = ref.watch(shoppingSSEServiceProvider(listId));
      return service.events;
    });

// ─── ShoppingSSEService ───────────────────────────────────────────────────────

/// Manages an HTTP SSE connection to the shopping list real-time endpoint.
///
/// Authentication flow (`v1_ctrl_sse_token.go`):
///   1. POST /api/v1/sse/token with the normal session JWT → 64-char hex
///      token, 5-minute TTL, **single use**: the server deletes it the moment
///      the stream request presents it. The POST is an ordinary session
///      request, so an expired JWT is refreshed by the AuthInterceptor.
///   2. GET /api/v1/shopping/lists/{id}/sse?access_token={hex} via Dio
///      [ResponseType.stream], tagged `__sseStream` so a 401 on the stream
///      never triggers the session refresh/logout path.
///   3. Every (re)connect fetches a fresh token. A 401 on the stream is
///      retried once quickly; repeated 401s fall back to normal backoff.
///
/// Auto-reconnect: exponential backoff capped at [_maxBackoffSeconds].
class ShoppingSSEService {
  ShoppingSSEService({
    required this.dio,
    required this.listId,
    required this.readActiveToken,
  });

  /// Dio instance (provided by [dioProvider]; carries auth interceptor).
  final Dio dio;

  /// The shopping list ID to subscribe to.
  final String listId;

  /// Resolves the current user JWT (unused, kept for test stability).
  final Future<String?> Function() readActiveToken;

  static const int _maxBackoffSeconds = 60;

  /// The server writes `: ping` after 30s without events. Dio's default
  /// receive timeout (also 30s) applies between stream chunks and would race
  /// that ping, dropping every quiet connection; allow two missed pings
  /// before treating the stream as dead.
  static const Duration _streamIdleTimeout = Duration(seconds: 75);

  final _controller = StreamController<ShoppingSSEEvent>.broadcast();

  bool _disposed = false;
  bool _intentionalClose = false;
  int _attempts = 0;
  bool _authRetried = false;
  Timer? _reconnectTimer;
  StreamSubscription<String>? _subscription;
  CancelToken? _connectCancel;
  bool _connected = false;

  /// Bumped on every connect/disconnect. An attempt that resumes after an
  /// `await` with a stale generation was superseded and must not touch state.
  int _generation = 0;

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
    _teardown();
    _doConnect();
  }

  /// Gracefully disconnect, cancelling any pending reconnection.
  void disconnect() {
    _intentionalClose = true;
    _teardown();
  }

  /// Release all resources. The service cannot be used after dispose.
  void dispose() {
    _disposed = true;
    disconnect();
    _controller.close();
  }

  // ─── Internal ────────────────────────────────────────────────────────────────

  void _teardown() {
    _generation++;
    _reconnectTimer?.cancel();
    _reconnectTimer = null;
    _connectCancel?.cancel();
    _connectCancel = null;
    _subscription?.cancel();
    _subscription = null;
    _connected = false;
  }

  bool _isCurrent(int generation) =>
      !_disposed && !_intentionalClose && generation == _generation;

  void _emit(ShoppingSSEEvent event) {
    if (!_controller.isClosed) _controller.add(event);
  }

  /// Fetches a fresh single-use token via POST /api/v1/sse/token. Returns
  /// null on failure (caller falls through to backoff reconnect).
  Future<String?> _fetchSseToken(CancelToken cancelToken) async {
    try {
      final response = await dio.post<Map<String, dynamic>>(
        PantryApiPaths.sseToken,
        cancelToken: cancelToken,
      );
      final token = response.data?['token'];
      return token is String && token.isNotEmpty ? token : null;
    } on DioException catch (e) {
      if (e.type != DioExceptionType.cancel) {
        printError(e, e.stackTrace, '[ShoppingSSEService] /sse/token failed');
      }
      return null;
    }
  }

  Future<void> _doConnect() async {
    if (_disposed || _intentionalClose) return;
    final generation = ++_generation;
    final cancelToken = CancelToken();
    _connectCancel = cancelToken;

    try {
      final token = await _fetchSseToken(cancelToken);
      if (!_isCurrent(generation)) return;
      if (token == null) {
        _scheduleReconnect();
        return;
      }

      final response = await dio.get<ResponseBody>(
        PantryApiPaths.shoppingListSse(listId),
        queryParameters: {'access_token': token},
        cancelToken: cancelToken,
        options: Options(
          responseType: ResponseType.stream,
          receiveTimeout: _streamIdleTimeout,
          headers: {'Accept': 'text/event-stream', 'Cache-Control': 'no-cache'},
          extra: const {'__sseStream': true},
        ),
      );
      final body = response.data;
      if (!_isCurrent(generation)) {
        // Superseded while the handshake was in flight: release the socket.
        cancelToken.cancel();
        unawaited(body?.stream.listen(null).cancel());
        return;
      }
      if (body == null) {
        _scheduleReconnect();
        return;
      }

      _connected = true;
      _attempts = 0;
      _authRetried = false;
      printLog('[ShoppingSSEService] connected to list $listId');

      // Emit a local connectionCount on handshake so subscribers (the detail
      // controller) can flip their `isSseConnected` flag immediately. Without
      // this, a solo viewer on a quiet list never receives a server event
      // and the connectivity indicator stays stuck on "Connecting" — even
      // though the stream is live. Idempotent: the server's own
      // connection_count (sent right after the handshake) reasserts it.
      _emit(
        const ShoppingSSEEvent(
          type: ShoppingSSEEventType.connectionCount,
          count: 1,
        ),
      );

      // utf8.decoder keeps multi-byte characters intact across chunk
      // boundaries; LineSplitter handles `\n`, `\r\n` and partial lines.
      _subscription = body.stream
          .cast<List<int>>()
          .transform(utf8.decoder)
          .transform(const LineSplitter())
          .listen(
            _processLine,
            onError: (Object error) {
              if (!_isCurrent(generation)) return;
              printError(error, null, '[ShoppingSSEService] stream error');
              _onStreamClosed();
            },
            onDone: () {
              if (!_isCurrent(generation)) return;
              _onStreamClosed();
            },
            cancelOnError: true,
          );
    } on DioException catch (e) {
      if (!_isCurrent(generation)) return;
      _connected = false;
      printError(e, e.stackTrace, '[ShoppingSSEService] connection error');

      // A 401 here means the token was rejected (expired between POST and
      // GET, or already consumed). Retry once quickly with a fresh token;
      // a second consecutive 401 goes through normal backoff so a
      // permanently rejected stream cannot spin every second.
      if (e.response?.statusCode == 401 && !_authRetried) {
        _authRetried = true;
        _attempts = 0;
      }
      _scheduleReconnect();
    } catch (e, stackTrace) {
      if (!_isCurrent(generation)) return;
      _connected = false;
      printError(e, stackTrace, '[ShoppingSSEService] connection error');
      _scheduleReconnect();
    }
  }

  void _onStreamClosed() {
    _connected = false;
    _subscription = null;
    _emit(const ShoppingSSEEvent(type: ShoppingSSEEventType.connectionLost));
    _scheduleReconnect();
  }

  /// Parse a single SSE line and emit a [ShoppingSSEEvent] if valid.
  void _processLine(String line) {
    if (!line.startsWith('data:')) return;

    final payload = line.substring(5).trim();
    if (payload.isEmpty) return;

    try {
      final json = jsonDecode(payload) as Map<String, dynamic>;
      _emit(ShoppingSSEEvent.fromJson(json));
    } catch (e) {
      printLog('[ShoppingSSEService] failed to parse SSE line: $e');
    }
  }

  /// Schedule a reconnect with exponential backoff.
  /// Delay = min(2^attempts, 60) seconds.
  void _scheduleReconnect() {
    if (_disposed || _intentionalClose) return;

    _reconnectTimer?.cancel();

    final delaySec = min(pow(2, min(_attempts, 6)).toInt(), _maxBackoffSeconds);
    _attempts++;
    printLog(
      '[ShoppingSSEService] reconnect in ${delaySec}s (attempt $_attempts)',
    );

    _reconnectTimer = Timer(Duration(seconds: delaySec), _doConnect);
  }
}
