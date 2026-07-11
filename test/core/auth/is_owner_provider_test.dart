import 'dart:convert';

import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hoomi_app/core/api/auth_token_store.dart';
import 'package:hoomi_app/core/api/dio_provider.dart';
import 'package:hoomi_app/core/auth/is_owner_provider.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:mocktail/mocktail.dart';

class _MockAuthTokenStore extends Mock implements AuthTokenStore {}

void main() {
  late _MockAuthTokenStore tokenStore;

  setUp(() {
    tokenStore = _MockAuthTokenStore();
    SharedPreferences.setMockInitialValues({});
  });

  Map<String, dynamic> claims({required bool isOwner}) => {
        'user_id': 'u1',
        'group_id': 'g1',
        'is_owner': isOwner,
      };

  String makeToken(Map<String, dynamic> claims) {
    final header = base64Url.encode(utf8.encode(jsonEncode({'alg': 'none'})));
    final payload = base64Url
        .encode(utf8.encode(jsonEncode(claims)))
        .replaceAll('=', '');
    return '$header.$payload.signature';
  }

  ProviderContainer makeContainer({String? token}) {
    when(() => tokenStore.readToken()).thenAnswer((_) async => token);
    when(() => tokenStore.writeToken(any())).thenAnswer((_) async {});
    return ProviderContainer(
      overrides: [
        authTokenStoreProvider.overrideWithValue(tokenStore),
        activeAuthTokenProvider.overrideWith((ref) => null),
      ],
    );
  }

  test('isOwner true when JWT claims true', () async {
    final container = makeContainer(token: makeToken(claims(isOwner: true)));
    addTearDown(container.dispose);
    final result = await container.read(isOwnerProvider.future);
    expect(result, isTrue);
  });

  test('isOwner false when JWT claims false', () async {
    final container = makeContainer(token: makeToken(claims(isOwner: false)));
    addTearDown(container.dispose);
    final result = await container.read(isOwnerProvider.future);
    expect(result, isFalse);
  });

  test('isOwner false on missing token', () async {
    final container = makeContainer(token: null);
    addTearDown(container.dispose);
    final result = await container.read(isOwnerProvider.future);
    expect(result, isFalse);
  });

  test('isOwner false on malformed JWT', () async {
    final container = makeContainer(token: 'not-a-jwt');
    addTearDown(container.dispose);
    final result = await container.read(isOwnerProvider.future);
    expect(result, isFalse);
  });

  test('isOwner false when claim missing', () async {
    final container = makeContainer(token: makeToken({'user_id': 'u1'}));
    addTearDown(container.dispose);
    final result = await container.read(isOwnerProvider.future);
    expect(result, isFalse);
  });
}
