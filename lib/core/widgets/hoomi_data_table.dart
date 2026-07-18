import 'package:flutter/material.dart';

import '../theme/hoomi_colors.dart';

class HoomiDataTable extends StatelessWidget {
  const HoomiDataTable({
    super.key,
    required this.columns,
    required this.rows,
  });

  final List<DataColumn> columns;
  final List<DataRow> rows;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).extension<HoomiColors>();

    return Card(
      elevation: 0,
      margin: EdgeInsets.zero,
      color: colors?.surface ?? Theme.of(context).cardColor,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
        side: BorderSide(
          color: colors?.hairline ?? Theme.of(context).dividerColor,
          width: 1,
        ),
      ),
      clipBehavior: Clip.antiAlias,
      child: SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        child: SingleChildScrollView(
          child: DataTable(
            showCheckboxColumn: false,
            headingRowColor: WidgetStateProperty.resolveWith(
              (states) =>
                  colors?.surfaceAlt ??
                  Theme.of(context).colorScheme.surfaceContainerHighest,
            ),
            headingTextStyle: Theme.of(context).textTheme.titleSmall?.copyWith(
                  fontWeight: FontWeight.bold,
                  color: colors?.ink ?? Theme.of(context).colorScheme.onSurface,
                ),
            columns: columns,
            rows: rows,
          ),
        ),
      ),
    );
  }
}
