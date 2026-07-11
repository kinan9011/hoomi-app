import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/features/printing/models/printing_models.dart';

void main() {
  group('weight-adjust sheet — weightUsed computation', () {
    test('weightUsed = weightTotal - newRemaining (absolute setter)', () {
      // Sheet math (mirrors `_PrintingWeightAdjustSheetState._doSubmit`):
      //   weightUsed = (spool.weightTotal - userEnteredNewRemaining).clamp(0)
      const weightTotal = 1000.0;
      const newRemaining = 600.0;
      final weightUsed = (weightTotal - newRemaining).clamp(0.0, double.infinity);
      expect(weightUsed, 400.0);
      // Round-trip into the wire DTO the sheet actually sends:
      final body = WeightAdjustment(weightUsed: weightUsed).toJson();
      expect(body['weightUsed'], 400.0);
    });

    test('weightUsed clamps to 0 when newRemaining > weightTotal', () {
      const weightTotal = 1000.0;
      const newRemaining = 1200.0; // over-cap (validator rejects)
      final weightUsed = (weightTotal - newRemaining).clamp(0.0, double.infinity);
      expect(weightUsed, 0.0);
    });

    test('weightUsed clamps to 0 when newRemaining == weightTotal', () {
      const weightTotal = 1000.0;
      const newRemaining = 1000.0;
      final weightUsed = (weightTotal - newRemaining).clamp(0.0, double.infinity);
      expect(weightUsed, 0.0);
    });

    test('WeightAdjustment.toJson emits weightUsed field', () {
      final body = WeightAdjustment(weightUsed: 250.5).toJson();
      expect(body, <String, dynamic>{'weightUsed': 250.5});
    });
  });
}