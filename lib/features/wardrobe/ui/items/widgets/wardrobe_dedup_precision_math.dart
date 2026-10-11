// Pure precision/recall math for the dedup settings sheet (Wave 5) — kept
// out of the widget so it's trivially unit-testable without pumping a tree.

/// Standard confusion-matrix precision/recall, each `0.0` (not NaN) when
/// its denominator is zero (no positives predicted / no positives present).
({double precision, double recall}) computeDedupPrecisionRecall({
  required int truePositive,
  required int falsePositive,
  required int falseNegative,
}) {
  final predictedPositive = truePositive + falsePositive;
  final actualPositive = truePositive + falseNegative;
  return (
    precision: predictedPositive == 0 ? 0.0 : truePositive / predictedPositive,
    recall: actualPositive == 0 ? 0.0 : truePositive / actualPositive,
  );
}
