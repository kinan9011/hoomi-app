import 'dart:convert';

import 'package:flutter/material.dart';

import '../../../../core/theme/hoomi_spacing.dart';
import '../../../../l10n/app_localizations.dart';
import '../../models/shopping_models.dart';
import 'shopping_ui_helpers.dart';

enum ShoppingShareFormat { text, csv, json }

/// Plain-text checklist for messengers: `[x] Milk 2 pc`.
String shoppingListToText(
  ShoppingListOut list,
  List<ShoppingItemOut> items,
  AppLocalizations l10n,
) {
  final buffer = StringBuffer('${list.name}\n');
  if (list.description.isNotEmpty) buffer.writeln(list.description);
  buffer.writeln('---');
  for (final item in items) {
    final mark = item.checked ? '[x]' : '[ ]';
    final quantity = shoppingQuantityLabel(l10n, item.quantity, item.unit);
    buffer.writeln('$mark ${item.name} $quantity'.trim());
  }
  return buffer.toString();
}

/// Machine-readable CSV; units stay in their wire form.
String shoppingListToCsv(List<ShoppingItemOut> items) {
  final buffer = StringBuffer('checked,name,quantity,unit,notes\n');
  for (final item in items) {
    buffer.writeln(
      '${item.checked},${_escapeCsv(item.name)},${item.quantity},'
      '${_escapeCsv(item.unit)},${_escapeCsv(item.notes)}',
    );
  }
  return buffer.toString();
}

String shoppingListToJson(ShoppingListOut list, List<ShoppingItemOut> items) {
  return jsonEncode({
    'name': list.name,
    'description': list.description,
    'items': [
      for (final item in items)
        {
          'checked': item.checked,
          'name': item.name,
          'quantity': item.quantity,
          'unit': item.unit,
          'notes': item.notes,
          'category': item.category,
          'stores': [for (final store in item.stores) store.id],
        },
    ],
  });
}

/// File name for an exported list. Keeps non-Latin letters (Arabic list
/// names used to collapse to `_`) and strips only path-hostile characters.
String shoppingShareFileName(String listName, String extension) {
  final cleaned = listName
      .trim()
      .replaceAll(RegExp(r'[\\/:*?"<>|\x00-\x1F]+'), '_')
      .replaceAll(RegExp(r'\s+'), '_');
  final base = cleaned.isEmpty || RegExp(r'^[._]+$').hasMatch(cleaned)
      ? 'shopping_list'
      : cleaned;
  return '$base.$extension';
}

/// Quotes a CSV cell. Cells starting with a formula trigger get a leading
/// apostrophe so spreadsheet apps do not execute them.
String _escapeCsv(String value) {
  final safe = RegExp(r'^[=+\-@\t\r]').hasMatch(value) ? "'$value" : value;
  return '"${safe.replaceAll('"', '""')}"';
}

class ShoppingShareFormatSheet extends StatelessWidget {
  const ShoppingShareFormatSheet({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return SafeArea(
      child: ConstrainedBox(
        constraints: shoppingModalConstraints(context),
        child: ListView(
          shrinkWrap: true,
          padding: const EdgeInsetsDirectional.fromSTEB(
            HoomiSpacing.md,
            HoomiSpacing.xs,
            HoomiSpacing.md,
            HoomiSpacing.md,
          ),
          children: [
            Text(
              l10n.shoppingShareHeading,
              style: Theme.of(
                context,
              ).textTheme.headlineSmall?.copyWith(fontWeight: FontWeight.w800),
            ),
            const SizedBox(height: HoomiSpacing.sm),
            ListTile(
              leading: const Icon(Icons.text_snippet_outlined),
              title: Text(l10n.shoppingShareText),
              onTap: () => Navigator.of(context).pop(ShoppingShareFormat.text),
            ),
            ListTile(
              leading: const Icon(Icons.table_chart_outlined),
              title: Text(l10n.shoppingShareCsv),
              onTap: () => Navigator.of(context).pop(ShoppingShareFormat.csv),
            ),
            ListTile(
              leading: const Icon(Icons.data_object_outlined),
              title: Text(l10n.shoppingShareJson),
              onTap: () => Navigator.of(context).pop(ShoppingShareFormat.json),
            ),
          ],
        ),
      ),
    );
  }
}
