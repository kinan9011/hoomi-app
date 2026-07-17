import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/features/reports/ui/controllers/label_sheet_controller.dart';

void main() {
  // Required so GlobalKey.currentContext doesn't throw BindingNotInitialized.
  setUpAll(() {
    TestWidgetsFlutterBinding.ensureInitialized();
  });

  late ProviderContainer container;

  setUp(() {
    container = ProviderContainer();
  });
  tearDown(() {
    container.dispose();
  });

  // RPT-03 (validation): validate range before RepaintBoundary capture

  test('RPT-03a: fromId=null → generate() sets error Required', () async {
    final controller = container.read(labelSheetControllerProvider.notifier);
    // fromId and toId are null by default
    final dummyKey = GlobalKey();
    await controller.generate(dummyKey);

    final state = container.read(labelSheetControllerProvider);
    expect(state.error, isNotNull);
    expect(state.error.toString(), contains('Required'));
    expect(state.isLoading, false);
  });

  test(
    'RPT-03b: toId < fromId → generate() sets error Must be >= From ID',
    () async {
      final controller = container.read(labelSheetControllerProvider.notifier);
      controller.setFromId(5);
      controller.setToId(3);

      final dummyKey = GlobalKey();
      await controller.generate(dummyKey);

      final state = container.read(labelSheetControllerProvider);
      expect(state.error, isNotNull);
      expect(state.error.toString(), contains('>='));
      expect(state.isLoading, false);
    },
  );

  test('RPT-03c: range > 100 → generate() sets OOM cap error', () async {
    final controller = container.read(labelSheetControllerProvider.notifier);
    controller.setFromId(1);
    controller.setToId(200);

    final dummyKey = GlobalKey();
    await controller.generate(dummyKey);

    final state = container.read(labelSheetControllerProvider);
    expect(state.error, isNotNull);
    expect(state.error.toString(), contains('100'));
    expect(state.isLoading, false);
  });

  test(
    'RPT-03d: valid range fromId=1 toId=10 does not trigger validation error',
    () async {
      final controller = container.read(labelSheetControllerProvider.notifier);
      controller.setFromId(1);
      controller.setToId(10);

      // Dummy key with no context — generate() will fail at context == null check
      final dummyKey = GlobalKey();
      await controller.generate(dummyKey);

      final state = container.read(labelSheetControllerProvider);
      // Error is set because context is null (not in widget tree), but it must
      // NOT be the range/null validation error — it should be the context error.
      expect(state.error.toString(), isNot(contains('Required')));
      expect(state.error.toString(), isNot(contains('>=')));
      expect(state.error.toString(), isNot(contains('100')));
      expect(state.isLoading, false);
    },
  );

  test('RPT-03e: setFromId/setToId/setColumns update state correctly', () {
    final controller = container.read(labelSheetControllerProvider.notifier);
    controller.setFromId(10);
    controller.setToId(20);
    controller.setColumns(4);

    final state = container.read(labelSheetControllerProvider);
    expect(state.fromId, 10);
    expect(state.toId, 20);
    expect(state.columns, 4);
  });

  test('RPT-03f: copyWith(error: null) clears error field', () {
    const state = LabelSheetState(error: 'some error');
    final cleared = state.copyWith(error: null);
    expect(cleared.error, isNull);
  });
}
