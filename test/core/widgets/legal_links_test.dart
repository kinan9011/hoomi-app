import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/core/widgets/legal_links.dart';

void main() {
  test('legalSpans links both labels wherever they sit in the sentence', () {
    final terms = TapGestureRecognizer();
    final privacy = TapGestureRecognizer();
    addTearDown(terms.dispose);
    addTearDown(privacy.dispose);
    const link = TextStyle(decoration: TextDecoration.underline);

    final spans = legalSpans('I agree to the Terms and the Privacy Policy.', {
      'Terms': terms,
      'Privacy Policy': privacy,
    }, link).cast<TextSpan>();

    expect(spans.map((s) => s.text), [
      'I agree to the ',
      'Terms',
      ' and the ',
      'Privacy Policy',
      '.',
    ]);
    expect(spans[1].recognizer, same(terms));
    expect(spans[3].recognizer, same(privacy));
    expect(spans[0].recognizer, isNull);
  });

  test('legalSpans handles reordered and missing labels', () {
    const link = TextStyle();
    final spans = legalSpans('Datenschutz, dann nichts', {
      'Nutzungsbedingungen': null,
      'Datenschutz': null,
    }, link).cast<TextSpan>();
    expect(spans.map((s) => s.text), ['Datenschutz', ', dann nichts']);
  });
}
