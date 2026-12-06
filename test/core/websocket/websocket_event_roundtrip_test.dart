import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/core/websocket/websocket_event.dart';

void main() {
  group('WsEvent round-trip (existing 3)', () {
    test('printingSpoolLow', () {
      final e = WsEvent.printingSpoolLow(
        spoolId: 's-1',
        filamentName: 'PLA',
        percentRemaining: 12.5,
        weightRemaining: 30.0,
      );
      final json = e.toJson();
      expect(json['runtimeType'], 'printingSpoolLow');
      expect(json['spoolId'], 's-1');
      expect(json['filamentName'], 'PLA');
      expect(json['percentRemaining'], 12.5);
      expect(json['weightRemaining'], 30.0);
      final back = WsEvent.fromJson(json);
      expect(back, equals(e));
    });

    test('printingSpoolEmpty', () {
      final e = WsEvent.printingSpoolEmpty(spoolId: 's-2', filamentName: 'ABS');
      final json = e.toJson();
      expect(json['runtimeType'], 'printingSpoolEmpty');
      final back = WsEvent.fromJson(json);
      expect(back, equals(e));
    });

    test('printingSpoolUpdated (auto-archive payload)', () {
      final e = WsEvent.printingSpoolUpdated(
        spoolId: 's-3',
        filamentName: 'PETG',
        previousAutoArchived: false,
        autoArchived: true,
        autoArchiveEmpty: true,
      );
      final json = e.toJson();
      expect(json['runtimeType'], 'printingSpoolUpdated');
      final back = WsEvent.fromJson(json);
      expect(back, equals(e));
    });
  });

  group('WsEvent round-trip (16 new from DOC-02)', () {
    test('printingFilamentCreated', () {
      final e = WsEvent.printingFilamentCreated(
        id: 'f-1',
        name: 'PLA Galaxy',
        material: 'PLA',
        manufacturerId: 'mfr-1',
      );
      final json = e.toJson();
      expect(json['runtimeType'], 'printingFilamentCreated');
      expect(json['id'], 'f-1');
      expect(json['name'], 'PLA Galaxy');
      expect(json['material'], 'PLA');
      expect(json['manufacturerId'], 'mfr-1');
      expect(WsEvent.fromJson(json), equals(e));
    });

    test('printingFilamentCreated without manufacturerId', () {
      final e = WsEvent.printingFilamentCreated(
        id: 'f-2',
        name: 'Loose PLA',
        material: 'PLA',
      );
      final json = e.toJson();
      expect(json['manufacturerId'], isNull);
      expect(WsEvent.fromJson(json), equals(e));
    });

    test('printingFilamentUpdated', () {
      final e = WsEvent.printingFilamentUpdated(id: 'f-3');
      final json = e.toJson();
      expect(json['runtimeType'], 'printingFilamentUpdated');
      expect(json['id'], 'f-3');
      expect(WsEvent.fromJson(json), equals(e));
    });

    test('printingFilamentDeleted', () {
      final e = WsEvent.printingFilamentDeleted(id: 'f-4');
      final json = e.toJson();
      expect(json['runtimeType'], 'printingFilamentDeleted');
      expect(WsEvent.fromJson(json), equals(e));
    });

    test('printingManufacturerCreated', () {
      final e = WsEvent.printingManufacturerCreated(id: 'mfr-1', name: 'Prusa');
      final json = e.toJson();
      expect(json['runtimeType'], 'printingManufacturerCreated');
      expect(json['id'], 'mfr-1');
      expect(json['name'], 'Prusa');
      expect(WsEvent.fromJson(json), equals(e));
    });

    test('printingManufacturerUpdated', () {
      final e = WsEvent.printingManufacturerUpdated(id: 'mfr-2');
      final json = e.toJson();
      expect(json['runtimeType'], 'printingManufacturerUpdated');
      expect(WsEvent.fromJson(json), equals(e));
    });

    test('printingManufacturerDeleted', () {
      final e = WsEvent.printingManufacturerDeleted(id: 'mfr-3');
      final json = e.toJson();
      expect(json['runtimeType'], 'printingManufacturerDeleted');
      expect(WsEvent.fromJson(json), equals(e));
    });

    test('printingSpoolCreated', () {
      final e = WsEvent.printingSpoolCreated(
        id: 's-1',
        filamentId: 'f-1',
        weightTotal: 1000.0,
      );
      final json = e.toJson();
      expect(json['runtimeType'], 'printingSpoolCreated');
      expect(json['id'], 's-1');
      expect(json['filamentId'], 'f-1');
      expect(json['weightTotal'], 1000.0);
      expect(WsEvent.fromJson(json), equals(e));
    });

    test('printingSpoolDeleted', () {
      final e = WsEvent.printingSpoolDeleted(id: 's-2');
      final json = e.toJson();
      expect(json['runtimeType'], 'printingSpoolDeleted');
      expect(WsEvent.fromJson(json), equals(e));
    });

    test('printingSpoolBatch with three ids and archive action', () {
      final e = WsEvent.printingSpoolBatch(
        action: 'archive',
        ids: ['s-1', 's-2', 's-3'],
      );
      final json = e.toJson();
      expect(json['runtimeType'], 'printingSpoolBatch');
      expect(json['action'], 'archive');
      expect(json['ids'], ['s-1', 's-2', 's-3']);
      final back = WsEvent.fromJson(json);
      expect(back, equals(e));
    });

    test('printingPrinterCreated with moonrakerUrl', () {
      final e = WsEvent.printingPrinterCreated(
        id: 'p-1',
        name: 'Voron 2.4',
        moonrakerUrl: 'http://voron.local',
      );
      final json = e.toJson();
      expect(json['runtimeType'], 'printingPrinterCreated');
      expect(json['moonrakerUrl'], 'http://voron.local');
      expect(WsEvent.fromJson(json), equals(e));
    });

    test('printingPrinterCreated without moonrakerUrl', () {
      final e = WsEvent.printingPrinterCreated(id: 'p-2', name: 'Ender 3');
      final json = e.toJson();
      expect(json['moonrakerUrl'], isNull);
      expect(WsEvent.fromJson(json), equals(e));
    });

    test('printingPrinterUpdated', () {
      final e = WsEvent.printingPrinterUpdated(id: 'p-3');
      final json = e.toJson();
      expect(json['runtimeType'], 'printingPrinterUpdated');
      expect(WsEvent.fromJson(json), equals(e));
    });

    test('printingPrinterDeleted', () {
      final e = WsEvent.printingPrinterDeleted(id: 'p-4');
      final json = e.toJson();
      expect(json['runtimeType'], 'printingPrinterDeleted');
      expect(WsEvent.fromJson(json), equals(e));
    });

    test('printingSettingsUpdated', () {
      final e = WsEvent.printingSettingsUpdated(groupId: 'grp-1');
      final json = e.toJson();
      expect(json['runtimeType'], 'printingSettingsUpdated');
      expect(json['groupId'], 'grp-1');
      expect(WsEvent.fromJson(json), equals(e));
    });

    test('printingLabelPresetCreated', () {
      final e = WsEvent.printingLabelPresetCreated(id: 'lp-1', name: 'Drawer');
      final json = e.toJson();
      expect(json['runtimeType'], 'printingLabelPresetCreated');
      expect(json['id'], 'lp-1');
      expect(json['name'], 'Drawer');
      expect(WsEvent.fromJson(json), equals(e));
    });

    test('printingLabelPresetUpdated', () {
      final e = WsEvent.printingLabelPresetUpdated(id: 'lp-2');
      final json = e.toJson();
      expect(json['runtimeType'], 'printingLabelPresetUpdated');
      expect(WsEvent.fromJson(json), equals(e));
    });

    test('printingLabelPresetDeleted', () {
      final e = WsEvent.printingLabelPresetDeleted(id: 'lp-3');
      final json = e.toJson();
      expect(json['runtimeType'], 'printingLabelPresetDeleted');
      expect(WsEvent.fromJson(json), equals(e));
    });
  });
}
