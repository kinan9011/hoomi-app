import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/core/api/app_exception.dart';
import 'package:hoomi_app/core/offline/last_known_cache.dart';
import 'package:hoomi_app/features/payments/models/subscription_models.dart';
import 'package:hoomi_app/features/settings/models/settings_models.dart';
import 'package:shared_preferences/shared_preferences.dart';

const _offline = NetworkException(message: 'offline');

Future<T> _fetch<T>(
  String key,
  Future<T> Function() fetch,
  Map<String, dynamic> Function(T) toJson,
  T Function(Map<String, dynamic>) fromJson,
) => fetchWithLastKnown(
  key: key,
  fetch: fetch,
  toJson: toJson,
  fromJson: fromJson,
);

void main() {
  setUp(() => SharedPreferences.setMockInitialValues({}));

  test('offline returns last fetched group', () async {
    const group = GroupInfo(id: 'g1', name: 'Home', currency: 'EUR');
    Future<GroupInfo> get(Future<GroupInfo> Function() f) =>
        _fetch('group', f, (g) => g.toJson(), GroupInfo.fromJson);

    expect(await get(() async => group), group);
    await Future<void>.delayed(Duration.zero); // let the cache write land
    expect(await get(() => Future.error(_offline)), group);
  });

  test('offline returns last subscription tier', () async {
    const status = SubscriptionStatus(
      tier: SubscriptionTier.premium,
      isActive: true,
    );
    Future<SubscriptionStatus> get(Future<SubscriptionStatus> Function() f) =>
        _fetch('sub', f, (s) => s.toJson(), SubscriptionStatus.fromJson);

    await get(() async => status);
    await Future<void>.delayed(Duration.zero);
    expect(await get(() => Future.error(_offline)), status);
  });

  test('offline with nothing cached still throws', () async {
    expect(
      _fetch<GroupInfo>(
        'group',
        () => Future.error(_offline),
        (g) => g.toJson(),
        GroupInfo.fromJson,
      ),
      throwsA(isA<NetworkException>()),
    );
  });

  test('server errors are never masked by the cache', () async {
    const group = GroupInfo(id: 'g1', name: 'Home', currency: 'EUR');
    Future<GroupInfo> get(Future<GroupInfo> Function() f) =>
        _fetch('group', f, (g) => g.toJson(), GroupInfo.fromJson);

    await get(() async => group);
    await Future<void>.delayed(Duration.zero);
    expect(
      get(() => Future.error(const ForbiddenException(message: 'no'))),
      throwsA(isA<ForbiddenException>()),
    );
  });

  test('clearLastKnown wipes cached payloads (logout)', () async {
    const group = GroupInfo(id: 'g1', name: 'Home', currency: 'EUR');
    Future<GroupInfo> get(Future<GroupInfo> Function() f) =>
        _fetch('group', f, (g) => g.toJson(), GroupInfo.fromJson);

    await get(() async => group);
    await Future<void>.delayed(Duration.zero);
    await clearLastKnown();
    expect(get(() => Future.error(_offline)), throwsA(isA<NetworkException>()));
  });
}
