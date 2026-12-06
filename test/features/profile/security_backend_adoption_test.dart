import 'dart:convert';

import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

import 'package:hoomi_app/core/api/app_exception.dart';
import 'package:hoomi_app/features/auth/auth_controller.dart';
import 'package:hoomi_app/features/auth/data/social_login.dart';
import 'package:hoomi_app/features/profile/data/auth_link_flow.dart';
import 'package:hoomi_app/features/profile/data/security_controller.dart';
import 'package:hoomi_app/features/profile/data/security_repository.dart';
import 'package:hoomi_app/features/profile/models/security_models.dart';

/// Records the last request and answers with [status] / [body].
class _Adapter implements HttpClientAdapter {
  RequestOptions? last;
  int status = 200;
  Object? body;

  @override
  Future<ResponseBody> fetch(
    RequestOptions options,
    Stream<List<int>>? requestStream,
    Future<void>? cancelFuture,
  ) async {
    last = options;
    return ResponseBody.fromString(
      body == null ? '' : jsonEncode(body),
      status,
      headers: {
        Headers.contentTypeHeader: [Headers.jsonContentType],
      },
    );
  }

  @override
  void close({bool force = false}) {}
}

class _MockRepo extends Mock implements SecurityRepository {}

class _MockAuth extends Mock implements AuthController {}

