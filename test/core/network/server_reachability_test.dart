import 'dart:typed_data';

import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/core/network/server_reachability.dart';

class _Adapter implements HttpClientAdapter {
  _Adapter(this.handler);
  final Future<ResponseBody> Function(RequestOptions options) handler;
  int calls = 0;

  @override
  Future<ResponseBody> fetch(
    RequestOptions options,
    Stream<Uint8List>? requestStream,
    Future<void>? cancelFuture,
  ) {
    calls++;
    return handler(options);
  }

  @override
  void close({bool force = false}) {}
}

void main() {
  late ServerReachability reachability;
  late bool forced;
  late bool probeResult;

  Dio dioWith(_Adapter adapter) {
    final dio = Dio(BaseOptions(baseUrl: 'http://h.test'))
      ..httpClientAdapter = adapter;
    dio.interceptors.add(
      OfflineShortCircuitInterceptor(
        isForcedOffline: () => forced,
        reachability: () => reachability,
      ),
    );
    return dio;
  }

  setUp(() {
    forced = false;
    probeResult = false;
    reachability = ServerReachability(
      () async => probeResult,
      probeInterval: const Duration(milliseconds: 20),
    );
    addTearDown(reachability.dispose);
  });

  test('force offline rejects instantly as a connection error', () async {
    forced = true;
    final adapter = _Adapter((_) async => ResponseBody.fromString('{}', 200));

    await expectLater(
      dioWith(adapter).get<dynamic>('/x'),
      throwsA(
        isA<DioException>().having(
          (e) => e.type,
          'type',
          DioExceptionType.connectionError,
        ),
      ),
    );
    expect(adapter.calls, 0);
    expect(reachability.isDown, isFalse); // dev switch is not "server down"
  });

  test('a connection failure marks the server down, then fails fast', () async {
    final adapter = _Adapter(
      (o) async => throw DioException.connectionError(
        requestOptions: o,
        reason: 'unreachable',
      ),
    );
    final dio = dioWith(adapter);

    await expectLater(dio.get<dynamic>('/x'), throwsA(isA<DioException>()));
    expect(reachability.isDown, isTrue);
    expect(adapter.calls, 1);

    await expectLater(dio.get<dynamic>('/y'), throwsA(isA<DioException>()));
    expect(adapter.calls, 1, reason: 'no second network attempt while down');
  });

  test('the probe brings the server back up', () async {
    reachability.markDown();
    expect(reachability.isDown, isTrue);
    probeResult = true;
    await Future<void>.delayed(const Duration(milliseconds: 100));
    expect(reachability.isDown, isFalse);
  });

  test('a server error status still counts as reachable', () async {
    final adapter = _Adapter((_) async => ResponseBody.fromString('{}', 503));
    final dio = dioWith(adapter);

    await expectLater(dio.get<dynamic>('/x'), throwsA(isA<DioException>()));
    expect(reachability.isDown, isFalse);
  });
}
