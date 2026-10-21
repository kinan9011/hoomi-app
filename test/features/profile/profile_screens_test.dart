import 'dart:math' as math;

import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart'
    show debugDefaultTargetPlatformOverride;
import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

import 'package:hoomi_app/core/api/app_exception.dart';
import 'package:hoomi_app/core/theme/hoomi_colors.dart';
import 'package:hoomi_app/core/widgets/error_view.dart';
import 'package:hoomi_app/features/auth/auth_controller.dart';
import 'package:hoomi_app/features/auth/models/auth_models.dart';
import 'package:hoomi_app/features/profile/data/profile_controller.dart';
import 'package:hoomi_app/features/profile/data/security_controller.dart';
import 'package:hoomi_app/features/profile/data/security_repository.dart';
import 'package:hoomi_app/features/profile/models/security_models.dart';
import 'package:hoomi_app/features/profile/ui/edit_profile_screen.dart';
import 'package:hoomi_app/features/profile/ui/profile_screen.dart';
import 'package:hoomi_app/features/profile/ui/security_screen.dart';
import 'package:hoomi_app/features/profile/ui/widgets/profile_avatar.dart';
import 'package:hoomi_app/features/profile/ui/widgets/security_sessions_section.dart';
import 'package:hoomi_app/features/settings/models/settings_models.dart';
import 'package:hoomi_app/l10n/app_localizations.dart';

import '../../helpers/mock_settings_repository.dart';
import '../../helpers/glass_scroll.dart';

class _MockAuthController extends Mock implements AuthController {}

const _user = AuthUser(
  id: 'u1',
  name: 'Maximiliane Schwarzenberger-Oberhausen',
  email: 'maximiliane.schwarzenberger@example-household.de',
  isSuperuser: false,
  isBlocked: false,
  defaultGroupId: 'g1',
  isOwner: true,
);

class _TestProfileController extends ProfileController {
  _TestProfileController(
    AsyncValue<AuthUser> initial, {
    required super.repository,
  }) : super(
         authController: _MockAuthController(),
         cancelToken: CancelToken(),
       ) {
    state = initial;
  }

  @override
  Future<void> load() async {}
}

class _TestSecurityController extends SecurityController {
  _TestSecurityController(SecurityState initial)
    : super(
        repository: SecurityRepository(Dio()),
        authController: _MockAuthController(),
        cancelToken: CancelToken(),
      ) {
    state = initial;
  }

  @override
  Future<void> load() async {}

  @override
  Future<void> loadSessions() async {}

  @override
  Future<void> loadSecurityEvents() async {}
}

final _t = DateTime.utc(2026, 10, 1, 9, 30);

SecurityState _richSecurityState() => SecurityState(
  status: const AsyncData(
    TwoFactorStatus(
      totpEnabled: true,
      webauthnCount: 2,
      recoveryCodesRemaining: 1,
    ),
  ),
  authLinks: AsyncData([
    AuthLink(
      id: 'l1',
      userId: 'u1',
      providerSlug: 'microsoft-entra',
      providerEmail: 'maximiliane.schwarzenberger@example-household.de',
      createdAt: _t,
      updatedAt: _t,
    ),
  ]),
  sessions: AsyncData([
    UserSession(
      id: 's1',
      createdAt: _t,
      isCurrent: true,
      ipAddress: '203.0.113.42',
      expiresAt: _t.add(const Duration(days: 7)),
      userAgent:
          'Mozilla/5.0 (Linux; Android 15; Pixel 9 Pro) AppleWebKit/537.36 '
          '(KHTML, like Gecko) Chrome/129.0 Mobile Safari/537.36',
    ),
    UserSession(id: 's2', createdAt: _t, deviceLabel: 'Hoomi on iPad'),
  ]),
  securityEvents: AsyncData([
    SecurityEvent(id: 'e1', createdAt: _t, eventType: 'login'),
    SecurityEvent(id: 'e2', createdAt: _t, eventType: 'two_factor_enabled'),
  ]),
);

/// Fails when any laid-out text of 4+ characters was squeezed narrower than
/// roughly four glyphs (the "one letter per line" bug).
void expectNoSqueezedText(WidgetTester tester) {
  for (final paragraph
      in tester.allRenderObjects.whereType<RenderParagraph>()) {
    if (!paragraph.hasSize || paragraph.size.isEmpty) continue;
    final text = paragraph.text.toPlainText().trim();
    if (text.runes.length < 4) continue;
    final natural = paragraph.getMaxIntrinsicWidth(double.infinity);
    final glyph = paragraph.textScaler.scale(
      paragraph.text.style?.fontSize ?? 14,
    );
    final minWidth = math.min(natural, glyph * 4);
    expect(
      paragraph.size.width,
      greaterThanOrEqualTo(minWidth - 1),
      reason: '"$text" squeezed to ${paragraph.size.width}px',
    );
  }
}

