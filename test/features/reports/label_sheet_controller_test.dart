import 'dart:convert';
import 'dart:typed_data';

import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/features/reports/ui/controllers/label_sheet_controller.dart';

void main() {
  late List<(Uint8List, String, String)> shared;
  late LabelSheetController controller;

  setUp(() {
    shared = [];
    controller = LabelSheetController(
      clock: () => DateTime(2026, 10, 13),
      share: (bytes, name, {required mimeType, origin}) async {
        shared.add((bytes, name, mimeType));
      },
    );
  });
  tearDown(() => controller.dispose());

  group('validation', () {
    test('empty range reports both fields and shares nothing', () async {
      expect(await controller.generate(), isFalse);
      expect(controller.state.showIssues, isTrue);
      expect(controller.state.issues, {
        LabelSheetIssue.fromRequired,
        LabelSheetIssue.toRequired,
      });
      expect(shared, isEmpty);
    });

    test('To below From', () {
      controller
        ..setFromId(5)
        ..setToId(3);
      expect(controller.state.issues, {LabelSheetIssue.rangeOrder});
    });

    test('max labels is inclusive', () {
      controller
        ..setFromId(1)
        ..setToId(LabelSheetState.maxLabels);
      expect(controller.state.issues, isEmpty);
      controller.setToId(LabelSheetState.maxLabels + 1);
      expect(controller.state.issues, {LabelSheetIssue.tooMany});
    });

    test('labels too small for the sheet', () {
      controller
        ..setFromId(1)
        ..setToId(2)
        ..setCols(20); // (210 - 20) / 20 = 9.5 mm < minimum
      expect(controller.state.issues, {LabelSheetIssue.layout});
    });

    test('start position must be on the first sheet', () {
      controller
        ..setFromId(1)
        ..setToId(2)
        ..setStartPosition(9); // 2 × 4 sheet has 8 cells
      expect(controller.state.issues, {LabelSheetIssue.layout});
      controller.setStartPosition(0);
      expect(controller.state.issues, {LabelSheetIssue.layout});
    });
  });

  test('page count includes skipped start cells', () {
    controller
      ..setFromId(1)
      ..setToId(8);
    expect(controller.state.labelCount, 8);
    expect(controller.state.pageCount, 1);
    controller.setStartPosition(2);
    expect(controller.state.pageCount, 2);
  });

  test('generate builds a multi-page PDF and shares it', () async {
    controller
      ..setFromId(10)
      ..setToId(29) // 20 labels, 8 per A4 sheet → 3 pages
      ..setStartPosition(3);

    expect(await controller.generate(), isTrue);

    final (bytes, name, mime) = shared.single;
    expect(name, 'hoomi-labels-2026-10-13.pdf');
    expect(mime, 'application/pdf');
    final pdf = latin1.decode(bytes);
    expect(pdf, startsWith('%PDF'));
    expect(
      RegExp(r'/Type\s*/Page\b').allMatches(pdf).length,
      controller.state.pageCount,
    );
    expect(controller.state.pageCount, 3);
    expect(controller.state.isLoading, isFalse);
    expect(controller.state.error, isNull);
  });

  test('a share failure is reported as an error', () async {
    final failing = LabelSheetController(
      share: (bytes, name, {required mimeType, origin}) =>
          Future.error(StateError('no share sheet')),
    );
    addTearDown(failing.dispose);
    failing
      ..setFromId(1)
      ..setToId(1);

    expect(await failing.generate(), isFalse);
    expect(failing.state.error, isA<StateError>());
    expect(failing.state.isLoading, isFalse);
  });

  test('formatAssetId matches the backend format', () {
    expect(formatAssetId(1), '000-001');
    expect(formatAssetId(123456), '123-456');
    expect(formatAssetId(1234567), '123-4567');
  });

  test('copyWith(error: null) clears error field', () {
    const state = LabelSheetState(error: 'some error');
    expect(state.copyWith(error: null).error, isNull);
  });
}
