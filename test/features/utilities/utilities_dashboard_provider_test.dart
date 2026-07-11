import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/features/utilities/models/utilities_models.dart';

/// Mirrors the primary meter selection logic from utilitiesPrimaryMeterProvider.
MeterOut? selectPrimaryMeter(List<MeterOut> meters) {
  if (meters.isEmpty) return null;
  return meters.firstWhere(
    (m) => m.type == MeterType.electricity,
    orElse: () => meters.first,
  );
}

void main() {
  group('primary meter selection', () {
    test('selects first electricity meter when present', () {
      final meters = [
        MeterOut(
          id: '1',
          groupId: 'g1',
          name: 'Gas',
          type: MeterType.gas,
          unit: 'm3',
        ),
        MeterOut(
          id: '2',
          groupId: 'g1',
          name: 'Elec',
          type: MeterType.electricity,
          unit: 'kWh',
        ),
        MeterOut(
          id: '3',
          groupId: 'g1',
          name: 'Elec2',
          type: MeterType.electricity,
          unit: 'kWh',
        ),
      ];
      final primary = selectPrimaryMeter(meters);
      expect(primary?.id, '2');
      expect(primary?.type, MeterType.electricity);
    });

    test('falls back to first meter when no electricity meter', () {
      final meters = [
        MeterOut(
          id: '1',
          groupId: 'g1',
          name: 'Gas',
          type: MeterType.gas,
          unit: 'm3',
        ),
        MeterOut(
          id: '2',
          groupId: 'g1',
          name: 'Water',
          type: MeterType.water,
          unit: 'L',
        ),
      ];
      final primary = selectPrimaryMeter(meters);
      expect(primary?.id, '1');
    });

    test('returns null for empty list', () {
      expect(selectPrimaryMeter([]), isNull);
    });
  });
}
