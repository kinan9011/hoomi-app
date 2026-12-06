import 'package:flutter/foundation.dart' show TargetPlatform;
import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/core/api/server_url.dart';

InsecureServerPolicy _policy(String url, TargetPlatform p) =>
    insecureServerPolicy(validateServerUrl(url), platform: p);

void main() {
  group('isLocalNetworkHost', () {
    test('local hosts', () {
      for (final h in [
        'localhost',
        '127.0.0.1',
        '10.0.0.5',
        '172.16.0.1',
        '172.31.255.1',
        '192.168.1.20',
        '169.254.1.1',
        '::1',
        '[fd12:3456::1]',
        'homeserver',
        'nas.local',
        'hoomi.lan',
      ]) {
        expect(isLocalNetworkHost(h), isTrue, reason: h);
      }
    });

    test('public hosts', () {
      for (final h in [
        'hoomi.example.com',
        '8.8.8.8',
        '172.32.0.1',
        '172.15.0.1',
        '192.169.0.1',
        '300.1.1.1',
        '',
      ]) {
        expect(isLocalNetworkHost(h), isFalse, reason: h);
      }
    });

    test('strictAts drops .lan / .home suffixes only', () {
      expect(isLocalNetworkHost('hoomi.lan', strictAts: true), isFalse);
      expect(isLocalNetworkHost('nas.local', strictAts: true), isTrue);
      expect(isLocalNetworkHost('192.168.1.2', strictAts: true), isTrue);
    });
  });

  group('insecureServerPolicy', () {
    test('https is always ok', () {
      expect(
        _policy('https://hoomi.example.com', TargetPlatform.iOS),
        InsecureServerPolicy.ok,
      );
    });

    test('local http is ok on both platforms', () {
      for (final p in [TargetPlatform.android, TargetPlatform.iOS]) {
        expect(_policy('http://192.168.1.5:8080', p), InsecureServerPolicy.ok);
        expect(_policy('http://localhost:8080', p), InsecureServerPolicy.ok);
      }
    });

    test('public http warns on Android, is blocked on iOS', () {
      expect(
        _policy('http://hoomi.example.com', TargetPlatform.android),
        InsecureServerPolicy.warnPublicHttp,
      );
      expect(
        _policy('http://hoomi.example.com', TargetPlatform.iOS),
        InsecureServerPolicy.blockedOnIos,
      );
    });

    test('.lan http: fine on Android, blocked on iOS (ATS)', () {
      expect(
        _policy('http://hoomi.lan', TargetPlatform.android),
        InsecureServerPolicy.ok,
      );
      expect(
        _policy('http://hoomi.lan', TargetPlatform.iOS),
        InsecureServerPolicy.blockedOnIos,
      );
    });
  });
}
