import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Minimum required app version when the installed app is stale, else null.
///
/// `main()` overrides this with the in-flight version check, so the check
/// runs while the first frame is drawn and a down backend never delays the
/// UI. Without an override (tests) it resolves to null: not stale.
final forceUpdateMinVersionProvider = FutureProvider<String?>(
  (ref) async => null,
);
