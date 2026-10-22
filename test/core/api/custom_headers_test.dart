import 'package:dio/dio.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

import 'package:hoomi_app/core/api/custom_headers.dart';
import 'package:hoomi_app/core/env.dart';

class _Handler extends Mock implements RequestInterceptorHandler {}

void main() {
  const base = 'https://hoomi.example.com';
  const headers = {'X-Proxy-Key': 'secret'};

  test('header name validation', () {
    expect(validateHeaderName('CF-Access-Client-Id'), isNull);
    expect(validateHeaderName(''), HeaderNameError.empty);
    expect(validateHeaderName('Bad Name'), HeaderNameError.invalid);
    expect(validateHeaderName('Bad:Name'), HeaderNameError.invalid);
    expect(validateHeaderName('authorization'), HeaderNameError.reserved);
    expect(validateHeaderName('X-TENANT'), HeaderNameError.reserved);
  });

  test('header value validation', () {
    expect(isValidHeaderValue('abc 123'), isTrue);
    expect(isValidHeaderValue(''), isFalse);
    expect(isValidHeaderValue('a\r\nX-Evil: 1'), isFalse);
  });

  test('customHeadersFor only matches the server origin', () {
    Map<String, String> f(String url) =>
        customHeadersFor(Uri.parse(url), base, headers);
    expect(f('$base/api/v1/items'), headers);
    expect(f('https://cdn.example.com/a.png'), isEmpty);
    expect(f('https://hoomi.example.com:8443/a'), isEmpty);
    expect(f('http://hoomi.example.com/a'), isEmpty);
  });

  group('CustomHeadersInterceptor', () {
    CustomHeadersInterceptor make() => CustomHeadersInterceptor(
      readHeaders: () => headers,
      readBaseUrl: () => base,
    );

    test('adds headers for the base host, keeps existing ones', () {
      final options = RequestOptions(
        baseUrl: base,
        path: '/api/v1/items',
        headers: {'x-proxy-key': 'already'},
      );
      final h = _Handler();
      make().onRequest(options, h);
      expect(options.headers['x-proxy-key'], 'already');

      final fresh = RequestOptions(baseUrl: base, path: '/x');
      make().onRequest(fresh, h);
      expect(fresh.headers['X-Proxy-Key'], 'secret');
      verify(() => h.next(options)).called(1);
      verify(() => h.next(fresh)).called(1);
    });

    test('skips absolute URLs on another host', () {
      final options = RequestOptions(path: 'https://other.example.com/x');
      make().onRequest(options, _Handler());
      expect(options.headers, isEmpty);
    });
  });

  group('CustomHeadersController', () {
    setUp(() => FlutterSecureStorage.setMockInitialValues({}));

    test('save round-trips through storage and clears when empty', () async {
      const storage = FlutterSecureStorage();
      final c = CustomHeadersController(storage, const {});

      await c.save({' X-Proxy-Key ': ' secret ', 'Authorization': 'nope'});
      expect(c.state, headers);
      expect(await readCustomHeaders(storage), headers);

      await c.save({});
      expect(c.state, isEmpty);
      expect(await storage.read(key: Env.keyCustomHeaders), isNull);
    });

    test('malformed stored JSON reads as no headers', () {
      expect(decodeCustomHeaders('not json'), isEmpty);
      expect(decodeCustomHeaders('[1,2]'), isEmpty);
    });
  });
}
