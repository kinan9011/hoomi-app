import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/features/dashboard/home/home_grid.dart';
import 'package:hoomi_app/features/dashboard/home/widget_bodies.dart'
    show HomeBlockSpan, homeListCap;
import 'package:hoomi_app/features/shell/models/shell_layout.dart';

List<HomeBlock> _icons(int n) => [
  for (var i = 0; i < n; i++) HomeBlock.icon('i$i'),
];

// The grid is twice as fine as the design's: a phone has 8 columns, an icon
// is 2x2, a small widget 4x4 and a wide one 8x4.
HomeCell _c(int col, int row, int colSpan, int rowSpan) =>
    HomeCell(col: col, row: row, colSpan: colSpan, rowSpan: rowSpan);

void main() {
  group('packHomeGrid', () {
    test('icons fill rows of 4', () {
      final cells = packHomeGrid(_icons(6), 8);
      expect(cells, [
        _c(0, 0, 2, 2),
        _c(2, 0, 2, 2),
        _c(4, 0, 2, 2),
        _c(6, 0, 2, 2),
        _c(0, 2, 2, 2),
        _c(2, 2, 2, 2),
      ]);
      expect(homeGridRowCount(cells), 4);
    });

    test('wide today then 13 icons: today rows 0-3, icons from row 4', () {
      final cells = packHomeGrid([
        HomeBlock.widget('today', HomeBlockSize.wide),
        ..._icons(13),
      ], 8);
      expect(cells.first, _c(0, 0, 8, 4));
      final icons = cells.skip(1).toList();
      expect(icons.first, _c(0, 4, 2, 2));
      expect(icons.every((c) => c.row >= 4), isTrue);
      expect(icons.last, _c(0, 10, 2, 2));
      expect(homeGridRowCount(cells), 12);
    });

    test('small then icons back-fill the 4 free columns', () {
      final cells = packHomeGrid([HomeBlock.widget('a'), ..._icons(4)], 8);
      expect(cells, [
        _c(0, 0, 4, 4),
        _c(4, 0, 2, 2),
        _c(6, 0, 2, 2),
        _c(4, 2, 2, 2),
        _c(6, 2, 2, 2),
      ]);
      expect(homeGridRowCount(cells), 4);
    });

    test('dense scan lets a later icon fill a hole left by a wide block', () {
      final cells = packHomeGrid([
        HomeBlock.widget('a'),
        HomeBlock.widget('w', HomeBlockSize.wide),
        HomeBlock.icon('i'),
      ], 8);
      expect(cells[0], _c(0, 0, 4, 4));
      expect(cells[1], _c(0, 4, 8, 4));
      expect(cells[2], _c(4, 0, 2, 2));
    });

    test('wide on 16 columns sits beside another wide', () {
      final cells = packHomeGrid([
        HomeBlock.widget('a', HomeBlockSize.wide),
        HomeBlock.widget('b', HomeBlockSize.wide),
      ], 16);
      expect(cells, [_c(0, 0, 8, 4), _c(8, 0, 8, 4)]);
    });

    test('wide clamps to the columns when fewer than 8', () {
      final eight = packHomeGrid([
        HomeBlock.widget('a', HomeBlockSize.wide),
      ], 8);
      expect(eight.single.colSpan, 8);
      final four = packHomeGrid([
        HomeBlock.widget('a', HomeBlockSize.wide),
        HomeBlock.widget('b'),
      ], 4);
      expect(four[0], _c(0, 0, 4, 4));
      expect(four[1], _c(0, 4, 4, 4));
    });

    test('rowsOf (original steps) applies to widgets only, not icons', () {
      final cells = packHomeGrid(
        [
          HomeBlock.widget('tall', HomeBlockSize.wide),
          HomeBlock.icon('i'),
          HomeBlock.widget('small'),
        ],
        8,
        rowsOf: (_) => 3,
      );
      expect(cells[0], _c(0, 0, 8, 6));
      expect(cells[1], _c(0, 6, 2, 2));
      expect(cells[2], _c(2, 6, 4, 6));
      expect(homeGridRowCount(cells), 12);
    });

    test('a widget resized on the fine grid keeps its span, clamped', () {
      final cells = packHomeGrid(
        [
          HomeBlock.widget('w').copyWith(cols: 5, rows: 7, grid: 2),
          HomeBlock.icon('i'),
          HomeBlock.widget('big').copyWith(cols: 16, rows: 3, grid: 2),
        ],
        8,
        rowsOf: (_) => 3,
      );
      expect(cells[0], _c(0, 0, 5, 7));
      expect(cells[1], _c(5, 0, 2, 2));
      expect(cells[2], _c(0, 7, 8, 3));
    });

    test('a span saved on the coarse grid keeps its look (doubled)', () {
      // grid == null: what older builds stored (3 x 4 original steps).
      final cells = packHomeGrid([
        HomeBlock.widget('w').copyWith(cols: 2, rows: 3),
      ], 8);
      expect(cells.single, _c(0, 0, 4, 6));
    });

    test('empty list packs to no cells and zero rows', () {
      final cells = packHomeGrid(const [], 8);
      expect(cells, isEmpty);
      expect(homeGridRowCount(cells), 0);
    });
  });

  group('homeBlockSpanOf', () {
    test('defaults per size, in fine cells', () {
      expect(homeBlockSpanOf(HomeBlock.widget('a'), 8), (cols: 4, rows: 4));
      expect(
        homeBlockSpanOf(
          HomeBlock.widget('a', HomeBlockSize.wide),
          8,
          specRows: 3,
        ),
        (cols: 8, rows: 6),
      );
    });
  });

  group('homeListCap', () {
    Future<int> cap(WidgetTester tester, {int? rows}) async {
      var got = 0;
      final inner = Builder(
        builder: (context) {
          got = homeListCap(context, 3);
          return const SizedBox();
        },
      );
      await tester.pumpWidget(
        rows == null
            ? inner
            : HomeBlockSpan(rows: rows, baseRows: 4, child: inner),
      );
      return got;
    }

    testWidgets('base outside a block, base at default height', (t) async {
      expect(await cap(t), 3);
      expect(await cap(t, rows: 4), 3);
    });

    testWidgets('one more entry per extra grid row, never fewer', (t) async {
      expect(await cap(t, rows: 7), 6);
      expect(await cap(t, rows: 2), 3);
    });
  });
}
