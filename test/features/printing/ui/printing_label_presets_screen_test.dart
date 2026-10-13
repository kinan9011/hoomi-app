import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/features/printing/data/printing_label_presets_controller.dart';
import 'package:hoomi_app/features/printing/data/printing_repository.dart';
import 'package:hoomi_app/features/printing/models/printing_models.dart';
import 'package:hoomi_app/features/printing/ui/printing_label_presets_screen.dart';
import 'package:mocktail/mocktail.dart';

import '../../../helpers/screen_matrix.dart';

class _MockRepo extends Mock implements PrintingRepository {}

void main() {
  testWidgets('lists presets and opens the create dialog', (tester) async {
    final repo = _MockRepo();
    when(
      () => repo.fetchLabelPresets(cancelToken: any(named: 'cancelToken')),
    ).thenAnswer(
      (_) async => [
        LabelPreset(
          id: 'p1',
          name: 'Drawer labels',
          paperSize: PaperSize.custom,
          widthMm: 70,
          heightMm: 50,
          createdAt: DateTime.utc(2026, 7, 18),
          updatedAt: DateTime.utc(2026, 7, 18),
        ),
      ],
    );

    final overrides = [
      printingLabelPresetsControllerProvider.overrideWith(
        (_) => PrintingLabelPresetsController(repo),
      ),
    ];
    await pumpScreenMatrix(
      tester,
      screenBuilder: () => const PrintingLabelPresetsScreen(),
      overrides: overrides,
    );
    await pumpScreenAt(
      tester,
      screenBuilder: () => const PrintingLabelPresetsScreen(),
      overrides: overrides,
    );

    expect(find.text('Drawer labels'), findsOneWidget);
    await tester.tap(find.byKey(const ValueKey('labelPresetFab')));
    await tester.pumpAndSettle();
    expect(find.byType(Dialog), findsOneWidget);
  });
}
