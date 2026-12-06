import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/features/shopping/ui/widgets/shopping_detail_inline_add.dart';

void main() {
  List<String> names(String t) => [
    for (final l in parseShoppingLines(t)) l.name,
  ];

  test('one item per line, blanks dropped', () {
    const text = '\nBread\nMatte\n\nTee\r\nCoffe\n';
    expect(names(text), ['Bread', 'Matte', 'Tee', 'Coffe']);
    expect(parseShoppingLines(text).every((l) => l.quantity == 1), isTrue);
  });

  test('strips bullets, numbering and checkboxes', () {
    expect(
      names('- Bread\n* Milk\n• Tea\n1. Eggs\n2) Rice\n[ ] Salt\n[x] Oil'),
      ['Bread', 'Milk', 'Tea', 'Eggs', 'Rice', 'Salt', 'Oil'],
    );
  });

  test('reads quantity', () {
    final r = parseShoppingLines('2x Bread\n3 Eggs\nMilk x4\nTea');
    expect(
      [for (final l in r) (l.name, l.quantity)],
      [('Bread', 2), ('Eggs', 3), ('Milk', 4), ('Tea', 1)],
    );
  });

  test('single line and empty input', () {
    expect(names('Bread'), ['Bread']);
    expect(parseShoppingLines('  \n - \n'), isEmpty);
  });
}
