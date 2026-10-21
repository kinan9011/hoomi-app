import 'package:flutter/foundation.dart';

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

/// Places [blocks] like CSS `grid-auto-flow: dense`: each block takes the first
/// free spot in a row-major scan, so later icons back-fill holes.
///
/// Icon = 1x1, small widget = 2x2, wide widget = min(4, [columns]) x rows.
/// Widget row span is 2 unless [rowsOf] says otherwise; icons ignore it. A
/// widget the user resized keeps its own [HomeBlock.cols] / [HomeBlock.rows]
/// (columns clamped to the grid). The result is parallel to [blocks].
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
      colSpan = 1;
      rowSpan = 1;
    } else {
      final wide = b.size == HomeBlockSize.wide;
      colSpan = (b.cols ?? (wide ? 4 : 2)).clamp(1, columns);
      rowSpan = b.rows ?? rowsOf?.call(b) ?? 2;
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
