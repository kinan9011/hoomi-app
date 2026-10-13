import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/features/printing/models/printing_models.dart';

void main() {
  group('PrintJobCreate round-trip', () {
    test('required name + weightUsed + printedAt; defaults source=manual', () {
      final job = PrintJobCreate(
        name: 'Phone stand',
        weightUsed: 12.5,
        printedAt: DateTime.utc(2024, 1, 15, 12, 30),
      );
      expect(job.source, 'manual');
      expect(job.durationMins, 0);
      expect(job.status, 'completed');
      expect(job.printerName, '');
      expect(job.notes, '');
      expect(job.moonrakerJobId, isNull);
      expect(job.printerId, isNull);
    });

    test('printedAt is sent as UTC with an offset (Go time.Time)', () {
      // A local DateTime.toIso8601String() has no zone and Go rejects it.
      final local = DateTime(2024, 1, 15, 12, 30);
      final json = PrintJobCreate(
        name: 'x',
        weightUsed: 1,
        printedAt: local,
      ).toJson();
      expect(json['printedAt'], local.toUtc().toIso8601String());
      expect(json['printedAt'], endsWith('Z'));
    });

    test('moonrakerJobId + printerId serialised when set', () {
      final job = PrintJobCreate(
        name: 'Bracket',
        weightUsed: 5.0,
        printedAt: DateTime.utc(2024, 1, 15),
        source: 'moonraker',
        moonrakerJobId: 'mj-12345',
        printerId: 'p-1',
      );
      final json = job.toJson();
      expect(json['source'], 'moonraker');
      expect(json['moonrakerJobId'], 'mj-12345');
      expect(json['printerId'], 'p-1');
    });

    test('omitted moonrakerJobId/printerId not in toJson', () {
      final job = PrintJobCreate(
        name: 'Bracket',
        weightUsed: 5.0,
        printedAt: DateTime.utc(2024, 1, 15),
      );
      final json = job.toJson();
      expect(json.containsKey('moonrakerJobId'), isFalse);
      expect(json.containsKey('printerId'), isFalse);
    });
  });

  group('PrintJobUpdate', () {
    test('nullable fields pass through (omit semantics)', () {
      final upd = PrintJobUpdate(name: 'Bracket', notes: 'updated');
      final json = upd.toJson();
      expect(json['name'], 'Bracket');
      expect(json['notes'], 'updated');
      expect(json.containsKey('durationMins'), isFalse);
      expect(json.containsKey('weightUsed'), isFalse);
      expect(json.containsKey('printerId'), isFalse);
    });

    test('weightUsed and printerId corrections go on the wire (PRT2)', () {
      final json = const PrintJobUpdate(
        weightUsed: 0,
        printerId: 'p-2',
      ).toJson();
      expect(json['weightUsed'], 0);
      expect(json['printerId'], 'p-2');
    });
  });

  test('PrintJobCreate sends weightUsed 0 (PRT2: failed 0 g jobs)', () {
    final json = PrintJobCreate(
      name: 'Failed',
      weightUsed: 0,
      status: 'failed',
      printedAt: DateTime.utc(2024),
    ).toJson();
    expect(json['weightUsed'], 0);
  });

  test('printerCreateToJson sends enabled only when false (PRT8)', () {
    const on = PrinterCreate(name: 'V', moonrakerUrl: 'http://v');
    expect(printerCreateToJson(on).containsKey('enabled'), isFalse);
    final off = printerCreateToJson(
      const PrinterCreate(name: 'V', moonrakerUrl: 'http://v', enabled: false),
    );
    expect(off['enabled'], isFalse);
  });

  group('PrintJobOut', () {
    test('parses backend payload incl. source/moonrakerJobId/printerId', () {
      final json = <String, dynamic>{
        'id': 'job-1',
        'name': 'Phone stand',
        'weightUsed': 12.5,
        'durationMins': 45,
        'status': 'completed',
        'printedAt': '2024-01-15T12:30:00Z',
        'printerName': 'Voron',
        'notes': '',
        'spoolId': 'spool-1',
        'source': 'moonraker',
        'moonrakerJobId': 'mj-12345',
        'printerId': 'p-1',
      };
      final out = PrintJobOut.fromJson(json);
      expect(out.id, 'job-1');
      expect(out.source, 'moonraker');
      expect(out.moonrakerJobId, 'mj-12345');
      expect(out.printerId, 'p-1');
      expect(out.spoolId, 'spool-1');
    });
  });

  group('PrintJob status values', () {
    test('accepted values: completed, failed, cancelled (per backend)', () {
      // Status is a free-form String — backend validator enforces values.
      // We don't restrict on the client in this phase (deferred to 97).
      final j1 = PrintJobCreate(
        name: 'X',
        weightUsed: 1.0,
        printedAt: DateTime.utc(2024, 1, 1),
        status: 'completed',
      );
      final j2 = PrintJobCreate(
        name: 'X',
        weightUsed: 1.0,
        printedAt: DateTime.utc(2024, 1, 1),
        status: 'failed',
      );
      final j3 = PrintJobCreate(
        name: 'X',
        weightUsed: 1.0,
        printedAt: DateTime.utc(2024, 1, 1),
        status: 'cancelled',
      );
      expect(j1.status, 'completed');
      expect(j2.status, 'failed');
      expect(j3.status, 'cancelled');
    });
  });
}
