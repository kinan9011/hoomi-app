import 'dart:convert';
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';

/// Guards ARB parity between the EN template and its translations, so a
/// newly-added key can't silently ship untranslated in a shipped locale.
///
/// DE is intentionally excluded — Wave 8 completed AR parity but deferred
/// DE (2,505+ keys missing at the time) to its own wave. Untranslated DE
/// keys fall back to EN at runtime, which is acceptable for a deferred
/// locale but would NOT be acceptable for AR, hence this test only checks
/// AR.
void main() {
  late Map<String, dynamic> en;
  late Map<String, dynamic> ar;

  setUpAll(() {
    en =
        json.decode(File('lib/l10n/app_en.arb').readAsStringSync())
            as Map<String, dynamic>;
    ar =
        json.decode(File('lib/l10n/app_ar.arb').readAsStringSync())
            as Map<String, dynamic>;
  });

  Set<String> messageKeys(Map<String, dynamic> arb) =>
      arb.keys.where((k) => !k.startsWith('@')).toSet();

  // The ARB's own `@key.placeholders` map is the ground truth for which
  // names are real message arguments — scraping `{...}` out of the message
  // text with a regex is unreliable for ICU plural/select messages, whose
  // branch bodies (`piece{pc}`, `=1{s}`, ...) can look exactly like a
  // placeholder token but aren't one.
  Set<String> declaredPlaceholders(Map<String, dynamic> arb, String key) {
    final meta = arb['@$key'];
    if (meta is! Map || meta['placeholders'] is! Map) return {};
    return (meta['placeholders'] as Map).keys.cast<String>().toSet();
  }

  test('every EN key exists in AR', () {
    final enKeys = messageKeys(en);
    final arKeys = messageKeys(ar);
    final missing = enKeys.difference(arKeys).toList()..sort();
    expect(
      missing,
      isEmpty,
      reason:
          '${missing.length} EN key(s) have no AR translation:\n'
          '${missing.join('\n')}',
    );
  });

  test('AR has no orphan keys absent from EN', () {
    final enKeys = messageKeys(en);
    final arKeys = messageKeys(ar);
    final orphans = arKeys.difference(enKeys).toList()..sort();
    expect(
      orphans,
      isEmpty,
      reason:
          '${orphans.length} AR key(s) do not exist in EN (dead/renamed '
          'keys):\n${orphans.join('\n')}',
    );
  });

  test('AR carries every EN-declared placeholder token', () {
    final missing = <String>[];
    for (final key in messageKeys(en)) {
      final arValue = ar[key];
      if (arValue is! String) continue; // already reported by the first test
      for (final name in declaredPlaceholders(en, key)) {
        if (!arValue.contains('{$name')) {
          missing.add('$key: missing {$name} in AR value "$arValue"');
        }
      }
    }
    expect(
      missing,
      isEmpty,
      reason:
          '${missing.length} key(s) dropped a declared placeholder in '
          'AR:\n${missing.join('\n')}',
    );
  });
}
