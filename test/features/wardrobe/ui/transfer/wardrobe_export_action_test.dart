import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/features/wardrobe/ui/transfer/wardrobe_export_action.dart';

void main() {
  test('export file name uses the local calendar date', () {
    // 23:30 local on Dec 31 must not roll over to the next (UTC) day.
    expect(
      wardrobeExportFileName(DateTime(2026, 12, 31, 23, 30)),
      'wardrobe-export-2026-12-31.csv',
    );
  });
}
