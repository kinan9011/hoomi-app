import 'package:flutter/widgets.dart';
import 'package:flutter_timezone/flutter_timezone.dart';

/// The device's IANA time zone (e.g. `Europe/Berlin`, `Asia/Kolkata`), so the
/// server follows daylight saving and half-hour zones. Loaded at startup and
/// again on every resume (the user may have travelled).
abstract final class DeviceTimeZone {
  static String? _name;
  static AppLifecycleListener? _listener;

  /// Null before [load] finishes, in tests, or when the platform can't tell.
  static String? get name => _name;

  @visibleForTesting
  static set debugName(String? value) => _name = value;

  static Future<void> load() async {
    _listener ??= AppLifecycleListener(onResume: () => load());
    try {
      final id = (await FlutterTimezone.getLocalTimezone()).identifier.trim();
      if (id.isNotEmpty) _name = id;
    } catch (_) {
      // ponytail: no plugin (tests, desktop) — callers fall back to the
      // fixed Etc/GMT offset zone.
    }
  }
}
