import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

import 'package:hoomi_app/core/api/app_exception.dart';
import 'package:hoomi_app/core/theme/app_theme.dart';
import 'package:hoomi_app/core/theme/appearance_notifier.dart';
import 'package:hoomi_app/core/widgets/glass/glass.dart';
import 'package:hoomi_app/features/dashboard/ui/no_collections_screen.dart';
import 'package:hoomi_app/features/dashboard/ui/widgets/no_home_sheets.dart';
import 'package:hoomi_app/features/settings/controllers/active_group_notifier.dart';
import 'package:hoomi_app/features/settings/data/settings_repository.dart';
import 'package:hoomi_app/features/settings/models/settings_models.dart';
import 'package:hoomi_app/l10n/app_localizations.dart';

import '../../helpers/mock_settings_repository.dart';

/// Records [setGroup] calls instead of touching prefs / the id provider.
class _FakeActiveGroupNotifier extends ActiveGroupNotifier {
  final calls = <GroupInfo>[];

  @override
  Future<void> setGroup(GroupInfo group) async {
    calls.add(group);
    state = group;
  }
}

const _created = GroupInfo(id: 'g-new', name: 'Our flat', currency: 'eur');
const _joined = GroupInfo(id: 'g-joined', name: 'Smiths', currency: '');
const _joinedFull = GroupInfo(id: 'g-joined', name: 'Smiths', currency: 'usd');
const _token = 'ABCDEFGHIJKLMNOPQRSTUVWXYZ';

