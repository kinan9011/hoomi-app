// Unit tests for WardrobeImportController: the source -> stage -> preview
// -> apply/discard state machine (Wave 6).

import 'dart:convert';

import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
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

  test('apply sends field_key/status per current toggle state', () async {
    when(
      () =>
          repository.stagePaste(any(), cancelToken: any(named: 'cancelToken')),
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
  });

  test('apply copies only the picked URL images, first as cover, and counts '
      'failures without failing the apply', () async {
    when(
      () => repository.stageUrl(any(), cancelToken: any(named: 'cancelToken')),
    ).thenAnswer(
      (_) async => stagedPreview.copyWith(
        sourceType: 'url',
        images: const ['https://a/1.jpg', 'https://a/2.jpg', 'https://a/3.jpg'],
      ),
    );
    when(
      () => repository.apply(
        any(),
        any(),
        cancelToken: any(named: 'cancelToken'),
      ),
    ).thenAnswer((_) async => 'item-1');
    when(
      () => repository.attachImageFromUrl(
        any(),
        any(),
        isCover: any(named: 'isCover'),
        sortOrder: any(named: 'sortOrder'),
        cancelToken: any(named: 'cancelToken'),
      ),
    ).thenAnswer((_) async {});
    when(
      () => repository.attachImageFromUrl(
        any(),
        'https://a/3.jpg',
        isCover: any(named: 'isCover'),
        sortOrder: any(named: 'sortOrder'),
        cancelToken: any(named: 'cancelToken'),
      ),
    ).thenThrow(const FormatException('not an image'));

    await controller.stageUrl('https://a/p');
    expect(controller.state.selectedImages, hasLength(3));
    controller.toggleImage('https://a/2.jpg');

    expect(await controller.apply(), isTrue);
    verify(
      () => repository.attachImageFromUrl(
        'item-1',
        'https://a/1.jpg',
        isCover: true,
        sortOrder: 0,
        cancelToken: any(named: 'cancelToken'),
      ),
    ).called(1);
    verifyNever(
      () => repository.attachImageFromUrl(
        any(),
        'https://a/2.jpg',
        isCover: any(named: 'isCover'),
        sortOrder: any(named: 'sortOrder'),
        cancelToken: any(named: 'cancelToken'),
      ),
    );
    expect(controller.state.stage, WardrobeImportStage.done);
    expect(controller.state.failedImageCount, 1);
  });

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
    List<int> csv(String text) => utf8.encode(text);

    test('pickSpreadsheet parses the header and auto-maps recognizable '
        'columns by index', () {
      final ok = controller.pickSpreadsheet(
        bytes: csv('Name,Unknown Column,Price\nCoat,x,100\n'),
        filename: 'closet.csv',
      );

      expect(ok, isTrue);
      expect(controller.state.stage, WardrobeImportStage.spreadsheetMapping);
      expect(controller.state.spreadsheetMapping, {
        0: 'name',
        1: '',
        2: 'price',
      });
      expect(controller.state.spreadsheetDataRows, 1);
      expect(controller.state.spreadsheetReady, isTrue);
    });

    test('an empty file is rejected and stays on the source picker', () {
      final ok = controller.pickSpreadsheet(
        bytes: csv('\n\n'),
        filename: 'empty.csv',
      );

      expect(ok, isFalse);
      expect(controller.state.stage, WardrobeImportStage.pickSource);
    });

    test('setSpreadsheetColumnMapping overrides one column', () {
      controller.pickSpreadsheet(bytes: csv('Name\nCoat'), filename: 'c.csv');

      controller.setSpreadsheetColumnMapping(0, 'brand');

      expect(controller.state.spreadsheetMapping, {0: 'brand'});
      // No column maps to name any more — upload is blocked.
      expect(controller.state.spreadsheetHasNameColumn, isFalse);
      expect(controller.state.spreadsheetReady, isFalse);
    });

    test('uploadSpreadsheet sends raw header keys and drops skipped columns, '
        'then reports new items', () async {
      var itemsChanged = 0;
      controller = WardrobeImportController(
        repository: repository,
        cancelToken: CancelToken(),
        onItemsChanged: () => itemsChanged++,
      );
      controller.pickSpreadsheet(
        bytes: csv('Name, Junk\nJacket,x\n'),
        filename: 'closet.csv',
      );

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
      expect(itemsChanged, 1);
    });

    test('without a header row the mapping keys are column letters and the '
        'first row counts as data', () async {
      controller.pickSpreadsheet(
        bytes: csv('Jacket,Zara\nCoat,H&M\n'),
        filename: 'raw.csv',
      );
      controller.setSpreadsheetHasHeader(false);
      expect(controller.state.spreadsheetDataRows, 2);
      controller.setSpreadsheetColumnMapping(0, 'name');
      controller.setSpreadsheetColumnMapping(1, 'brand');

      when(
        () => repository.importSpreadsheet(
          any(),
          'raw.csv',
          mapping: {'A': 'name', 'B': 'brand'},
          hasHeader: false,
          cancelToken: any(named: 'cancelToken'),
        ),
      ).thenAnswer(
        (_) async => const WardrobeSpreadsheetResult(importSourceId: 'src'),
      );

      await controller.uploadSpreadsheet();

      verify(
        () => repository.importSpreadsheet(
          any(),
          'raw.csv',
          mapping: {'A': 'name', 'B': 'brand'},
          hasHeader: false,
          cancelToken: any(named: 'cancelToken'),
        ),
      ).called(1);
    });

    test('more than 5000 data rows blocks the upload client-side', () async {
      final rows = List.filled(5001, 'Coat').join('\n');
      controller.pickSpreadsheet(
        bytes: csv('Name\n$rows\n'),
        filename: 'big.csv',
      );

      expect(controller.state.spreadsheetDataRows, 5001);
      expect(controller.state.spreadsheetReady, isFalse);
      await controller.uploadSpreadsheet();
      verifyNever(
        () => repository.importSpreadsheet(
          any(),
          any(),
          mapping: any(named: 'mapping'),
          hasHeader: any(named: 'hasHeader'),
          cancelToken: any(named: 'cancelToken'),
        ),
      );
    });

    test(
      'resetSpreadsheet keeps capabilities and clears spreadsheet state',
      () async {
        when(
          () => repository.capabilities(cancelToken: any(named: 'cancelToken')),
        ).thenAnswer(
          (_) async => const WardrobeImportCapabilities(paste: true),
        );
        await controller.loadCapabilities();
        controller.pickSpreadsheet(bytes: csv('Name\nCoat'), filename: 'c.csv');

        controller.resetSpreadsheet();

        expect(controller.state.stage, WardrobeImportStage.pickSource);
        expect(controller.state.capabilities?.paste, isTrue);
        expect(controller.state.spreadsheetPreview, isNull);
        expect(controller.state.spreadsheetMapping, isEmpty);
      },
    );
  });

  test(
    'apply refuses when every field was unchecked (that is a discard)',
    () async {
      when(
        () => repository.stagePaste(
          any(),
          cancelToken: any(named: 'cancelToken'),
        ),
      ).thenAnswer((_) async => stagedPreview);
      await controller.stagePaste('Brand: X');
      controller.toggleField('name');
      controller.toggleField('price');

      expect(controller.state.acceptedCount, 0);
      expect(await controller.apply(), isFalse);
      verifyNever(
        () => repository.apply(
          any(),
          any(),
          cancelToken: any(named: 'cancelToken'),
        ),
      );
    },
  );

  test(
    'disposing the provider rejects a staged source on a live token',
    () async {
      final container = ProviderContainer(
        overrides: [
          wardrobeTransferRepositoryProvider.overrideWithValue(repository),
        ],
      );
      final sub = container.listen(wardrobeImportControllerProvider, (_, _) {});
      CancelToken? usedToken;
      var called = false;
      when(
        () => repository.stagePaste(
          any(),
          cancelToken: any(named: 'cancelToken'),
        ),
      ).thenAnswer((_) async => stagedPreview);
      when(
        () =>
            repository.reject('src-1', cancelToken: any(named: 'cancelToken')),
      ).thenAnswer((invocation) async {
        called = true;
        usedToken = invocation.namedArguments[#cancelToken] as CancelToken?;
      });

      await container
          .read(wardrobeImportControllerProvider.notifier)
          .stagePaste('Brand: X');
      sub.close();
      container.dispose();
      await Future<void>.delayed(Duration.zero);

      expect(called, isTrue);
      expect(usedToken?.isCancelled ?? false, isFalse);
    },
  );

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
