import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/features/wardrobe/controllers/wardrobe_reports_controller.dart';
import 'package:hoomi_app/features/wardrobe/data/wardrobe_planning_repository.dart';
import 'package:hoomi_app/features/wardrobe/models/wardrobe_planning_models.dart';
import 'package:mocktail/mocktail.dart';

class _MockRepository extends Mock implements WardrobePlanningRepository {}

void main() {
  test('exactly the six verbs confirmed by reports.md are supported', () {
    expect(kWardrobeReportVerbs, [
      'keep',
      'repair',
      'sell',
      'donate',
      'replace',
      'buy',
    ]);
  });

  late _MockRepository repository;
  late CancelToken cancelToken;

  setUp(() {
    repository = _MockRepository();
    cancelToken = CancelToken();
  });

  test('load populates the report for the given verb', () async {
    when(
      () => repository.fetchReport(
        'sell',
        cancelToken: any(named: 'cancelToken'),
      ),
    ).thenAnswer(
      (_) async => const WardrobeReport(
        verb: 'sell',
        coverage: WardrobeCoverage(),
        candidates: [
          WardrobeReportCandidate(
            itemId: 'item-1',
            name: 'Wool coat',
            reason: 'Not worn in 180+ days',
          ),
        ],
      ),
    );
    final controller = WardrobeReportController(
      verb: 'sell',
      repository: repository,
      cancelToken: cancelToken,
    );
    addTearDown(controller.dispose);

    await controller.load();

    expect(controller.state.status, WardrobeReportStatus.loaded);
    expect(controller.state.report!.candidates.single.name, 'Wool coat');
  });

  test(
    'a load failure surfaces as failure, never a stale empty report',
    () async {
      when(
        () => repository.fetchReport(
          'buy',
          cancelToken: any(named: 'cancelToken'),
        ),
      ).thenThrow(Exception('boom'));
      final controller = WardrobeReportController(
        verb: 'buy',
        repository: repository,
        cancelToken: cancelToken,
      );
      addTearDown(controller.dispose);

      await controller.load();

      expect(controller.state.status, WardrobeReportStatus.failure);
      expect(controller.state.report, isNull);
    },
  );
}
