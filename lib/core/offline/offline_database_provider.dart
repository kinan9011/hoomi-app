import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'hoomi_offline_database.dart';

/// Process-wide Riverpod handle to the [AppDatabase].
///
/// Intentionally NOT `autoDispose` — the underlying Drift database is a
/// process-wide resource (one file per app instance), and tearing it down on
/// dispose would force every widget to re-open the file. Tests that need a
/// fresh in-memory DB override this provider with `AppDatabase.forTesting`.
final appDatabaseProvider = Provider<AppDatabase>(
  (ref) => throw UnimplementedError(
    'appDatabaseProvider must be overridden at app startup with the '
    'singleton AppDatabase.open() instance, or in tests via '
    'appDatabaseProvider.overrideWithValue(AppDatabase.forTesting(...)).',
  ),
);
