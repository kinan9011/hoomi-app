import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/features/printing/ui/widgets/printing_batch_spool_form_sheet.dart';

void main() {
  group('batch spool form — server-side hard cap', () {
    test('client cap matches backend 50-row limit', () {
      expect(kBatchSpoolRowCap, equals(50));
    });

    test('cap is 50 (not legacy 500)', () {
      // Per `repo_spool.go:282-350` the server rejects batches over 50 rows.
      expect(kBatchSpoolRowCap, isNot(equals(500)));
    });
  });
}