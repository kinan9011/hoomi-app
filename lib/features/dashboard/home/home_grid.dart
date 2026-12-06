import 'package:flutter/foundation.dart';

import '../../../core/theme/breakpoints.dart';
import '../../shell/models/shell_layout.dart';

/// Where one Home block sits on the grid, in cells.
@immutable
class HomeCell {
  const HomeCell({
    required this.col,
    required this.row,
    required this.colSpan,
    required this.rowSpan,
  });

  final int col;
  final int row;
  final int colSpan;
  final int rowSpan;

  @override
  bool operator ==(Object other) =>
      other is HomeCell &&
      other.col == col &&
      other.row == row &&
      other.colSpan == colSpan &&
      other.rowSpan == rowSpan;

  @override
  int get hashCode => Object.hash(col, row, colSpan, rowSpan);

  @override
  String toString() =>
      'HomeCell(col: $col, row: $row, colSpan: $colSpan, rowSpan: $rowSpan)';
}

/// Cells per original grid step: the grid is twice as fine as it was, so a
/// widget can be sized in half steps.
const int kHomeGridScale = 2;

/// Grid columns per window size (phone, tablet, desktop), on the fine grid.
int homeGridColumns(LayoutBreakpoint bp) => switch (bp) {
  LayoutBreakpoint.compact => 8,
  LayoutBreakpoint.medium => 12,
  LayoutBreakpoint.expanded => 16,
};

/// Smallest and tallest a widget can be dragged to, in cells.
const int kHomeMinRows = 2;
const int kHomeMaxRows = 16;

/// Narrowest width: half a phone for widgets with a small body, 6 of 8 for
/// the wide-only legacy sections.
int homeMinCols({required bool hasSmall}) => hasSmall ? 4 : 6;

/// Wide body from 8 cells (a phone's full width) when the widget has one;
/// small otherwise.
HomeBlockSize homeSizeFor(Set<HomeBlockSize> sizes, int cols) =>
    (cols >= 8 && sizes.contains(HomeBlockSize.wide)) ||
        !sizes.contains(HomeBlockSize.small)
    ? HomeBlockSize.wide
    : HomeBlockSize.small;

/// The cells a widget [b] spans: its saved span (scaled up when saved on
/// the coarse grid) or its size's default. [specRows] is the widget's
/// default height in original steps.
({int cols, int rows}) homeBlockSpanOf(
  HomeBlock b,
  int columns, {
  int specRows = 2,
}) {
  final wide = b.size == HomeBlockSize.wide;
  final k = b.grid == null ? kHomeGridScale : 1;
  return (
    cols: (b.cols != null ? b.cols! * k : (wide ? 8 : 4)).clamp(1, columns),
    rows: b.rows != null ? b.rows! * k : specRows * kHomeGridScale,
  );
}

/// Places [blocks] like CSS `grid-auto-flow: dense`: each block takes the first
/// free spot in a row-major scan, so later icons back-fill holes.
///
/// Icon = 2x2, small widget = 4x4, wide widget = min(8, [columns]) x rows.
/// Widget row span is 4 unless [rowsOf] (in original steps, so 2) says
/// otherwise; icons ignore it. A widget the user resized keeps its own
/// [HomeBlock.cols] / [HomeBlock.rows] (columns clamped to the grid). The
/// result is parallel to [blocks].
List<HomeCell> packHomeGrid(
  List<HomeBlock> blocks,
  int columns, {
  int Function(HomeBlock b)? rowsOf,
}) {
  // occupied[r][c]; rows are appended as the scan needs them.
  final occupied = <List<bool>>[];
  bool free(int row, int col, int colSpan, int rowSpan) {
    for (var r = row; r < row + rowSpan && r < occupied.length; r++) {
      for (var c = col; c < col + colSpan; c++) {
        if (occupied[r][c]) return false;
      }
    }
    return true;
  }

  final cells = <HomeCell>[];
  for (final b in blocks) {
    final int colSpan;
    final int rowSpan;
    if (b.kind == HomeBlockKind.icon) {
      colSpan = kHomeGridScale;
      rowSpan = kHomeGridScale;
    } else {
      final span = homeBlockSpanOf(b, columns, specRows: rowsOf?.call(b) ?? 2);
      colSpan = span.cols;
      rowSpan = span.rows;
    }

    var row = 0;
    var col = 0;
    search:
    for (; ; row++) {
      for (col = 0; col + colSpan <= columns; col++) {
        if (free(row, col, colSpan, rowSpan)) break search;
      }
    }

    while (occupied.length < row + rowSpan) {
      occupied.add(List<bool>.filled(columns, false));
    }
    for (var r = row; r < row + rowSpan; r++) {
      for (var c = col; c < col + colSpan; c++) {
        occupied[r][c] = true;
      }
    }
    cells.add(HomeCell(col: col, row: row, colSpan: colSpan, rowSpan: rowSpan));
  }
  return cells;
}

/// Rows the packed [cells] span; 0 when empty.
int homeGridRowCount(List<HomeCell> cells) {
  var rows = 0;
  for (final c in cells) {
    final end = c.row + c.rowSpan;
    if (end > rows) rows = end;
  }
  return rows;
}
