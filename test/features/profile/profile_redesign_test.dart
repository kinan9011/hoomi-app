// Wave 11, slice S6: Profile, edit profile and Security in the glass design.
//
// Step 0 (keep-list, DESIGN_HANDOFF.md:490-591): one expectation per action
// that existed before the restyle. The redesign tests below it cover the new
// chrome (glass top bar in every state, HPill status, GlassList passkeys,
// glass sheets) and the D8 omission (no biometrics control).

import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart' show ValueListenable;
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:mocktail/mocktail.dart';

import 'package:hoomi_app/core/routing/app_router.dart';
import 'package:hoomi_app/core/theme/hoomi_colors.dart';
import 'package:hoomi_app/core/widgets/confirm_delete_sheet.dart';
import 'package:hoomi_app/core/widgets/error_view.dart';
import 'package:hoomi_app/core/widgets/glass/glass.dart';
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
import 'package:hoomi_app/features/profile/ui/widgets/security_method_card.dart';
import 'package:hoomi_app/features/profile/ui/widgets/security_totp_section.dart';
import 'package:hoomi_app/features/settings/controllers/active_group_notifier.dart';
import 'package:hoomi_app/features/settings/models/settings_models.dart';
import 'package:hoomi_app/features/shell/widgets/glass_top_bar.dart';
import 'package:hoomi_app/l10n/app_localizations.dart';

import '../../helpers/mock_settings_repository.dart';
import '../../helpers/screen_matrix.dart';
import '../../helpers/glass_scroll.dart';

class _MockAuthController extends Mock implements AuthController {}

const _user = AuthUser(
  id: 'u1',
  name: 'Anna Becker',
  email: 'anna@example.com',
  isSuperuser: false,
  isBlocked: false,
  defaultGroupId: 'g1',
  isOwner: true,
  groupRole: 'Owner',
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

class _FixedGroup extends ActiveGroupNotifier {
  _FixedGroup() {
    state = const GroupInfo(id: 'g1', name: 'Becker home');
  }
}

final _t = DateTime.utc(2026, 10, 1, 9, 30);

SecurityState _state({
  bool totp = true,
  int passkeys = 0,
  int recovery = 5,
  List<AuthLink> links = const [],
  List<AvailableAuthProvider> providers = const [],
  bool hasMoreEvents = false,
}) => SecurityState(
  status: AsyncData(
    TwoFactorStatus(
      totpEnabled: totp,
      webauthnCount: passkeys,
      recoveryCodesRemaining: recovery,
    ),
  ),
  authLinks: AsyncData(links),
  passkeys: [
    for (var i = 0; i < passkeys; i++)
      WebAuthnCredential(id: 'p$i', name: 'Key $i', createdAt: _t),
  ],
  availableProviders: providers,
  hasMoreEvents: hasMoreEvents,
  sessions: AsyncData([
    UserSession(
      id: 's1',
      createdAt: _t,
      isCurrent: true,
      ipAddress: '203.0.113.42',
      deviceLabel: 'Pixel 9',
    ),
    UserSession(id: 's2', createdAt: _t, deviceLabel: 'Hoomi on iPad'),
  ]),
  securityEvents: AsyncData([
    SecurityEvent(id: 'e1', createdAt: _t, eventType: 'login'),
  ]),
);

Future<void> _pump(
  WidgetTester tester,
  Widget screen, {
  AsyncValue<AuthUser> profile = const AsyncData(_user),
  SecurityState? security,
  MockSettingsRepository? repository,
  Locale locale = const Locale('en'),
  Size size = const Size(390, 844),
  double textScale = 1.0,
  bool pushed = true,
  bool settle = true,
}) async {
  // A fresh tree, so a second screen in one test does not reuse the old route.
  await tester.pumpWidget(const SizedBox());
  tester.view.physicalSize = size;
  tester.view.devicePixelRatio = 1.0;
  addTearDown(tester.view.reset);
  final overrides = [
    profileControllerProvider.overrideWith(
      (ref) => _TestProfileController(
        profile,
        repository: repository ?? MockSettingsRepository(),
      ),
    ),
    securityControllerProvider.overrideWith(
      (ref) => _TestSecurityController(security ?? _state()),
    ),
    activeGroupNotifierProvider.overrideWith((ref) => _FixedGroup()),
  ];
  final app = MaterialApp(
    locale: locale,
    localizationsDelegates: AppLocalizations.localizationsDelegates,
    supportedLocales: AppLocalizations.supportedLocales,
    theme: ThemeData.light().copyWith(extensions: [HoomiColors.light]),
    builder: (context, child) => MediaQuery(
      data: MediaQuery.of(
        context,
      ).copyWith(textScaler: TextScaler.linear(textScale)),
      child: child!,
    ),
    home: pushed
        ? Builder(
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
          )
        : screen,
  );
  await tester.pumpWidget(ProviderScope(overrides: overrides, child: app));
  if (pushed) {
    await tester.tap(find.text('open'));
  }
  if (settle) {
    await tester.pumpAndSettle();
  } else {
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 400));
  }
}

