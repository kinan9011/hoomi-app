import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/features/printing/models/printing_models.dart';

void main() {
  group('weight history entry — wire contract', () {
    test('exposes printJobId field (replaces legacy reason)', () {
      final entry = WeightHistoryEntry.fromJson(<String, dynamic>{
        'id': 'wh-1',
        'source': 'print_job',
        'delta': -10.0,
        'resultingWeight': 990.0,
        'printJobId': 'job-abc-123',
        'createdAt': '2024-01-15T12:00:00Z',
      });
      expect(entry.printJobId, 'job-abc-123');
    });

    test('manual source leaves printJobId null', () {
      final entry = WeightHistoryEntry.fromJson(<String, dynamic>{
        'id': 'wh-2',
        'source': 'manual',
        'delta': -5.0,
        'resultingWeight': 985.0,
        'createdAt': '2024-01-15T13:00:00Z',
      });
      expect(entry.printJobId, isNull);
    });

    test('no reason field on the model (matches backend wire)', () {
      // The legacy `reason` field has been removed; the backend never emits
      // it. Make sure WeightHistoryEntry doesn't have a `reason` getter.
      // (We can check this by trying to access it — Dart will throw if it
      // doesn't exist.)
      final entry = WeightHistoryEntry(
        id: 'wh-x',
        source: 'manual',
        delta: 0,
        resultingWeight: 0,
      );
      // ignore: unused_local_variable
      final dyn = entry as dynamic;
      expect(() => dyn.reason, throwsNoSuchMethodError);
    });
  });
}
