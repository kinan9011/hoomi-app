import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/features/notifications/controllers/notification_preferences_controller.dart';
import 'package:hoomi_app/features/notifications/data/notifications_repository.dart';
import 'package:hoomi_app/features/notifications/models/notification_models.dart';
import 'package:hoomi_app/features/settings/data/settings_repository.dart';
import 'package:mocktail/mocktail.dart';

class _MockNotificationsRepo extends Mock implements NotificationsRepository {}

class _MockSettingsRepo extends Mock implements SettingsRepository {}

void main() {
  late _MockNotificationsRepo notifRepo;
  late _MockSettingsRepo settingsRepo;
  late NotificationPreferencesController controller;

  setUpAll(() {
    registerFallbackValue(<NotificationPreference>[]);
    registerFallbackValue(<NotificationTrigger>[]);
  });

  setUp(() async {
    notifRepo = _MockNotificationsRepo();
    settingsRepo = _MockSettingsRepo();
    when(
      () => notifRepo.fetchPreferencesList(
        cancelToken: any(named: 'cancelToken'),
      ),
    ).thenAnswer(
      (_) async => const [
        NotificationPreference(eventTopic: 'maintenance_due', enabled: false),
      ],
    );
    when(
      () => settingsRepo.fetchNotifiers(cancelToken: any(named: 'cancelToken')),
    ).thenAnswer((_) async => const []);
    when(
      () => notifRepo.fetchTriggers(cancelToken: any(named: 'cancelToken')),
    ).thenAnswer((_) async => const []);
    controller = NotificationPreferencesController(
      notifRepo: notifRepo,
      settingsRepo: settingsRepo,
      cancelToken: CancelToken(),
      debounce: const Duration(milliseconds: 1),
    );
    await controller.load();
  });

  tearDown(() => controller.dispose());

  Future<void> settle() =>
      Future<void>.delayed(const Duration(milliseconds: 20));

  test('lists the canonical topics plus server-only ones', () {
    expect(controller.state.topics, kNotificationPreferenceTopics);
    expect(controller.state.preferenceFor('low_stock').enabled, isTrue);
    expect(controller.state.preferenceFor('maintenance_due').enabled, isFalse);
  });

  test('toggling a topic with no server row adds it and saves it', () async {
    when(
      () => notifRepo.updatePreferencesList(
        any(),
        cancelToken: any(named: 'cancelToken'),
      ),
    ).thenAnswer((_) async {});

    controller.setPreference('low_stock', inAppEnabled: false);
    expect(controller.state.preferenceFor('low_stock').inAppEnabled, isFalse);

    await settle();
    final sent =
        verify(
              () => notifRepo.updatePreferencesList(
                captureAny(),
                cancelToken: any(named: 'cancelToken'),
              ),
            ).captured.single
            as List<NotificationPreference>;
    expect(
      sent.map((p) => p.eventTopic),
      containsAll(['maintenance_due', 'low_stock']),
    );
    expect(
      sent.firstWhere((p) => p.eventTopic == 'low_stock').inAppEnabled,
      isFalse,
    );
  });

  test('rapid toggles are debounced into one save', () async {
    when(
      () => notifRepo.updatePreferencesList(
        any(),
        cancelToken: any(named: 'cancelToken'),
      ),
    ).thenAnswer((_) async {});

    controller
      ..setPreference('low_stock', enabled: false)
      ..setPreference('low_stock', enabled: true)
      ..setPreference('warranty_expiration', externalEnabled: false);
    await settle();

    verify(
      () => notifRepo.updatePreferencesList(
        any(),
        cancelToken: any(named: 'cancelToken'),
      ),
    ).called(1);
  });

  test('a failed save rolls the toggle back and reports it', () async {
    when(
      () => notifRepo.updatePreferencesList(
        any(),
        cancelToken: any(named: 'cancelToken'),
      ),
    ).thenThrow(Exception('403'));

    controller.setPreference('maintenance_due', enabled: true);
    expect(controller.state.preferenceFor('maintenance_due').enabled, isTrue);
    await settle();

    expect(controller.state.preferenceFor('maintenance_due').enabled, isFalse);
    expect(controller.state.saveError, isNotNull);
    expect(controller.state.isSubmitting, isFalse);
  });

  test('trigger changes are sent with the notifier id', () async {
    when(
      () => notifRepo.updatePreferencesList(
        any(),
        cancelToken: any(named: 'cancelToken'),
      ),
    ).thenAnswer((_) async {});
    when(
      () => notifRepo.updateTriggers(
        any(),
        cancelToken: any(named: 'cancelToken'),
      ),
    ).thenAnswer((_) async {});

    controller.setTrigger('low_stock', 'notifier-1', true);
    await settle();

    final sent =
        verify(
              () => notifRepo.updateTriggers(
                captureAny(),
                cancelToken: any(named: 'cancelToken'),
              ),
            ).captured.single
            as List<NotificationTrigger>;
    expect(sent.single.notifierId, 'notifier-1');
    expect(sent.single.enabled, isTrue);
  });
}
