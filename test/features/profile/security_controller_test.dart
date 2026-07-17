import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

import 'package:hoomi_app/features/auth/auth_controller.dart';
import 'package:hoomi_app/features/profile/data/security_controller.dart';
import 'package:hoomi_app/features/profile/data/security_repository.dart';
import 'package:hoomi_app/features/profile/models/security_models.dart';

// ---------------------------------------------------------------------------
// Mocks
// ---------------------------------------------------------------------------

class MockSecurityRepository extends Mock implements SecurityRepository {}

class MockAuthController extends Mock implements AuthController {}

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
    'SEC-03: verifyTotp() sets recoveryCodes and totpStep=enabled',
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
      await container
          .read(securityControllerProvider.notifier)
          .verifyTotp('123456');

      final state = container.read(securityControllerProvider);
      expect(state.totpStep, TotpStep.enabled);
      expect(state.recoveryCodes, ['code1', 'code2']);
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
    expect(state.recoveryCodes, isNull);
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
  test(
    'SEC-08: regenerateRecoveryCodes() stores codes in state.recoveryCodes',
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
        () => mockRepo.regenerateRecoveryCodes(
          cancelToken: any(named: 'cancelToken'),
        ),
      ).thenAnswer((_) async => ['rcode1', 'rcode2', 'rcode3']);

      await triggerLoad();
      await container
          .read(securityControllerProvider.notifier)
          .regenerateRecoveryCodes();

      final state = container.read(securityControllerProvider);
      expect(state.recoveryCodes, ['rcode1', 'rcode2', 'rcode3']);
    },
  );
}
