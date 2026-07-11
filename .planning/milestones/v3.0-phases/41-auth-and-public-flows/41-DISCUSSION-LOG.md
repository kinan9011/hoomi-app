# Phase 41: Auth & Public Flows — Discussion Log

**Session:** 2026-05-20
**Mode:** discuss (autonomous — 2 user decisions, rest auto-decided)

## Areas Discussed

### 1. AUTH-03: Blocked Screen State Source
**Question:** Server has POST unblock endpoint but no GET to fetch status. How to handle pending/denied states?
**Options presented:**
1. Add GET endpoint call (assume server supports it) ← **Selected**
2. Local persistence only (SharedPreferences)
3. Skip pending/denied states

**User selection:** Add GET endpoint call
**Notes:** Assume `GET /api/v1/users/self/unblock-request` exists or will be added. Fetch on screen load. Treat fetch error as no-request.

### 2. AUTH-02: Terms Acceptance UX
**Question:** How to implement terms-acceptance checkbox?
**Options presented:**
1. Checkbox with validation (CheckboxListTile + inline error) ← **Selected**
2. Inline text agreement (no checkbox)

**User selection:** Checkbox with validation

## Auto-Decided Areas

### AUTH-01: Validation messages
Add proper l10n keys per field per error type. Currently returning field label as error — fixed with specific messages.

### AUTH-02: Confirm-password
Client-side cross-field validator only. `RegisterRequest` model unchanged.

### AUTH-04: Subscribe success
PaywallScreen already satisfies tier display. Add `_isPurchasing` loading state after IAP tap — no separate success screen needed.

## Deferred Ideas

None.
