import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/core/api/auth_token_store.dart';
import 'package:hoomi_app/features/auth/auth_controller.dart';
import 'package:hoomi_app/features/auth/data/auth_repository.dart';
import 'package:hoomi_app/features/auth/models/auth_models.dart';
import 'package:mocktail/mocktail.dart';

class _MockAuthRepository extends Mock implements AuthRepository {}

class _MockAuthTokenStore extends Mock implements AuthTokenStore {}

void main() {
  late ProviderContainer container;
  late _MockAuthRepository repository;
  late _MockAuthTokenStore tokenStore;

  const blockedUser = AuthUser(
    id: 'user-blocked',
    name: 'Blocked User',
    email: 'blocked@example.com',
    isSuperuser: false,
    isBlocked: true,
    defaultGroupId: 'group-blocked',
    groupIds: <String>[],
    isOwner: false,
    oidcIssuer: null,
    oidcSubject: null,
    permissions: <String>[],
    groupRole: '',
  );

  setUpAll(() {
    registerFallbackValue(
      const RegisterRequest(
        token: null,
        name: 'Fallback',
        email: 'fallback@example.com',
        password: 'password',
      ),
    );
  });

  setUp(() {
    repository = _MockAuthRepository();
    tokenStore = _MockAuthTokenStore();
    container = ProviderContainer(
      overrides: [authRepositoryProvider.overrideWithValue(repository)],
    );
    when(() => tokenStore.clearToken()).thenAnswer((_) async {});
    when(() => tokenStore.writeToken(any())).thenAnswer((_) async {});
  });

  tearDown(() {
    container.dispose();
  });

  AuthController createController() {
    return AuthController(read: container.read, tokenStore: tokenStore);
  }

  // BLK-01
  test('emits AuthStatus.blocked when login returns isBlocked user', () async {
    final tokenResponse = TokenResponse(
      token: 'tok-test',
      expiresAt: DateTime.fromMillisecondsSinceEpoch(9999999999000),
      twoFactorRequired: false,
    );
    when(
      () => repository.login(
        email: any(named: 'email'),
        password: any(named: 'password'),
        stayLoggedIn: any(named: 'stayLoggedIn'),
        cancelToken: any(named: 'cancelToken'),
      ),
    ).thenAnswer((_) async => tokenResponse);
    when(
      () => repository.currentUser(cancelToken: any(named: 'cancelToken')),
    ).thenAnswer((_) async => blockedUser);

    final controller = createController();
    await controller.login(
      email: 'blocked@example.com',
      password: 'pass',
      keepSignedIn: false,
    );

    expect(controller.state.status, AuthStatus.blocked);
  });

  // BLK-02
  test(
    'checkSession emits AuthStatus.blocked when stored user isBlocked',
    () async {
      when(
        () => tokenStore.readToken(),
      ).thenAnswer((_) async => 'stored-token');
      when(
        () => repository.currentUser(cancelToken: any(named: 'cancelToken')),
      ).thenAnswer((_) async => blockedUser);

      final controller = createController();
      await controller.checkSession();

      expect(controller.state.status, AuthStatus.blocked);
    },
  );
}
