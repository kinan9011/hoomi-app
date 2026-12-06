import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/features/utilities/data/utilities_meters_controller.dart';
import 'package:hoomi_app/features/utilities/data/utilities_repository.dart';
import 'package:hoomi_app/features/utilities/models/utilities_models.dart';

void main() {
  test('85-06 prefetches stats for every loaded meter', () async {
    final repository = _FakeUtilitiesRepository(
      meters: [
        _meter('meter-1', 'Kitchen Power', MeterType.electricity),
        _meter('meter-2', 'Boiler Gas', MeterType.gas),
      ],
    );
    final controller = UtilitiesMetersController(
      repository: repository,
      cancelToken: CancelToken(),
    );

    await controller.load();

    expect(repository.statsCalls, ['meter-1', 'meter-2']);
    expect(controller.state.status, UtilitiesMetersStatus.loaded);
  });

  test(
    'refresh() re-runs load() so pull-to-refresh updates the list',
    () async {
      final repository = _FakeUtilitiesRepository(
        meters: [_meter('meter-1', 'Kitchen Power', MeterType.electricity)],
      );
      final controller = UtilitiesMetersController(
        repository: repository,
        cancelToken: CancelToken(),
      );

      await controller.refresh();

      expect(repository.fetchMetersCalls, 1);
      expect(controller.state.status, UtilitiesMetersStatus.loaded);
      expect(controller.state.meters, hasLength(1));
    },
  );

  test('clearBackgroundError() flips backgroundError back to false', () async {
    final repository = _FakeUtilitiesRepository(meters: const []);
    final controller = UtilitiesMetersController(
      repository: repository,
      cancelToken: CancelToken(),
    );

    controller.state = controller.state.copyWith(backgroundError: true);
    controller.clearBackgroundError();

    expect(controller.state.backgroundError, isFalse);
  });

  test('a 500 on GET /meters is a retryable failure; the request is a bare '
      'GET', () async {
    final requests = <RequestOptions>[];
    var fail = true;
    final dio = Dio()
      ..interceptors.add(
        InterceptorsWrapper(
          onRequest: (o, h) {
            requests.add(o);
            if (fail) {
              h.reject(
                DioException(
                  requestOptions: o,
                  type: DioExceptionType.badResponse,
                  response: Response(requestOptions: o, statusCode: 500),
                ),
              );
            } else {
              h.resolve(
                Response(requestOptions: o, statusCode: 200, data: <dynamic>[]),
              );
            }
          },
        ),
      );
    final controller = UtilitiesMetersController(
      repository: UtilitiesRepository(dio),
      cancelToken: CancelToken(),
    );

    await controller.load();
    expect(controller.state.status, UtilitiesMetersStatus.failure);
    expect(requests.single.method, 'GET');
    expect(requests.single.path, '/api/v1/utilities/meters');
    expect(requests.single.queryParameters, isEmpty);
    expect(requests.single.data, isNull);

    fail = false;
    await controller.load();
    expect(controller.state.status, UtilitiesMetersStatus.empty);
  });
}

class _FakeUtilitiesRepository extends UtilitiesRepository {
  _FakeUtilitiesRepository({required this.meters}) : super(Dio());

  final List<MeterOut> meters;
  final statsCalls = <String>[];
  int fetchMetersCalls = 0;

  @override
  Future<List<MeterOut>> fetchMeters({CancelToken? cancelToken}) async {
    fetchMetersCalls += 1;
    return meters;
  }

  @override
  Future<MeterStatsOut> fetchMeterStats(
    String meterId, {
    StatsQuery? query,
    CancelToken? cancelToken,
  }) async {
    statsCalls.add(meterId);
    return _stats(meterId);
  }
}

MeterOut _meter(String id, String name, MeterType type) {
  return MeterOut(
    id: id,
    groupId: 'group-1',
    name: name,
    type: type,
    unit: 'kWh',
  );
}

MeterStatsOut _stats(String meterId) {
  return MeterStatsOut(
    meterId: meterId,
    periodStart: DateTime.parse('2026-01-01T00:00:00Z'),
    periodEnd: DateTime.parse('2026-02-01T00:00:00Z'),
    consumed: 12,
  );
}
