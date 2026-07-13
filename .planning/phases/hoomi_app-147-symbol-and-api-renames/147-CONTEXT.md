# Phase 147: Symbol & API Renames - Context

**Gathered:** 2026-07-13
**Status:** Ready for planning
**Mode:** Auto-generated (test fixture fixes)

<domain>
## Phase Boundary

Update tests to match current production API surface. Covers:
- Symbol references: `wsEventListenerProvider`, `environment` map, `HoomiApp` imports
- API renames: `showItems`/`toggleShowItems`, `LandingPageContent.content`, `AdminCollection.ownerEmail`, `ScannerController` positional args, `QuickCreateFab.repository`
- Super constructor arg list updates (`ServerConfigController` etc.)

Pure test fixes — no production code changes.

</domain>

<decisions>
### Agent's Discretion

Update test fixtures to match current production. Where production functionality was removed (e.g., `showItems` toggle), delete the corresponding test cases. Where labels were renamed (e.g., bottom nav 'Dashboard' → 'Home'), update test text expectations.

</decisions>

<specifics>
## Specific Failure Categories (from v7.6 ship-gate)

1. **Symbol rot (24 errors total)**
   - `wsEventListenerProvider` undefined (9 errors in websocket_provider_test.dart)
   - `environment` map undefined (6 errors in websocket_service_test.dart)
   - `HoomiApp()` constructor not found (4 errors in auth_app_flow_test.dart)

2. **API renames (15 errors total)**
   - `super constructor no corresponding named parameter` (5 errors)
   - `Too few positional arguments` (4 errors)
   - `No named parameter with the name 'repository'` (3 errors)
   - `showItems` / `toggleShowItems` not defined (4 errors in taxonomy_controller_test.dart)
   - `LandingPageContent.content` not defined (1 error)

3. **Runtime test failures (label drift)**
   - Test expects 'Dashboard', 'Pantry', 'Settings' (old labels)
   - Production now uses 'Home', 'Locations', 'More'
   - Test expects 'Profile' (route name might differ)

</specifics>