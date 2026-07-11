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
}

class _FakeUtilitiesRepository extends UtilitiesRepository {
  _FakeUtilitiesRepository({required this.meters}) : super(Dio());

  final List<MeterOut> meters;
  final statsCalls = <String>[];

  @override
  Future<List<MeterOut>> fetchMeters({CancelToken? cancelToken}) async =>
      meters;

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
