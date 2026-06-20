import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/features/utilities/models/utilities_models.dart';

void main() {
  group('MeterStatsOut', () {
    test('fromJson parses readings with isAnomaly flag', () {
      final json = {
        'meterId': 'm1',
        'period': '7d',
        'readings': [
          {'id': 'r1', 'meterId': 'm1', 'value': 10.0, 'mode': 'cumulative', 'isAnomaly': true},
          {'id': 'r2', 'meterId': 'm1', 'value': 12.0, 'mode': 'cumulative', 'isAnomaly': false},
        ],
        'totalConsumption': 22.0,
        'anomalyCount': 1,
      };
      final stats = MeterStatsOut.fromJson(json);
      expect(stats.readings.length, 2);
      expect(stats.anomalyCount, 1);
    });

    test('anomaly filter returns only flagged readings', () {
      final readings = [
        AnnotatedReading(id: 'r1', meterId: 'm1', value: 10.0, mode: ReadingMode.cumulative, isAnomaly: true),
        AnnotatedReading(id: 'r2', meterId: 'm1', value: 12.0, mode: ReadingMode.cumulative, isAnomaly: false),
        AnnotatedReading(id: 'r3', meterId: 'm1', value: 99.0, mode: ReadingMode.cumulative, isAnomaly: true),
      ];
      final anomalies = readings.where((r) => r.isAnomaly).toList();
      expect(anomalies.length, 2);
      expect(anomalies.every((r) => r.isAnomaly), isTrue);
    });
  });
}
