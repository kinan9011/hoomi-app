import 'dart:async';
import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';

import '../api/app_exception.dart';
import '../logging/logs.dart';

/// SharedPreferences key prefix for [fetchWithLastKnown] payloads. Wiped on
/// logout by [clearLastKnown].
const String _kPrefix = 'last_known:';

/// Fetches [fetch] and remembers the result; when the fetch fails with a
/// [NetworkException] (offline / timeout) the last remembered value is
/// returned instead.
///
/// For small user-scoped payloads a screen must still render offline (the
/// active group, the subscription tier). The Dio HTTP cache is in-memory,
/// so a cold start without network otherwise has nothing to show. Server
/// answers (401/403/404/5xx) are never masked — only "couldn't reach it".
Future<T> fetchWithLastKnown<T>({
  required String key,
  required Future<T> Function() fetch,
  required Map<String, dynamic> Function(T value) toJson,
  required T Function(Map<String, dynamic> json) fromJson,
}) async {
  try {
    final value = await fetch();
    unawaited(_write(key, toJson(value)));
    return value;
  } on NetworkException {
    final cached = await _read(key);
    if (cached == null) rethrow;
    return fromJson(cached);
  }
}

/// Removes every [fetchWithLastKnown] payload (called on logout so the next
/// user of a shared device never sees the previous user's data).
Future<void> clearLastKnown() async {
  try {
    final prefs = await SharedPreferences.getInstance();
    for (final k in prefs.getKeys().where((k) => k.startsWith(_kPrefix))) {
      await prefs.remove(k);
    }
  } catch (e) {
    printLog('[LastKnownCache] clear: $e');
  }
}

Future<void> _write(String key, Map<String, dynamic> json) async {
  try {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('$_kPrefix$key', jsonEncode(json));
  } catch (e) {
    printLog('[LastKnownCache] write $key: $e');
  }
}

Future<Map<String, dynamic>?> _read(String key) async {
  try {
    final prefs = await SharedPreferences.getInstance();
    final raw = prefs.getString('$_kPrefix$key');
    return raw == null ? null : jsonDecode(raw) as Map<String, dynamic>;
  } catch (e) {
    printLog('[LastKnownCache] read $key: $e');
    return null;
  }
}
