import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/core/widgets/glass/glass.dart';
import 'package:hoomi_app/features/food/ui/expiry_format.dart';
import 'package:hoomi_app/l10n/app_localizations_en.dart';

void main() {
  final l10n = AppLocalizationsEn();

  test('expiryLabel follows the design wording', () {
    const table = {
      -1: 'Expired',
      0: 'Today',
      1: 'Tomorrow',
      6: '6 days',
      14: '14 days',
      15: '2 weeks',
      40: '6 weeks',
      59: '8 weeks',
      60: '2 months',
      120: '4 months',
    };
    table.forEach((days, label) {
      expect(expiryLabel(days, l10n), label, reason: 'days=$days');
    });
  });

  test('expiryTone is danger < 0, warn ≤ 3, ok otherwise', () {
    expect(expiryTone(-1), HTone.danger);
    expect(expiryTone(0), HTone.warn);
    expect(expiryTone(3), HTone.warn);
    expect(expiryTone(4), HTone.ok);
  });
}
