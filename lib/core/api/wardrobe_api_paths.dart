// Wardrobe module REST API path constants.
//
// Source of truth: `docs/wardrobe/CONTRACT.md` (frozen incrementally per
// wave) and the per-capability fixtures under
// `test/features/wardrobe/fixtures/contracts/`. Every path below begins with
// `/api/v1/wardrobe` and corresponds to exactly one of the 140 routes frozen
// through Wave 7. Do not add routes here without repeating the
// contract-freeze process for the new capability first (see CONTRACT.md's
// handoff note).

// ignore_for_file: prefer_single_quotes

abstract final class WardrobeApiPaths {
  static const String _base = '/api/v1/wardrobe';

  // --- Items (items.md, 5 routes) ---

  /// GET (list) / POST (create).
  static const String items = '$_base/items';

  /// GET / PUT / DELETE a single item.
  static String item(String id) => '$_base/items/$id';

  // --- Location (location.md, 3 routes) ---

  /// GET current placement for an item.
  static String itemLocation(String id) => '$_base/items/$id/location';

  /// POST move an item to a new location/pseudo-location.
  static String itemMove(String id) => '$_base/items/$id/move';

  /// GET the unknown-location queue (bare `wardrobe_profile_id` list).
  static const String locationsUnknown = '$_base/locations/unknown';

  // --- Media / photos / cutout (media.md, 6 routes) ---

  /// GET (list) / POST (upload, multipart) photos for an item.
  static String itemPhotos(String id) => '$_base/items/$id/photos';

  /// PATCH (partial-ish patch) / DELETE a single photo.
  static String itemPhoto(String id, String photoId) =>
      '$_base/items/$id/photos/$photoId';

  /// POST (upload, multipart) / DELETE a photo's cutout.
  static String itemPhotoCutout(String id, String photoId) =>
      '$_base/items/$id/photos/$photoId/cutout';

  // --- Search + saved views (search.md, 8 routes) ---

  /// POST run a search query.
  static const String search = '$_base/search';

  /// GET (list) / POST (create) saved views.
  static const String savedViews = '$_base/saved-views';

  /// PUT (update) / DELETE a saved view.
  static String savedView(String id) => '$_base/saved-views/$id';

  /// POST reorder saved views (`{"ids": [...]}`).
  static const String savedViewsReorder = '$_base/saved-views/reorder';

  /// POST pin/unpin a saved view.
  static String savedViewPin(String id) => '$_base/saved-views/$id/pin';

  /// POST apply a saved view (resolves to a search response).
  static String savedViewApply(String id) => '$_base/saved-views/$id/apply';

  // --- Status / timeline (status_timeline.md, 2 routes) ---

  /// GET the append-only status/timeline event log for an item.
  static String itemTimeline(String id) => '$_base/items/$id/timeline';

  /// POST a manual status change for an item.
  static String itemStatus(String id) => '$_base/items/$id/status';

  // --- Wear + cost-per-wear (wear.md, 5 routes) ---

  /// POST log a wear event for an item.
  static String itemWear(String id) => '$_base/items/$id/wear';

  /// GET today's wear count for an item.
  static String itemWearTodayCount(String id) =>
      '$_base/items/$id/wear/today-count';

  /// GET the group's "worn today" checkoff list.
  static const String wearToday = '$_base/wear/today';

  /// POST rebuild wear/cost-per-wear stats (owner/maintenance operation).
  static const String wearRebuild = '$_base/wear/rebuild';

  /// GET the cost-per-wear dashboard.
  static const String dashboardCostPerWear = '$_base/dashboard/cost-per-wear';

  // --- Care / wash / damage notes (care.md, 7 routes) ---

  /// GET / PUT (upsert) care instructions for an item.
  static String itemCare(String id) => '$_base/items/$id/care';

  /// GET (list) / POST (create) wash events for an item.
  static String itemWash(String id) => '$_base/items/$id/wash';

  /// GET (list) / POST (create) damage notes for an item.
  static String itemDamageNotes(String id) => '$_base/items/$id/damage-notes';

  /// GET bare item-id search by care filters.
  static const String careSearch = '$_base/care/search';

  // --- Lending + borrowing (lending.md, 6 routes) ---

  /// POST lend an item out.
  static String itemLend(String id) => '$_base/items/$id/lend';

