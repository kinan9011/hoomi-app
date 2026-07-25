# Phase 164: Offline UX Polish + Attachment Sync - Discussion Log

> **Audit trail only.** Do not use as input to planning, research, or execution agents.
> Decisions are captured in CONTEXT.md — this log preserves the alternatives considered.

**Date:** 2026-07-25
**Phase:** 164-offline-ux-polish-attachment-sync
**Areas discussed:** Banner state model, offline query parity, diagnostics, attachment resumability, background pre-sync, dead-network fallback

---

## Banner State Model

| Option | Description | Selected |
|--------|-------------|----------|
| Root four-state banner | Extend existing app-root banner with mutually exclusive sync states | ✓ |
| Per-screen indicators | Implement state independently in each feature screen | |
| Connectivity only | Keep current online/offline-only feedback | |

**User's choice:** Requirements locked a four-state banner visible across main screens; recommended root integration selected.
**Notes:** Active work must terminate to idle or error; attachment progress may appear without blocking JSON sync.

---

## Offline Query Parity

| Option | Description | Selected |
|--------|-------------|----------|
| Same controls, local cached execution | Preserve online UI and apply queries to group-scoped cached rows | ✓ |
| Separate offline search screen | Introduce offline-specific controls and navigation | |
| Search only | Omit filter and sort offline | |

**User's choice:** Same UI online and offline.
**Notes:** Existing empty states remain; banner explains offline scope.

---

## Diagnostics and Manual Resync

| Option | Description | Selected |
|--------|-------------|----------|
| Operational diagnostics screen | Human-readable queue, timestamps, errors, progress, and retry actions | ✓ |
| Raw log viewer | Expose internal payloads and transport logs | |
| Retry button only | No diagnostics detail | |

**User's choice:** Manual resync plus diagnostics screen.
**Notes:** Resync is single-flight and includes JSON push/pull plus independent attachment processing.

---

## Attachment Resumability

| Option | Description | Selected |
|--------|-------------|----------|
| Separate persistent queue | Drift-backed resumable attachment worker independent from outbox | ✓ |
| Store attachments in outbox | Serialize binary work with JSON mutations | |
| Memory-only uploads | Lose progress on process restart | |

**User's choice:** Separate resumable pipeline that never blocks JSON mutations.
**Notes:** True chunk resume depends on backend support; otherwise whole-file retry is persisted honestly.

---

## Background and Timeout Behavior

| Option | Description | Selected |
|--------|-------------|----------|
| Extend existing WorkManager task | Reuse isolate setup for cache pulls and eligible uploads | ✓ |
| New scheduler | Add a second background scheduling mechanism | |
| Foreground-only | Warm cache only when app is open | |

**User's choice:** WorkManager pre-sync and no indefinite network waits.
**Notes:** Cache-first UI and finite timeouts are required across foreground paths.

## Claude's Discretion

- Exact visual tokens, animation, diagnostics composition, chunk size, and conservative upload concurrency.

## Deferred Ideas

- Backend protocol enhancements, raw log export, offline payments/admin, and interactive conflict merging.
