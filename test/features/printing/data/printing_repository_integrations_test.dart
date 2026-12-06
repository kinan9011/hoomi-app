import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/core/api/printing_api_paths.dart';
import 'package:hoomi_app/features/printing/data/printing_repository.dart';
import 'package:hoomi_app/features/printing/models/printing_models.dart';
import 'package:mocktail/mocktail.dart';

class _MockDio extends Mock implements Dio {}

RequestOptions _options() => RequestOptions(path: '', extra: const {});

Response<T> _resp<T>(T data, {int status = 200}) =>
    Response<T>(requestOptions: _options(), data: data, statusCode: status);

const _pendingJson = {
  'id': 'pu-1',
  'printerId': 'p-1',
  'printerName': 'X1C',
  'externalId': 'bambu-123',
  'name': 'benchy.3mf',
  'status': 'completed',
  'weightG': 12,
  'lengthMm': 0,
  'volumeMl': 0,
  'durationMins': 95,
  'printedAt': '2026-10-31T10:00:00Z',
  'materialHint': 'PLA',
  'createdAt': '2026-10-31T10:01:00Z',
};

void main() {
  late _MockDio dio;
  late PrintingRepository repo;

  setUpAll(() {
    registerFallbackValue(_options());
    registerFallbackValue(Options());
  });

  setUp(() {
    dio = _MockDio();
    repo = PrintingRepository(dio);
  });

  group('models', () {
    test('PrinterOut: kind defaults to moonraker, unknown kinds too', () {
      expect(PrinterOut.fromJson({'id': 'a'}).kind, PrinterKind.moonraker);
      expect(
        PrinterOut.fromJson({'id': 'a', 'kind': 'klipper-9000'}).kind,
        PrinterKind.moonraker,
      );
      final bambu = PrinterOut.fromJson({
        'id': 'a',
        'kind': 'bambu',
        'deviceSerial': '01P00A123456789',
      });
      expect(bambu.kind, PrinterKind.bambu);
      expect(bambu.deviceSerial, '01P00A123456789');
    });

    test('PrintJobOut.reviewReason is nullable', () {
      expect(PrintJobOut.fromJson({'id': 'j'}).reviewReason, isNull);
      expect(
        PrintJobOut.fromJson({
          'id': 'j',
          'reviewReason': 'printer reported PETG, spool is PLA',
        }).reviewReason,
        'printer reported PETG, spool is PLA',
      );
    });

    test('PendingUsage parses ints as doubles and optional hint', () {
      final u = PendingUsage.fromJson(_pendingJson);
      expect(u.weightG, 12.0);
      expect(u.durationMins, 95);
      expect(u.printedAt, DateTime.utc(2026, 10, 31, 10));
      final bare = PendingUsage.fromJson({'id': 'x', 'volumeMl': 3.5});
      expect(bare.volumeMl, 3.5);
      expect(bare.materialHint, '');
    });

    test('PrinterSlot: labels, external holder and color', () {
      const ams2tray3 = PrinterSlot(slotIndex: 6, reportedColor: 'FF8000');
      expect(ams2tray3.amsUnit, 2);
      expect(ams2tray3.tray, 3);
      expect(ams2tray3.isExternal, isFalse);
      expect(ams2tray3.colorValue, 0xFFFF8000);
      const external = PrinterSlot(slotIndex: kExternalSlotIndex);
      expect(external.isExternal, isTrue);
      expect(external.colorValue, isNull);
      expect(
        const PrinterSlot(slotIndex: 0, reportedColor: 'zz').colorValue,
        isNull,
      );
    });

    test('printerCreateToJson sends kind, serial only when set', () {
      final bambu = printerCreateToJson(
        const PrinterCreate(
          name: 'X1C',
          moonrakerUrl: '192.168.1.60',
          kind: PrinterKind.bambu,
          deviceSerial: ' 01P00A123456789 ',
          apiKey: '12345678',
        ),
      );
      expect(bambu['kind'], 'bambu');
      expect(bambu['deviceSerial'], '01P00A123456789');
      final classic = printerCreateToJson(
        const PrinterCreate(name: 'Voron', moonrakerUrl: 'http://v:7125'),
      );
      expect(classic['kind'], 'moonraker');
      expect(classic.containsKey('deviceSerial'), isFalse);
    });

    test('printerUpdateToJson: null = unchanged, empty serial = clear', () {
      final untouched = printerUpdateToJson(const PrinterUpdate(name: 'A'));
      expect(untouched.containsKey('kind'), isFalse);
      expect(untouched.containsKey('deviceSerial'), isFalse);

      final leavingBambu = printerUpdateToJson(
        const PrinterUpdate(kind: PrinterKind.octoprint, deviceSerial: ''),
      );
      expect(leavingBambu['kind'], 'octoprint');
      expect(leavingBambu['deviceSerial'], '');
    });
  });

  group('pending usage', () {
    test('fetchPendingUsages parses the list', () async {
      when(
        () => dio.get<dynamic>(
          PrintingApiPaths.pendingUsages,
          cancelToken: any(named: 'cancelToken'),
        ),
      ).thenAnswer((_) async => _resp<dynamic>([_pendingJson]));

      final list = await repo.fetchPendingUsages();
      expect(list.single.id, 'pu-1');
      expect(list.single.materialHint, 'PLA');
    });

    test('assign POSTs the spool id and returns the 201 job', () async {
      Object? body;
      when(
        () => dio.post<Map<String, dynamic>>(
          PrintingApiPaths.pendingUsageAssign('pu-1'),
          data: any(named: 'data'),
          cancelToken: any(named: 'cancelToken'),
        ),
      ).thenAnswer((i) async {
        body = i.namedArguments[#data];
        return _resp<Map<String, dynamic>>({
          'id': 'job-1',
          'source': 'auto_track',
        }, status: 201);
      });

      final job = await repo.assignPendingUsage('pu-1', 'spool-9');
      expect(body, {'spoolId': 'spool-9'});
      expect(job.id, 'job-1');
      expect(job.reviewReason, isNull);
    });

    test('dismiss DELETEs the entry', () async {
      when(
        () => dio.delete<void>(
          PrintingApiPaths.pendingUsage('pu-1'),
          cancelToken: any(named: 'cancelToken'),
        ),
      ).thenAnswer((_) async => _resp<void>(null, status: 204));

      await repo.dismissPendingUsage('pu-1');
      verify(
        () => dio.delete<void>(
          PrintingApiPaths.pendingUsage('pu-1'),
          cancelToken: any(named: 'cancelToken'),
        ),
      ).called(1);
    });
  });

  group('job review', () {
    test('review list uses the literal /jobs/review path', () async {
      expect(PrintingApiPaths.jobsReview, endsWith('/printing/jobs/review'));
      when(
        () => dio.get<dynamic>(
          PrintingApiPaths.jobsReview,
          cancelToken: any(named: 'cancelToken'),
        ),
      ).thenAnswer(
        (_) async => _resp<dynamic>([
          {'id': 'j1', 'reviewReason': 'imported from printer history'},
        ]),
      );

      final jobs = await repo.fetchJobsNeedingReview();
      expect(jobs.single.reviewReason, 'imported from printer history');
    });

    test('confirm POSTs an empty body', () async {
      Object? body;
      when(
        () => dio.post<Map<String, dynamic>>(
          PrintingApiPaths.printJobConfirm('j1'),
          data: any(named: 'data'),
          cancelToken: any(named: 'cancelToken'),
        ),
      ).thenAnswer((i) async {
        body = i.namedArguments[#data];
        return _resp<Map<String, dynamic>>({'id': 'j1'});
      });

      final job = await repo.confirmJob('j1');
      expect(body, isEmpty);
      expect(job.reviewReason, isNull);
    });

    test('reassign POSTs the new spool id', () async {
      Object? body;
      when(
        () => dio.post<Map<String, dynamic>>(
          PrintingApiPaths.printJobReassign('j1'),
          data: any(named: 'data'),
          cancelToken: any(named: 'cancelToken'),
        ),
      ).thenAnswer((i) async {
        body = i.namedArguments[#data];
        return _resp<Map<String, dynamic>>({'id': 'j1', 'spoolId': 'new'});
      });

      final job = await repo.reassignJob('j1', 'new');
      expect(body, {'spoolId': 'new'});
      expect(job.spoolId, 'new');
    });
  });

  group('printer slots', () {
    test('fetchPrinterSlots parses slots; empty list is fine', () async {
      when(
        () => dio.get<dynamic>(
          PrintingApiPaths.printerSlots('p-1'),
          cancelToken: any(named: 'cancelToken'),
        ),
      ).thenAnswer(
        (_) async => _resp<dynamic>([
          {
            'slotIndex': 254,
            'spoolId': null,
            'spoolName': null,
            'externalRef': '',
            'reportedMaterial': 'PLA',
            'reportedColor': 'FFFFFF',
            'updatedAt': '2026-10-31T10:00:00Z',
          },
        ]),
      );

      final slots = await repo.fetchPrinterSlots('p-1');
      expect(slots.single.isExternal, isTrue);
      expect(slots.single.spoolId, isNull);
    });

    test(
      'assign sends the spool id; clearing sends an explicit null',
      () async {
        final bodies = <Object?>[];
        when(
          () => dio.put<Map<String, dynamic>>(
            PrintingApiPaths.printerSlot('p-1', 5),
            data: any(named: 'data'),
            cancelToken: any(named: 'cancelToken'),
          ),
        ).thenAnswer((i) async {
          bodies.add(i.namedArguments[#data]);
          return _resp<Map<String, dynamic>>({'slotIndex': 5});
        });

        await repo.assignPrinterSlot('p-1', 5, 'spool-1');
        await repo.assignPrinterSlot('p-1', 5, null);

        expect(bodies[0], {'spoolId': 'spool-1'});
        expect(bodies[1], {'spoolId': null});
        expect((bodies[1]! as Map).containsKey('spoolId'), isTrue);
      },
    );
  });

  group('test probe', () {
    test('sends kind always, serial only when given', () async {
      final bodies = <Map<String, dynamic>>[];
      when(
        () => dio.post<Map<String, dynamic>>(
          PrintingApiPaths.printerTestProbe,
          data: any(named: 'data'),
          cancelToken: any(named: 'cancelToken'),
        ),
      ).thenAnswer((i) async {
        bodies.add(i.namedArguments[#data] as Map<String, dynamic>);
        return _resp<Map<String, dynamic>>({'success': true});
      });

      await repo.testPrinterConnection(
        url: '192.168.1.60',
        apiKey: '12345678',
        kind: PrinterKind.bambu,
        deviceSerial: '01P00A',
      );
      await repo.testPrinterConnection(url: 'http://voron.local:7125');

      expect(bodies[0], {
        'url': '192.168.1.60',
        'kind': 'bambu',
        'apiKey': '12345678',
        'deviceSerial': '01P00A',
      });
      expect(bodies[1], {
        'url': 'http://voron.local:7125',
        'kind': 'moonraker',
      });
    });
  });
}
