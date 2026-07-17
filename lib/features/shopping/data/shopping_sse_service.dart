import 'dart:async';
import 'dart:convert';
import 'dart:math';
import 'dart:typed_data';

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
/// Authentication flow (Phase 93):
///   1. POST /api/v1/sse/token (normal JWT auth via interceptor) → short-lived
///      hex token, 5-minute TTL. Tagged with `__sseStream` extra so the
///      AuthInterceptor does NOT trigger force-logout on 401.
///   2. Open GET /api/v1/shopping/lists/{id}/sse with `?access_token={hex}`
///      via Dio [ResponseType.stream]. NO `Authorization` header — the hex
///      token in the query string is the only credential.
///   3. On 401 mid-stream: invalidate cached token, refetch, retry once.
///      Reconnect uses the cached token if still valid (token expires 30s
///      before its server-side expiry to absorb clock skew).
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

  /// Refresh the SSE token 30s before its server-side expiry to absorb clock
  /// skew between client and server clocks.
  static const int _tokenRefreshSkewSeconds = 30;

  /// SSE tokens are valid server-side for 5 minutes (300s).
  static const int _tokenTtlSeconds = 300;

  final _controller = StreamController<ShoppingSSEEvent>.broadcast();

  bool _disposed = false;
  bool _intentionalClose = false;
  int _attempts = 0;
  Timer? _reconnectTimer;
  StreamSubscription<Uint8List>? _subscription;
  bool _connected = false;

  /// Cached short-lived hex SSE token (returned by POST /v1/sse/token).
  String? _cachedSseToken;

  /// When the cached SSE token expires. We refresh [_tokenRefreshSkewSeconds]
  /// before this point on next connect.
  DateTime? _tokenExpiresAt;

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

  /// Invalidate the cached SSE token (called when the server reports 401).
  void _invalidateToken() {
    _cachedSseToken = null;
    _tokenExpiresAt = null;
  }

  /// Returns the cached SSE token if still valid, otherwise fetches a fresh
  /// one via POST /api/v1/sse/token. Returns null on failure (caller will
  /// fall through to backoff reconnect).
  Future<String?> _resolveSseToken() async {
    if (_cachedSseToken != null &&
        _tokenExpiresAt != null &&
        DateTime.now().isBefore(_tokenExpiresAt!)) {
      return _cachedSseToken;
    }

    try {
      final response = await dio.post<Map<String, dynamic>>(
        PantryApiPaths.sseToken,
        options: Options(extra: const {'__sseStream': true}),
      );
      final data = response.data;
      if (data == null) return null;
      final token = data['token'] as String?;
      final expiresIn = data['expiresIn'] as int? ?? _tokenTtlSeconds;
      if (token == null || token.isEmpty) return null;

      _cachedSseToken = token;
      _tokenExpiresAt = DateTime.now().add(
        Duration(seconds: expiresIn - _tokenRefreshSkewSeconds),
      );
      return token;
    } on DioException catch (e) {
      printError(e, e.stackTrace, '[ShoppingSSEService] /sse/token failed');
      return null;
    }
  }

  Future<void> _doConnect() async {
    if (_disposed) return;

    // StringBuffer declared here so it resets on every reconnect attempt.
    final buffer = StringBuffer();

    try {
      final token = await _resolveSseToken();
      if (token == null) {
        if (!_intentionalClose && !_disposed) _scheduleReconnect();
        return;
      }

      final response = await dio.get<ResponseBody>(
        PantryApiPaths.shoppingListSse(listId),
        queryParameters: {'access_token': token},
        options: Options(
          responseType: ResponseType.stream,
          headers: {'Accept': 'text/event-stream', 'Cache-Control': 'no-cache'},
          extra: const {'__sseStream': true},
        ),
      );

      _connected = true;
      _attempts = 0;
      printLog('[ShoppingSSEService] connected to list $listId');

      // Emit a local connectionCount on handshake so subscribers (the detail
      // controller) can flip their `isSseConnected` flag immediately. Without
      // this, a solo viewer on a quiet list never receives a server event
      // and the connectivity indicator stays stuck on "Connecting" — even
      // though the stream is live. Idempotent: if the server later pushes
      // its own connectionCount, the same value is simply reasserted.
      _controller.add(
        ShoppingSSEEvent(
          type: ShoppingSSEEventType.connectionCount,
          count: 1,
        ),
      );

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
          _controller.add(
            const ShoppingSSEEvent(type: ShoppingSSEEventType.connectionLost),
          );
          printError(error, null, '[ShoppingSSEService] stream error');
          if (!_intentionalClose) {
            _scheduleReconnect();
          }
        },
        onDone: () {
          _connected = false;
          _controller.add(
            const ShoppingSSEEvent(type: ShoppingSSEEventType.connectionLost),
          );
          if (!_intentionalClose && !_disposed) {
            _scheduleReconnect();
          }
        },
        cancelOnError: true,
      );
    } on DioException catch (e) {
      _connected = false;
      printError(e, e.stackTrace, '[ShoppingSSEService] connection error');

      // 401 mid-stream or on connect → invalidate cached token + retry once
      // (one immediate retry, not full backoff).
      final isAuth =
          e.response?.statusCode == 401 ||
          e.error?.toString().contains('401') == true;
      if (isAuth && !_intentionalClose && !_disposed) {
        _invalidateToken();
        printLog('[ShoppingSSEService] 401 — invalidating token and retrying');
        // Reset attempts so the retry uses a short delay instead of full
        // exponential backoff.
        _attempts = 0;
        _scheduleReconnect();
        return;
      }

      if (!_intentionalClose && !_disposed) {
        _scheduleReconnect();
      }
    }
  }

  /// Parse a single SSE line and emit a [ShoppingSSEEvent] if valid.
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
  /// Delay = min(2^attempts, 60) seconds; [_intentionalClose] guard.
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
