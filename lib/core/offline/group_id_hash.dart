/// Stable 32-bit FNV-1a hash of a group ID string.
///
/// The Drift schema in Phase 157 stores `group_id` as INTEGER, but the
/// active group ID in the app is a STRING. We hash the string to an INT
/// so the cache key survives process restarts without a schema migration.
///
/// Hash collisions across distinct groups are tolerable for the cache pilot
/// because every row also carries the unique `entity_id` (the server-side
/// item uuid). Two different groups writing to the same cache row would
/// overwrite each other's data, but the cache key prefix
/// (`items:detail:{groupId}:{id}`) namespaces them.
///
/// Phase 162 moved this helper from `lib/features/items/data/group_id_hash.dart`
/// so all cache-aware modules share one implementation. The items path
/// re-exports this for back-compat.
int groupIdHash(String groupId) {
  const fnvPrime = 0x01000193;
  var hash = 0x811c9dc5;
  for (final code in groupId.codeUnits) {
    hash = (hash ^ code) & 0xFFFFFFFF;
    hash = (hash * fnvPrime) & 0xFFFFFFFF;
  }
  return hash;
}
