# Brief: adopt backend fixes app-side + close leftover audit issues

Repo: /home/kinan/Other/Develope/hoomi_app (Flutter, Riverpod, freezed, GoRouter manifest). Read `.claude/CLAUDE.md` in the repo first.

## Context
Earlier audits of each module found backend gaps and wrote them to `.planning/BACKEND-HANDOFF-realtime.md`
(tasks C*, A1, S*, R*, D*, SH*, SS*, SN*, F*, IT*, L*, PF*, PR*, ST*, MT*, PAY*, PRT*, RPT*, SUP*, TG*, TPL*, WR*, CAL*, SET*).
Each task has an "App side:" note describing the workaround the app uses today. The backend team has now FIXED them
(see each heading's ✅ / ⚠️ PARTIAL / ⏭ SKIPPED, and the authoritative contract summaries at the END of that file:
"Backend developer:", "Decisions — implemented", "Backend developer — 2026-10-13", "…follow-ups"). Backend source
(read-only reference if you need exact JSON shapes): ~/Other/Develope/Hoomi-Modules/{hoomi,pantry,printing,subscriptions,wardrobe}
and ~/Other/Develope/Hoomi-Test/hoomi. Swagger/OpenAPI under those repos is regenerated and current.

Per-module audit reports with a "Remaining issues" section live in `docs/queue-reports/` (files 01–10 are .md;
11–20 have no extension and some (15-Items, 17-utilities, 20-layout) are huge terminal dumps — grep for
"Remaining issues" / "final report" and read only those sections).
Memory notes per audit: /home/kinan/.claude/projects/-home-kinan-Other-Develope-hoomi-app/memory/*-audit-*.md.

## Your job (for your assigned modules only)
1. For each backend task in your scope that is ✅ DONE or ⚠️ PARTIAL: make the app use the real fix. Remove the
   workaround when the server now handles it (client-side sort/limit/filter over loaded pages → server params;
   second-call hacks → single call; flags like `xxxEnabled = false` → flip on; new endpoints → wire them; new
   response shapes / field names → update models + fromJson, keep tolerant parsing only where cheap).
   Map new error `code`s (AppException.code is already parsed by lib/core/api/api_error_mapper.dart) to
   localized messages where users can hit them (409 conflict codes, 422 validation, 403 reauth_required etc.).
2. Fix the "Remaining issues" listed in your module's queue report(s) that are app-side and fixable now.
   Skip pure speculation/feature wishes; note what you skipped and why.
3. Add/update tests for every behavior change (unit for repos/controllers with mocked Dio, widget where UI changed).

## Hard rules (other agents' half-finished work is in this working tree)
- NEVER `git stash`, `git checkout -- …`, `git reset`, `git clean`, or commit. Don't touch files outside your modules
  unless needed; if you must edit a shared file (lib/core/**, manifest.yaml, sync_engine.dart, websocket files),
  make minimal surgical Edits (never Write a whole shared file) and mention it in your report.
- ARB files (lib/l10n/app_en.arb, app_de.arb, app_ar.arb): add keys with small Edit calls only, never rewrite the
  file; add EN + DE + AR translations for every new key. Prefix new keys with your module name.
- Codegen: `flock /tmp/hoomi-codegen.lock dart run build_runner build --delete-conflicting-outputs`
  and `flock /tmp/hoomi-codegen.lock flutter gen-l10n`. NEVER use `--build-filter` (it deletes other generated
  files). After a manifest.yaml change also `dart format lib/core/routing/generated/manifest.dart`.
- Compile errors in modules you don't own: other modules may be half-migrated (their agent will resume later).
  Don't fix them; if they block codegen/tests for you, report it.
- Tests: run only your modules' tests, `flutter test -j 2 <paths>`. `flutter analyze <your paths>` must show no
  errors/warnings in your files.
- Ponytail style: shortest diff that works, no speculative abstractions, no new dependencies unless the task can't be
  done otherwise (say so in the report instead of adding one).
- Don't edit BACKEND-HANDOFF-realtime.md except: if you find a NEW backend bug/gap, append a short bullet under a
  heading `## App follow-up findings (2026-10-13)` at the very end of the file (Edit, append only).
- Do the work yourself; don't spawn sub-agents.

## Report (your final message, ≤ 40 lines)
- Per backend task id: adopted / no app change needed / blocked (why).
- Remaining-issue items fixed / skipped (why).
- Shared files touched. Tests: pass/fail counts. Analyze result. Any new backend findings.

## WebSocket events available (lib/core/websocket, done by job 1)
`item.mutation`→itemUpdated, `tag.mutation`→tagMutated, `location.mutation`→locationMutated,
`maintenance.mutation`→maintenanceMutated, `notification.created`→notificationReceived, `food.mutation`→foodMutated,
`supplies.mutation`→suppliesMutated, `shopping.mutation`→shoppingMutated, `recipe.mutation`→recipeMutated,
`template.mutation`→templateMutated, `subscriptions.mutation`→subscriptionsMutation{id,action},
`wardrobe.mutation`→wardrobeMutation{entity,action,id}, `wardrobe.plan|trip|wishlist.mutation`→wardrobePlan|Trip|WishlistMutation,
`printing.*`→derived by name (e.g. printingSpoolUpdated). Refresh-only events are re-sent after reconnect.
Also done by job 1: shopping repos `toggleItem` got optional `checked`; dashboard food cards use new providers in
dashboard/data/dashboard_food_providers.dart (food module's own `dashboardFoodItemsProvider` left for the food job).