Future<void> _pump(
  WidgetTester tester,
  Widget screen, {
  AsyncValue<AuthUser> profile = const AsyncData(_user),
  SecurityState? security,
  MockSettingsRepository? repository,
  Locale locale = const Locale('en'),
  Size size = const Size(390, 844),
  double textScale = 1.0,
  bool dark = false,
}) async {
  tester.view.physicalSize = size;
  tester.view.devicePixelRatio = 1.0;
  addTearDown(tester.view.reset);

  await tester.pumpWidget(
    ProviderScope(
      overrides: [
        profileControllerProvider.overrideWith(
          (ref) => _TestProfileController(
            profile,
            repository: repository ?? MockSettingsRepository(),
          ),
        ),
        securityControllerProvider.overrideWith(
          (ref) => _TestSecurityController(security ?? _richSecurityState()),
        ),
      ],
      child: MaterialApp(
        locale: locale,
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        theme: ThemeData.light().copyWith(extensions: [HoomiColors.light]),
        darkTheme: ThemeData.dark().copyWith(
          extensions: [HoomiColors.forHue(340, Brightness.dark)],
        ),
        themeMode: dark ? ThemeMode.dark : ThemeMode.light,
        builder: (context, child) => MediaQuery(
          data: MediaQuery.of(
            context,
          ).copyWith(textScaler: TextScaler.linear(textScale)),
          child: child!,
        ),
        // A route below the screen, so back/pop has somewhere to go.
        home: Builder(
          builder: (context) => Scaffold(
            body: Center(
              child: TextButton(
                onPressed: () => Navigator.of(
                  context,
                ).push(MaterialPageRoute<void>(builder: (_) => screen)),
                child: const Text('open'),
              ),
            ),
          ),
        ),
      ),
    ),
  );
  await tester.tap(find.text('open'));
  await tester.pumpAndSettle();
}

