import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:passkeys/types.dart';

import 'package:hoomi_app/features/auth/auth_controller.dart';
import 'package:hoomi_app/features/profile/data/security_controller.dart';
import 'package:hoomi_app/features/profile/data/security_repository.dart';
import 'package:hoomi_app/features/profile/models/security_models.dart';

// ---------------------------------------------------------------------------
// Mocks
// ---------------------------------------------------------------------------

class MockSecurityRepository extends Mock implements SecurityRepository {}

class MockAuthController extends Mock implements AuthController {}

class _FakePasskeyAuthenticator extends Fake
    implements PasskeyAuthenticatorInterface {
  _FakePasskeyAuthenticator(this.onRegister);

  final Future<RegisterResponseType> Function(RegisterRequestType) onRegister;

  @override
  Future<RegisterResponseType> register(RegisterRequestType request) =>
      onRegister(request);
}

// ---------------------------------------------------------------------------
// Tests
// ---------------------------------------------------------------------------

void main() {
  late MockSecurityRepository mockRepo;
  late CancelToken cancelToken;
  late MockAuthController mockAuth;
  late ProviderContainer container;

  setUp(() {
    cancelToken = CancelToken();
    mockRepo = MockSecurityRepository();
    mockAuth = MockAuthController();

    // Container without auto-load; tests call triggerLoad() explicitly so they
    // can await full settlement of both async branches in load().
    container = ProviderContainer(
      overrides: [
        securityControllerProvider.overrideWith(
          (ref) => SecurityController(
            repository: mockRepo,
            authController: mockAuth,
            cancelToken: cancelToken,
          ),
        ),
      ],
    );
  });

  tearDown(() => container.dispose());

  /// Triggers load() and awaits both _loadStatus()/_loadAuthLinks() to settle.
  Future<void> triggerLoad() async {
    await container.read(securityControllerProvider.notifier).load();
  }

  // SEC-01: 2FA status loads on screen open
  test(
    'SEC-01: load() populates status with AsyncData<TwoFactorStatus>',
    () async {
      when(
        () => mockRepo.fetch2FAStatus(cancelToken: any(named: 'cancelToken')),
      ).thenAnswer(
        (_) async => const TwoFactorStatus(
          totpEnabled: false,
          webauthnCount: 0,
          recoveryCodesRemaining: 8,
        ),
      );
      when(
        () => mockRepo.fetchAuthLinks(cancelToken: any(named: 'cancelToken')),
      ).thenAnswer((_) async => []);

      await triggerLoad();

      final state = container.read(securityControllerProvider);
      expect(state.status, isA<AsyncData<TwoFactorStatus>>());
    },
  );

  // SEC-02: TOTP setup fetches QR and transitions to TotpStep.setup
  test('SEC-02: setupTotp() sets totpStep=setup and pendingSetup', () async {
    when(
      () => mockRepo.fetch2FAStatus(cancelToken: any(named: 'cancelToken')),
    ).thenAnswer(
      (_) async => const TwoFactorStatus(
        totpEnabled: false,
        webauthnCount: 0,
        recoveryCodesRemaining: 8,
      ),
    );
    when(
      () => mockRepo.fetchAuthLinks(cancelToken: any(named: 'cancelToken')),
    ).thenAnswer((_) async => []);
    when(
      () => mockRepo.setupTotp(cancelToken: any(named: 'cancelToken')),
    ).thenAnswer(
      (_) async => const TotpSetupResponse(
        secret: 'ABC',
        qrCodeURI: 'otpauth://totp/test',
      ),
    );

    await triggerLoad();
    await container.read(securityControllerProvider.notifier).setupTotp();

    final state = container.read(securityControllerProvider);
    expect(state.totpStep, TotpStep.setup);
    expect(state.pendingSetup, isNotNull);
    expect(state.pendingSetup!.qrCodeURI, 'otpauth://totp/test');
  });

  // SEC-03: TOTP verify stores recovery codes and transitions to enabled
  test(
    'SEC-03: verifyTotp() returns recovery codes and leaves setup',
    () async {
      when(
        () => mockRepo.fetch2FAStatus(cancelToken: any(named: 'cancelToken')),
      ).thenAnswer(
        (_) async => const TwoFactorStatus(
          totpEnabled: true,
          webauthnCount: 0,
          recoveryCodesRemaining: 8,
        ),
      );
      when(
        () => mockRepo.fetchAuthLinks(cancelToken: any(named: 'cancelToken')),
      ).thenAnswer((_) async => []);
      when(
        () =>
            mockRepo.verifyTotp(any(), cancelToken: any(named: 'cancelToken')),
      ).thenAnswer((_) async => ['code1', 'code2']);

      await triggerLoad();
      final codes = await container
          .read(securityControllerProvider.notifier)
          .verifyTotp('123456');

      final state = container.read(securityControllerProvider);
      expect(codes, ['code1', 'code2']);
      expect(state.totpStep, TotpStep.idle);
      expect(state.pendingSetup, isNull);
      expect(state.status.value!.totpEnabled, isTrue);
    },
  );

  // SEC-04: TOTP disable resets to idle
  test('SEC-04: disableTotp() resets totpStep to idle', () async {
    when(
      () => mockRepo.fetch2FAStatus(cancelToken: any(named: 'cancelToken')),
    ).thenAnswer(
      (_) async => const TwoFactorStatus(
        totpEnabled: false,
        webauthnCount: 0,
        recoveryCodesRemaining: 8,
      ),
    );
    when(
      () => mockRepo.fetchAuthLinks(cancelToken: any(named: 'cancelToken')),
    ).thenAnswer((_) async => []);
    when(
      () => mockRepo.disableTotp(cancelToken: any(named: 'cancelToken')),
    ).thenAnswer((_) async {});

    await triggerLoad();
    await container.read(securityControllerProvider.notifier).disableTotp();

    final state = container.read(securityControllerProvider);
    expect(state.totpStep, TotpStep.idle);
    expect(state.pendingSetup, isNull);
  });

  // SEC-05: Auth links load and decode Results wrapper
  test('SEC-05: load() populates authLinks with decoded items list', () async {
    when(
      () => mockRepo.fetch2FAStatus(cancelToken: any(named: 'cancelToken')),
    ).thenAnswer(
      (_) async => const TwoFactorStatus(
        totpEnabled: false,
        webauthnCount: 0,
        recoveryCodesRemaining: 8,
      ),
    );
    when(
      () => mockRepo.fetchAuthLinks(cancelToken: any(named: 'cancelToken')),
    ).thenAnswer(
      (_) async => [
        AuthLink(
          id: 'id1',
          userId: 'u1',
          providerSlug: 'google',
          providerEmail: 'a@b.com',
          createdAt: DateTime(2024),
          updatedAt: DateTime(2024),
        ),
      ],
    );

    await triggerLoad();

    final state = container.read(securityControllerProvider);
    expect(state.authLinks, isA<AsyncData<List<AuthLink>>>());
    final links = (state.authLinks as AsyncData<List<AuthLink>>).value;
    expect(links.length, 1);
    expect(links.first.providerSlug, 'google');
  });

  // SEC-06: Auth link delete removes from state
  test('SEC-06: deleteAuthLink removes item from authLinks state', () async {
    final link = AuthLink(
      id: 'id1',
      userId: 'u1',
      providerSlug: 'google',
      providerEmail: 'a@b.com',
      createdAt: DateTime(2024),
      updatedAt: DateTime(2024),
    );
    when(
      () => mockRepo.fetch2FAStatus(cancelToken: any(named: 'cancelToken')),
    ).thenAnswer(
      (_) async => const TwoFactorStatus(
        totpEnabled: false,
        webauthnCount: 0,
        recoveryCodesRemaining: 8,
      ),
    );
    when(
      () => mockRepo.fetchAuthLinks(cancelToken: any(named: 'cancelToken')),
    ).thenAnswer((_) async => [link]);
    when(
      () => mockRepo.deleteAuthLink(
        'id1',
        cancelToken: any(named: 'cancelToken'),
      ),
    ).thenAnswer((_) async {});

    await triggerLoad();
    await container
        .read(securityControllerProvider.notifier)
        .deleteAuthLink('id1');

    final state = container.read(securityControllerProvider);
    final links = (state.authLinks as AsyncData<List<AuthLink>>).value;
    expect(links, isEmpty);
  });

  // SEC-07: Delete account calls logout after 204
  test(
    'SEC-07: deleteAccount() calls authController.logout() after deleteSelf()',
    () async {
      when(
        () => mockRepo.fetch2FAStatus(cancelToken: any(named: 'cancelToken')),
      ).thenAnswer(
        (_) async => const TwoFactorStatus(
          totpEnabled: false,
          webauthnCount: 0,
          recoveryCodesRemaining: 8,
        ),
      );
      when(
        () => mockRepo.fetchAuthLinks(cancelToken: any(named: 'cancelToken')),
      ).thenAnswer((_) async => []);
      when(
        () => mockRepo.deleteSelf(cancelToken: any(named: 'cancelToken')),
      ).thenAnswer((_) async {});
      when(() => mockAuth.logout()).thenAnswer((_) async {});

      await triggerLoad();
      await container.read(securityControllerProvider.notifier).deleteAccount();

      verify(() => mockAuth.logout()).called(1);
    },
  );

  // SEC-08: Recovery codes regenerate uses 'codes' key
  test('SEC-08: regenerateRecoveryCodes() returns the new codes', () async {
    when(
      () => mockRepo.fetch2FAStatus(cancelToken: any(named: 'cancelToken')),
    ).thenAnswer(
      (_) async => const TwoFactorStatus(
        totpEnabled: false,
        webauthnCount: 0,
        recoveryCodesRemaining: 8,
      ),
    );
    when(
      () => mockRepo.fetchAuthLinks(cancelToken: any(named: 'cancelToken')),
    ).thenAnswer((_) async => []);
    when(
      () => mockRepo.regenerateRecoveryCodes(
        cancelToken: any(named: 'cancelToken'),
      ),
    ).thenAnswer((_) async => ['rcode1', 'rcode2', 'rcode3']);

    await triggerLoad();
    final codes = await container
        .read(securityControllerProvider.notifier)
        .regenerateRecoveryCodes();

    expect(codes, ['rcode1', 'rcode2', 'rcode3']);
  });

  void stubBaseLoad() {
    when(
      () => mockRepo.fetch2FAStatus(cancelToken: any(named: 'cancelToken')),
    ).thenAnswer(
      (_) async => const TwoFactorStatus(
        totpEnabled: false,
        webauthnCount: 0,
        recoveryCodesRemaining: 0,
      ),
    );
    when(
      () => mockRepo.fetchAuthLinks(cancelToken: any(named: 'cancelToken')),
    ).thenAnswer((_) async => []);
  }

  test(
    'SEC-09: wrong TOTP code returns null and keeps the setup open',
    () async {
      stubBaseLoad();
      when(
        () => mockRepo.setupTotp(cancelToken: any(named: 'cancelToken')),
      ).thenAnswer(
        (_) async =>
            const TotpSetupResponse(secret: 'ABC', qrCodeURI: 'otpauth://x'),
      );
      when(
        () =>
            mockRepo.verifyTotp(any(), cancelToken: any(named: 'cancelToken')),
      ).thenThrow(Exception('invalid code'));

      await triggerLoad();
      final notifier = container.read(securityControllerProvider.notifier);
      await notifier.setupTotp();
      final codes = await notifier.verifyTotp('000000');

      final state = container.read(securityControllerProvider);
      expect(codes, isNull);
      expect(state.totpStep, TotpStep.setup);
      expect(state.pendingSetup, isNotNull);
    },
  );

  test(
    'SEC-10: cancelTotpSetup() returns to idle and drops the secret',
    () async {
      stubBaseLoad();
      when(
        () => mockRepo.setupTotp(cancelToken: any(named: 'cancelToken')),
      ).thenAnswer(
        (_) async =>
            const TotpSetupResponse(secret: 'ABC', qrCodeURI: 'otpauth://x'),
      );

      await triggerLoad();
      final notifier = container.read(securityControllerProvider.notifier);
      await notifier.setupTotp();
      notifier.cancelTotpSetup();

      final state = container.read(securityControllerProvider);
      expect(state.totpStep, TotpStep.idle);
      expect(state.pendingSetup, isNull);
    },
  );

  test('SEC-11: failed actions report false and keep state', () async {
    stubBaseLoad();
    when(
      () =>
          mockRepo.revokeSession(any(), cancelToken: any(named: 'cancelToken')),
    ).thenThrow(Exception('boom'));
    when(
      () => mockRepo.deleteSelf(cancelToken: any(named: 'cancelToken')),
    ).thenThrow(Exception('boom'));

    await triggerLoad();
    final notifier = container.read(securityControllerProvider.notifier);

    expect(await notifier.revokeSession('s1'), isFalse);
    expect(await notifier.deleteAccount(), isFalse);
    expect(container.read(securityControllerProvider).isDeleting, isFalse);
    verifyNever(() => mockAuth.logout());
  });

  test('SEC-12: revokeSession() removes the session from the list', () async {
    stubBaseLoad();
    final now = DateTime(2026);
    when(
      () => mockRepo.fetchSessions(cancelToken: any(named: 'cancelToken')),
    ).thenAnswer(
      (_) async => [
        UserSession(id: 's1', createdAt: now, isCurrent: true),
        UserSession(id: 's2', createdAt: now),
      ],
    );
    when(
      () =>
          mockRepo.revokeSession('s2', cancelToken: any(named: 'cancelToken')),
    ).thenAnswer((_) async {});

    await triggerLoad();
    final notifier = container.read(securityControllerProvider.notifier);
    await notifier.loadSessions();

    expect(await notifier.revokeSession('s2'), isTrue);
    final sessions = container.read(securityControllerProvider).sessions.value!;
    expect(sessions.map((s) => s.id), ['s1']);
    // Revoking reuses the cached list instead of re-fetching.
    verify(
      () => mockRepo.fetchSessions(cancelToken: any(named: 'cancelToken')),
    ).called(1);
  });

  test('SEC-13: pull-to-refresh reloads sections the user opened', () async {
    stubBaseLoad();
    when(
      () => mockRepo.fetchSessions(cancelToken: any(named: 'cancelToken')),
    ).thenAnswer((_) async => []);

    await triggerLoad();
    final notifier = container.read(securityControllerProvider.notifier);
    await notifier.loadSessions();
    await notifier.load();

    verify(
      () => mockRepo.fetchSessions(cancelToken: any(named: 'cancelToken')),
    ).called(2);
    // Events were never opened, so refresh must not fetch them.
    verifyNever(
      () =>
          mockRepo.fetchSecurityEvents(cancelToken: any(named: 'cancelToken')),
    );
  });

  group('addPasskey', () {
    final created = RegisterResponseType(
      id: 'cred',
      rawId: 'cred',
      clientDataJSON: 'cdj',
      attestationObject: 'att',
      transports: const ['internal'],
    );
    const options = {
      'publicKey': {
        'challenge': 'Y2hhbGxlbmdl',
        'rp': {'id': 'hoomi.test', 'name': 'Hoomi'},
        'user': {'id': 'dXNlcg', 'name': 'u@x.test', 'displayName': 'U'},
      },
    };

    SecurityController controllerWith(
      Future<RegisterResponseType> Function(RegisterRequestType) onRegister,
    ) => SecurityController(
      repository: mockRepo,
      authController: mockAuth,
      cancelToken: cancelToken,
      authenticator: _FakePasskeyAuthenticator(onRegister),
    );

    setUp(() {
      when(
        () => mockRepo.beginPasskeyRegistration(
          reauth: any(named: 'reauth'),
          cancelToken: any(named: 'cancelToken'),
        ),
      ).thenAnswer((_) async => options);
      when(
        () => mockRepo.fetch2FAStatus(cancelToken: any(named: 'cancelToken')),
      ).thenAnswer(
        (_) async => const TwoFactorStatus(
          totpEnabled: false,
          webauthnCount: 1,
          recoveryCodesRemaining: 8,
        ),
      );
      when(
        () => mockRepo.fetchPasskeys(cancelToken: any(named: 'cancelToken')),
      ).thenAnswer((_) async => []);
    });

    test('registers the created credential and returns codes', () async {
      RegisterRequestType? sent;
      when(
        () => mockRepo.finishPasskeyRegistration(
          name: any(named: 'name'),
          credential: any(named: 'credential'),
          cancelToken: any(named: 'cancelToken'),
        ),
      ).thenAnswer((_) async => ['code-1']);

      final controller = controllerWith((request) async {
        sent = request;
        return created;
      });
      final (outcome, codes) = await controller.addPasskey(name: 'Pixel');

      expect(outcome, PasskeyAddOutcome.added);
      expect(codes, ['code-1']);
      expect(sent?.relyingParty.id, 'hoomi.test');
      final credential =
          verify(
                () => mockRepo.finishPasskeyRegistration(
                  name: 'Pixel',
                  credential: captureAny(named: 'credential'),
                  cancelToken: any(named: 'cancelToken'),
                ),
              ).captured.single
              as Map<String, dynamic>;
      expect((credential['response'] as Map)['attestationObject'], 'att');
    });

    test('closing the sheet is a quiet cancel', () async {
      final controller = controllerWith(
        (_) async => throw PasskeyAuthCancelledException(),
      );
      final (outcome, _) = await controller.addPasskey(name: 'Pixel');
      expect(outcome, PasskeyAddOutcome.cancelled);
      verifyNever(
        () => mockRepo.finishPasskeyRegistration(
          name: any(named: 'name'),
          credential: any(named: 'credential'),
          cancelToken: any(named: 'cancelToken'),
        ),
      );
    });

    test('an existing passkey on this device is reported', () async {
      final controller = controllerWith(
        (_) async => throw ExcludeCredentialsCanNotBeRegisteredException(),
      );
      final (outcome, _) = await controller.addPasskey(name: 'Pixel');
      expect(outcome, PasskeyAddOutcome.alreadyAdded);
    });
  });
}
