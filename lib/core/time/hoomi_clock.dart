import 'package:flutter/foundation.dart';

/// The app's "now" for date-driven screens (Calendar month, Money month),
/// so golden tests can pin the date. Production: [DateTime.now].
///
/// ponytail: a static seam, not a provider — only the screens with golden
/// tests read it; the rest of the app still calls [DateTime.now] directly.
abstract final class HoomiClock {
  static DateTime Function()? _now;

  static DateTime now() => _now?.call() ?? DateTime.now();

  /// Pins [now] (tests); null restores [DateTime.now].
  @visibleForTesting
  static set debugNow(DateTime Function()? value) => _now = value;
}
