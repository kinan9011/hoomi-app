import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/core/api/app_exception.dart';
import 'package:hoomi_app/features/wardrobe/controllers/wardrobe_ai_settings_controller.dart';
import 'package:hoomi_app/features/wardrobe/controllers/wardrobe_mutation_status.dart';
import 'package:hoomi_app/features/wardrobe/data/wardrobe_ai_repository.dart';
import 'package:hoomi_app/features/wardrobe/models/wardrobe_ai_models.dart';
import 'package:mocktail/mocktail.dart';

class _MockWardrobeAiRepository extends Mock implements WardrobeAiRepository {}

const _settings = WardrobeAiSettings(
  provider: 'codex_chatgpt_web',
  baseUrl: 'https://chatgpt.example',
  apiKeyConfigured: true,
  model: 'gpt-5-thinking',
  requestTimeoutSeconds: 90,
  providerEnabled: true,
  generativeEnabled: false,
  perceptionEnabled: false,
  lastCheck: WardrobeAiLastCheck(status: 'never'),
  credentialStorageAvailable: true,
);

void main() {
  setUpAll(() {
    registerFallbackValue(
      const WardrobeAiSettingsUpdate(
        provider: '',
        baseUrl: '',
        model: '',
        requestTimeoutSeconds: 90,
        providerEnabled: false,
        generativeEnabled: false,
        perceptionEnabled: false,
      ),
    );
    registerFallbackValue(const WardrobeAiConnectionTestRequest());
  });

  late _MockWardrobeAiRepository repository;

  setUp(() {
    repository = _MockWardrobeAiRepository();
    when(() => repository.fetchSettings()).thenAnswer((_) async => _settings);
  });

  test('loads settings on construction', () async {
    final controller = WardrobeAiSettingsController(repository);
    await Future<void>.delayed(Duration.zero);
    expect(controller.state.settings, _settings);
    expect(controller.state.loading, isFalse);
  });

  test('save carries generativeEnabled/perceptionEnabled forward from the '
      'current settings rather than clobbering them — this is a full-replace '
      'PUT, not a patch (ai.md)', () async {
    final controller = WardrobeAiSettingsController(repository);
    await Future<void>.delayed(Duration.zero);
    when(() => repository.updateSettings(any())).thenAnswer(
      (_) async => _settings.copyWith(baseUrl: 'https://new.example'),
    );

    final ok = await controller.save(
      baseUrl: 'https://new.example',
      model: _settings.model,
      requestTimeoutSeconds: _settings.requestTimeoutSeconds,
      providerEnabled: _settings.providerEnabled,
    );

    expect(ok, isTrue);
    final sent =
        verify(() => repository.updateSettings(captureAny())).captured.single
            as WardrobeAiSettingsUpdate;
    expect(sent.baseUrl, 'https://new.example');
    expect(sent.generativeEnabled, _settings.generativeEnabled);
    expect(sent.perceptionEnabled, _settings.perceptionEnabled);
  });

  test(
    'a save failure sets saveStatus to failure without losing settings',
    () async {
      final controller = WardrobeAiSettingsController(repository);
      await Future<void>.delayed(Duration.zero);
      when(
        () => repository.updateSettings(any()),
      ).thenThrow(const ServerException(message: 'boom'));

      final ok = await controller.save(
        baseUrl: 'x',
        model: 'x',
        requestTimeoutSeconds: 90,
        providerEnabled: true,
      );

      expect(ok, isFalse);
      expect(controller.state.saveStatus, WardrobeMutationStatus.failure);
      expect(controller.state.settings, _settings);
    },
  );

  test(
    'setPerceptionFlag optimistically updates state without a full settings reload',
    () async {
      final controller = WardrobeAiSettingsController(repository);
      await Future<void>.delayed(Duration.zero);
      when(
        () => repository.setPerceptionFlag(true),
      ).thenAnswer((_) async => const WardrobePerceptionFlag(enabled: true));

      await controller.setPerceptionFlag(true);

      expect(controller.state.settings?.perceptionEnabled, isTrue);
      // Only the initial construction-time load called fetchSettings — the
      // flag toggle is a single-field PUT with an optimistic local update,
      // never a full settings round-trip.
      verify(() => repository.fetchSettings()).called(1);
    },
  );

  test(
    'test() parses a "not ready" result without treating it as a failure',
    () async {
      final controller = WardrobeAiSettingsController(repository);
      await Future<void>.delayed(Duration.zero);
      when(() => repository.testSettings(any())).thenAnswer(
        (_) async => const WardrobeAiConnectionTestResult(
          status: 'error',
          errorCode: 'invalid_api_key',
          persisted: false,
        ),
      );

      await controller.test(draftApiKey: 'bad-key');

      expect(controller.state.testStatus, WardrobeMutationStatus.success);
      expect(controller.state.testResult?.status, 'error');
      // persisted: false -> no reload of settings.
      verify(() => repository.fetchSettings()).called(1);
    },
  );

  test('a persisted test() result reloads settings', () async {
    final controller = WardrobeAiSettingsController(repository);
    await Future<void>.delayed(Duration.zero);
    when(() => repository.testSettings(any())).thenAnswer(
      (_) async => const WardrobeAiConnectionTestResult(
        status: 'ready',
        persisted: true,
      ),
    );

    await controller.test();
    await Future<void>.delayed(Duration.zero);

    verify(() => repository.fetchSettings()).called(2);
  });

  test('a failed flag PUT returns false, keeps the old value and re-enables '
      'the switches', () async {
    var changed = 0;
    final controller = WardrobeAiSettingsController(
      repository,
      onSettingsChanged: () => changed++,
    );
    await Future<void>.delayed(Duration.zero);
    final before = controller.state.settings!.generativeEnabled;
    when(
      () => repository.setSuggestionsFlag(!before),
    ).thenThrow(const ServerException(message: 'boom'));

    final ok = await controller.setGenerativeFlag(!before);

    expect(ok, isFalse);
    expect(controller.state.settings!.generativeEnabled, before);
    expect(controller.state.flagSubmitting, isFalse);
    expect(changed, 0);
  });

  test('every successful write notifies the AI availability gate and a save '
      'drops the stale connection-test result', () async {
    var changed = 0;
    final controller = WardrobeAiSettingsController(
      repository,
      onSettingsChanged: () => changed++,
    );
    await Future<void>.delayed(Duration.zero);
    final current = controller.state.settings!;
    when(() => repository.testSettings(any())).thenAnswer(
      (_) async => const WardrobeAiConnectionTestResult(status: 'ready'),
    );
    when(
      () => repository.setPerceptionFlag(true),
    ).thenAnswer((_) async => const WardrobePerceptionFlag(enabled: true));
    when(
      () => repository.updateSettings(any()),
    ).thenAnswer((_) async => current);

    await controller.test();
    expect(controller.state.testResult, isNotNull);
    await controller.setPerceptionFlag(true);
    await controller.save(
      baseUrl: current.baseUrl,
      model: current.model,
      requestTimeoutSeconds: current.requestTimeoutSeconds,
      providerEnabled: current.providerEnabled,
    );

    expect(changed, 2);
    expect(controller.state.testResult, isNull);
  });
}
