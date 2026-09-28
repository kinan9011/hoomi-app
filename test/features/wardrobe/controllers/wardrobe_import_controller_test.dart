// Unit tests for WardrobeImportController: the source -> stage -> preview
// -> apply/discard state machine (Wave 6).

import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/features/wardrobe/controllers/wardrobe_import_controller.dart';
import 'package:hoomi_app/features/wardrobe/data/wardrobe_transfer_repository.dart';
import 'package:hoomi_app/features/wardrobe/models/wardrobe_transfer_models.dart';
import 'package:mocktail/mocktail.dart';

class _MockTransferRepository extends Mock
    implements WardrobeTransferRepository {}

void main() {
  late _MockTransferRepository repository;
  late WardrobeImportController controller;

  setUpAll(() {
    registerFallbackValue(
      const WardrobeImportDecision(fieldKey: 'name', status: 'accepted'),
    );
  });

  setUp(() {
    repository = _MockTransferRepository();
    controller = WardrobeImportController(
      repository: repository,
      cancelToken: CancelToken(),
    );
  });

  const stagedPreview = WardrobeImportPreview(
    sourceId: 'src-1',
    sourceType: 'paste',
    sourceRef: 'paste',
    fields: [
      WardrobeImportField(
        fieldKey: 'name',
        value: 'Wool coat',
        kind: 'paste',
        status: 'pending',
      ),
      WardrobeImportField(
        fieldKey: 'price',
        value: '10000',
        kind: 'paste',
        status: 'pending',
      ),
    ],
  );

  test(
    'stagePaste moves to preview with every field accepted by default',
    () async {
      when(
        () => repository.stagePaste(
          any(),
          cancelToken: any(named: 'cancelToken'),
        ),
      ).thenAnswer((_) async => stagedPreview);

      await controller.stagePaste('Brand: X');

      expect(controller.state.stage, WardrobeImportStage.preview);
      expect(controller.state.accepted, {'name': true, 'price': true});
      verifyNever(
        () => repository.apply(
          any(),
          any(),
          cancelToken: any(named: 'cancelToken'),
        ),
      );
    },
  );

  test('toggleField flips only that field', () async {
    when(
      () =>
          repository.stagePaste(any(), cancelToken: any(named: 'cancelToken')),
    ).thenAnswer((_) async => stagedPreview);
    await controller.stagePaste('Brand: X');

    controller.toggleField('price');

    expect(controller.state.accepted, {'name': true, 'price': false});
  });

  test(
    'apply sends field_key/status per current toggle state and stores prefill',
    () async {
      when(
        () => repository.stagePaste(
          any(),
          cancelToken: any(named: 'cancelToken'),
        ),
      ).thenAnswer((_) async => stagedPreview);
      await controller.stagePaste('Brand: X');
      controller.toggleField('price'); // reject price

      when(
        () => repository.apply(
          'src-1',
          any(that: hasLength(2)),
          cancelToken: any(named: 'cancelToken'),
        ),
      ).thenAnswer((_) async => 'item-9');

      final ok = await controller.apply();

      expect(ok, isTrue);
      expect(controller.state.stage, WardrobeImportStage.done);
      expect(controller.state.createdItemId, 'item-9');
      // Only the accepted field is carried into the prefill.
      expect(controller.state.prefill, {'name': 'Wool coat'});

      final captured =
          verify(
                () => repository.apply(
                  'src-1',
                  captureAny(),
                  cancelToken: any(named: 'cancelToken'),
                ),
              ).captured.single
              as List<WardrobeImportDecision>;
      expect(captured, [
        const WardrobeImportDecision(fieldKey: 'name', status: 'accepted'),
        const WardrobeImportDecision(fieldKey: 'price', status: 'rejected'),
      ]);
    },
  );

  test('a zero-source-id preview cannot be applied', () async {
    when(
      () => repository.stageUrl(any(), cancelToken: any(named: 'cancelToken')),
    ).thenAnswer(
      (_) async => const WardrobeImportPreview(
        sourceId: wardrobeZeroSourceId,
        sourceType: 'url',
        sourceRef: 'https://example.com',
      ),
    );

    await controller.stageUrl('https://example.com');
    final ok = await controller.apply();

    expect(ok, isFalse);
    verifyNever(
      () => repository.apply(
        any(),
        any(),
        cancelToken: any(named: 'cancelToken'),
      ),
    );
  });

  test(
    'discard rejects the staged source and resets to initial state',
    () async {
      when(
        () => repository.stagePaste(
          any(),
          cancelToken: any(named: 'cancelToken'),
        ),
      ).thenAnswer((_) async => stagedPreview);
      await controller.stagePaste('Brand: X');

      when(
        () =>
            repository.reject('src-1', cancelToken: any(named: 'cancelToken')),
      ).thenAnswer((_) async {});

      await controller.discard();

      verify(
        () =>
            repository.reject('src-1', cancelToken: any(named: 'cancelToken')),
      ).called(1);
      expect(controller.state.stage, WardrobeImportStage.pickSource);
      expect(controller.state.preview, isNull);
    },
  );

  group('spreadsheet', () {
    test('pickSpreadsheet auto-maps recognizable headers', () {
      controller.pickSpreadsheet(
        bytes: [1, 2, 3],
        filename: 'closet.csv',
        columns: const ['Name', 'Unknown Column', 'Price'],
        hasHeader: true,
      );

      expect(controller.state.stage, WardrobeImportStage.spreadsheetMapping);
      expect(controller.state.spreadsheetMapping, {
        'Name': 'name',
        'Unknown Column': '',
        'Price': 'price',
      });
    });

    test('setSpreadsheetColumnMapping overrides one column', () {
      controller.pickSpreadsheet(
        bytes: [1],
        filename: 'closet.csv',
        columns: const ['Name'],
        hasHeader: true,
      );

      controller.setSpreadsheetColumnMapping('Name', 'brand');

      expect(controller.state.spreadsheetMapping, {'Name': 'brand'});
    });

    test(
      'uploadSpreadsheet drops skipped ("") columns before sending',
      () async {
        controller.pickSpreadsheet(
          bytes: [1],
          filename: 'closet.csv',
          columns: const ['Name', 'Junk'],
          hasHeader: true,
        );
        controller.setSpreadsheetColumnMapping('Junk', '');

        when(
          () => repository.importSpreadsheet(
            any(),
            'closet.csv',
            mapping: {'Name': 'name'},
            hasHeader: true,
            cancelToken: any(named: 'cancelToken'),
          ),
        ).thenAnswer(
          (_) async => const WardrobeSpreadsheetResult(
            importSourceId: 'src-9',
            items: [
              WardrobeSpreadsheetImportedItem(
                profileId: 'p1',
                itemId: 'i1',
                name: 'Jacket',
              ),
            ],
          ),
        );

        await controller.uploadSpreadsheet();

        expect(controller.state.stage, WardrobeImportStage.spreadsheetResult);
        expect(controller.state.spreadsheetResult?.items.single.name, 'Jacket');
      },
    );

    test(
      'resetSpreadsheet keeps capabilities and clears spreadsheet state',
      () async {
        when(
          () => repository.capabilities(cancelToken: any(named: 'cancelToken')),
        ).thenAnswer(
          (_) async => const WardrobeImportCapabilities(paste: true),
        );
        await controller.loadCapabilities();
        controller.pickSpreadsheet(
          bytes: [1],
          filename: 'closet.csv',
          columns: const ['Name'],
          hasHeader: true,
        );

        controller.resetSpreadsheet();

        expect(controller.state.stage, WardrobeImportStage.pickSource);
        expect(controller.state.capabilities?.paste, isTrue);
        expect(controller.state.spreadsheetColumns, isEmpty);
      },
    );
  });

  test('discardIfStaged is a no-op once applied (done stage)', () async {
    when(
      () =>
          repository.stagePaste(any(), cancelToken: any(named: 'cancelToken')),
    ).thenAnswer((_) async => stagedPreview);
    await controller.stagePaste('Brand: X');
    when(
      () => repository.apply(
        any(),
        any(),
        cancelToken: any(named: 'cancelToken'),
      ),
    ).thenAnswer((_) async => 'item-9');
    await controller.apply();

    await controller.discardIfStaged();

    verifyNever(
      () => repository.reject(any(), cancelToken: any(named: 'cancelToken')),
    );
  });
}
