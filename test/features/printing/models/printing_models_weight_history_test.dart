import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/features/printing/models/printing_models.dart';

void main() {
  group('WeightHistoryEntry round-trip', () {
    test('parses backend payload — no reason, has printJobId', () {
      final json = <String, dynamic>{
        'id': 'wh-1',
        'source': 'print_job',
        'delta': -25.5,
        'resultingWeight': 750.0,
        'printJobId': 'job-1',
        'createdAt': '2024-01-15T12:00:00Z',
      };
      final entry = WeightHistoryEntry.fromJson(json);
      expect(entry.id, 'wh-1');
      expect(entry.source, 'print_job');
      expect(entry.delta, -25.5);
      expect(entry.printJobId, 'job-1');
    });

    test('manual source has printJobId = null', () {
      final entry = WeightHistoryEntry.fromJson(<String, dynamic>{
        'id': 'wh-2',
        'source': 'manual',
        'delta': -10.0,
        'resultingWeight': 740.0,
        'createdAt': '2024-01-15T13:00:00Z',
      });
      expect(entry.source, 'manual');
      expect(entry.printJobId, isNull);
    });

    test('no reason field in backend payload (legitimately absent)', () {
      final entry = WeightHistoryEntry(
        id: 'wh-3',
        source: 'manual',
        delta: -1.0,
        resultingWeight: 100.0,
      );
      expect(entry.printJobId, isNull);
    });
  });

  group('source values', () {
    test('accepts both manual and print_job', () {
      final manual = WeightHistoryEntry(
        id: 'a',
        source: 'manual',
        delta: 0,
        resultingWeight: 0,
      );
      final job = WeightHistoryEntry(
        id: 'b',
        source: 'print_job',
        delta: 0,
        resultingWeight: 0,
        printJobId: 'job-7',
      );
      expect(manual.source, 'manual');
      expect(job.source, 'print_job');
    });
  });
}
