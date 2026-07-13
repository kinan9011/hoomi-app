# Phase 145: Controller Test Stub Migration - Context

**Gathered:** 2026-07-13
**Status:** Ready for planning
**Mode:** Auto-generated (pure infrastructure)

<domain>
## Phase Boundary

Update every controller test stub (`test/features/**/*_controller_test.dart` and `*_screen_test.dart`) to compile against the current production controllers by providing all required named constructor parameters (`cancelToken`, `viewMode`, `wasPrimary`, `dio`, etc.). Fix `_Fake*Repository` mock init pattern. Add `name:` arg to mocktail calls where required.

Pure infrastructure — no user-facing behavior change.

</domain>

<decisions>
### the agent's Discretion

All implementation choices at agent's discretion — pure infrastructure phase (test compilation fixes). Use codebase conventions: every controller test should provide `cancelToken: cancelToken` from a `late final CancelToken cancelToken;` setUp; `_Fake*` subclasses initialize `_instance` field in constructor body.

</decisions>

