import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'conflict_record_store.dart';
import 'offline_database_provider.dart';

/// App-lifetime [ConflictRecordStore] instance. Plain `Provider` (no
/// autoDispose) so the store survives widget tree changes and the engine
/// can write traces from any path.
final conflictRecordStoreProvider = Provider<ConflictRecordStore>((ref) {
  return ConflictRecordStore(db: ref.watch(appDatabaseProvider));
});