/// Profile inside a GoRouter, so row taps resolve to real route paths.
Future<void> _pumpProfileRouted(WidgetTester tester) async {
  tester.view.physicalSize = const Size(390, 844);
  tester.view.devicePixelRatio = 1.0;
  addTearDown(tester.view.reset);
  final router = GoRouter(
    routes: [
      GoRoute(path: '/', builder: (_, _) => const ProfileScreen()),
      for (final path in [
        Routes.settingsEditProfile_,
        Routes.settingsChangePassword_,
        Routes.profileSecurity_,
      ])
        GoRoute(
          path: path,
          builder: (_, _) => Scaffold(body: Text('at $path')),
        ),
    ],
  );
  addTearDown(router.dispose);
  await tester.pumpWidget(
    ProviderScope(
      overrides: [
        profileControllerProvider.overrideWith(
          (ref) => _TestProfileController(
            const AsyncData(_user),
            repository: MockSettingsRepository(),
          ),
        ),
        activeGroupNotifierProvider.overrideWith((ref) => _FixedGroup()),
      ],
      child: MaterialApp.router(
        routerConfig: router,
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        theme: ThemeData.light().copyWith(extensions: [HoomiColors.light]),
      ),
    ),
  );
  await tester.pumpAndSettle();
}

Future<void> _scrollTo(WidgetTester tester, Finder finder) async {
  await tester.ensureCentered(finder);
  await tester.pump();
}