  /// POST mark a lent item as returned.
  static String itemLendReturn(String id) => '$_base/items/$id/lend/return';

  /// GET open (active) lendings for the group.
  static const String lendingActive = '$_base/lending/active';

  /// POST create a borrowing record (no path id; borrowed items are not
  /// linked to any owned item — see lending.md notes).
  static const String borrowing = '$_base/borrowing';

  /// POST mark a borrowing record as returned.
  static String borrowingReturn(String id) => '$_base/borrowing/$id/return';

  /// GET open (active) borrowings for the group.
  static const String borrowingActive = '$_base/borrowing/active';

  // --- Looks (looks.md, 8 routes) ---

  /// GET (list) / POST (create) looks.
  static const String looks = '$_base/looks';

  /// GET / PUT (update) / DELETE a single look.
  static String look(String id) => '$_base/looks/$id';

  /// POST clone a look.
  static String lookClone(String id) => '$_base/looks/$id/clone';

  /// PUT (swap) / DELETE (remove) a specific item within a look.
  static String lookItem(String id, String itemId) =>
      '$_base/looks/$id/items/$itemId';

  // --- Rules (rules.md, 5 routes) ---

  /// GET (list) / POST (create) outfit rules.
  static const String rules = '$_base/rules';

  /// PUT (update) / DELETE a single rule.
  static String rule(String id) => '$_base/rules/$id';

  /// GET rules relevant to a specific item.
  static String itemRules(String id) => '$_base/items/$id/rules';

  // --- Sets (sets.md, 3 routes) — non-functional stub, typed transport only.
  // Do NOT wire any UI against these; see Phase 0 blockers ledger.

  /// GET sets (always returns an empty list at this backend snapshot).
  static const String sets = '$_base/sets';

  /// POST move a set (always a fake 202 accept; nothing is actually moved).
  static String setMove(String id) => '$_base/sets/$id/move';

  /// POST log wear for a set (always a fake 202 accept; nothing is logged).
  static String setWear(String id) => '$_base/sets/$id/wear';

  // --- Calendar / plans (calendar.md, 4 routes) ---

  /// GET the month calendar (query param `month=YYYY-MM`).
  static const String calendar = '$_base/calendar';

  /// POST create a calendar plan.
  static const String plans = '$_base/plans';

  /// PUT (update) / DELETE a calendar plan.
  static String plan(String id) => '$_base/plans/$id';

  // --- Reports (reports.md, 1 route) ---

  /// GET a decision report for one verb
  /// (`keep`, `repair`, `sell`, `donate`, `replace`, `buy`).
  static String reports(String verb) => '$_base/reports/$verb';

  // --- Resale (resale.md, 11 routes) ---

  /// GET / POST / PUT / DELETE resale listing for an item.
  static String itemResale(String id) => '$_base/items/$id/resale';

  /// POST reduce asking price for an item's resale listing.
  static String itemResaleReduce(String id) => '$_base/items/$id/resale/reduce';

  /// POST mark item as sold (supports below-floor confirmation).
  static String itemResaleSold(String id) => '$_base/items/$id/resale/sold';

  /// POST unmark sold item.
  static String itemResaleUnmark(String id) => '$_base/items/$id/resale/unmark';

  /// GET formatted resale description preview (text/plain, ?shape=...).
  static String itemResaleDescription(String id) =>
      '$_base/items/$id/resale/description';

  /// GET export resale package as ZIP (?shape=...&photo_ids=...).
  static String itemResaleExport(String id) => '$_base/items/$id/resale/export';

  /// POST add a photo to resale listing.
  static String itemResalePhotos(String id) => '$_base/items/$id/resale/photos';

  /// DELETE remove a photo from resale listing.
  static String itemResalePhoto(String id, String photoId) =>
      '$_base/items/$id/resale/photos/$photoId';

  // --- Duplicate & similarity detection (dedup.md, 5 routes) ---

  /// POST compare source keys against active items.
  static const String dedupCompare = '$_base/dedup/compare';

  /// POST dismiss candidate match.
  static const String dedupDismiss = '$_base/dedup/dismiss';

  /// GET / PUT perceptual similarity feature flag kill switch.
  static const String dedupFlag = '$_base/dedup/flag';

  /// POST log precision corpus measurement.
  static const String dedupPrecision = '$_base/dedup/precision';

