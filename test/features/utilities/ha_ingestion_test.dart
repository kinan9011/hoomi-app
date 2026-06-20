import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/features/utilities/models/utilities_models.dart';

void main() {
  group('HaIngestionOut', () {
    test('fromJson parses devices list', () {
      final json = {
        'meterId': 'm1',
        'devices': [
          {'deviceName': 'Fridge', 'consumptionKwh': 30.0, 'costEstimate': 5.0, 'percentageShare': 25.0},
          {'deviceName': 'AC', 'consumptionKwh': 90.0, 'costEstimate': 15.0, 'percentageShare': 75.0},
        ],
      };
      final out = HaIngestionOut.fromJson(json);
      expect(out.devices.length, 2);
      expect(out.devices.first.deviceName, 'Fridge');
    });

    test('empty devices list parses correctly', () {
      final json = {'meterId': 'm1', 'devices': []};
      final out = HaIngestionOut.fromJson(json);
      expect(out.devices.isEmpty, isTrue);
    });

    test('missing devices key defaults to empty list', () {
      final out = HaIngestionOut.fromJson({'meterId': 'm1'});
      expect(out.devices.isEmpty, isTrue);
    });
  });
}
