import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/features/notifications/controllers/notification_preferences_controller.dart';
import 'package:hoomi_app/features/notifications/data/notifications_repository.dart';
import 'package:hoomi_app/features/notifications/models/notification_models.dart';
import 'package:hoomi_app/features/notifications/ui/notification_channel_settings_screen.dart';
import 'package:hoomi_app/features/notifications/ui/notification_preferences_screen.dart';
import 'package:hoomi_app/features/settings/data/settings_repository.dart';
import 'package:hoomi_app/features/settings/models/settings_models.dart';
import 'package:mocktail/mocktail.dart';

import '../../helpers/screen_matrix.dart';

class _MockNotificationsRepo extends Mock implements NotificationsRepository {}

class _MockSettingsRepo extends Mock implements SettingsRepository {}

const _wideLocales = [
  kMatrixLocaleEn,
  kMatrixLocaleArScaled,
  MatrixLocale(Locale('de'), 2.0),
];

List<Override> _preferencesOverrides() {
  final notifRepo = _MockNotificationsRepo();
  final settingsRepo = _MockSettingsRepo();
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
    expect(find.text('Maintenance due'), findsOneWidget);
    // Fresh account: no server rows, every switch shows the default (on).
    final switches = tester.widgetList<SwitchListTile>(
      find.byType(SwitchListTile),
    );
    expect(switches, isNotEmpty);
    expect(switches.every((s) => s.value), isTrue);

    await tester.scrollUntilVisible(find.text('Webhook triggers'), 300);
    expect(find.text('Webhook triggers'), findsOneWidget);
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
}