  // --- Trips / packing (trips.md, 11 routes) ---

  /// GET (list) / POST (create) trips.
  static const String trips = '$_base/trips';

  /// GET / PUT / DELETE a single trip.
  static String trip(String id) => '$_base/trips/$id';

  /// POST add an item to trip pack list.
  static String tripItems(String id) => '$_base/trips/$id/items';

  /// DELETE remove an item from trip pack list.
  static String tripItem(String id, String packItemId) =>
      '$_base/trips/$id/items/$packItemId';

  /// PATCH update pack list item state (planned, packed, missing, returned).
  static String tripItemState(String id, String packItemId) =>
      '$_base/trips/$id/items/$packItemId/state';

  /// POST seed pack list items from a Look.
  static String tripItemsFromLook(String id) =>
      '$_base/trips/$id/items/from-look';

  /// POST evaluate packing warnings / advisory findings.
  static String tripWarnings(String id) => '$_base/trips/$id/warnings';

  /// POST dismiss a packing finding.
  static String tripWarningsDismiss(String id) =>
      '$_base/trips/$id/warnings/dismiss';

  // --- Wishlist (wishlist.md, 9 routes) ---

  /// GET (list) / POST (create) wishlist items.
  static const String wishlist = '$_base/wishlist';

  /// GET / PUT / DELETE a single wishlist item.
  static String wishlistItem(String id) => '$_base/wishlist/$id';

  /// GET (list) / POST (add) price events for a wishlist item.
  static String wishlistPriceEvents(String id) =>
      '$_base/wishlist/$id/price-events';

  /// GET purchase advice findings for a wishlist item.
  static String wishlistAdvice(String id) => '$_base/wishlist/$id/advice';

  /// POST fulfill wishlist item with newly-acquired item.
  static String wishlistFulfill(String id) => '$_base/wishlist/$id/fulfill';

  // --- Bulk operations (Wave 5 addition, not in the Phase 0 freeze) ---

  /// POST bulk move/soft-delete a set of items (owner-only).
  static const String bulk = '$_base/bulk';

  /// POST undo a bulk operation within its 10s window.
  static String bulkUndo(String id) => '$_base/bulk/$id/undo';

  // --- Style profile (Wave 5 addition, not in the Phase 0 freeze) ---

  /// GET the group's deterministic style profile (owner-only).
  static const String styleProfile = '$_base/style-profile';

  /// POST recompute the style profile (owner-only, 30s cooldown server-side).
  static const String styleProfileRecompute = '$_base/style-profile/recompute';

  // --- Import (import.md, Wave 6 addition; paste/barcode/url/spreadsheet
  // only — screenshot/invoice/receipt/email are unavailable or broken on
  // the installed host, see CONTRACT.md blockers ledger) ---

  /// GET which import sources the installed host actually supports.
  static const String importCapabilities = '$_base/import/capabilities';

  /// POST stage a pasted-text import source (201 Preview).
  static const String importPaste = '$_base/import/paste';

  /// POST stage a barcode/EAN import source (201 Preview).
  static const String importBarcode = '$_base/import/barcode';

  /// POST stage a URL import source (200 Preview; failed fetch is still 200
  /// with a zero source_id and `url_diagnostics.outcome` set).
  static const String importUrl = '$_base/import/url';

  /// GET a staged source's current field state (pure read).
  static String importPreview(String sourceId) =>
      '$_base/import/preview/$sourceId';

  /// POST apply per-field decisions for a staged source (only `ean`/`sku`
  /// are actually written to the item — see CONTRACT.md blockers ledger).
  static const String importApply = '$_base/import/apply';

  /// POST reject (hard-delete) a staged source.
  static const String importReject = '$_base/import/reject';

  /// POST spreadsheet batch import (multipart `file` + `meta`; commits
  /// immediately, no preview step).
  static const String importSpreadsheet = '$_base/import/spreadsheet';

  /// GET (built-in + custom) / POST (custom, owner-only) URL import site
  /// rules. Proposed contract, gated on the `site_rules` capability — see
  /// .planning/BACKEND-HANDOFF-wardrobe-url-import.md (WI2).
  static const String importSites = '$_base/import/sites';

  /// PUT (full replace) / DELETE one custom site rule.
  static String importSite(String id) => '$_base/import/sites/$id';

