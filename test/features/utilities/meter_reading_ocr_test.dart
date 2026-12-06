import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/features/utilities/data/meter_reading_ocr.dart';

void main() {
  test('pickMeterValue prefers the tallest line over longer serials', () {
    expect(
      pickMeterValue([
        (text: 'Nr. 4711234567', height: 12),
        (text: '0 1 2 3 4,56 m³', height: 40),
        (text: '2019', height: 12),
      ]),
      '01234.56',
    );
  });

  test('pickMeterValue breaks height ties by digit count', () {
    expect(
      pickMeterValue([
        (text: 'kWh 7', height: 30),
        (text: '048213', height: 30),
      ]),
      '048213',
    );
  });

  test('pickMeterValue returns null without digits', () {
    expect(pickMeterValue([(text: 'kWh', height: 30)]), isNull);
    expect(pickMeterValue([]), isNull);
  });
}
