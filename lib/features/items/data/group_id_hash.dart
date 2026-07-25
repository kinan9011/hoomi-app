/// Stable 32-bit FNV-1a hash of a group ID string.
///
/// Re-export of `lib/core/offline/group_id_hash.dart`. Phase 162 moved
/// the helper out of items so all cache-aware modules share one
/// implementation. The items path re-exports this for back-compat.
library;

export '../../../core/offline/group_id_hash.dart' show groupIdHash;
