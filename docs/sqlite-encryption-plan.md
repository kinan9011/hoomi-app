# SQLite Encryption Plan (SEC-18)

**Date:** 2026-06-14  
**Status:** PENDING — Drift local DB not yet activated  
**Requirement:** SEC-18

---

## 1. Context

- `sqlite3_flutter_libs` was removed in Phase 74 (CQ-03) as part of code quality cleanup (dependency was present but unused).
- Drift is currently configured in the codebase but not actively used for persistent local storage — the architecture is API-first with no offline-first data layer enabled.
- This plan applies when Drift/local DB is re-activated in a future phase.
- Current `pubspec.yaml` does not include `sqlite3_flutter_libs` or `drift` as runtime dependencies.

---

## 2. Migration Path

### 2.1 Package Swap

| Action | Package |
|--------|---------|
| Remove (if re-added) | `sqlite3_flutter_libs` |
| Add | `sqlcipher_flutter_libs` |

- `sqlcipher_flutter_libs` (pub.dev/packages/sqlcipher_flutter_libs) is a drop-in replacement providing the same SQLite native binaries compiled with SQLCipher encryption support.
- No Drift API changes required — Drift uses the `sqlite3` package internally; swapping the native library is sufficient.

Add to `pubspec.yaml`:

```yaml
dependencies:
  sqlcipher_flutter_libs: ^0.5.0  # check pub.dev for latest
```

### 2.2 Key Derivation

| Parameter | Value |
|-----------|-------|
| Algorithm | PBKDF2-HMAC-SHA256 |
| Input | User PIN (4–8 digits, collected once at first DB access post-migration) |
| Salt | 32-byte random salt generated on first run |
| Salt storage | `flutter_secure_storage` key: `'db_encryption_salt'` |
| Iterations | 100,000 (NIST SP 800-132 minimum for interactive use) |
| Output length | 32 bytes (256-bit AES key) |

**Dart implementation:**

- Use `package:crypto` (already in `pubspec.yaml`) for HMAC-SHA256; implement PBKDF2 manually or use `package:pointycastle`.
- Pass derived key to Drift via `NativeDatabase.opened()` with sqlite3 pragma:

```dart
// After opening the database:
db.execute("PRAGMA key = 'hex:$derivedKeyHex';");
```

### 2.3 Migration Strategy (Existing Unencrypted DB → Encrypted)

Applies only when upgrading an app installation that already has an unencrypted Drift database on disk.

**Step 1:** On app update, detect existing unencrypted DB at path using `path_provider` + `path` packages (both already in `pubspec.yaml`).

**Step 2:** Open existing DB with sqlite3 (unencrypted) to verify it is accessible.

**Step 3:** Prompt user for PIN; derive encryption key using PBKDF2 as described in §2.2.

**Step 4:** Use SQLCipher's export pattern to create the encrypted copy:

```sql
ATTACH DATABASE 'encrypted.db' AS encrypted KEY 'hex:<derived_key>';
SELECT sqlcipher_export('encrypted');
DETACH DATABASE encrypted;
```

**Step 5:** Verify encrypted copy (row count comparison or checksum). Rename `encrypted.db` to replace original. Delete unencrypted backup only after verification passes.

**Step 6:** On subsequent app launches, pass the derived key via `NativeDatabase` pragma before any queries.

### 2.4 Risks

| ID | Risk | Mitigation |
|----|------|------------|
| R1 | Migration failure mid-process → data loss | Keep unencrypted backup until encrypted copy verified (checksum or row count comparison); only delete after verification |
| R2 | User forgets PIN → permanent data loss (key unrecoverable by design) | Offer optional iCloud/Google Drive backup of salt + encrypted key blob; out of scope for initial implementation |
| R3 | iOS App Store review: SQLCipher binaries require export compliance declaration (EAR 5D002 — encryption software) | File BIS self-classification report; standard process for apps using AES |
| R4 | Performance: 100k PBKDF2 iterations ≈200ms on mid-range device | Run key derivation in `compute()` isolate; cache derived key in memory for app session |

### 2.5 Rollback Plan

- **Migration fails before rename step:** Original DB is intact; log error; skip migration; retry on next app launch.
- **Encryption deemed too risky post-launch:** Revert to `sqlite3_flutter_libs`; reverse migration (decrypt → plain) using the same ATTACH/export pattern with an empty key.
- **Feature flag recommendation:** Gate encryption migration behind a remote config flag. Firebase Remote Config infrastructure is already available from Phase 75 — add a `db_encryption_enabled` boolean flag defaulting to `false` until the migration is validated in production.

---

## 3. Acceptance Criteria (for the Future Phase Implementing This)

- [ ] `sqlcipher_flutter_libs` replaces `sqlite3_flutter_libs` in `pubspec.yaml`
- [ ] DB opens successfully with `PRAGMA key` on first launch post-migration
- [ ] Existing data accessible after migration (row count matches pre-migration)
- [ ] Unencrypted backup deleted only after verified encrypted copy confirmed
- [ ] `flutter analyze` clean
- [ ] App Store export compliance declaration (BIS self-classification) filed before App Store submission
- [ ] Key derivation runs in `compute()` isolate (no UI jank during migration)
- [ ] Salt stored in `flutter_secure_storage` under key `'db_encryption_salt'`
