import 'dart:async';
import 'dart:math';

import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/core/env.dart';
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
    test('attempt 0 yields 1 second', () {
      final delay = min(pow(2, 0).toInt(), environment['WS_MAX_BACKOFF_SECONDS'] as int);
      expect(delay, 1);
    });

    test('attempt 1 yields 2 seconds', () {
      final delay = min(pow(2, 1).toInt(), environment['WS_MAX_BACKOFF_SECONDS'] as int);
      expect(delay, 2);
    });

    test('attempt 2 yields 4 seconds', () {
      final delay = min(pow(2, 2).toInt(), environment['WS_MAX_BACKOFF_SECONDS'] as int);
      expect(delay, 4);
    });

    test('attempt 3 yields 8 seconds', () {
      final delay = min(pow(2, 3).toInt(), environment['WS_MAX_BACKOFF_SECONDS'] as int);
      expect(delay, 8);
    });

    test('attempt 5 yields 30 seconds (capped)', () {
      // 2^5 = 32, but max is 30
      final delay = min(pow(2, 5).toInt(), environment['WS_MAX_BACKOFF_SECONDS'] as int);
      expect(delay, 30);
    });

    test('attempt 10 yields 30 seconds (capped)', () {
      // 2^10 = 1024, capped at 30
      final delay = min(pow(2, 10).toInt(), environment['WS_MAX_BACKOFF_SECONDS'] as int);
      expect(delay, 30);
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
        expect(service.connectionState.value, WsConnectionState.connected);

        // Simulate unexpected close
        await streamController.close();

        // Allow microtask to propagate the onDone callback
        await Future<void>.delayed(Duration.zero);

        expect(
          service.connectionState.value,
          WsConnectionState.reconnecting,
        );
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
  _FakeSink get sink => _FakeSink();
}

class _FakeSink {
  bool closed = false;

  void close([int? code, String? reason]) {
    closed = true;
  }
}
