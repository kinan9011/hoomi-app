import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/features/wardrobe/ui/items/widgets/wardrobe_dedup_precision_math.dart';

void main() {
  test('computes precision and recall from a confusion matrix', () {
    final result = computeDedupPrecisionRecall(
      truePositive: 8,
      falsePositive: 2,
      falseNegative: 4,
    );

    expect(result.precision, closeTo(0.8, 1e-9)); // 8 / (8+2)
    expect(result.recall, closeTo(2 / 3, 1e-9)); // 8 / (8+4)
  });

  test('precision is 0.0 (not NaN) with no predicted positives', () {
    final result = computeDedupPrecisionRecall(
      truePositive: 0,
      falsePositive: 0,
      falseNegative: 5,
    );

    expect(result.precision, 0.0);
    expect(result.recall, 0.0);
  });

  test('recall is 0.0 (not NaN) with no actual positives', () {
    final result = computeDedupPrecisionRecall(
      truePositive: 0,
      falsePositive: 3,
      falseNegative: 0,
    );

    expect(result.precision, 0.0);
    expect(result.recall, 0.0);
  });

  test('a perfect classifier scores 1.0 on both', () {
    final result = computeDedupPrecisionRecall(
      truePositive: 10,
      falsePositive: 0,
      falseNegative: 0,
    );

    expect(result.precision, 1.0);
    expect(result.recall, 1.0);
  });
}
