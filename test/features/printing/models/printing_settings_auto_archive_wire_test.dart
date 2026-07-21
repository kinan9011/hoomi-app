import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/features/printing/models/printing_models.dart';

void main() {
  test('SettingsUpdate.toJson emits autoArchiveEmpty=false when set', () {
    final body = const SettingsUpdate(autoArchiveEmpty: false).toJson();
    expect(body['autoArchiveEmpty'], false);
  });

  test('SettingsUpdate.toJson omits autoArchiveEmpty when null', () {
    final body = const SettingsUpdate().toJson();
    expect(body.containsKey('autoArchiveEmpty'), false);
  });

  test('SettingsOut.fromJson defaults autoArchiveEmpty=true when missing', () {
    final out = SettingsOut.fromJson(<String, dynamic>{
      'lowStockThreshold': 0.1,
      'analyticsWindowMonths': 3,
      'historyRetentionMonths': 12,
    });
    expect(out.autoArchiveEmpty, true);
  });

  test('SettingsOut.fromJson honors autoArchiveEmpty=false', () {
    final out = SettingsOut.fromJson(<String, dynamic>{
      'lowStockThreshold': 0.1,
      'analyticsWindowMonths': 3,
      'historyRetentionMonths': 12,
      'autoArchiveEmpty': false,
    });
    expect(out.autoArchiveEmpty, false);
  });

  test('SpoolOut.fromJson defaults autoArchived=false when missing', () {
    final out = SpoolOut.fromJson(<String, dynamic>{
      'id': 'spool-1',
      'weightTotal': 1000.0,
      'weightUsed': 100.0,
    });
    expect(out.autoArchived, false);
    expect(out.archived, false);
  });

  test('SpoolOut.fromJson honors autoArchived=true', () {
    final out = SpoolOut.fromJson(<String, dynamic>{
      'id': 'spool-1',
      'weightTotal': 1000.0,
      'weightUsed': 1000.0,
      'autoArchived': true,
    });
    expect(out.autoArchived, true);
  });
}