void main() {
  late MockSettingsRepository repo;
  late _FakeActiveGroupNotifier active;
  late int reloads;

  setUp(() {
    repo = MockSettingsRepository();
    active = _FakeActiveGroupNotifier();
    reloads = 0;
    when(
      () => repo.fetchAllGroups(cancelToken: any(named: 'cancelToken')),
    ).thenAnswer((_) async => [_created, _joinedFull]);
  });

  Future<void> pump(
    WidgetTester tester, {
    bool loadFailed = false,
    Locale locale = const Locale('en'),
    double textScale = 1.0,
    Size size = const Size(390, 844),
    Brightness brightness = Brightness.light,
  }) async {
    tester.view.physicalSize = size;
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          settingsRepositoryProvider.overrideWithValue(repo),
          activeGroupNotifierProvider.overrideWith((ref) => active),
        ],
        child: MaterialApp(
          locale: locale,
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          theme: AppTheme.buildTheme(
            state: AppearanceState(),
            brightness: brightness,
          ),
          // Applies to the bottom sheets too, not just the screen.
          builder: (context, child) => MediaQuery(
            data: MediaQuery.of(
              context,
            ).copyWith(textScaler: TextScaler.linear(textScale)),
            child: child!,
          ),
          home: Scaffold(
            body: SafeArea(
              child: NoCollectionsScreen(
                loadFailed: loadFailed,
                onRetry: () => reloads++,
              ),
            ),
          ),
        ),
      ),
    );
    await tester.pumpAndSettle();
  }

  Future<void> openSheet(WidgetTester tester, String action) async {
    await tester.ensureVisible(find.text(action));
    await tester.tap(find.text(action));
    await tester.pumpAndSettle();
  }

  Future<void> submit(WidgetTester tester, String label) async {
    await tester.ensureVisible(find.text(label));
    await tester.tap(find.text(label));
    await tester.pump();
  }

  void stubCreate(Future<GroupInfo> Function() answer) {
    when(
      () => repo.createGroup(
        any(),
        skipTenant: any(named: 'skipTenant'),
        cancelToken: any(named: 'cancelToken'),
      ),
    ).thenAnswer((_) => answer());
  }

  void stubAccept(Future<GroupInfo> Function() answer) {
    when(
      () => repo.acceptInvitation(
        any(),
        skipTenant: any(named: 'skipTenant'),
        cancelToken: any(named: 'cancelToken'),
      ),
    ).thenAnswer((_) => answer());
  }

  group('NoCollectionsScreen', () {
    testWidgets('no home offers create, join, retry and sign out', (
      tester,
    ) async {
      await pump(tester);

      // Redesign: "Name your home" with the name field and Create inline,
      // and a Join card (the old Create / Join buttons opened sheets).
      expect(find.text('Name your home'), findsOneWidget);
      expect(find.byKey(const ValueKey('noHomeNameField')), findsOneWidget);
      expect(find.text('Create home'), findsOneWidget);
      expect(find.text('Join'), findsOneWidget);
      expect(find.text('Sign out'), findsOneWidget);
      await tester.ensureVisible(find.text('Retry'));
      await tester.tap(find.text('Retry'));
      expect(reloads, 1);
    });

    testWidgets('load failed keeps Retry and still offers create/join', (
      tester,
    ) async {
      await pump(tester, loadFailed: true);

      expect(find.text("Couldn't load your home"), findsOneWidget);
      expect(find.text('Retry'), findsOneWidget);
      expect(find.text('Create a home'), findsOneWidget);
      expect(find.text('Join'), findsOneWidget);
    });

    testWidgets('create: the name is capped at 255 characters', (tester) async {
      await pump(tester);

      final field = find.byKey(const ValueKey('noHomeNameField'));
      await tester.enterText(field, 'a' * 300);
      await tester.pump();

      final text = tester.widget<TextField>(
        find.descendant(of: field, matching: find.byType(TextField)),
      );
      expect(text.controller!.text.length, 255);
      expect(text.maxLength, 255);
      expect(text.textInputAction, TextInputAction.done);
    });

    testWidgets('create: empty or blank name is rejected without a request', (
      tester,
    ) async {
      await pump(tester);

      await tester.enterText(
        find.byKey(const ValueKey('noHomeNameField')),
        '   ',
      );
      await submit(tester, 'Create home');
      await tester.pump();

      expect(find.text('Enter a name for your home'), findsOneWidget);
      verifyNever(
        () => repo.createGroup(
          any(),
          skipTenant: any(named: 'skipTenant'),
          cancelToken: any(named: 'cancelToken'),
        ),
      );
    });

    testWidgets(
      'create: trims the name, disables submit while saving, makes the '
      'group active and reloads',
      (tester) async {
        final completer = Completer<GroupInfo>();
        stubCreate(() => completer.future);
        await pump(tester);

        await tester.enterText(
          find.byKey(const ValueKey('noHomeNameField')),
          '  Our flat  ',
        );
        await submit(tester, 'Create home');

        // HButton(loading:) ignores taps and shows a spinner.
        final submitButton = find.widgetWithText(HButton, 'Create home');
        expect(tester.widget<HButton>(submitButton).loading, isTrue);
        expect(
          find.descendant(
            of: submitButton,
            matching: find.byType(CircularProgressIndicator),
          ),
          findsOneWidget,
        );
        verify(
          () => repo.createGroup(
            'Our flat',
            skipTenant: true,
            cancelToken: any(named: 'cancelToken'),
          ),
        ).called(1);

        completer.complete(_created);
        await tester.pumpAndSettle();

        expect(active.calls, [_created]);
        expect(reloads, 1);
        // Inline (no sheet to close): done saving; the reload swaps the
        // screen for the dashboard.
        expect(tester.widget<HButton>(submitButton).loading, isFalse);
        expect(find.text('Welcome to Our flat'), findsOneWidget);
        // Created group already has its currency: no extra fetch.
        verifyNever(
          () => repo.fetchAllGroups(cancelToken: any(named: 'cancelToken')),
        );
      },
    );

    testWidgets('create: limit error is shown inline and nothing changes', (
      tester,
    ) async {
      stubCreate(
        () => Future.error(
          const ForbiddenException(
            message: 'collection limit reached: 1/1 collections',
          ),
        ),
      );
      await pump(tester);

      await tester.enterText(
        find.byKey(const ValueKey('noHomeNameField')),
        'Flat',
      );
      await submit(tester, 'Create home');
      await tester.pumpAndSettle();

      expect(
        find.text("You've reached the number of homes your plan allows."),
        findsOneWidget,
      );
      expect(active.calls, isEmpty);
      expect(reloads, 0);
      // Submit is enabled again for a retry.
      final button = tester.widget<HButton>(
        find.widgetWithText(HButton, 'Create home'),
      );
      expect(button.loading, isFalse);
      expect(button.onPressed, isNotNull);
    });

    testWidgets('create: other failures show the generic error', (
      tester,
    ) async {
      stubCreate(
        () => Future.error(const ServerException(message: 'Unknown Error')),
      );
      await pump(tester);

      await tester.enterText(
        find.byKey(const ValueKey('noHomeNameField')),
        'Flat',
      );
      await submit(tester, 'Create home');
      await tester.pumpAndSettle();

      expect(find.text("Couldn't create the home. Try again."), findsOneWidget);
    });

    testWidgets(
      'join with a code: accepts it, activates the full group, reloads',
      (tester) async {
        stubAccept(() async => _joined);
        await pump(tester);
        await openSheet(tester, 'Join');

        // Typed in lower case; base32 codes are upper case.
        await tester.enterText(
          find.byKey(const ValueKey('noHomeCodeField')),
          ' ${_token.toLowerCase()} ',
        );
        await submit(tester, 'Join home');
        await tester.pumpAndSettle();

        verify(
          () => repo.acceptInvitation(
            _token,
            skipTenant: true,
            cancelToken: any(named: 'cancelToken'),
          ),
        ).called(1);
        // {id, name} first, then the full group with its currency.
        expect(active.calls, [_joined, _joinedFull]);
        expect(reloads, 1);
        expect(find.text('Welcome to Smiths'), findsOneWidget);
      },
    );

    testWidgets('join with a pasted app invite link extracts the token', (
      tester,
    ) async {
      stubAccept(() async => _joined);
      await pump(tester);
      await openSheet(tester, 'Join');

      await tester.enterText(
        find.byKey(const ValueKey('noHomeCodeField')),
        'https://hoomi-backend.kinan.me/invite/$_token',
      );
      await submit(tester, 'Join home');
      await tester.pumpAndSettle();

      verify(
        () => repo.acceptInvitation(
          _token,
          skipTenant: true,
          cancelToken: any(named: 'cancelToken'),
        ),
      ).called(1);
      expect(reloads, 1);
    });

    testWidgets('join: a link without a token is rejected locally', (
      tester,
    ) async {
      await pump(tester);
      await openSheet(tester, 'Join');

      await tester.enterText(
        find.byKey(const ValueKey('noHomeCodeField')),
        'https://hoomi.example.com/settings',
      );
      await submit(tester, 'Join home');
      await tester.pump();

      expect(
        find.text("That isn't a valid invite code or link"),
        findsOneWidget,
      );
      verifyNever(
        () => repo.acceptInvitation(
          any(),
          skipTenant: any(named: 'skipTenant'),
          cancelToken: any(named: 'cancelToken'),
        ),
      );
    });

    testWidgets('join: unknown code (404) is shown inline', (tester) async {
      stubAccept(
        () => Future.error(const NotFoundException(message: 'Not Found')),
      );
      await pump(tester);
      await openSheet(tester, 'Join');

      await tester.enterText(
        find.byKey(const ValueKey('noHomeCodeField')),
        _token,
      );
      await submit(tester, 'Join home');
      await tester.pumpAndSettle();

      expect(
        find.text('No invite matches this code. Check it and try again.'),
        findsOneWidget,
      );
      expect(active.calls, isEmpty);
      expect(reloads, 0);
    });

    for (final (code, message) in [
      ('invitation_expired', 'This invite has expired. Ask for a new one.'),
      (
        'invitation_used_up',
        'This invite has already been used up. Ask for a new one.',
      ),
      ('already_member', "You're already a member of this home."),
    ]) {
      testWidgets('join: error code $code has its own message (D11)', (
        tester,
      ) async {
        stubAccept(
          () => Future.error(
            code == 'already_member'
                ? ConflictException(message: 'conflict', code: code)
                : ServerException(message: 'gone', code: code),
          ),
        );
        await pump(tester);
        await openSheet(tester, 'Join');
        await tester.enterText(
          find.byKey(const ValueKey('noHomeCodeField')),
          _token,
        );
        await submit(tester, 'Join home');
        await tester.pumpAndSettle();

        expect(find.text(message), findsOneWidget);
        expect(active.calls, isEmpty);
      });
    }

    testWidgets('join: member_limit_reached shows the full-home message', (
      tester,
    ) async {
      stubAccept(
        () => Future.error(
          const ForbiddenException(
            message: 'forbidden',
            code: 'member_limit_reached',
          ),
        ),
      );
      await pump(tester);
      await openSheet(tester, 'Join');
      await tester.enterText(
        find.byKey(const ValueKey('noHomeCodeField')),
        _token,
      );
      await submit(tester, 'Join home');
      await tester.pumpAndSettle();

      expect(
        find.text('This home has reached its member limit.'),
        findsOneWidget,
      );
    });

    testWidgets('join sheet opened from an invite link is prefilled', (
      tester,
    ) async {
      stubAccept(() async => _joined);
      await tester.pumpWidget(
        ProviderScope(
          overrides: [
            settingsRepositoryProvider.overrideWithValue(repo),
            activeGroupNotifierProvider.overrideWith((ref) => active),
          ],
          child: MaterialApp(
            localizationsDelegates: AppLocalizations.localizationsDelegates,
            supportedLocales: AppLocalizations.supportedLocales,
            theme: AppTheme.buildTheme(
              state: AppearanceState(),
              brightness: Brightness.light,
            ),
            home: Scaffold(
              body: Builder(
                builder: (context) => TextButton(
                  onPressed: () =>
                      showJoinHomeSheet(context, onDone: () {}, code: _token),
                  child: const Text('open'),
                ),
              ),
            ),
          ),
        ),
      );
      await tester.tap(find.text('open'));
      await tester.pumpAndSettle();

      expect(find.text(_token), findsOneWidget);
      await submit(tester, 'Join home');
      await tester.pumpAndSettle();
      verify(
        () => repo.acceptInvitation(
          _token,
          skipTenant: true,
          cancelToken: any(named: 'cancelToken'),
        ),
      ).called(1);
    });

    testWidgets('320px, text scale 2, Arabic: screen and sheets fit', (
      tester,
    ) async {
      stubAccept(
        () => Future.error(const ServerException(message: 'Unknown Error')),
      );
      await pump(
        tester,
        locale: const Locale('ar'),
        textScale: 2.0,
        size: const Size(320, 640),
      );
      expect(tester.takeException(), isNull);
      expect(
        Directionality.of(tester.element(find.byType(NoCollectionsScreen))),
        TextDirection.rtl,
      );

      // Create is inline on the screen now.
      await tester.enterText(find.byKey(const ValueKey('noHomeNameField')), '');
      await submit(tester, 'إنشاء المنزل');
      await tester.pump();
      expect(find.text('أدخل اسمًا لمنزلك'), findsOneWidget);
      expect(tester.takeException(), isNull);

      await openSheet(tester, 'انضم');
      await tester.enterText(
        find.byKey(const ValueKey('noHomeCodeField')),
        _token,
      );
      await submit(tester, 'انضمام');
      await tester.pumpAndSettle();
      expect(find.textContaining('لا يمكن استخدام هذه الدعوة'), findsOneWidget);
      expect(tester.takeException(), isNull);
    });

    testWidgets(
      'create sheet (group switcher): cancel, then create closes it',
      (tester) async {
        stubCreate(() async => _created);
        await tester.pumpWidget(
          ProviderScope(
            overrides: [
              settingsRepositoryProvider.overrideWithValue(repo),
              activeGroupNotifierProvider.overrideWith((ref) => active),
            ],
            child: MaterialApp(
              localizationsDelegates: AppLocalizations.localizationsDelegates,
              supportedLocales: AppLocalizations.supportedLocales,
              theme: AppTheme.buildTheme(
                state: AppearanceState(),
                brightness: Brightness.light,
              ),
              home: Scaffold(
                body: Builder(
                  builder: (context) => TextButton(
                    onPressed: () =>
                        showCreateHomeSheet(context, onDone: () => reloads++),
                    child: const Text('open'),
                  ),
                ),
              ),
            ),
          ),
        );
        await tester.tap(find.text('open'));
        await tester.pumpAndSettle();
        expect(find.text('Create a home'), findsOneWidget); // sheet title
        await tester.tap(find.text('Cancel'));
        await tester.pumpAndSettle();
        expect(find.byKey(const ValueKey('noHomeNameField')), findsNothing);

        await tester.tap(find.text('open'));
        await tester.pumpAndSettle();
        await tester.enterText(
          find.byKey(const ValueKey('noHomeNameField')),
          '  Our flat  ',
        );
        await submit(tester, 'Create home');
        await tester.pumpAndSettle();
        verify(
          () => repo.createGroup(
            'Our flat',
            skipTenant: true,
            cancelToken: any(named: 'cancelToken'),
          ),
        ).called(1);
        expect(active.calls, [_created]);
        expect(reloads, 1);
        expect(find.text('Create home'), findsNothing); // sheet closed
        expect(find.text('Welcome to Our flat'), findsOneWidget);
      },
    );

    testWidgets('renders in dark mode', (tester) async {
      await pump(tester, brightness: Brightness.dark);
      await openSheet(tester, 'Join');
      expect(tester.takeException(), isNull);
      expect(find.text('Join a home'), findsOneWidget);
    });
  });

  group('parseInviteToken', () {
    test('bare codes are trimmed; base32 codes are upper-cased', () {
      expect(parseInviteToken('  ${_token.toLowerCase()} '), _token);
      expect(parseInviteToken('other-token'), 'other-token');
    });

    test('app links: <baseUrl>/invite/<token>', () {
      expect(parseInviteToken('https://h.example/invite/$_token'), _token);
      expect(parseInviteToken('h.example/api/invite/$_token/'), _token);
    });

    test('web links: <origin>?token=<token>', () {
      expect(parseInviteToken('https://h.example/?token=$_token'), _token);
      expect(parseInviteToken('https://h.example/register?token=xyz'), 'xyz');
    });

    test('empty input, codes with spaces and links without a token', () {
      expect(parseInviteToken('   '), isNull);
      expect(parseInviteToken('two words'), isNull);
      expect(parseInviteToken('https://h.example/settings'), isNull);
      expect(parseInviteToken('https://h.example/invite/'), isNull);
    });
  });
}
