// Pure spreadsheet helpers for staged spreadsheet import (Wave 6,
// import.md). No I/O, no Dio — safe to unit test directly.
//
// They mirror the backend's own parser (`ingestsvc/service.go` `ReadCSV`):
// the delimiter is a tab only when the first line has a tab and no comma,
// cells follow RFC 4180 quoting, and the `meta.mapping` keys are the raw
// header cells (untrimmed) when `has_header` is true, otherwise the column
// letters `A`, `B`, … `Z`, `AA`.

import 'dart:convert';

/// The field keys a spreadsheet column can be mapped to. A subset of
/// `fieldkey.go`'s full vocabulary — the ones the item edit form actually
/// has a control for (see wardrobe_item_form_screen.dart's prefill mapping).
const List<String> wardrobeImportFieldKeys = [
  'name',
  'brand',
  'category',
  'subcategory',
  'color',
  'pattern',
  'material',
  'size',
  'size_system',
  'fit',
  'price',
  'currency',
  'purchase_date',
  'store',
  'description',
  'ean',
  'sku',
];

/// Backend `MaxCSVRows` — more data rows than this is rejected with 422.
const int wardrobeSpreadsheetMaxRows = 5000;

/// Auto-maps one header cell to a field key, or `''` if none matches.
/// Handles the backend's documented `HB.field.<key>` convention (import.md)
/// plus a case/whitespace/hyphen-insensitive direct match against
/// [wardrobeImportFieldKeys].
String autoMapImportColumn(String header) {
  final trimmed = _stripBom(header).trim();
  const prefix = 'HB.field.';
  if (trimmed.startsWith(prefix)) {
    final key = trimmed.substring(prefix.length).trim().toLowerCase();
    return wardrobeImportFieldKeys.contains(key) ? key : '';
  }
  final normalized = trimmed.toLowerCase().replaceAll(RegExp(r'[\s-]+'), '_');
  return wardrobeImportFieldKeys.contains(normalized) ? normalized : '';
}

/// `0 -> A`, `25 -> Z`, `26 -> AA` — same as the backend's `columnLetter`.
String spreadsheetColumnLetter(int index) {
  var i = index;
  var name = '';
  while (i >= 0) {
    name = String.fromCharCode(0x41 + i % 26) + name;
    i = i ~/ 26 - 1;
  }
  return name;
}

/// Tab only when the first line has a tab and no comma (backend rule).
String detectSpreadsheetDelimiter(String firstLine) =>
    firstLine.contains('\t') && !firstLine.contains(',') ? '\t' : ',';

/// The first rows of a picked file, for the column-mapping step.
class WardrobeSpreadsheetPreview {
  const WardrobeSpreadsheetPreview({
    required this.firstRow,
    this.secondRow = const [],
    required this.rowCount,
  });

  /// Raw cells of the first record (the header when the file has one).
  final List<String> firstRow;

  /// Raw cells of the second record — sample values for the mapping UI.
  final List<String> secondRow;

  /// Total non-blank records, including the first one.
  final int rowCount;

  int get columnCount => firstRow.length;

  /// Data rows the backend will import for the given header choice.
  int dataRows({required bool hasHeader}) =>
      hasHeader ? rowCount - 1 : rowCount;
}

/// Parses [bytes] as CSV/TSV. Returns `null` when nothing usable is found
/// (empty file, or a first row with no non-blank cell).
WardrobeSpreadsheetPreview? readSpreadsheetPreview(List<int> bytes) {
  // Dart's UTF-8 decoder drops a leading BOM, but Go's encoding/csv keeps
  // it in the first header cell — keep it so mapping keys still match.
  final hasBom =
      bytes.length >= 3 &&
      bytes[0] == 0xEF &&
      bytes[1] == 0xBB &&
      bytes[2] == 0xBF;
  final decoded = utf8.decode(
    hasBom ? bytes.sublist(3) : bytes,
    allowMalformed: true,
  );
  final text = hasBom ? '\uFEFF$decoded' : decoded;
  final firstBreak = text.indexOf('\n');
  final firstLine = firstBreak < 0 ? text : text.substring(0, firstBreak);
  final delimiter = detectSpreadsheetDelimiter(firstLine);

  final records = _parseRecords(text, delimiter);
  if (records.isEmpty) return null;
  final first = records.first;
  if (first.every((cell) => _stripBom(cell).trim().isEmpty)) return null;
  return WardrobeSpreadsheetPreview(
    firstRow: first,
    secondRow: records.length > 1 ? records[1] : const [],
    rowCount: records.length,
  );
}

/// The display name of a header cell (BOM and surrounding spaces removed).
String spreadsheetHeaderLabel(String raw) => _stripBom(raw).trim();

String _stripBom(String value) =>
    value.startsWith('﻿') ? value.substring(1) : value;

/// Minimal RFC 4180 parser: quoted cells may contain the delimiter, `""`
/// and line breaks. Blank records (no characters) are skipped, like Go's
/// `encoding/csv`.
List<List<String>> _parseRecords(String text, String delimiter) {
  final records = <List<String>>[];
  var record = <String>[];
  final cell = StringBuffer();
  var inQuotes = false;
  var recordHasContent = false;

  void endCell() {
    record.add(cell.toString());
    cell.clear();
  }

  void endRecord() {
    endCell();
    if (recordHasContent) records.add(record);
    record = <String>[];
    recordHasContent = false;
  }

  for (var i = 0; i < text.length; i++) {
    final ch = text[i];
    if (inQuotes) {
      if (ch == '"') {
        if (i + 1 < text.length && text[i + 1] == '"') {
          cell.write('"');
          i++;
        } else {
          inQuotes = false;
        }
      } else {
        cell.write(ch);
      }
      continue;
    }
    if (ch == '"' && cell.isEmpty) {
      inQuotes = true;
      recordHasContent = true;
    } else if (ch == delimiter) {
      recordHasContent = true;
      endCell();
    } else if (ch == '\r') {
      // Swallowed; `\n` ends the record (handles CRLF).
      if (i + 1 >= text.length || text[i + 1] != '\n') endRecord();
    } else if (ch == '\n') {
      endRecord();
    } else {
      recordHasContent = true;
      cell.write(ch);
    }
  }
  if (cell.isNotEmpty || record.isNotEmpty || recordHasContent) endRecord();
  return records;
}

/// Builds the wire `meta.mapping` from an index-keyed mapping: header text
/// keys with a header row, column letters without one. Skipped columns
/// (`''`) are left out.
Map<String, String> buildSpreadsheetWireMapping({
  required Map<int, String> mapping,
  required List<String> firstRow,
  required bool hasHeader,
}) {
  return {
    for (final entry in mapping.entries)
      if (entry.value.isNotEmpty && entry.key < firstRow.length)
        (hasHeader ? firstRow[entry.key] : spreadsheetColumnLetter(entry.key)):
            entry.value,
  };
}
