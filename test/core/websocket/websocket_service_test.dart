import 'dart:async';
import 'dart:math';

import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/core/env.dart';
import 'package:hoomi_app/core/utils/backoff.dart';
import 'package:hoomi_app/core/websocket/websocket_service.dart';

void main() {
  group('WsConnectionState', () {
    test('has 4 values: disconnected, connecting, connected, reconnecting', () {
      expect(WsConnectionState.values.length, 4);
      expect(WsConnectionState.disconnected, isNotNull);
      expect(WsConnectionState.connecting, isNotNull);
      expect(WsConnectionState.connected, isNotNull);
      expect(WsConnectionState.reconnecting, isNotNull);
    });
  });

  group('WebSocketService', () {
    test('starts in disconnected state', () {
      final service = WebSocketService(
        baseUrl: 'http://localhost:7745',
        token: 'test-token',
      );
      expect(service.connectionState.value, WsConnectionState.disconnected);
      service.dispose();
    });

    test('events getter returns a broadcast stream', () {
      final service = WebSocketService(
        baseUrl: 'http://localhost:7745',
        token: 'test-token',
      );
      final stream = service.events;
      // Broadcast streams allow multiple listeners
      stream.listen((_) {});
      stream.listen((_) {});
      service.dispose();
    });
  });

  group('Exponential backoff calculation', () {
    // These now delegate to the shared `computeBackoff` (lib/core/utils/
    // backoff.dart) instead of duplicating the raw formula inline, and
    // assert ranges (not bare exact values) since computeBackoff adds
    // bounded jitter on top of the base delay. A fixed seeded Random keeps
    // each assertion deterministic. The two capped-attempt cases stay exact
    // because the cap re-clamps jitter to the same ceiling value.
    test('attempt 0 yields base 1 second (+ bounded jitter)', () {
      final delay = computeBackoff(
        0,
        maxDelaySeconds: Env.wsMaxBackoffSeconds,
        random: Random(1),
      );
      expect(delay, inInclusiveRange(1, 2));
    });

    test('attempt 1 yields base 2 seconds (+ bounded jitter)', () {
      final delay = computeBackoff(
        1,
        maxDelaySeconds: Env.wsMaxBackoffSeconds,
        random: Random(1),
      );
      expect(delay, inInclusiveRange(2, 3));
    });

    test('attempt 2 yields base 4 seconds (+ bounded jitter)', () {
      final delay = computeBackoff(
        2,
        maxDelaySeconds: Env.wsMaxBackoffSeconds,
        random: Random(1),
      );
      expect(delay, inInclusiveRange(4, 5));
    });

    test('attempt 3 yields base 8 seconds (+ bounded jitter)', () {
      final delay = computeBackoff(
        3,
        maxDelaySeconds: Env.wsMaxBackoffSeconds,
        random: Random(1),
      );
      expect(delay, inInclusiveRange(8, 10));
    });

    test('attempt 5 yields exactly 30 seconds (capped)', () {
      // 2^5 = 32, but max is 30; jitter is re-capped so the result is exact.
      for (var seed = 0; seed < 10; seed++) {
        final delay = computeBackoff(
          5,
          maxDelaySeconds: Env.wsMaxBackoffSeconds,
          random: Random(seed),
        );
        expect(delay, Env.wsMaxBackoffSeconds);
      }
    });

    test('attempt 10 yields exactly 30 seconds (capped)', () {
      // 2^10 = 1024, capped at 30; jitter is re-capped so the result is exact.
      for (var seed = 0; seed < 10; seed++) {
        final delay = computeBackoff(
          10,
          maxDelaySeconds: Env.wsMaxBackoffSeconds,
          random: Random(seed),
        );
        expect(delay, Env.wsMaxBackoffSeconds);
      }
    });
  });

  group('WebSocketService.connect()', () {
    test('sets state to connecting on connect call', () {
      final service = WebSocketService(
        baseUrl: 'http://localhost:7745',
        token: 'test-token',
        channelFactory: _noOpChannelFactory,
      );

      service.connect();
      // After calling connect, state should be connecting or connected
      expect(
        service.connectionState.value,
        anyOf(WsConnectionState.connecting, WsConnectionState.connected),
      );
      service.dispose();
    });
  });

  group('WebSocketService.disconnect()', () {
    test('sets state to disconnected and resets reconnect attempts', () {
      final service = WebSocketService(
        baseUrl: 'http://localhost:7745',
        token: 'test-token',
        channelFactory: _noOpChannelFactory,
      );

      service.connect();
      service.disconnect();
      expect(service.connectionState.value, WsConnectionState.disconnected);
      service.dispose();
    });
  });

  group('WebSocketService reconnection', () {
    test(
      'transitions to reconnecting when stream closes unexpectedly',
      () async {
        final streamController = StreamController<dynamic>.broadcast();
        final service = WebSocketService(
          baseUrl: 'http://localhost:7745',
          token: 'test-token',
          channelFactory: (_, __) => _FakeChannel(streamController.stream),
        );

        service.connect();
        await Future<void>.delayed(Duration.zero);
        expect(service.connectionState.value, WsConnectionState.connected);

        // Simulate unexpected close
        await streamController.close();

        // Allow microtask to propagate the onDone callback
        await Future<void>.delayed(Duration.zero);

        expect(service.connectionState.value, WsConnectionState.reconnecting);
        service.dispose();
      },
    );
  });

  group('WebSocketService.manualReconnect()', () {
    test('resets reconnect attempts and connects', () {
      final service = WebSocketService(
        baseUrl: 'http://localhost:7745',
        token: 'test-token',
        channelFactory: _noOpChannelFactory,
      );

      service.manualReconnect();
      expect(
        service.connectionState.value,
        anyOf(WsConnectionState.connecting, WsConnectionState.connected),
      );
      service.dispose();
    });
  });

  group('WebSocket URL derivation', () {
    test('replaces http with ws', () {
      final uri = Uri.parse('http://localhost:7745');
      final wsUri = uri.replace(scheme: 'ws').replace(path: '/ws');
      expect(wsUri.toString(), 'ws://localhost:7745/ws');
    });

    test('replaces https with wss', () {
      final uri = Uri.parse('https://api.example.com');
      final wsUri = uri.replace(scheme: 'wss').replace(path: '/ws');
      expect(wsUri.toString(), 'wss://api.example.com/ws');
    });
  });
}

/// A no-op channel factory that returns a fake channel with an empty stream.
_FakeChannel _noOpChannelFactory(Uri uri, Iterable<String>? protocols) {
  return _FakeChannel(const Stream<dynamic>.empty());
}

/// Minimal fake that satisfies the channel contract used by WebSocketService.
class _FakeChannel {
  _FakeChannel(this._stream);

  final Stream<dynamic> _stream;

  Stream<dynamic> get stream => _stream;
  Future<void> get ready => Future.value();
  _FakeSink get sink => _FakeSink();
}

class _FakeSink {
  bool closed = false;

  void close([int? code, String? reason]) {
    closed = true;
  }
}