void main() {
  setUpAll(() {
    registerFallbackValue(const UserUpdateRequest(name: '', email: ''));
  });

  group('keep-list: profile', () {
    testWidgets('identity: name, email, initials, collection and role', (
      tester,
    ) async {
      await _pump(tester, const ProfileScreen());

      expect(find.text('Anna Becker'), findsOneWidget);
      expect(find.text('anna@example.com'), findsOneWidget);
      expect(find.text('AB'), findsOneWidget);
      expect(find.text('Becker home · Owner'), findsOneWidget);
    });

    testWidgets('Edit, Change Password and Security push their routes', (
      tester,
    ) async {
      for (final (label, path) in [
        ('Edit', Routes.settingsEditProfile_),
        ('Change Password', Routes.settingsChangePassword_),
        ('Security', Routes.profileSecurity_),
      ]) {
        await _pumpProfileRouted(tester);
        await tester.tap(find.text(label).last);
        await tester.pumpAndSettle();
        expect(find.text('at $path'), findsOneWidget, reason: label);
      }
    });

    testWidgets('error shows Reload Profile and keeps the top bar', (
      tester,
    ) async {
      await _pump(
        tester,
        const ProfileScreen(),
        profile: AsyncError(Exception('offline'), StackTrace.empty),
      );

      expect(find.byType(ErrorView), findsOneWidget);
      expect(find.text('Reload Profile'), findsOneWidget);
      expect(find.byType(GlassTopBar), findsOneWidget);
      expect(find.byTooltip('Back'), findsOneWidget);
    });

    testWidgets('loading shows the message and keeps the top bar', (
      tester,
    ) async {
      tester.view.physicalSize = const Size(390, 844);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(tester.view.reset);
      await tester.pumpWidget(
        ProviderScope(
          overrides: [
            profileControllerProvider.overrideWith(
              (ref) => _TestProfileController(
                const AsyncLoading(),
                repository: MockSettingsRepository(),
              ),
            ),
          ],
          child: MaterialApp(
            localizationsDelegates: AppLocalizations.localizationsDelegates,
            supportedLocales: AppLocalizations.supportedLocales,
            home: const ProfileScreen(),
          ),
        ),
      );
      await tester.pump();

      expect(find.text('Loading profile...'), findsWidgets);
      expect(find.byType(GlassTopBar), findsOneWidget);
    });
  });

  group('keep-list: edit profile', () {
    testWidgets('name and email fields, Save Changes and Cancel exist', (
      tester,
    ) async {
      await _pump(tester, const EditProfileScreen());

      expect(find.byType(TextFormField), findsNWidgets(2));
      expect(find.text('Anna Becker'), findsOneWidget);
      expect(find.text('anna@example.com'), findsOneWidget);
      expect(find.text('Save Changes'), findsOneWidget);
      expect(find.text('Cancel'), findsOneWidget);
      expect(find.text('AB'), findsOneWidget);
    });

    testWidgets('empty name and bad email show their field errors', (
      tester,
    ) async {
      await _pump(tester, const EditProfileScreen());

      await tester.enterText(find.byType(TextFormField).first, '');
      await tester.enterText(find.byType(TextFormField).at(1), 'nope');
      await tester.tap(find.text('Save Changes'));
      await tester.pumpAndSettle();

      expect(find.text('Enter a display name before saving.'), findsOneWidget);
      expect(find.text('Enter a valid email address.'), findsOneWidget);
    });

    testWidgets('loading keeps a close + title bar and no action bar', (
      tester,
    ) async {
      await _pump(
        tester,
        const EditProfileScreen(),
        profile: const AsyncLoading(),
        settle: false,
      );

      expect(find.byType(GlassTopBar), findsOneWidget);
      expect(find.byTooltip('Close'), findsOneWidget);
      expect(find.text('Edit Profile'), findsOneWidget);
      expect(find.text('Save Changes'), findsNothing);
    });

    testWidgets('error keeps the bar and offers a retry', (tester) async {
      await _pump(
        tester,
        const EditProfileScreen(),
        profile: AsyncError(Exception('offline'), StackTrace.empty),
      );

      expect(find.byType(GlassTopBar), findsOneWidget);
      expect(find.text('Reload Profile'), findsOneWidget);
    });

    testWidgets('the close button asks before discarding edits', (
      tester,
    ) async {
      await _pump(tester, const EditProfileScreen());

      await tester.enterText(find.byType(TextFormField).first, 'Anna B');
      await tester.pump();
      await tester.tap(find.byTooltip('Close'));
      await tester.pumpAndSettle();

      expect(find.text('Discard changes?'), findsOneWidget);
    });
  });

  group('keep-list: security', () {
    testWidgets('authenticator off: status Off and Enable 2FA', (tester) async {
      await _pump(
        tester,
        const SecurityScreen(),
        security: _state(totp: false),
      );

      expect(find.text('Authenticator App'), findsOneWidget);
      // Scoped to the authenticator card: with 0 passkeys the passkey card
      // (still offering "Add a passkey") shows its own Off pill.
      final totpCard = find.ancestor(
        of: find.text('Authenticator App'),
        matching: find.byType(SecurityMethodCard),
      );
      expect(
        find.descendant(
          of: totpCard,
          matching: find.widgetWithText(HPill, 'Off'),
        ),
        findsOneWidget,
      );
      expect(
        find.text(
          'Two-factor authentication is not enabled. Add an extra layer of '
          'security to your account.',
        ),
        findsOneWidget,
      );
      expect(find.widgetWithText(HButton, 'Enable 2FA'), findsOneWidget);
    });

    testWidgets('authenticator on: status, recovery count, both actions', (
      tester,
    ) async {
      await _pump(
        tester,
        const SecurityScreen(),
        security: _state(recovery: 1),
      );

      expect(find.widgetWithText(HPill, 'On'), findsOneWidget);
      expect(find.text('Two-factor authentication is enabled'), findsOneWidget);
      expect(find.text('1 recovery code left'), findsOneWidget);

      await tester.tap(find.text('Regenerate Recovery Codes'));
      await tester.pumpAndSettle();
      expect(find.text('Create new recovery codes?'), findsOneWidget);
      await tester.tap(find.text('Cancel').last);
      await tester.pumpAndSettle();

      await tester.tap(find.text('Remove Authenticator'));
      await tester.pumpAndSettle();
      expect(find.byType(ConfirmDeleteSheet), findsOneWidget);
    });

    testWidgets('passkeys are a GlassList with rename and remove menus', (
      tester,
    ) async {
      await _pump(
        tester,
        const SecurityScreen(),
        security: _state(passkeys: 2),
      );

      expect(find.text('2 passkeys registered.'), findsOneWidget);
      expect(
        find.descendant(
          of: find.byType(GlassList),
          matching: find.text('Key 0'),
        ),
        findsOneWidget,
      );
      expect(find.text('Key 1'), findsOneWidget);
      expect(find.byKey(const Key('security.passkey.add')), findsOneWidget);

      await _scrollTo(tester, find.text('Key 0'));
      await tester.tap(find.byIcon(Icons.more_vert).first);
      await tester.pumpAndSettle();
      expect(find.text('Rename'), findsOneWidget);
      expect(find.text('Remove'), findsOneWidget);
    });

    testWidgets('linked accounts: unlink and the provider picker', (
      tester,
    ) async {
      await _pump(
        tester,
        const SecurityScreen(),
        security: _state(
          links: [
            AuthLink(
              id: 'l1',
              userId: 'u1',
              providerSlug: 'google',
              providerEmail: 'anna@gmail.com',
              createdAt: _t,
              updatedAt: _t,
            ),
          ],
          providers: const [
            AvailableAuthProvider(slug: 'github', displayName: 'GitHub'),
          ],
        ),
      );

      await _scrollTo(tester, find.text('Google'));
      expect(find.text('anna@gmail.com'), findsOneWidget);
      expect(find.byTooltip('Unlink'), findsOneWidget);

      await tester.tap(find.byKey(const Key('security.links.add')));
      await tester.pumpAndSettle();
      expect(find.text('Choose a provider to link'), findsOneWidget);
      expect(find.byKey(const ValueKey('link.github')), findsOneWidget);
    });

    testWidgets('sessions: current device, revoke one, sign out others', (
      tester,
    ) async {
      await _pump(tester, const SecurityScreen());

      await _scrollTo(tester, find.text('Active Sessions'));
      await tester.tap(find.text('Active Sessions'));
      await tester.pumpAndSettle();

      expect(find.text('This device'), findsOneWidget);
      expect(find.text('Hoomi on iPad'), findsOneWidget);
      expect(find.byTooltip('Revoke session'), findsOneWidget);
      expect(
        find.byKey(const Key('security.sessions.revokeOthers')),
        findsOneWidget,
      );

      await tester.tap(find.byTooltip('Revoke session'));
      await tester.pumpAndSettle();
      expect(find.byType(ConfirmDeleteSheet), findsOneWidget);
    });

    testWidgets('events: readable labels and Show older events', (
      tester,
    ) async {
      await _pump(
        tester,
        const SecurityScreen(),
        security: _state(hasMoreEvents: true),
      );

      await _scrollTo(tester, find.text('Recent Security Events'));
      await tester.tap(find.text('Recent Security Events'));
      await tester.pumpAndSettle();

      expect(find.text('Successful sign-in'), findsOneWidget);
      expect(find.byKey(const Key('security.events.more')), findsOneWidget);
    });

    testWidgets('delete account needs the typed email', (tester) async {
      await _pump(tester, const SecurityScreen());

      await _scrollTo(tester, find.text('Danger Zone'));
      await tester.tap(find.text('Delete Account').first);
      await tester.pumpAndSettle();

      expect(find.text('Delete Account?'), findsOneWidget);
      HButton confirm() => tester.widget<HButton>(
        find.widgetWithText(HButton, 'Delete Account'),
      );
      expect(confirm().onPressed, isNull);

      await tester.enterText(find.byType(TextField).last, 'ANNA@example.com');
      await tester.pump();
      expect(confirm().onPressed, isNotNull);
    });

    testWidgets('recovery codes: shown once, only "I\'ve saved them" closes', (
      tester,
    ) async {
      await _pump(
        tester,
        Scaffold(
          body: Builder(
            builder: (context) => TextButton(
              onPressed: () => showRecoveryCodesSheet(context, const [
                'AAAA-1111',
                'BBBB-2222',
              ]),
              child: const Text('codes'),
            ),
          ),
        ),
        pushed: false,
      );
      await tester.tap(find.text('codes'));
      await tester.pumpAndSettle();

      expect(find.text('Recovery Codes'), findsOneWidget);
      expect(find.text('AAAA-1111'), findsOneWidget);
      expect(find.text('Copy All'), findsOneWidget);

      // The sheet's own close and back are locked.
      await tester.tap(find.byTooltip('Close'));
      await tester.pumpAndSettle();
      expect(find.text('Recovery Codes'), findsOneWidget);

      await tester.tap(find.text("I've saved them"));
      await tester.pumpAndSettle();
      expect(find.text('Recovery Codes'), findsNothing);
    });

    testWidgets('recovery codes: each sheet has its own lock, disposed with '
        'it (no global state)', (tester) async {
      await _pump(
        tester,
        Scaffold(
          body: Builder(
            builder: (context) => TextButton(
              onPressed: () =>
                  showRecoveryCodesSheet(context, const ['AAAA-1111']),
              child: const Text('codes'),
            ),
          ),
        ),
        pushed: false,
      );
      // The sheet header's close button listens to the sheet's lock.
      ValueListenable<bool> lock() => tester
          .widget<ValueListenableBuilder<bool>>(
            find
                .ancestor(
                  of: find.byTooltip('Close'),
                  matching: find.byType(ValueListenableBuilder<bool>),
                )
                .first,
          )
          .valueListenable;

      await tester.tap(find.text('codes'));
      await tester.pumpAndSettle();
      final first = lock();
      expect(first.value, isFalse);
      await tester.tap(find.text("I've saved them"));
      await tester.pumpAndSettle();
      expect(find.text('Recovery Codes'), findsNothing);
      // The first sheet's lock went away with it.
      expect(
        () => ChangeNotifier.debugAssertNotDisposed(first as ChangeNotifier),
        throwsFlutterError,
      );

      // A second sheet gets a fresh lock and is still locked.
      await tester.tap(find.text('codes'));
      await tester.pumpAndSettle();
      final second = lock();
      expect(identical(first, second), isFalse);
      expect(second.value, isFalse);
      await tester.binding.handlePopRoute();
      await tester.pumpAndSettle();
      expect(find.text('Recovery Codes'), findsOneWidget);
      await tester.tap(find.text("I've saved them"));
      await tester.pumpAndSettle();
      expect(find.text('Recovery Codes'), findsNothing);
    });

    testWidgets('TOTP setup keeps QR, secret, copy and cancel', (tester) async {
      await _pump(
        tester,
        const SecurityScreen(),
        security: _state(totp: false).copyWith(
          totpStep: TotpStep.setup,
          pendingSetup: const TotpSetupResponse(
            secret: 'JBSWY3DPEHPK3PXP',
            qrCodeURI: 'otpauth://totp/Hoomi:ada?secret=JBSWY3DPEHPK3PXP',
          ),
        ),
      );

      expect(find.text('JBSWY3DPEHPK3PXP'), findsOneWidget);
      expect(find.byTooltip('Copy secret key'), findsOneWidget);
      expect(find.text('Open in authenticator app'), findsOneWidget);
      await _scrollTo(tester, find.text('Cancel'));
      await tester.tap(find.text('Cancel'));
      await tester.pumpAndSettle();
      expect(find.text('JBSWY3DPEHPK3PXP'), findsNothing);
    });
  });

  group('redesign', () {
    testWidgets('profile and security carry a glass bar and a big title', (
      tester,
    ) async {
      await _pump(tester, const ProfileScreen());
      expect(find.byType(GlassTopBar), findsOneWidget);
      expect(find.byType(BigTitle), findsOneWidget);
      expect(find.byType(GlassList), findsOneWidget);

      await _pump(tester, const SecurityScreen());
      expect(find.byType(GlassTopBar), findsOneWidget);
      expect(find.byType(BigTitle), findsOneWidget);
    });

    testWidgets('profile avatar is the accent circle with initials', (
      tester,
    ) async {
      await _pump(tester, const ProfileScreen());
      final avatar = tester.widget<CircleAvatar>(
        find.descendant(
          of: find.byType(ProfileAvatar),
          matching: find.byType(CircleAvatar),
        ),
      );
      expect(avatar.radius, 36);
      expect(avatar.backgroundColor, isNot(HoomiColors.light.accentSoft));
    });

    testWidgets('D8: no biometrics control on the security screen', (
      tester,
    ) async {
      await _pump(tester, const SecurityScreen());
      expect(find.byType(HToggle), findsNothing);
      expect(
        find.textContaining(RegExp('biometric', caseSensitive: false)),
        findsNothing,
      );
    });

    for (final screen in const ['profile', 'edit', 'security']) {
      testWidgets('$screen meets the 44 px tap-target floor', (tester) async {
        final widget = switch (screen) {
          'profile' => const ProfileScreen() as Widget,
          'edit' => const EditProfileScreen(),
          _ => const SecurityScreen(),
        };
        await _pump(tester, widget);
        final handle = tester.ensureSemantics();
        await expectLater(tester, meetsGuideline(kHoomiTapTargetGuideline));
        await expectLater(tester, meetsGuideline(labeledTapTargetGuideline));
        handle.dispose();
      });
    }

    for (final locale in const [Locale('de'), Locale('ar')]) {
      testWidgets('320 px, 2x text, ${locale.languageCode}: no overflow', (
        tester,
      ) async {
        for (final widget in const <Widget>[
          ProfileScreen(),
          EditProfileScreen(),
          SecurityScreen(),
        ]) {
          await _pump(
            tester,
            widget,
            locale: locale,
            size: const Size(320, 640),
            textScale: 2,
          );
          expect(tester.takeException(), isNull);
        }
      });
    }
  });
}
