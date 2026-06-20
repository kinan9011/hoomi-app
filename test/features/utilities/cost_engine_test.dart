import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/features/utilities/models/utilities_models.dart';

void main() {
  group('CostEngineOut', () {
    test('fromJson parses all numeric fields', () {
      final json = {
        'meterId': 'm1',
        'consumptionToDate': 120.5,
        'costToDate': 45.0,
        'prepaymentBalance': 30.0,
        'projectedEndBalance': 10.0,
        'projectedDaysRemaining': 12,
      };
      final out = CostEngineOut.fromJson(json);
      expect(out.meterId, 'm1');
      expect(out.consumptionToDate, 120.5);
      expect(out.costToDate, 45.0);
      expect(out.prepaymentBalance, 30.0);
      expect(out.projectedDaysRemaining, 12);
    });

    test('prepaymentBalance positive vs negative', () {
      final positive = CostEngineOut(meterId: 'm1', prepaymentBalance: 10.0);
      final negative = CostEngineOut(meterId: 'm1', prepaymentBalance: -5.0);
      expect((positive.prepaymentBalance ?? 0) >= 0, isTrue);
      expect((negative.prepaymentBalance ?? 0) < 0, isTrue);
    });

    test('fromJson handles null optional fields', () {
      final out = CostEngineOut.fromJson({'meterId': 'm1'});
      expect(out.prepaymentBalance, isNull);
      expect(out.projectedEndBalance, isNull);
    });
  });
}
