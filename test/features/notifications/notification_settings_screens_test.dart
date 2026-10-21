import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/core/widgets/glass/glass.dart';
import 'package:hoomi_app/features/notifications/controllers/notification_preferences_controller.dart';
import 'package:hoomi_app/features/notifications/data/notifications_repository.dart';
import 'package:hoomi_app/features/notifications/models/notification_models.dart';
import 'package:hoomi_app/features/notifications/ui/notification_channel_settings_screen.dart';
import 'package:hoomi_app/features/notifications/ui/notification_preferences_screen.dart';
import 'package:hoomi_app/features/settings/data/settings_repository.dart';
import 'package:hoomi_app/features/settings/models/settings_models.dart';
import 'package:mocktail/mocktail.dart';

import '../../helpers/screen_matrix.dart';
import '../../helpers/glass_scroll.dart';

class _MockNotificationsRepo extends Mock implements NotificationsRepository {}

class _MockSettingsRepo extends Mock implements SettingsRepository {}

const _wideLocales = [
  kMatrixLocaleEn,
  kMatrixLocaleArScaled,
  MatrixLocale(Locale('de'), 2.0),
];

late _MockNotificationsRepo _prefsRepo;

List<Override> _preferencesOverrides() {
  final notifRepo = _prefsRepo = _MockNotificationsRepo();
  final settingsRepo = _MockSettingsRepo();
  registerFallbackValue(<NotificationPreference>[]);
  registerFallbackValue(<NotificationTrigger>[]);
  when(
    () => notifRepo.updatePreferencesList(
      any(),
      cancelToken: any(named: 'cancelToken'),
    ),
  ).thenAnswer((_) async {});
  when(
    () =>
        notifRepo.updateTriggers(any(), cancelToken: any(named: 'cancelToken')),
  ).thenAnswer((_) async {});
  when(
    () =>
        notifRepo.fetchPreferencesList(cancelToken: any(named: 'cancelToken')),
  ).thenAnswer((_) async => const []);
  when(
    () => notifRepo.fetchTriggers(cancelToken: any(named: 'cancelToken')),
  ).thenAnswer((_) async => const []);
  when(
    () => settingsRepo.fetchNotifiers(cancelToken: any(named: 'cancelToken')),
  ).thenAnswer(
    (_) async => [
      GroupNotifier(
        id: 'n1',
        userId: 'u1',
        groupId: 'g1',
        createdAt: DateTime(2026),
        updatedAt: DateTime(2026),
        name: 'Family Telegram channel with a very long name',
        isActive: true,
        url: 'telegram://x',
      ),
    ],
  );
  return [
    notificationPreferencesControllerProvider.overrideWith(
      (ref) => NotificationPreferencesController(
        notifRepo: notifRepo,
        settingsRepo: settingsRepo,
        cancelToken: CancelToken(),
      )..load(),
    ),
  ];
}

List<Override> _channelOverrides() {
  final repo = _MockNotificationsRepo();
  when(() => repo.fetchChannelSettings()).thenAnswer(
    (_) async => const NotificationChannelSettings(quietHoursStart: '22:00'),
  );
  return [notificationsRepositoryProvider.overrideWithValue(repo)];
}

