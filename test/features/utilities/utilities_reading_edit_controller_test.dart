import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

import 'package:hoomi_app/core/api/dio_provider.dart';
import 'package:hoomi_app/features/utilities/data/utilities_reading_edit_controller.dart';
import 'package:hoomi_app/features/utilities/data/utilities_repository.dart';
import 'package:hoomi_app/features/utilities/models/utilities_models.dart';

class MockRepo extends Mock implements UtilitiesRepository {}

class MockDio extends Mock implements Dio {}

class _FakeReadingUpdate extends Fake implements MeterReadingUpdate {}

MeterReadingOut _reading(String id) {
  return MeterReadingOut(
    id: id,
    groupId: 'g1',
    meterId: 'm1',
    value: 100,
    readingType: ReadingType.cumulative,
    readingAt: DateTime.utc(2026, 1, 1),
    source: ReadingSource.manual,
  );
}

void main() {
  late ProviderContainer container;
  late MockRepo repo;

  setUpAll(() {
    registerFallbackValue(_FakeReadingUpdate());
    registerFallbackValue(Dio());
  });

  setUp(() {
    repo = MockRepo();
    container = ProviderContainer(
      overrides: [
        dioProvider.overrideWithValue(MockDio()),
        utilitiesRepositoryProvider.overrideWithValue(repo),
      ],
    );
  });

  tearDown(() => container.dispose());

  group('ReadingEditController', () {
    test('RE-01: patch() succeeds and returns reading', () async {
      when(
        () => repo.patchReading(
          'm1',
          'r1',
          any(),
          cancelToken: any(named: 'cancelToken'),
        ),
      ).thenAnswer((_) async {
        final base = _reading('r1');
        return base.copyWith(value: 200);
      });

      final ctrl = container.read(readingEditControllerProvider.notifier);
      final result = await ctrl.patch('m1', 'r1', value: 200);

      expect(result.value, 200);
      expect(ctrl.state.status, ReadingEditStatus.success);
    });

    test(
      'RE-02: patch() without any update args throws ArgumentError',
      () async {
        final ctrl = container.read(readingEditControllerProvider.notifier);
        expect(() => ctrl.patch('m1', 'r1'), throwsA(isA<ArgumentError>()));
      },
    );

    test('RE-03: patch() sets failure state when repository throws', () async {
      when(
        () => repo.patchReading(
          'm1',
          'r1',
          any(),
          cancelToken: any(named: 'cancelToken'),
        ),
      ).thenThrow(Exception('boom'));

      final ctrl = container.read(readingEditControllerProvider.notifier);
      await expectLater(
        () => ctrl.patch('m1', 'r1', value: 1),
        throwsA(isA<Exception>()),
      );
      expect(ctrl.state.status, ReadingEditStatus.failure);
    });

    test('RE-04: clearFeedback() resets state to idle', () async {
      when(
        () => repo.patchReading(
          'm1',
          'r1',
          any(),
          cancelToken: any(named: 'cancelToken'),
        ),
      ).thenAnswer((_) async => _reading('r1'));

      final ctrl = container.read(readingEditControllerProvider.notifier);
      await ctrl.patch('m1', 'r1', value: 1);
      ctrl.clearFeedback();

      expect(ctrl.state.status, ReadingEditStatus.idle);
      expect(ctrl.state.error, isNull);
    });
  });
}
