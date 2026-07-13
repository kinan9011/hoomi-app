# Phase 146: Flutter 3.41 Widget & Storage Mocks - Context

**Gathered:** 2026-07-13
**Status:** Ready for planning
**Mode:** Auto-generated (infrastructure)

<domain>
## Phase Boundary

Update test mocks to compile and pass under Flutter 3.41.5. Specific fixes:
- Replace `_MemoryStorage` with proper `FlutterSecureStorage` mock pattern (or extend `FlutterSecureStorage` with in-memory backing)
- Migrate `NavigationBar` finder / `Dashboard` text expectations in `test/core/routing/adaptive_shell_test.dart` to match current production widgets (production uses `_NotchedBottomBar`, `NavigationRail`, etc.)
- Update test-side use of deprecated Material 3 APIs (`Radio.groupValue`, `Radio.onChanged`, form field `value:`) to Flutter 3.41 replacements (`RadioGroup`)

Pure test infrastructure — no production code changes.

</domain>

<decisions>
### Agent's Discretion

Implementation choices at agent's discretion:
- Use existing `_InMemorySecureStorage extends FlutterSecureStorage` pattern where already in use
- Replace `find.byType(NavigationBar)` with `find.byTooltip(...)` or `find.byIcon(...)` matches against actual production widgets
- For deprecated Material 3 widgets, prefer minimal diff — only update if tests fail

</decisions>

<specifics>
## Specific Tasks

1. **Storage mock**: Verify `_InMemorySecureStorage extends FlutterSecureStorage` is used consistently. Files to check: test/features/auth/*, test/features/dashboard/dashboard_screen_test.dart
2. **NavigationBar finder**: Update test/core/routing/adaptive_shell_test.dart — `find.byType(NavigationBar)` must change to match current production `_NotchedBottomBar` (private). Use tooltips or labels instead.
3. **Dashboard/Profile text failures**: Same file. May need theme extension setup or different finder strategy.
4. **Deprecated APIs**: Sweep test files for `Radio(groupValue:`, `Radio(onChanged:` patterns; migrate to `RadioGroup` if used.

</specifics>