import 'dart:convert';

import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/features/wardrobe/data/wardrobe_spreadsheet_mapping.dart';

void main() {
  group('autoMapImportColumn', () {
    test('maps the HB.field.<key> convention directly', () {
      expect(autoMapImportColumn('HB.field.price'), 'price');
      expect(autoMapImportColumn('  HB.field.Size_System  '), 'size_system');
    });

    test('an unknown HB.field.<key> maps to nothing', () {
      expect(autoMapImportColumn('HB.field.nonsense'), '');
    });

    test('matches a plain header case/whitespace-insensitively', () {
      expect(autoMapImportColumn('Name'), 'name');
      expect(autoMapImportColumn('  Purchase Date '), 'purchase_date');
      expect(autoMapImportColumn('Size-System'), 'size_system');
    });

    test('an unrecognized header maps to nothing', () {
      expect(autoMapImportColumn('Random Column'), '');
      expect(autoMapImportColumn(''), '');
    });

    test('column-letter headers (no header row) never match', () {
      expect(autoMapImportColumn('A'), '');
      expect(autoMapImportColumn('B'), '');
    });
  });

  group('readSpreadsheetPreview', () {
    List<int> b(String text) => utf8.encode(text);

    test('keeps raw header cells (the backend matches them verbatim)', () {
      final preview = readSpreadsheetPreview(b('Name, Brand\nCoat,Zara\n'))!;
      expect(preview.firstRow, ['Name', ' Brand']);
      expect(preview.secondRow, ['Coat', 'Zara']);
      expect(preview.rowCount, 2);
      expect(preview.dataRows(hasHeader: true), 1);
      expect(preview.dataRows(hasHeader: false), 2);
    });

    test('honours quotes, escaped quotes and embedded line breaks', () {
      final preview = readSpreadsheetPreview(
        b('"Brand, Inc",Note\r\n"Acme ""Pro""","two\nlines"\r\n'),
      )!;
      expect(preview.firstRow, ['Brand, Inc', 'Note']);
      expect(preview.secondRow, ['Acme "Pro"', 'two\nlines']);
      expect(preview.rowCount, 2);
    });

    test('uses a tab only when the first line has tabs and no comma', () {
      expect(detectSpreadsheetDelimiter('a\tb'), '\t');
      expect(detectSpreadsheetDelimiter('a\tb,c'), ',');
      final preview = readSpreadsheetPreview(b('Name\tColor\nCoat\tRed'))!;
      expect(preview.firstRow, ['Name', 'Color']);
    });

    test('skips blank lines and rejects an empty file', () {
      expect(readSpreadsheetPreview(b('')), isNull);
      expect(readSpreadsheetPreview(b('\n\n')), isNull);
      final preview = readSpreadsheetPreview(b('Name\n\nCoat\n\n'))!;
      expect(preview.rowCount, 2);
    });

    test('a UTF-8 BOM is kept in the raw header but ignored for auto-map', () {
      final preview = readSpreadsheetPreview(b('﻿Name,Brand\nCoat,X'))!;
      expect(preview.firstRow.first, '﻿Name');
      expect(autoMapImportColumn(preview.firstRow.first), 'name');
      expect(spreadsheetHeaderLabel(preview.firstRow.first), 'Name');
    });
  });

  test('column letters match the backend (A..Z, AA, AB)', () {
    expect(spreadsheetColumnLetter(0), 'A');
    expect(spreadsheetColumnLetter(25), 'Z');
    expect(spreadsheetColumnLetter(26), 'AA');
    expect(spreadsheetColumnLetter(27), 'AB');
  });

  test('buildSpreadsheetWireMapping keys by header or letter and drops '
      'skipped columns', () {
    const firstRow = ['Name', 'Junk', 'Brand'];
    const mapping = {0: 'name', 1: '', 2: 'brand'};
    expect(
      buildSpreadsheetWireMapping(
        mapping: mapping,
        firstRow: firstRow,
        hasHeader: true,
      ),
      {'Name': 'name', 'Brand': 'brand'},
    );
    expect(
      buildSpreadsheetWireMapping(
        mapping: mapping,
        firstRow: firstRow,
        hasHeader: false,
      ),
      {'A': 'name', 'C': 'brand'},
    );
  });
}
