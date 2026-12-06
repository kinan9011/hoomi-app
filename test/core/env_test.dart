import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/core/env.dart';

void main() {
  group('Env', () {
    test('appStoreUrlIos uses id000000000 default', () {
      expect(Env.appStoreUrlIos, contains('id000000000'));
    });

    test('appStoreUrlIos starts with Apple App Store URL', () {
      expect(
        Env.appStoreUrlIos,
        startsWith('https://apps.apple.com/app/hoomi/'),
      );
    });

    test('appStoreUrlAndroid starts with Play Store URL', () {
      expect(
        Env.appStoreUrlAndroid,
        startsWith('https://play.google.com/store/apps/details'),
      );
    });
  });
}
