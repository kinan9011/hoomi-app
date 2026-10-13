import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/features/reports/data/reports_repository.dart';

class _RecordingAdapter implements HttpClientAdapter {
  RequestOptions? last;

  @override
  void close({bool force = false}) {}

  @override
  Future<ResponseBody> fetch(
    RequestOptions options,
    Stream<List<int>>? requestStream,
    Future<void>? cancelFuture,
  ) async {
    last = options;
    return ResponseBody.fromBytes([37, 80, 68, 70], 200);
  }
}

void main() {
  test('insurance PDF sends lang and the filters (RPT2/RPT4)', () async {
    final adapter = _RecordingAdapter();
    final repo = ReportsRepository(Dio()..httpClientAdapter = adapter);

    await repo.getInsurancePdf(
      locationIds: const ['a', 'b'],
      insuredOnly: true,
      lang: 'de',
    );

    expect(adapter.last!.path, '/api/v1/reporting/insurance');
    expect(adapter.last!.queryParameters, {
      'lang': 'de',
      'location_id': 'a,b',
      'insured_only': 'true',
    });
  });

  test('insurance PDF omits lang when unknown', () async {
    final adapter = _RecordingAdapter();
    final repo = ReportsRepository(Dio()..httpClientAdapter = adapter);

    await repo.getInsurancePdf();

    expect(adapter.last!.queryParameters, isEmpty);
  });
}
