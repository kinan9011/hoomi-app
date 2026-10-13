// ignore_for_file: prefer_const_constructors
import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/features/printing/data/printing_label_presets_controller.dart';
import 'package:hoomi_app/features/printing/data/printing_repository.dart';
import 'package:hoomi_app/features/printing/models/printing_models.dart';
import 'package:mocktail/mocktail.dart';

class _MockRepo extends Mock implements PrintingRepository {}

LabelPreset _preset({String id = 'p1', String name = 'Drawer Labels'}) =>
    LabelPreset(
      id: id,
      name: name,
      paperSize: PaperSize.custom,
      widthMm: 70.0,
      heightMm: 50.0,
      createdAt: DateTime.utc(2026, 7, 18),
      updatedAt: DateTime.utc(2026, 7, 18),
    );

void main() {
  late _MockRepo repo;

  setUp(() {
    repo = _MockRepo();
    registerFallbackValue(CancelToken());
  });

  group('PrintingLabelPresetsController', () {
    test('initial refresh loads list and transitions to loaded', () async {
      when(
        () => repo.fetchLabelPresets(cancelToken: any(named: 'cancelToken')),
      ).thenAnswer(
        (_) async => [_preset(), _preset(id: 'p2', name: 'A4 Sheet')],
      );

      final controller = PrintingLabelPresetsController(repo);
      // Pump microtasks so the constructor's refresh() can complete.
      await Future<void>.delayed(Duration.zero);
      await Future<void>.delayed(Duration.zero);

      expect(controller.state.status, PrintingLabelPresetsStatus.loaded);
      expect(controller.state.presets, hasLength(2));
      expect(controller.state.presets.last.name, 'A4 Sheet');
    });

    test('empty list transitions to empty status', () async {
      when(
        () => repo.fetchLabelPresets(cancelToken: any(named: 'cancelToken')),
      ).thenAnswer((_) async => const <LabelPreset>[]);

      final controller = PrintingLabelPresetsController(repo);
      await Future<void>.delayed(Duration.zero);
      await Future<void>.delayed(Duration.zero);

      expect(controller.state.status, PrintingLabelPresetsStatus.empty);
      expect(controller.state.presets, isEmpty);
    });

    test('applyCreated on an empty list leaves the empty state', () async {
      when(
        () => repo.fetchLabelPresets(cancelToken: any(named: 'cancelToken')),
      ).thenAnswer((_) async => const <LabelPreset>[]);
      final controller = PrintingLabelPresetsController(repo);
      await Future<void>.delayed(Duration.zero);
      await Future<void>.delayed(Duration.zero);

      await controller.applyCreated(_preset());
      expect(controller.state.status, PrintingLabelPresetsStatus.loaded);

      await controller.applyDeleted('p1');
      expect(controller.state.status, PrintingLabelPresetsStatus.empty);
    });

    test('repo throws → status failure with error preserved', () async {
      when(
        () => repo.fetchLabelPresets(cancelToken: any(named: 'cancelToken')),
      ).thenThrow(
        DioException(
          requestOptions: RequestOptions(path: ''),
          type: DioExceptionType.connectionError,
        ),
      );

      final controller = PrintingLabelPresetsController(repo);
      await Future<void>.delayed(Duration.zero);
      await Future<void>.delayed(Duration.zero);

      expect(controller.state.status, PrintingLabelPresetsStatus.failure);
      expect(controller.state.error, isA<DioException>());
    });

    test('applyCreated appends to list', () async {
      when(
        () => repo.fetchLabelPresets(cancelToken: any(named: 'cancelToken')),
      ).thenAnswer((_) async => [_preset()]);
      final controller = PrintingLabelPresetsController(repo);
      await Future<void>.delayed(Duration.zero);
      await Future<void>.delayed(Duration.zero);

      final created = _preset(id: 'p2', name: 'New');
      await controller.applyCreated(created);

      expect(controller.state.presets, hasLength(2));
      expect(controller.state.presets.last.name, 'New');
    });

    test('applyUpdated replaces matching id in place', () async {
      when(
        () => repo.fetchLabelPresets(cancelToken: any(named: 'cancelToken')),
      ).thenAnswer(
        (_) async => [_preset(id: 'p1'), _preset(id: 'p2', name: 'A4')],
      );
      final controller = PrintingLabelPresetsController(repo);
      await Future<void>.delayed(Duration.zero);
      await Future<void>.delayed(Duration.zero);

      final updated = _preset(id: 'p2', name: 'A4 Renamed');
      await controller.applyUpdated(updated);

      expect(controller.state.presets, hasLength(2));
      expect(controller.state.presets[1].name, 'A4 Renamed');
    });

    test('applyDeleted removes by id', () async {
      when(
        () => repo.fetchLabelPresets(cancelToken: any(named: 'cancelToken')),
      ).thenAnswer((_) async => [_preset(id: 'p1'), _preset(id: 'p2')]);
      final controller = PrintingLabelPresetsController(repo);
      await Future<void>.delayed(Duration.zero);
      await Future<void>.delayed(Duration.zero);

      await controller.applyDeleted('p1');

      expect(controller.state.presets, hasLength(1));
      expect(controller.state.presets.single.id, 'p2');
    });
  });
}
