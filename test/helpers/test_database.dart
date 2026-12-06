import 'package:drift/native.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/core/api/server_config_provider.dart';
import 'package:hoomi_app/core/offline/hoomi_offline_database.dart';
import 'package:hoomi_app/core/offline/offline_database_provider.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// Overrides the full `HoomiApp` needs beyond feature fakes: its
/// `NetworkBanner` reads the offline outbox (in-memory [AppDatabase], closed
/// on tear-down) and the force-offline flag ([SharedPreferences]; call
/// `SharedPreferences.setMockInitialValues` first).
Future<List<Override>> hoomiAppTestOverrides() async {
  final db = AppDatabase.forTesting(NativeDatabase.memory());
  addTearDown(db.close);
  final prefs = await SharedPreferences.getInstance();
  return [
    appDatabaseProvider.overrideWithValue(db),
    sharedPreferencesProvider.overrideWithValue(prefs),
  ];
}
