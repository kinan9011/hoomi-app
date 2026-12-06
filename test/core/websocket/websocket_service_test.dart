import 'dart:async';
import 'dart:math';

import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/core/env.dart';
import 'package:hoomi_app/core/utils/backoff.dart';
import 'package:hoomi_app/core/websocket/websocket_event.dart';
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
          channelFactory: (_, _) => _FakeChannel(streamController.stream),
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

  group('WebSocketService audit regressions', () {
    test('sends the active group as the tenant query parameter', () {
      Uri? captured;
      final service = WebSocketService(
        baseUrl: 'https://api.example.com',
        token: 'tok',
        groupId: 'group-b',
        channelFactory: (uri, _) {
          captured = uri;
          return _FakeChannel(const Stream<dynamic>.empty());
        },
      );
      service.connect();
      expect(captured?.path, '/api/v1/ws/events');
      expect(captured?.queryParameters, {
        'access_token': 'tok',
        'tenant': 'group-b',
      });
      service.dispose();
    });

    test('decodes the backend {"event": topic} format; drops ping', () async {
      final incoming = StreamController<dynamic>.broadcast();
      final service = WebSocketService(
        baseUrl: 'http://localhost:7745',
        token: 'test-token',
        channelFactory: (_, _) => _FakeChannel(incoming.stream),
      );
      final events = <WsEvent>[];
      final sub = service.events.listen(events.add);

      service.connect();
      await Future<void>.delayed(Duration.zero);
      for (final topic in [
        'ping',
        'item.mutation',
        'tag.mutation',
        'location.mutation',
        'unknown.topic',
      ]) {
        incoming.add('{"event":"$topic"}');
      }
      await Future<void>.delayed(Duration.zero);

      expect(events, hasLength(3));
      expect(events[0], isA<WsEventItemUpdated>());
      expect(events[1], isA<WsEventTagMutated>());
      expect(events[2], isA<WsEventLocationMutated>());
      await sub.cancel();
      service.dispose();
    });

    test('2026-10-13 topics: template, subscriptions, wardrobe', () async {
      final incoming = StreamController<dynamic>.broadcast();
      final service = WebSocketService(
        baseUrl: 'http://localhost:7745',
        token: 't',
        channelFactory: (_, _) => _FakeChannel(incoming.stream),
      );
      final events = <WsEvent>[];
      final sub = service.events.listen(events.add);
      service.connect();
      await Future<void>.delayed(Duration.zero);

      incoming
        ..add('{"event":"template.mutation"}')
        ..add(
          '{"event":"subscriptions.mutation",'
          '"data":{"id":"s1","action":"updated"}}',
        )
        ..add('{"event":"subscriptions.mutation","data":{"action":"imported"}}')
        ..add(
          '{"event":"wardrobe.mutation",'
          '"data":{"entity":"look","action":"deleted","id":"l1"}}',
        )
        ..add(
          '{"event":"wardrobe.plan.mutation",'
          '"data":{"entity":"plan","action":"created","id":"p1"}}',
        )
        ..add(
          '{"event":"wardrobe.trip.mutation",'
          '"data":{"entity":"trip","action":"updated"}}',
        )
        ..add(
          '{"event":"wardrobe.wishlist.mutation",'
          '"data":{"entity":"wishlist","action":"deleted","id":"w1"}}',
        )
        // Notification topics are forwarded too; they have no variant.
        ..add('{"event":"low_stock","data":{"item_id":"i1"}}')
        ..add(
          '{"event":"printing.spool.updated","data":{"id":"s2","spoolId":"s2",'
          '"filamentName":"PETG","previousAutoArchived":false,'
          '"autoArchived":true,"autoArchiveEmpty":true}}',
        );
      await Future<void>.delayed(Duration.zero);

      expect(events, const [
        WsEvent.templateMutated(),
        WsEvent.subscriptionsMutation(id: 's1', action: 'updated'),
        WsEvent.subscriptionsMutation(action: 'imported'),
        WsEvent.wardrobeMutation(entity: 'look', action: 'deleted', id: 'l1'),
        WsEvent.wardrobePlanMutation(
          entity: 'plan',
          action: 'created',
          id: 'p1',
        ),
        WsEvent.wardrobeTripMutation(entity: 'trip', action: 'updated'),
        WsEvent.wardrobeWishlistMutation(
          entity: 'wishlist',
          action: 'deleted',
          id: 'w1',
        ),
        WsEvent.printingSpoolUpdated(
          spoolId: 's2',
          filamentName: 'PETG',
          autoArchived: true,
        ),
      ]);
      await sub.cancel();
      service.dispose();
    });

    test('kernel topics with data decode to the matching variant', () async {
      expect(
        WebSocketService.variantForTopic('printing.label_preset.created'),
        'printingLabelPresetCreated',
      );
      final incoming = StreamController<dynamic>.broadcast();
      final service = WebSocketService(
        baseUrl: 'http://localhost:7745',
        token: 't',
        channelFactory: (_, _) => _FakeChannel(incoming.stream),
      );
      final events = <WsEvent>[];
      final sub = service.events.listen(events.add);
      service.connect();
      await Future<void>.delayed(Duration.zero);

      incoming
        ..add('{"event":"food.mutation"}')
        ..add(
          '{"event":"printing.spool.low","data":{"spoolId":"s1",'
          '"filamentName":"PLA","percentRemaining":5,"weightRemaining":50}}',
        );
      await Future<void>.delayed(Duration.zero);

      expect(events[0], isA<WsEventFoodMutated>());
      expect(
        events[1],
        const WsEvent.printingSpoolLow(
          spoolId: 's1',
          filamentName: 'PLA',
          percentRemaining: 5,
          weightRemaining: 50,
        ),
      );
      await sub.cancel();
      service.dispose();
    });

    test('printing.usage.review decodes (kind is not the union key)', () async {
      expect(
        WebSocketService.variantForTopic('printing.usage.review'),
        'printingUsageReview',
      );
      final incoming = StreamController<dynamic>.broadcast();
      final service = WebSocketService(
        baseUrl: 'http://localhost:7745',
        token: 't',
        channelFactory: (_, _) => _FakeChannel(incoming.stream),
      );
      final events = <WsEvent>[];
      final sub = service.events.listen(events.add);
      service.connect();
      await Future<void>.delayed(Duration.zero);

      incoming.add(
        '{"event":"printing.usage.review","data":{"kind":"pending",'
        '"printerId":"p1","printerName":"X1C","jobName":"benchy",'
        '"reason":"no spool"}}',
      );
      await Future<void>.delayed(Duration.zero);

      expect(
        events.single,
        const WsEvent.printingUsageReview(
          kind: 'pending',
          printerId: 'p1',
          printerName: 'X1C',
          jobName: 'benchy',
          reason: 'no spool',
        ),
      );
      await sub.cancel();
      service.dispose();
    });

    testWidgets('silent socket is replaced after staleAfter', (tester) async {
      final channels = <_FakeChannel>[];
      final service = WebSocketService(
        baseUrl: 'http://localhost:7745',
        token: 't',
        channelFactory: (_, _) {
          final c = _FakeChannel(StreamController<dynamic>().stream);
          channels.add(c);
          return c;
        },
      );
      service.connect();
      await tester.pump();
      expect(channels, hasLength(1));

      // Past the watchdog plus the first backoff step (<= 2s with jitter).
      await tester.pump(WebSocketService.staleAfter);
      await tester.pump(const Duration(seconds: 3));

      expect(channels.first.sink.closed, isTrue);
      expect(channels, hasLength(2));
      service.dispose();
    });

    test(
      'a reconnect (not the first connect) emits the resync events',
      () async {
        final service = WebSocketService(
          baseUrl: 'http://localhost:7745',
          token: 't',
          channelFactory: (_, _) =>
              _FakeChannel(StreamController<dynamic>().stream),
        );
        final events = <WsEvent>[];
        final sub = service.events.listen(events.add);

        service.connect();
        await Future<void>.delayed(Duration.zero);
        expect(events, isEmpty);

        service.manualReconnect();
        await Future<void>.delayed(Duration.zero);
        expect(events, WebSocketService.resyncEvents);

        await sub.cancel();
        service.dispose();
      },
    );

    test('reconnecting closes the previous socket', () {
      final channels = <_FakeChannel>[];
      final service = WebSocketService(
        baseUrl: 'http://localhost:7745',
        token: 'tok',
        channelFactory: (_, _) {
          final c = _FakeChannel(StreamController<dynamic>().stream);
          channels.add(c);
          return c;
        },
      );
      service.connect();
      service.manualReconnect();
      expect(channels, hasLength(2));
      expect(channels.first.sink.closed, isTrue);
      expect(channels.last.sink.closed, isFalse);
      service.dispose();
    });

    test('late ready of a closed socket does not report connected', () async {
      final ready = Completer<void>();
      final service = WebSocketService(
        baseUrl: 'http://localhost:7745',
        token: 'tok',
        channelFactory: (_, _) => _FakeChannel(
          StreamController<dynamic>().stream,
          ready: ready.future,
        ),
      );
      service.connect();
      service.disconnect();
      ready.complete();
      await Future<void>.delayed(Duration.zero);
      expect(service.connectionState.value, WsConnectionState.disconnected);
      service.dispose();
    });

    testWidgets(
      'long outage never degrades into a zero-delay reconnect storm',
      (tester) async {
        // Every attempt fails (stream closes, ready never completes). Before
        // the clamp, attempt 63+ overflowed pow(2, n) and the delay hit 0s.
        var connects = 0;
        final service = WebSocketService(
          baseUrl: 'http://localhost:7745',
          token: 'tok',
          channelFactory: (_, _) {
            connects++;
            // Safety valve so a regression fails instead of hanging.
            if (connects > 200) {
              return _FakeChannel(
                StreamController<dynamic>().stream,
                ready: Completer<void>().future,
              );
            }
            return _FakeChannel(
              const Stream<dynamic>.empty(),
              ready: Completer<void>().future,
            );
          },
        );
        service.connect();
        // ~31s for the first 5 attempts, then 30s each: 63 attempts ≈ 30 min.
        await tester.pump(const Duration(minutes: 40));
        expect(connects, inInclusiveRange(70, 90));
        service.dispose();
      },
    );
  });

  group('WebSocketService background handling', () {
    test('suspend closes the socket quietly, resume reconnects at once', () {
      final channels = <_FakeChannel>[];
      final service = WebSocketService(
        baseUrl: 'http://localhost:7745',
        token: 'tok',
        channelFactory: (_, _) {
          final c = _FakeChannel(StreamController<dynamic>().stream);
          channels.add(c);
          return c;
        },
      );
      service.connect();

      service.suspend();
      expect(service.suspended, isTrue);
      expect(service.connectionState.value, WsConnectionState.disconnected);
      expect(channels.single.sink.closed, isTrue);

      service.resume();
      expect(service.suspended, isFalse);
      expect(channels, hasLength(2));
      service.dispose();
    });

    test('resume without suspend does nothing', () {
      var connects = 0;
      final service = WebSocketService(
        baseUrl: 'http://localhost:7745',
        token: 'tok',
        channelFactory: (_, _) {
          connects++;
          return _FakeChannel(StreamController<dynamic>().stream);
        },
      );
      service.connect();
      service.resume();
      expect(connects, 1);
      service.dispose();
    });

    testWidgets('a hung handshake is abandoned and retried', (tester) async {
      var connects = 0;
      final service = WebSocketService(
        baseUrl: 'http://localhost:7745',
        token: 'tok',
        channelFactory: (_, _) {
          connects++;
          return _FakeChannel(
            StreamController<dynamic>().stream,
            ready: Completer<void>().future,
          );
        },
      );
      service.connect();
      await tester.pump(WebSocketService.handshakeTimeout);
      expect(service.connectionState.value, WsConnectionState.reconnecting);
      await tester.pump(const Duration(seconds: 3));
      expect(connects, 2);
      service.dispose();
      // Let the second handshake's timeout timer expire.
      await tester.pump(WebSocketService.handshakeTimeout);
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
  _FakeChannel(this._stream, {Future<void>? ready})
    : ready = ready ?? Future.value();

  final Stream<dynamic> _stream;

  Stream<dynamic> get stream => _stream;
  final Future<void> ready;
  final _FakeSink sink = _FakeSink();
}

class _FakeSink {
  bool closed = false;

  void close([int? code, String? reason]) {
    closed = true;
  }
}