void main() {
  setUpAll(() {
    registerFallbackValue(const UserUpdateRequest(name: '', email: ''));
  });

  group('ProfileAvatar.extractInitials', () {
    AuthUser user(String name, [String email = 'zed@example.com']) =>
        _user.copyWith(name: name, email: email);

    test('first + last name initials', () {
      expect(ProfileAvatar.extractInitials(user('ada  lovelace')), 'AL');
      expect(ProfileAvatar.extractInitials(user('Ada Byron King')), 'AK');
    });

    test('single name and blank name fall back sensibly', () {
      expect(ProfileAvatar.extractInitials(user('ada')), 'A');
      expect(ProfileAvatar.extractInitials(user('   ')), 'Z');
      expect(ProfileAvatar.extractInitials(user('', '')), '?');
    });

    test('keeps whole grapheme clusters', () {
      expect(ProfileAvatar.extractInitials(user('👩‍🍳 Chef')), '👩‍🍳C');
    });
  });

  test('summarizeUserAgent turns raw agents into readable devices', () {
    expect(
      summarizeUserAgent(
        'Mozilla/5.0 (Linux; Android 15; Pixel 9) AppleWebKit/537.36 '
        '(KHTML, like Gecko) Chrome/129.0 Mobile Safari/537.36',
      ),
      'Chrome · Android',
    );
    expect(
      summarizeUserAgent(
        'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 '
        '(KHTML, like Gecko) Chrome/129.0 Safari/537.36 Edg/129.0',
      ),
      'Edge · Windows',
    );
    expect(
      summarizeUserAgent(
        'Mozilla/5.0 (iPhone; CPU iPhone OS 18_0 like Mac OS X) '
        'AppleWebKit/605.1.15 (KHTML, like Gecko) Version/18.0 Safari/604.1',
      ),
      'Safari · iPhone',
    );
    expect(summarizeUserAgent('Dart/3.11 (dart:io)'), 'Hoomi app');
    expect(summarizeUserAgent('curl/8.5.0'), 'curl/8.5.0');
  });

  group('ProfileScreen', () {
    testWidgets('shows identity once and the account actions', (tester) async {
      await _pump(tester, const ProfileScreen());

      expect(find.text(_user.name), findsOneWidget);
      // Email shown once (identity block), not repeated in the page header.
      expect(find.text(_user.email), findsOneWidget);
      expect(find.text('MS'), findsOneWidget);
      expect(find.text('Change Password'), findsOneWidget);
      expect(find.text('Security'), findsWidgets);
    });

    testWidgets('error with no profile shows retry', (tester) async {
      await _pump(
        tester,
        const ProfileScreen(),
        profile: AsyncError(Exception('offline'), StackTrace.empty),
      );

      expect(find.byType(ErrorView), findsOneWidget);
      expect(find.text('Reload Profile'), findsOneWidget);
    });
  });

  group('EditProfileScreen', () {
    testWidgets('leaving with unsaved edits asks first', (tester) async {
      await _pump(tester, const EditProfileScreen());

      await tester.enterText(find.byType(TextFormField).first, 'Ada Lovelace');
      await tester.pump();
      // Live avatar preview follows the typed name.
      expect(find.text('AL'), findsOneWidget);

      await tester.tap(find.text('Cancel'));
      await tester.pumpAndSettle();
      expect(find.text('Discard changes?'), findsOneWidget);

      await tester.tap(find.text('Keep editing'));
      await tester.pumpAndSettle();
      expect(find.byType(EditProfileScreen), findsOneWidget);

      await tester.tap(find.text('Cancel'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Discard'));
      await tester.pumpAndSettle();
      expect(find.byType(EditProfileScreen), findsNothing);
    });

    testWidgets('unchanged form closes without a request', (tester) async {
      final repository = MockSettingsRepository();
      await _pump(tester, const EditProfileScreen(), repository: repository);

      await tester.tap(find.text('Save Changes').last);
      await tester.pumpAndSettle();

      expect(find.byType(EditProfileScreen), findsNothing);
      verifyZeroInteractions(repository);
    });

    testWidgets('failed save shows the error and keeps the form', (
      tester,
    ) async {
      final repository = MockSettingsRepository();
      when(
        () => repository.updateProfile(
          any(),
          cancelToken: any(named: 'cancelToken'),
        ),
      ).thenThrow(Exception('500'));
      await _pump(tester, const EditProfileScreen(), repository: repository);

      await tester.enterText(find.byType(TextFormField).first, 'Ada Lovelace');
      await tester.tap(find.text('Save Changes').last);
      await tester.pumpAndSettle();

      expect(find.byType(EditProfileScreen), findsOneWidget);
      expect(
        find.text(
          'Hoomi could not update your profile. Check the connection and try again.',
        ),
        findsOneWidget,
      );
      expect(find.text('Ada Lovelace'), findsOneWidget);
    });

    testWidgets('409 email_taken shows on the email field (PR3)', (
      tester,
    ) async {
      final repository = MockSettingsRepository();
      when(
        () => repository.updateProfile(
          any(),
          cancelToken: any(named: 'cancelToken'),
        ),
      ).thenThrow(
        const ConflictException(message: 'in use', code: 'email_taken'),
      );
      await _pump(tester, const EditProfileScreen(), repository: repository);

      await tester.enterText(find.byType(TextFormField).at(1), 'a@b.de');
      await tester.tap(find.text('Save Changes').last);
      await tester.pumpAndSettle();

      expect(
        find.text('This email is already used by another account.'),
        findsOneWidget,
      );
    });

    testWidgets('reauth_required asks for the password and retries (PR2)', (
      tester,
    ) async {
      final repository = MockSettingsRepository();
      final bodies = <UserUpdateRequest>[];
      when(
        () => repository.updateProfile(
          any(),
          cancelToken: any(named: 'cancelToken'),
        ),
      ).thenAnswer((inv) async {
        final body = inv.positionalArguments.first as UserUpdateRequest;
        bodies.add(body);
        if (body.password == null) {
          throw const ForbiddenException(message: '', code: 'reauth_required');
        }
        return _user.copyWith(email: body.email);
      });
      await _pump(tester, const EditProfileScreen(), repository: repository);

      await tester.enterText(find.byType(TextFormField).at(1), 'a@b.de');
      await tester.tap(find.text('Save Changes').last);
      // The save button spins behind the dialog, so never settles.
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 500));

      expect(find.text("Confirm it's you"), findsOneWidget);
      await tester.enterText(find.byKey(const Key('reauth.field')), 'pw');
      await tester.pump();
      await tester.tap(find.byKey(const Key('reauth.confirm')));
      await tester.pumpAndSettle();

      expect(bodies.map((b) => b.password), [null, 'pw']);
      expect(bodies.last.toJson(), {
        'name': _user.name,
        'email': 'a@b.de',
        'password': 'pw',
      });
      expect(find.byType(EditProfileScreen), findsNothing);
    });
  });

  group('SecurityScreen', () {
    testWidgets('maps backend event types to readable labels', (tester) async {
      await _pump(tester, const SecurityScreen());

      await tester.ensureCentered(find.text('Recent Security Events'));
      await tester.pump();
      await tester.tap(find.text('Recent Security Events'));
      await tester.pumpAndSettle();

      expect(find.text('Successful sign-in'), findsOneWidget);
      expect(find.text('Two-factor authentication turned on'), findsOneWidget);
      expect(find.text('Security activity'), findsNothing);
    });

    testWidgets('recovery codes running low and passkeys are shown', (
      tester,
    ) async {
      await _pump(tester, const SecurityScreen());

      expect(find.text('1 recovery code left'), findsOneWidget);
      expect(find.text('2 passkeys registered.'), findsOneWidget);
      expect(find.text('Microsoft Entra'), findsOneWidget);
    });

    testWidgets(
      '0 passkeys on a passkey platform still offers "Add a passkey"',
      (tester) async {
        debugDefaultTargetPlatformOverride = TargetPlatform.android;
        addTearDown(() => debugDefaultTargetPlatformOverride = null);
        await _pump(
          tester,
          const SecurityScreen(),
          security: _richSecurityState().copyWith(
            status: const AsyncData(
              TwoFactorStatus(
                totpEnabled: false,
                webauthnCount: 0,
                recoveryCodesRemaining: 0,
              ),
            ),
          ),
        );

        expect(find.text('Passkey / WebAuthn'), findsOneWidget);
        expect(find.byKey(const Key('security.passkey.add')), findsOneWidget);
        expect(find.text('Enable 2FA'), findsOneWidget);
        debugDefaultTargetPlatformOverride = null;
      },
    );

    testWidgets('hides the passkey card with 0 passkeys where none can be '
        'added', (tester) async {
      debugDefaultTargetPlatformOverride = TargetPlatform.linux;
      addTearDown(() => debugDefaultTargetPlatformOverride = null);
      await _pump(
        tester,
        const SecurityScreen(),
        security: _richSecurityState().copyWith(
          status: const AsyncData(
            TwoFactorStatus(
              totpEnabled: false,
              webauthnCount: 0,
              recoveryCodesRemaining: 0,
            ),
          ),
        ),
      );

      expect(find.text('Passkey / WebAuthn'), findsNothing);
      expect(find.byKey(const Key('security.passkey.add')), findsNothing);
      expect(find.text('Enable 2FA'), findsOneWidget);
      debugDefaultTargetPlatformOverride = null;
    });

    testWidgets('TOTP setup shows QR, secret, code entry and can cancel', (
      tester,
    ) async {
      await _pump(
        tester,
        const SecurityScreen(),
        security: _richSecurityState().copyWith(
          totpStep: TotpStep.setup,
          pendingSetup: const TotpSetupResponse(
            secret: 'JBSWY3DPEHPK3PXP',
            qrCodeURI: 'otpauth://totp/Hoomi:ada?secret=JBSWY3DPEHPK3PXP',
          ),
        ),
      );

      expect(find.text('JBSWY3DPEHPK3PXP'), findsOneWidget);
      expect(find.text('Open in authenticator app'), findsOneWidget);
      await tester.ensureCentered(find.text('Cancel'));
      await tester.pump();
      await tester.tap(find.text('Cancel'));
      await tester.pumpAndSettle();
      expect(find.text('JBSWY3DPEHPK3PXP'), findsNothing);
    });
  });

  group('layout stress (320dp, 2x text)', () {
    for (final locale in const [Locale('en'), Locale('de'), Locale('ar')]) {
      for (final dark in const [false, true]) {
        final label = '${locale.languageCode}${dark ? ' dark' : ''}';

        testWidgets('profile $label', (tester) async {
          await _pump(
            tester,
            const ProfileScreen(),
            locale: locale,
            size: const Size(320, 640),
            textScale: 2.0,
            dark: dark,
          );
          expect(tester.takeException(), isNull);
          expectNoSqueezedText(tester);
        });

        testWidgets('edit profile $label', (tester) async {
          await _pump(
            tester,
            const EditProfileScreen(),
            locale: locale,
            size: const Size(320, 640),
            textScale: 2.0,
            dark: dark,
          );
          expect(tester.takeException(), isNull);
          expectNoSqueezedText(tester);
        });

        testWidgets('security $label', (tester) async {
          await _pump(
            tester,
            const SecurityScreen(),
            locale: locale,
            size: const Size(320, 640),
            textScale: 2.0,
            dark: dark,
          );
          for (final tile in [
            find.byIcon(Icons.devices_outlined),
            find.byIcon(Icons.history_outlined),
          ]) {
            await tester.ensureCentered(tile);
            await tester.pump();
            await tester.tap(tile);
            await tester.pumpAndSettle();
          }
          // Both sections really opened (a missed tap would only warn).
          expect(
            find.byKey(const Key('security.sessions.revokeOthers')),
            findsOneWidget,
          );
          expect(find.byIcon(Icons.login), findsOneWidget);
          expect(tester.takeException(), isNull);
          expectNoSqueezedText(tester);
        });
      }
    }

    testWidgets('security desktop two-column', (tester) async {
      await _pump(tester, const SecurityScreen(), size: const Size(1280, 900));
      expect(tester.takeException(), isNull);
      expectNoSqueezedText(tester);
    });
  });
}
