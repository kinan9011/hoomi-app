import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/features/dashboard/home/home_grid.dart';
import 'package:hoomi_app/features/shell/models/shell_layout.dart';

List<HomeBlock> _icons(int n) => [
  for (var i = 0; i < n; i++) HomeBlock.icon('i$i'),
];

void main() {
  group('packHomeGrid', () {
    test('icons fill rows of 4', () {
      final cells = packHomeGrid(_icons(6), 4);
      expect(cells, [
        const HomeCell(col: 0, row: 0, colSpan: 1, rowSpan: 1),
        const HomeCell(col: 1, row: 0, colSpan: 1, rowSpan: 1),
        const HomeCell(col: 2, row: 0, colSpan: 1, rowSpan: 1),
        const HomeCell(col: 3, row: 0, colSpan: 1, rowSpan: 1),
        const HomeCell(col: 0, row: 1, colSpan: 1, rowSpan: 1),
        const HomeCell(col: 1, row: 1, colSpan: 1, rowSpan: 1),
      ]);
      expect(homeGridRowCount(cells), 2);
    });

    test('wide today then 13 icons: today rows 0-1, icons from row 2', () {
      final cells = packHomeGrid([
        HomeBlock.widget('today', HomeBlockSize.wide),
        ..._icons(13),
      ], 4);
      expect(
        cells.first,
        const HomeCell(col: 0, row: 0, colSpan: 4, rowSpan: 2),
      );
      final icons = cells.skip(1).toList();
      expect(
        icons.first,
        const HomeCell(col: 0, row: 2, colSpan: 1, rowSpan: 1),
      );
      expect(icons.every((c) => c.row >= 2), isTrue);
      expect(
        icons.last,
        const HomeCell(col: 0, row: 5, colSpan: 1, rowSpan: 1),
      );
      expect(homeGridRowCount(cells), 6);
    });

    test('small then icons back-fill the 2 free columns', () {
      final cells = packHomeGrid([HomeBlock.widget('a'), ..._icons(4)], 4);
      expect(cells, [
        const HomeCell(col: 0, row: 0, colSpan: 2, rowSpan: 2),
        const HomeCell(col: 2, row: 0, colSpan: 1, rowSpan: 1),
        const HomeCell(col: 3, row: 0, colSpan: 1, rowSpan: 1),
        const HomeCell(col: 2, row: 1, colSpan: 1, rowSpan: 1),
        const HomeCell(col: 3, row: 1, colSpan: 1, rowSpan: 1),
      ]);
      expect(homeGridRowCount(cells), 2);
    });

    test('dense scan lets a later icon fill a hole left by a wide block', () {
      final cells = packHomeGrid([
        HomeBlock.widget('a'),
        HomeBlock.widget('w', HomeBlockSize.wide),
        HomeBlock.icon('i'),
      ], 4);
      expect(cells[0], const HomeCell(col: 0, row: 0, colSpan: 2, rowSpan: 2));
      expect(cells[1], const HomeCell(col: 0, row: 2, colSpan: 4, rowSpan: 2));
      expect(cells[2], const HomeCell(col: 2, row: 0, colSpan: 1, rowSpan: 1));
    });

    test('wide on 8 columns sits beside another wide', () {
      final cells = packHomeGrid([
        HomeBlock.widget('a', HomeBlockSize.wide),
        HomeBlock.widget('b', HomeBlockSize.wide),
      ], 8);
      expect(cells, [
        const HomeCell(col: 0, row: 0, colSpan: 4, rowSpan: 2),
        const HomeCell(col: 4, row: 0, colSpan: 4, rowSpan: 2),
      ]);
    });

    test('wide clamps to 4 on 4 columns (and to columns when fewer)', () {
      final four = packHomeGrid([HomeBlock.widget('a', HomeBlockSize.wide)], 4);
      expect(four.single.colSpan, 4);
      final two = packHomeGrid([
        HomeBlock.widget('a', HomeBlockSize.wide),
        HomeBlock.widget('b'),
      ], 2);
      expect(two[0], const HomeCell(col: 0, row: 0, colSpan: 2, rowSpan: 2));
      expect(two[1], const HomeCell(col: 0, row: 2, colSpan: 2, rowSpan: 2));
    });

    test('rowsOf applies to widgets only, not icons', () {
      final cells = packHomeGrid(
        [
          HomeBlock.widget('tall', HomeBlockSize.wide),
          HomeBlock.icon('i'),
          HomeBlock.widget('small'),
        ],
        4,
        rowsOf: (_) => 3,
      );
      expect(cells[0], const HomeCell(col: 0, row: 0, colSpan: 4, rowSpan: 3));
      expect(cells[1], const HomeCell(col: 0, row: 3, colSpan: 1, rowSpan: 1));
      expect(cells[2].rowSpan, 3);
      expect(cells[2], const HomeCell(col: 1, row: 3, colSpan: 2, rowSpan: 3));
      expect(homeGridRowCount(cells), 6);
    });

    test('a resized widget keeps its own span, columns clamped', () {
      final cells = packHomeGrid(
        [
          HomeBlock.widget('w').copyWith(cols: 3, rows: 4),
          HomeBlock.icon('i'),
          HomeBlock.widget('big').copyWith(cols: 8, rows: 1),
        ],
        4,
        rowsOf: (_) => 3,
      );
      expect(cells[0], const HomeCell(col: 0, row: 0, colSpan: 3, rowSpan: 4));
      expect(cells[1], const HomeCell(col: 3, row: 0, colSpan: 1, rowSpan: 1));
      expect(cells[2], const HomeCell(col: 0, row: 4, colSpan: 4, rowSpan: 1));
    });

    test('empty list packs to no cells and zero rows', () {
      final cells = packHomeGrid(const [], 4);
      expect(cells, isEmpty);
      expect(homeGridRowCount(cells), 0);
    });
  });
}