void main() {
  testWidgets('preferences screen survives narrow widths, RTL and 2x text', (
    tester,
  ) async {
    await pumpScreenMatrix(
      tester,
      screenBuilder: () => const NotificationPreferencesScreen(),
      overrides: _preferencesOverrides(),
      widths: const [320, 1024],
      locales: _wideLocales,
    );
  });

  testWidgets('preferences screen shows localized topics and triggers', (
    tester,
  ) async {
    await pumpScreenAt(
      tester,
      screenBuilder: () => const NotificationPreferencesScreen(),
      overrides: _preferencesOverrides(),
    );

    expect(find.text('Low stock'), findsOneWidget);
    // Grouped per module: Low stock + Warranty under Items.
    expect(find.text('Items'), findsOneWidget);
    // Rows are built lazily: scroll to the last topic.
    await tester.scrollUntilCentered(find.text('Maintenance due'), 200);
    expect(find.text('Maintenance due'), findsOneWidget);
    // Fresh account: no server rows, every switch shows the default (on).
    final switches = tester.widgetList<HToggle>(find.byType(HToggle));
    expect(switches, isNotEmpty);
    expect(switches.every((s) => s.value), isTrue);
    expect(find.text('Maintenance'), findsOneWidget);

    await tester.scrollUntilCentered(find.text('Webhook triggers'), 300);
    expect(find.text('Webhook triggers'), findsOneWidget);
  });

  testWidgets('preferences toggle autosaves', (tester) async {
    await pumpScreenAt(
      tester,
      screenBuilder: () => const NotificationPreferencesScreen(),
      overrides: _preferencesOverrides(),
    );

    // First toggle = the "Low stock" topic switch.
    await tester.tap(find.byType(HToggle).first);
    await tester.pump();
    expect(tester.widget<HToggle>(find.byType(HToggle).first).value, isFalse);
    verifyNever(
      () => _prefsRepo.updatePreferencesList(
        any(),
        cancelToken: any(named: 'cancelToken'),
      ),
    );

    // Debounced: nothing for 600 ms, then one save without a Save button.
    await tester.pump(const Duration(milliseconds: 700));
    final sent =
        verify(
              () => _prefsRepo.updatePreferencesList(
                captureAny(),
                cancelToken: any(named: 'cancelToken'),
              ),
            ).captured.single
            as List<NotificationPreference>;
    expect(
      sent.firstWhere((p) => p.eventTopic == 'low_stock').enabled,
      isFalse,
    );
    expect(find.text('Save'), findsNothing);
    await tester.pumpAndSettle();
  });

  testWidgets('turning a topic off disables its channel toggles', (
    tester,
  ) async {
    await pumpScreenAt(
      tester,
      screenBuilder: () => const NotificationPreferencesScreen(),
      overrides: _preferencesOverrides(),
    );
    final before = tester
        .widgetList<HToggle>(find.byType(HToggle))
        .where((t) => t.value)
        .length;
    await tester.tap(find.byType(HToggle).first);
    await tester.pump();
    final after = tester
        .widgetList<HToggle>(find.byType(HToggle))
        .where((t) => t.value)
        .length;
    // The topic switch plus its in-app and webhook switches show off.
    expect(after, before - 3);
    await tester.pump(const Duration(seconds: 1));
  });

  testWidgets('dimmed toggles are disabled for taps and semantics', (
    tester,
  ) async {
    final semantics = tester.ensureSemantics();
    await pumpScreenAt(
      tester,
      screenBuilder: () => const NotificationPreferencesScreen(),
      overrides: _preferencesOverrides(),
    );
    // Topic off -> its in-app and webhook rows are dimmed.
    await tester.tap(find.byType(HToggle).first);
    await tester.pump();
    await tester.pump(const Duration(seconds: 1));
    final inApp = find.ancestor(
      of: find.text('In-app notifications').first,
      matching: find.byType(Opacity),
    );
    expect(
      tester.getSemantics(inApp.first),
      isSemantics(
        label: 'In-app notifications',
        hasEnabledState: true,
        isEnabled: false,
        hasToggledState: true,
        isToggled: false,
        hasTapAction: false,
      ),
    );

    final before = tester
        .widgetList<HToggle>(find.byType(HToggle))
        .map((t) => t.value)
        .toList();
    await tester.tap(find.byType(HToggle).at(1), warnIfMissed: false);
    await tester.tap(find.text('In-app notifications').first);
    await tester.pump(const Duration(seconds: 1));
    final after = tester
        .widgetList<HToggle>(find.byType(HToggle))
        .map((t) => t.value)
        .toList();
    expect(after, before);
    // Only the first change was saved.
    verify(
      () => _prefsRepo.updatePreferencesList(
        any(),
        cancelToken: any(named: 'cancelToken'),
      ),
    ).called(1);
    semantics.dispose();
  });

  testWidgets('channels entry and webhook trigger matrix stay reachable', (
    tester,
  ) async {
    final router = await pumpScreenAt(
      tester,
      screenBuilder: () => const NotificationPreferencesScreen(),
      overrides: _preferencesOverrides(),
    );
    await tester.scrollUntilCentered(
      find.text('Family Telegram channel with a very long name'),
      300,
    );
    expect(find.text('Webhook triggers'), findsOneWidget);
    await tester.scrollUntilCentered(find.text('Low stock').last, 200);
    await tester.tap(find.text('Low stock').last);
    await tester.pump(const Duration(milliseconds: 700));
    verify(
      () => _prefsRepo.updateTriggers(
        any(),
        cancelToken: any(named: 'cancelToken'),
      ),
    ).called(1);

    await tester.scrollUntilCentered(find.text('Notification Channels'), -300);
    await tester.tap(find.text('Notification Channels'));
    await tester.pumpAndSettle();
    expect(
      router.routerDelegate.currentConfiguration.last.matchedLocation,
      '/settings/notification-channels',
    );
  });

  testWidgets('preferences has a back control', (tester) async {
    await pumpScreenAt(
      tester,
      screenBuilder: () => const NotificationPreferencesScreen(),
      overrides: _preferencesOverrides(),
    );
    expect(find.byTooltip('Back'), findsOneWidget);
  });

  testWidgets('channel settings survive narrow widths, RTL and 2x text', (
    tester,
  ) async {
    await pumpScreenMatrix(
      tester,
      screenBuilder: () => const NotificationChannelSettingsScreen(),
      overrides: _channelOverrides(),
      widths: const [320, 1024],
      locales: _wideLocales,
    );
  });

  testWidgets('half-set quiet hours keep a clear button with a label', (
    tester,
  ) async {
    await pumpScreenAt(
      tester,
      screenBuilder: () => const NotificationChannelSettingsScreen(),
      overrides: _channelOverrides(),
    );

    expect(find.byTooltip('Clear Start'), findsOneWidget);
    expect(find.text('Off'), findsOneWidget);
  });

  testWidgets('channel settings keep toggles, Save and a back control', (
    tester,
  ) async {
    registerFallbackValue(const NotificationChannelSettings());
    final repo = _MockNotificationsRepo();
    when(() => repo.fetchChannelSettings()).thenAnswer(
      (_) async => const NotificationChannelSettings(pushEnabled: true),
    );
    when(() => repo.updateChannelSettings(any())).thenAnswer(
      (_) async => const NotificationChannelSettings(pushEnabled: false),
    );
    await pumpScreenAt(
      tester,
      screenBuilder: () => const NotificationChannelSettingsScreen(),
      overrides: [notificationsRepositoryProvider.overrideWithValue(repo)],
    );

    expect(find.byTooltip('Back'), findsOneWidget);
    expect(find.text('Push Notifications'), findsOneWidget);
    expect(find.text('Email Digest'), findsOneWidget);
    expect(find.text('Quiet Hours'), findsOneWidget);
    expect(find.byType(HToggle), findsNWidgets(2));

    await tester.tap(find.byType(HToggle).first);
    await tester.pump();
    await tester.tap(find.text('Save'));
    await tester.pump();
    final sent =
        verify(() => repo.updateChannelSettings(captureAny())).captured.single
            as NotificationChannelSettings;
    expect(sent.pushEnabled, isFalse);
    await tester.pump(const Duration(seconds: 1));
    expect(find.text('Channel settings saved'), findsOneWidget);
    await tester.pump(const Duration(seconds: 6));
  });
}