  // --- Export (export.md, Wave 6 addition; synchronous CSV only — async
  // export jobs are skipped, see CONTRACT.md blockers ledger) ---

  /// POST synchronous export (owner-only; streams `text/csv`).
  static const String export = '$_base/export';

  // --- Sharing (shares.md, Wave 6 addition) ---

  /// GET (list, any member) / POST (create, owner-only) owner shares.
  static const String shares = '$_base/shares';

  /// DELETE revoke an owner share by share id (owner-only).
  static String share(String id) => '$_base/shares/$id';

  /// GET a public share's metadata by token — unauthenticated, no
  /// Authorization/X-Tenant header; use a standalone Dio.
  static String publicShare(String token) => '$_base/shares/$token';

  /// GET the redacted item list for a public share token — unauthenticated.
  static String publicShareItems(String token) => '$_base/shares/$token/items';

  /// GET a single redacted item within a public share — unauthenticated.
  static String publicShareItem(String token, String id) =>
      '$_base/shares/$token/items/$id';

  // --- Outbox acknowledgement (outbox.md, Wave 7 addition) ---
  //
  // Record-keeping only — this does NOT replay a mutation. The client must
  // replay the original mutation itself, then call this to log it.

  /// POST acknowledge a replayed mutation (owner-only; global `IsOwner`
  /// claim, not the active-group role — see outbox.md blockers).
  static const String outboxAck = '$_base/outbox/ack';

  // --- AI: settings (ai.md, Wave 7 addition) ---

  /// GET (any member) / PUT (owner) AI provider settings. PUT is a full
  /// replace — see ai.md.
  static const String aiSettings = '$_base/ai/settings';

  /// POST test the (draft or saved) AI provider connection (owner-only).
  static const String aiSettingsTest = '$_base/ai/settings/test';

  // --- AI: perception (ai.md, Wave 7 addition) ---
  //
  // Submit always 503s on the installed host (nil runner) — still wired so
  // the app can show an honest unavailable state instead of hiding the
  // action entirely.

  /// GET / PUT the per-group perception feature flag.
  static const String perceptionFlag = '$_base/perception/flag';

  /// POST (submit, owner-only; always 503 on the installed host) / GET
  /// (list, query `item_id`/`status`/`limit`, any member) proposals.
  static const String perceptionProposals = '$_base/perception/proposals';

  /// GET a single perception proposal.
  static String perceptionProposal(String id) =>
      '$_base/perception/proposals/$id';

  /// POST accept a pending perception proposal (owner-only).
  static String perceptionProposalAccept(String id) =>
      '$_base/perception/proposals/$id/accept';

  /// POST reject a pending perception proposal (owner-only).
  static String perceptionProposalReject(String id) =>
      '$_base/perception/proposals/$id/reject';

  /// POST undo a rejected perception proposal (owner-only).
  static String perceptionProposalUndo(String id) =>
      '$_base/perception/proposals/$id/undo';

  /// GET perception batch history (query `item_id`/`limit`).
  static const String perceptionBatches = '$_base/perception/batches';

  /// POST OCR proxy (owner-only; always reports `unavailable:true` on the
  /// installed host — see ai.md).
  static const String visionOcr = '$_base/vision/ocr';

  // --- AI: generative suggestions (ai.md, Wave 7 addition) ---
  //
  // Create always 409s on the installed host (global AppSetting flag no
  // route ever writes) — still wired for the same honest-unavailable reason.

  /// GET / PUT the per-group suggestions feature flag.
  static const String suggestionsFlag = '$_base/suggestions/flag';

  /// POST (create, owner-only; typically 409 on the installed host — see
  /// ai.md) / GET (list, query `kind`/`status`/`limit`, any member)
  /// suggestions.
  static const String suggestions = '$_base/suggestions';

  /// GET a single suggestion.
  static String suggestion(String id) => '$_base/suggestions/$id';

  /// POST accept a pending suggestion (owner-only).
  static String suggestionAccept(String id) => '$_base/suggestions/$id/accept';

  /// POST reject a pending suggestion (owner-only).
  static String suggestionReject(String id) => '$_base/suggestions/$id/reject';

  /// GET the generative-suggestion audit log (query `kind`/`limit`).
  static const String suggestionsAudit = '$_base/suggestions/audit';
}
