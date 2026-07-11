import 'package:flutter_test/flutter_test.dart';

/// Mirrors the _buildCsv logic from UtilitiesReadingHistoryScreen.
String buildCsvForTest(List<Map<String, dynamic>> readings) {
  final buf = StringBuffer();
  buf.writeln('id,meter_id,value,mode,recorded_at,notes');
  for (final r in readings) {
    final notes = (r['notes'] as String? ?? '').replaceAll('"', '""');
    final recordedAt = r['recordedAt'] as String? ?? '';
    buf.writeln(
      '${r['id']},${r['meterId']},${r['value']},${r['mode']},"$recordedAt","$notes"',
    );
  }
  return buf.toString();
}

void main() {
  group('CSV export', () {
    test('output starts with correct header row', () {
      final csv = buildCsvForTest([]);
      expect(
        csv.startsWith('id,meter_id,value,mode,recorded_at,notes'),
        isTrue,
      );
    });

    test('data rows are generated for each reading', () {
      final readings = [
        {
          'id': 'r1',
          'meterId': 'm1',
          'value': 10.5,
          'mode': 'cumulative',
          'recordedAt': '2026-01-01T00:00:00Z',
          'notes': '',
        },
        {
          'id': 'r2',
          'meterId': 'm1',
          'value': 20.0,
          'mode': 'delta',
          'recordedAt': '2026-01-02T00:00:00Z',
          'notes': '',
        },
      ];
      final csv = buildCsvForTest(readings);
      final lines = csv.trim().split('\n');
      expect(lines.length, 3); // header + 2 data rows
    });

    test('RFC 4180: double-quotes in notes are escaped', () {
      final readings = [
        {
          'id': 'r1',
          'meterId': 'm1',
          'value': 5.0,
          'mode': 'cumulative',
          'recordedAt': '',
          'notes': 'say "hello"',
        },
      ];
      final csv = buildCsvForTest(readings);
      expect(csv.contains('say ""hello""'), isTrue);
    });
  });
}
