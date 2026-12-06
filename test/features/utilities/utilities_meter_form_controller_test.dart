import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/features/utilities/data/utilities_meter_form_controller.dart';
import 'package:hoomi_app/features/utilities/data/utilities_meters_controller.dart';
import 'package:hoomi_app/features/utilities/data/utilities_repository.dart';
import 'package:hoomi_app/features/utilities/models/utilities_models.dart';

void main() {
  test(
    'createMeter invalidates utilitiesMetersControllerProvider on success',
    () async {
      final repository = _FakeUtilitiesRepository();
      final container = ProviderContainer(
        overrides: [utilitiesRepositoryProvider.overrideWithValue(repository)],
      );
      addTearDown(container.dispose);

      container.read(utilitiesMetersControllerProvider);

      final formController = container.read(
        utilitiesMeterFormControllerProvider.notifier,
      );
      await formController.createMeter(
        MeterCreate(
          name: 'New meter',
          type: MeterType.electricity,
          unit: 'kWh',
          active: true,
        ),
      );

      expect(repository.createCalls, 1);
      expect(
        container.read(utilitiesMeterFormControllerProvider).status,
        UtilitiesMeterFormStatus.success,
      );
      container.read(utilitiesMetersControllerProvider);
      expect(repository.fetchMetersCalls, greaterThan(1));
    },
  );

  test(
    'updateMeter invalidates utilitiesMetersControllerProvider on success',
    () async {
      final repository = _FakeUtilitiesRepository();
      final container = ProviderContainer(
        overrides: [utilitiesRepositoryProvider.overrideWithValue(repository)],
      );
      addTearDown(container.dispose);

      container.read(utilitiesMetersControllerProvider);

      final formController = container.read(
        utilitiesMeterFormControllerProvider.notifier,
      );
      await formController.updateMeter(
        'meter-1',
        MeterUpdate(name: 'Renamed', unit: 'kWh'),
      );

      expect(repository.updateCalls, 1);
      expect(
        container.read(utilitiesMeterFormControllerProvider).status,
        UtilitiesMeterFormStatus.success,
      );
      container.read(utilitiesMetersControllerProvider);
      expect(repository.fetchMetersCalls, greaterThan(1));
    },
  );

  test(
    'deleteMeter invalidates utilitiesMetersControllerProvider on success',
    () async {
      final repository = _FakeUtilitiesRepository();
      final container = ProviderContainer(
        overrides: [utilitiesRepositoryProvider.overrideWithValue(repository)],
      );
      addTearDown(container.dispose);

      container.read(utilitiesMetersControllerProvider);

      final formController = container.read(
        utilitiesMeterFormControllerProvider.notifier,
      );
      await formController.deleteMeter('meter-1');

      expect(repository.deleteCalls, 1);
      expect(
        container.read(utilitiesMeterFormControllerProvider).status,
        UtilitiesMeterFormStatus.success,
      );
      container.read(utilitiesMetersControllerProvider);
      expect(repository.fetchMetersCalls, greaterThan(1));
    },
  );

  test('createMeter does not invalidate on failure', () async {
    final repository = _FakeUtilitiesRepository(throwOnCreate: true);
    final container = ProviderContainer(
      overrides: [utilitiesRepositoryProvider.overrideWithValue(repository)],
    );
    addTearDown(container.dispose);

    container.read(utilitiesMetersControllerProvider);
    final fetchCountBefore = repository.fetchMetersCalls;

    final formController = container.read(
      utilitiesMeterFormControllerProvider.notifier,
    );

    await expectLater(
      formController.createMeter(
        MeterCreate(
          name: 'New meter',
          type: MeterType.electricity,
          unit: 'kWh',
          active: true,
        ),
      ),
      throwsA(isA<DioException>()),
    );

    expect(
      container.read(utilitiesMeterFormControllerProvider).status,
      UtilitiesMeterFormStatus.failure,
    );
    expect(repository.fetchMetersCalls, fetchCountBefore);
  });
}

class _FakeUtilitiesRepository extends UtilitiesRepository {
  _FakeUtilitiesRepository({this.throwOnCreate = false}) : super(Dio());

  final bool throwOnCreate;
  int createCalls = 0;
  int updateCalls = 0;
  int deleteCalls = 0;
  int fetchMetersCalls = 0;

  @override
  Future<List<MeterOut>> fetchMeters({CancelToken? cancelToken}) async {
    fetchMetersCalls += 1;
    return [
      MeterOut(
        id: 'meter-1',
        groupId: 'group-1',
        name: 'Kitchen Power',
        type: MeterType.electricity,
        unit: 'kWh',
      ),
    ];
  }

  @override
  Future<MeterStatsOut> fetchMeterStats(
    String meterId, {
    StatsQuery? query,
    CancelToken? cancelToken,
  }) async {
    return MeterStatsOut(
      meterId: meterId,
      periodStart: DateTime.parse('2026-01-01T00:00:00Z'),
      periodEnd: DateTime.parse('2026-02-01T00:00:00Z'),
    );
  }

  @override
  Future<MeterOut> createMeter(
    MeterCreate request, {
    CancelToken? cancelToken,
  }) async {
    createCalls += 1;
    if (throwOnCreate) {
      throw DioException(
        requestOptions: RequestOptions(path: '/meters'),
        type: DioExceptionType.badResponse,
        response: Response(
          requestOptions: RequestOptions(path: '/meters'),
          statusCode: 500,
        ),
      );
    }
    return MeterOut(
      id: 'meter-new',
      groupId: 'group-1',
      name: request.name,
      type: request.type,
      unit: request.unit,
    );
  }

  @override
  Future<MeterOut> updateMeter(
    String id,
    MeterUpdate request, {
    CancelToken? cancelToken,
  }) async {
    updateCalls += 1;
    return MeterOut(
      id: id,
      groupId: 'group-1',
      name: request.name ?? 'Renamed',
      type: request.type ?? MeterType.electricity,
      unit: request.unit ?? 'kWh',
    );
  }

  @override
  Future<void> deleteMeter(String id, {CancelToken? cancelToken}) async {
    deleteCalls += 1;
  }
}