void main() {
  late _Adapter adapter;
  late SecurityRepository repo;

  setUp(() {
    adapter = _Adapter();
    final dio = Dio(BaseOptions(baseUrl: 'https://hoomi.test'))
      ..httpClientAdapter = adapter;
    repo = SecurityRepository(dio);
  });

  group('re-auth (PR2)', () {
    test('sensitive calls send {password} or {code} in the body', () async {
      adapter.status = 204;
      await repo.disableTotp(reauth: const ReauthCredentials.password('pw'));
      expect(adapter.last!.method, 'DELETE');
      expect(adapter.last!.path, '/api/v1/users/self/totp');
      expect(adapter.last!.data, {'password': 'pw'});

      await repo.deleteSelf(reauth: const ReauthCredentials.code('123456'));
      expect(adapter.last!.path, '/api/v1/users/self');
      expect(adapter.last!.data, {'code': '123456'});

      await repo.deletePasskey(
        'pk1',
        reauth: const ReauthCredentials.password('pw'),
      );
      expect(adapter.last!.path, '/api/v1/users/self/webauthn/pk1');
      expect(adapter.last!.data, {'password': 'pw'});

      adapter
        ..status = 200
        ..body = {
          'codes': ['a', 'b'],
        };
      final codes = await repo.regenerateRecoveryCodes(
        reauth: const ReauthCredentials.code('ABCD-EFGH'),
      );
      expect(adapter.last!.data, {'code': 'ABCD-EFGH'});
      expect(codes, ['a', 'b']);
    });

    test('403 reauth_required is recognised', () async {
      adapter
        ..status = 403
        ..body = {'error': 'reauth required', 'code': 'reauth_required'};
      Object? caught;
      try {
        await repo.disableTotp();
      } catch (e) {
        caught = e;
      }
      expect(caught, isA<AppException>());
      expect(isReauthRequired(caught!), isTrue);
    });
  });

  test('sign out other sessions: DELETE /sessions → {revoked}', () async {
    adapter.body = {'revoked': 3};
    expect(await repo.revokeOtherSessions(), 3);
    expect(adapter.last!.method, 'DELETE');
    expect(adapter.last!.path, '/api/v1/users/self/sessions');
  });

  test('security events page with ?before= (PR7)', () async {
    adapter.body = {
      'items': [
        {
          'id': 'e1',
          'createdAt': '2026-10-01T10:00:00Z',
          'eventType': 'email_changed',
        },
      ],
    };
    final events = await repo.fetchSecurityEvents(
      before: DateTime.utc(2026, 10, 2, 8),
    );
    expect(adapter.last!.queryParameters, {
      'limit': securityEventsPageSize,
      'before': '2026-10-02T08:00:00.000Z',
    });
    expect(events.single.eventType, 'email_changed');
  });

  test('passkey rename is PATCH {name} (PR5)', () async {
    adapter.status = 204;
    await repo.renamePasskey('pk1', 'Laptop');
    expect(adapter.last!.method, 'PATCH');
    expect(adapter.last!.path, '/api/v1/users/self/webauthn/pk1');
    expect(adapter.last!.data, {'name': 'Laptop'});
  });

  group('account linking (PR6)', () {
    test('start sends the app redirect + S256 challenge', () async {
      adapter.body = {'authorizeUrl': 'https://idp.test/authorize?x=1'};
      final url = await repo.initiateAuthLink('google', codeChallenge: 'chal');
      expect(adapter.last!.method, 'POST');
      expect(adapter.last!.path, '/api/v1/users/self/auth-links/google');
      expect(adapter.last!.queryParameters, {
        'redirect_uri': 'hoomi://auth/linked',
        'code_challenge': 'chal',
        'code_challenge_method': 'S256',
      });
      expect(url, 'https://idp.test/authorize?x=1');
    });

    test('complete posts code + code_verifier', () async {
      adapter.body = {'status': 'linked', 'link': null};
      await repo.completeAuthLink(code: 'c', codeVerifier: 'v');
      expect(adapter.last!.path, '/api/v1/users/self/auth-links/complete');
      expect(adapter.last!.data, {'code': 'c', 'code_verifier': 'v'});
    });

    test('available providers parse a bare list', () async {
      adapter.body = [
        {'slug': 'google', 'displayName': 'Google', 'iconUrl': null},
      ];
      final providers = await repo.fetchAvailableAuthProviders();
      expect(adapter.last!.path, '/api/v1/users/self/auth-links/available');
      expect(providers.single.displayName, 'Google');
    });
  });

  group('AuthLinkFlow', () {
    late _MockRepo mockRepo;
    late ProviderContainer container;
    late List<Uri> opened;

    setUp(() {
      mockRepo = _MockRepo();
      opened = [];
      container = ProviderContainer(
        overrides: [
          securityRepositoryProvider.overrideWithValue(mockRepo),
          externalUrlLauncherProvider.overrideWithValue((uri) async {
            opened.add(uri);
            return true;
          }),
        ],
      );
      when(
        () => mockRepo.initiateAuthLink(
          any(),
          codeChallenge: any(named: 'codeChallenge'),
        ),
      ).thenAnswer((_) async => 'https://idp.test/authorize');
    });

    tearDown(() => container.dispose());

    test(
      'begin opens the browser; callback commits with the verifier',
      () async {
        when(
          () => mockRepo.completeAuthLink(
            code: any(named: 'code'),
            codeVerifier: any(named: 'codeVerifier'),
          ),
        ).thenAnswer((_) async {});
        final flow = container.read(authLinkFlowProvider.notifier);

        expect(await flow.begin('google'), isTrue);
        expect(opened.single.toString(), 'https://idp.test/authorize');
        await flow.complete(
          Uri.parse('hoomi://auth/linked?status=pending&code=one-time'),
        );

        final verifier =
            verify(
                  () => mockRepo.completeAuthLink(
                    code: 'one-time',
                    codeVerifier: captureAny(named: 'codeVerifier'),
                  ),
                ).captured.single
                as String;
        expect(verifier, hasLength(43));
        expect(container.read(authLinkFlowProvider), AuthLinkOutcome.linked);
      },
    );

    test('provider error and 409 map to outcomes', () async {
      final flow = container.read(authLinkFlowProvider.notifier);

      await flow.begin('google');
      await flow.complete(
        Uri.parse('hoomi://auth/linked?status=error&code=auth_failed'),
      );
      expect(container.read(authLinkFlowProvider), AuthLinkOutcome.failed);
      verifyNever(
        () => mockRepo.completeAuthLink(
          code: any(named: 'code'),
          codeVerifier: any(named: 'codeVerifier'),
        ),
      );

      when(
        () => mockRepo.completeAuthLink(
          code: any(named: 'code'),
          codeVerifier: any(named: 'codeVerifier'),
        ),
      ).thenThrow(
        const ConflictException(message: '', code: 'link_already_used'),
      );
      await flow.begin('google');
      await flow.complete(
        Uri.parse('hoomi://auth/linked?status=pending&code=x'),
      );
      expect(
        container.read(authLinkFlowProvider),
        AuthLinkOutcome.alreadyLinked,
      );
    });
  });

  group('SecurityController', () {
    late _MockRepo mockRepo;
    late SecurityController controller;

    setUp(() {
      mockRepo = _MockRepo();
      controller = SecurityController(
        repository: mockRepo,
        authController: _MockAuth(),
        cancelToken: CancelToken(),
      );
    });

    tearDown(() => controller.dispose());

    test('reauth_required is rethrown for the password prompt', () async {
      when(
        () => mockRepo.deleteSelf(
          reauth: any(named: 'reauth'),
          cancelToken: any(named: 'cancelToken'),
        ),
      ).thenThrow(
        const ForbiddenException(message: '', code: 'reauth_required'),
      );

      await expectLater(
        controller.deleteAccount(),
        throwsA(predicate(isReauthRequired)),
      );
      expect(controller.state.isDeleting, isFalse);
    });

    test('revokeOtherSessions keeps only the current session', () async {
      final now = DateTime(2026);
      when(
        () => mockRepo.fetchSessions(cancelToken: any(named: 'cancelToken')),
      ).thenAnswer(
        (_) async => [
          UserSession(id: 's1', createdAt: now, isCurrent: true),
          UserSession(id: 's2', createdAt: now),
          UserSession(id: 's3', createdAt: now),
        ],
      );
      when(
        () => mockRepo.revokeOtherSessions(
          cancelToken: any(named: 'cancelToken'),
        ),
      ).thenAnswer((_) async => 2);

      await controller.loadSessions();
      expect(await controller.revokeOtherSessions(), 2);
      expect(controller.state.sessions.value!.map((s) => s.id), ['s1']);
    });

    test('loadMoreSecurityEvents pages before the oldest event', () async {
      SecurityEvent event(int i) => SecurityEvent(
        id: 'e$i',
        createdAt: DateTime.utc(2026, 10, 1).subtract(Duration(hours: i)),
        eventType: 'login',
      );
      final firstPage = [
        for (var i = 0; i < securityEventsPageSize; i++) event(i),
      ];
      when(
        () => mockRepo.fetchSecurityEvents(
          cancelToken: any(named: 'cancelToken'),
        ),
      ).thenAnswer((_) async => firstPage);
      when(
        () => mockRepo.fetchSecurityEvents(
          before: firstPage.last.createdAt,
          cancelToken: any(named: 'cancelToken'),
        ),
      ).thenAnswer((_) async => [event(100)]);

      await controller.loadSecurityEvents();
      expect(controller.state.hasMoreEvents, isTrue);
      expect(await controller.loadMoreSecurityEvents(), isTrue);

      expect(
        controller.state.securityEvents.value,
        hasLength(securityEventsPageSize + 1),
      );
      expect(controller.state.hasMoreEvents, isFalse);
    });
  });
}
