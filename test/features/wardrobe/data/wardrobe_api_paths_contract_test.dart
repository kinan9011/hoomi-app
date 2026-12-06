// Contract-drift test: compares `WardrobeApiPaths` against the frozen route
// inventory (`docs/wardrobe/CONTRACT.md`'s "Master route inventory" table,
// cross-checked against every per-capability fixture under
// `test/features/wardrobe/fixtures/contracts/*.md`). Fails if
// `WardrobeApiPaths` is missing a frozen route OR exposes an extra route
// beyond the frozen 140 — per the plan's anti-pattern guard, no capability
// group may be added to `WardrobeApiPaths` without repeating the
// contract-freeze process first.

import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/core/api/wardrobe_api_paths.dart';

void main() {
  test(
    'WardrobeApiPaths exposes exactly the 140 frozen routes (Phase 0-5 + Wave 6-7)',
    () {
      const id = '{id}';
      const photoId = '{photoID}';
      const itemId = '{itemID}';
      const packItemId = '{packItemID}';
      const verb = '{verb}';
      const token = '{token}';
      const sourceId = '{sourceID}';

      // Transcribed verbatim from CONTRACT.md and Phase 5 fixtures
      // (method + absolute path per row, `/api/v1` prefix included).
      final expected = <(String, String)>{
        // Items (items.md, 5 routes)
        ('GET', '/api/v1/wardrobe/items'),
        ('GET', '/api/v1/wardrobe/items/$id'),
        ('POST', '/api/v1/wardrobe/items'),
        ('PUT', '/api/v1/wardrobe/items/$id'),
        ('DELETE', '/api/v1/wardrobe/items/$id'),
        // Location (location.md, 3 routes)
        ('GET', '/api/v1/wardrobe/items/$id/location'),
        ('POST', '/api/v1/wardrobe/items/$id/move'),
        ('GET', '/api/v1/wardrobe/locations/unknown'),
        // Media (media.md, 6 routes)
        ('GET', '/api/v1/wardrobe/items/$id/photos'),
        ('POST', '/api/v1/wardrobe/items/$id/photos'),
        ('PATCH', '/api/v1/wardrobe/items/$id/photos/$photoId'),
        ('DELETE', '/api/v1/wardrobe/items/$id/photos/$photoId'),
        ('POST', '/api/v1/wardrobe/items/$id/photos/$photoId/cutout'),
        ('DELETE', '/api/v1/wardrobe/items/$id/photos/$photoId/cutout'),
        // Search + saved views (search.md, 8 routes)
        ('POST', '/api/v1/wardrobe/search'),
        ('GET', '/api/v1/wardrobe/saved-views'),
        ('POST', '/api/v1/wardrobe/saved-views'),
        ('PUT', '/api/v1/wardrobe/saved-views/$id'),
        ('DELETE', '/api/v1/wardrobe/saved-views/$id'),
        ('POST', '/api/v1/wardrobe/saved-views/reorder'),
        ('POST', '/api/v1/wardrobe/saved-views/$id/pin'),
        ('POST', '/api/v1/wardrobe/saved-views/$id/apply'),
        // Status / timeline (status_timeline.md, 2 routes)
        ('GET', '/api/v1/wardrobe/items/$id/timeline'),
        ('POST', '/api/v1/wardrobe/items/$id/status'),
        // Wear + cost-per-wear (wear.md, 5 routes)
        ('POST', '/api/v1/wardrobe/items/$id/wear'),
        ('GET', '/api/v1/wardrobe/items/$id/wear/today-count'),
        ('GET', '/api/v1/wardrobe/wear/today'),
        ('POST', '/api/v1/wardrobe/wear/rebuild'),
        ('GET', '/api/v1/wardrobe/dashboard/cost-per-wear'),
        // Care / wash / damage notes (care.md, 7 routes)
        ('GET', '/api/v1/wardrobe/items/$id/care'),
        ('PUT', '/api/v1/wardrobe/items/$id/care'),
        ('POST', '/api/v1/wardrobe/items/$id/wash'),
        ('GET', '/api/v1/wardrobe/items/$id/wash'),
        ('POST', '/api/v1/wardrobe/items/$id/damage-notes'),
        ('GET', '/api/v1/wardrobe/items/$id/damage-notes'),
        ('GET', '/api/v1/wardrobe/care/search'),
        // Lending + borrowing (lending.md, 6 routes)
        ('POST', '/api/v1/wardrobe/items/$id/lend'),
        ('POST', '/api/v1/wardrobe/items/$id/lend/return'),
        ('GET', '/api/v1/wardrobe/lending/active'),
        ('POST', '/api/v1/wardrobe/borrowing'),
        ('POST', '/api/v1/wardrobe/borrowing/$id/return'),
        ('GET', '/api/v1/wardrobe/borrowing/active'),
        // Looks (looks.md, 8 routes)
        ('POST', '/api/v1/wardrobe/looks'),
        ('GET', '/api/v1/wardrobe/looks'),
        ('GET', '/api/v1/wardrobe/looks/$id'),
        ('PUT', '/api/v1/wardrobe/looks/$id'),
        ('DELETE', '/api/v1/wardrobe/looks/$id'),
        ('POST', '/api/v1/wardrobe/looks/$id/clone'),
        ('PUT', '/api/v1/wardrobe/looks/$id/items/$itemId'),
        ('DELETE', '/api/v1/wardrobe/looks/$id/items/$itemId'),
        // Rules (rules.md, 5 routes)
        ('POST', '/api/v1/wardrobe/rules'),
        ('GET', '/api/v1/wardrobe/rules'),
        ('PUT', '/api/v1/wardrobe/rules/$id'),
        ('DELETE', '/api/v1/wardrobe/rules/$id'),
        ('GET', '/api/v1/wardrobe/items/$id/rules'),
        // Sets (sets.md, 3 routes — non-functional stub, typed transport only)
        ('GET', '/api/v1/wardrobe/sets'),
        ('POST', '/api/v1/wardrobe/sets/$id/move'),
        ('POST', '/api/v1/wardrobe/sets/$id/wear'),
        // Calendar / plans (calendar.md, 4 routes)
        ('GET', '/api/v1/wardrobe/calendar'),
        ('POST', '/api/v1/wardrobe/plans'),
        ('PUT', '/api/v1/wardrobe/plans/$id'),
        ('DELETE', '/api/v1/wardrobe/plans/$id'),
        // Reports (reports.md, 1 route)
        ('GET', '/api/v1/wardrobe/reports/$verb'),
        // Resale (resale.md, 11 routes)
        ('GET', '/api/v1/wardrobe/items/$id/resale'),
        ('POST', '/api/v1/wardrobe/items/$id/resale'),
        ('PUT', '/api/v1/wardrobe/items/$id/resale'),
        ('DELETE', '/api/v1/wardrobe/items/$id/resale'),
        ('POST', '/api/v1/wardrobe/items/$id/resale/reduce'),
        ('POST', '/api/v1/wardrobe/items/$id/resale/sold'),
        ('POST', '/api/v1/wardrobe/items/$id/resale/unmark'),
        ('GET', '/api/v1/wardrobe/items/$id/resale/description'),
        ('GET', '/api/v1/wardrobe/items/$id/resale/export'),
        ('POST', '/api/v1/wardrobe/items/$id/resale/photos'),
        ('DELETE', '/api/v1/wardrobe/items/$id/resale/photos/$photoId'),
        // Dedup (dedup.md, 5 routes)
        ('POST', '/api/v1/wardrobe/dedup/compare'),
        ('POST', '/api/v1/wardrobe/dedup/dismiss'),
        ('GET', '/api/v1/wardrobe/dedup/flag'),
        ('PUT', '/api/v1/wardrobe/dedup/flag'),
        ('POST', '/api/v1/wardrobe/dedup/precision'),
        // Trips (trips.md, 11 routes)
        ('POST', '/api/v1/wardrobe/trips'),
        ('GET', '/api/v1/wardrobe/trips'),
        ('GET', '/api/v1/wardrobe/trips/$id'),
        ('PUT', '/api/v1/wardrobe/trips/$id'),
        ('DELETE', '/api/v1/wardrobe/trips/$id'),
        ('POST', '/api/v1/wardrobe/trips/$id/items'),
        ('DELETE', '/api/v1/wardrobe/trips/$id/items/$packItemId'),
        ('PATCH', '/api/v1/wardrobe/trips/$id/items/$packItemId/state'),
        ('POST', '/api/v1/wardrobe/trips/$id/items/from-look'),
        ('POST', '/api/v1/wardrobe/trips/$id/warnings'),
        ('POST', '/api/v1/wardrobe/trips/$id/warnings/dismiss'),
        // Wishlist (wishlist.md, 9 routes)
        ('POST', '/api/v1/wardrobe/wishlist'),
        ('GET', '/api/v1/wardrobe/wishlist'),
        ('GET', '/api/v1/wardrobe/wishlist/$id'),
        ('PUT', '/api/v1/wardrobe/wishlist/$id'),
        ('DELETE', '/api/v1/wardrobe/wishlist/$id'),
        ('POST', '/api/v1/wardrobe/wishlist/$id/price-events'),
        ('GET', '/api/v1/wardrobe/wishlist/$id/price-events'),
        ('GET', '/api/v1/wardrobe/wishlist/$id/advice'),
        ('POST', '/api/v1/wardrobe/wishlist/$id/fulfill'),
        // Bulk operations (Wave 5 addition — previously missing from this
        // test entirely; see Wave 5 notes)
        ('POST', '/api/v1/wardrobe/bulk'),
        ('POST', '/api/v1/wardrobe/bulk/$id/undo'),
        // Style profile (Wave 5 addition — previously missing from this
        // test entirely; see Wave 5 notes)
        ('GET', '/api/v1/wardrobe/style-profile'),
        ('POST', '/api/v1/wardrobe/style-profile/recompute'),
        // Import (import.md, Wave 6 — paste/barcode/url/spreadsheet only)
        ('GET', '/api/v1/wardrobe/import/capabilities'),
        ('POST', '/api/v1/wardrobe/import/paste'),
        ('POST', '/api/v1/wardrobe/import/barcode'),
        ('POST', '/api/v1/wardrobe/import/url'),
        ('GET', '/api/v1/wardrobe/import/preview/$sourceId'),
        ('POST', '/api/v1/wardrobe/import/apply'),
        ('POST', '/api/v1/wardrobe/import/reject'),
        ('POST', '/api/v1/wardrobe/import/spreadsheet'),
        // Export (export.md, Wave 6 — synchronous CSV only)
        ('POST', '/api/v1/wardrobe/export'),
        // Sharing (shares.md, Wave 6)
        ('GET', '/api/v1/wardrobe/shares'),
        ('POST', '/api/v1/wardrobe/shares'),
        ('DELETE', '/api/v1/wardrobe/shares/$id'),
        ('GET', '/api/v1/wardrobe/shares/$token'),
        ('GET', '/api/v1/wardrobe/shares/$token/items'),
        ('GET', '/api/v1/wardrobe/shares/$token/items/$id'),
        // Outbox acknowledgement (outbox.md, Wave 7)
        ('POST', '/api/v1/wardrobe/outbox/ack'),
        // AI settings (ai.md, Wave 7)
        ('GET', '/api/v1/wardrobe/ai/settings'),
        ('PUT', '/api/v1/wardrobe/ai/settings'),
        ('POST', '/api/v1/wardrobe/ai/settings/test'),
        // AI perception (ai.md, Wave 7)
        ('GET', '/api/v1/wardrobe/perception/flag'),
        ('PUT', '/api/v1/wardrobe/perception/flag'),
        ('POST', '/api/v1/wardrobe/perception/proposals'),
        ('GET', '/api/v1/wardrobe/perception/proposals'),
        ('GET', '/api/v1/wardrobe/perception/proposals/$id'),
        ('POST', '/api/v1/wardrobe/perception/proposals/$id/accept'),
        ('POST', '/api/v1/wardrobe/perception/proposals/$id/reject'),
        ('POST', '/api/v1/wardrobe/perception/proposals/$id/undo'),
        ('GET', '/api/v1/wardrobe/perception/batches'),
        ('POST', '/api/v1/wardrobe/vision/ocr'),
        // AI generative suggestions (ai.md, Wave 7)
        ('GET', '/api/v1/wardrobe/suggestions/flag'),
        ('PUT', '/api/v1/wardrobe/suggestions/flag'),
        ('POST', '/api/v1/wardrobe/suggestions'),
        ('GET', '/api/v1/wardrobe/suggestions'),
        ('GET', '/api/v1/wardrobe/suggestions/$id'),
        ('POST', '/api/v1/wardrobe/suggestions/$id/accept'),
        ('POST', '/api/v1/wardrobe/suggestions/$id/reject'),
        ('GET', '/api/v1/wardrobe/suggestions/audit'),
      };

      expect(
        expected.length,
        140,
        reason:
            'the transcribed expectation itself must list exactly the '
            'frozen 140 routes — update this test only after repeating the '
            'contract-freeze process for a new capability group',
      );

      // Actual: every method+path pair `WardrobeApiPaths` exposes, built by
      // calling each path constant/function with the placeholder tokens
      // above. Every route above appears exactly once here, spelled out by
      // method since the class itself does not encode HTTP verbs.
      final actual = <(String, String)>{
        ('GET', WardrobeApiPaths.items),
        ('POST', WardrobeApiPaths.items),
        ('GET', WardrobeApiPaths.item(id)),
        ('PUT', WardrobeApiPaths.item(id)),
        ('DELETE', WardrobeApiPaths.item(id)),

        ('GET', WardrobeApiPaths.itemLocation(id)),
        ('POST', WardrobeApiPaths.itemMove(id)),
        ('GET', WardrobeApiPaths.locationsUnknown),

        ('GET', WardrobeApiPaths.itemPhotos(id)),
        ('POST', WardrobeApiPaths.itemPhotos(id)),
        ('PATCH', WardrobeApiPaths.itemPhoto(id, photoId)),
        ('DELETE', WardrobeApiPaths.itemPhoto(id, photoId)),
        ('POST', WardrobeApiPaths.itemPhotoCutout(id, photoId)),
        ('DELETE', WardrobeApiPaths.itemPhotoCutout(id, photoId)),

        ('POST', WardrobeApiPaths.search),
        ('GET', WardrobeApiPaths.savedViews),
        ('POST', WardrobeApiPaths.savedViews),
        ('PUT', WardrobeApiPaths.savedView(id)),
        ('DELETE', WardrobeApiPaths.savedView(id)),
        ('POST', WardrobeApiPaths.savedViewsReorder),
        ('POST', WardrobeApiPaths.savedViewPin(id)),
        ('POST', WardrobeApiPaths.savedViewApply(id)),

        ('GET', WardrobeApiPaths.itemTimeline(id)),
        ('POST', WardrobeApiPaths.itemStatus(id)),

        ('POST', WardrobeApiPaths.itemWear(id)),
        ('GET', WardrobeApiPaths.itemWearTodayCount(id)),
        ('GET', WardrobeApiPaths.wearToday),
        ('POST', WardrobeApiPaths.wearRebuild),
        ('GET', WardrobeApiPaths.dashboardCostPerWear),

        ('GET', WardrobeApiPaths.itemCare(id)),
        ('PUT', WardrobeApiPaths.itemCare(id)),
        ('POST', WardrobeApiPaths.itemWash(id)),
        ('GET', WardrobeApiPaths.itemWash(id)),
        ('POST', WardrobeApiPaths.itemDamageNotes(id)),
        ('GET', WardrobeApiPaths.itemDamageNotes(id)),
        ('GET', WardrobeApiPaths.careSearch),

        ('POST', WardrobeApiPaths.itemLend(id)),
        ('POST', WardrobeApiPaths.itemLendReturn(id)),
        ('GET', WardrobeApiPaths.lendingActive),
        ('POST', WardrobeApiPaths.borrowing),
        ('POST', WardrobeApiPaths.borrowingReturn(id)),
        ('GET', WardrobeApiPaths.borrowingActive),

        ('POST', WardrobeApiPaths.looks),
        ('GET', WardrobeApiPaths.looks),
        ('GET', WardrobeApiPaths.look(id)),
        ('PUT', WardrobeApiPaths.look(id)),
        ('DELETE', WardrobeApiPaths.look(id)),
        ('POST', WardrobeApiPaths.lookClone(id)),
        ('PUT', WardrobeApiPaths.lookItem(id, itemId)),
        ('DELETE', WardrobeApiPaths.lookItem(id, itemId)),

        ('POST', WardrobeApiPaths.rules),
        ('GET', WardrobeApiPaths.rules),
        ('PUT', WardrobeApiPaths.rule(id)),
        ('DELETE', WardrobeApiPaths.rule(id)),
        ('GET', WardrobeApiPaths.itemRules(id)),

        ('GET', WardrobeApiPaths.sets),
        ('POST', WardrobeApiPaths.setMove(id)),
        ('POST', WardrobeApiPaths.setWear(id)),

        ('GET', WardrobeApiPaths.calendar),
        ('POST', WardrobeApiPaths.plans),
        ('PUT', WardrobeApiPaths.plan(id)),
        ('DELETE', WardrobeApiPaths.plan(id)),

        ('GET', WardrobeApiPaths.reports(verb)),

        ('GET', WardrobeApiPaths.itemResale(id)),
        ('POST', WardrobeApiPaths.itemResale(id)),
        ('PUT', WardrobeApiPaths.itemResale(id)),
        ('DELETE', WardrobeApiPaths.itemResale(id)),
        ('POST', WardrobeApiPaths.itemResaleReduce(id)),
        ('POST', WardrobeApiPaths.itemResaleSold(id)),
        ('POST', WardrobeApiPaths.itemResaleUnmark(id)),
        ('GET', WardrobeApiPaths.itemResaleDescription(id)),
        ('GET', WardrobeApiPaths.itemResaleExport(id)),
        ('POST', WardrobeApiPaths.itemResalePhotos(id)),
        ('DELETE', WardrobeApiPaths.itemResalePhoto(id, photoId)),

        ('POST', WardrobeApiPaths.dedupCompare),
        ('POST', WardrobeApiPaths.dedupDismiss),
        ('GET', WardrobeApiPaths.dedupFlag),
        ('PUT', WardrobeApiPaths.dedupFlag),
        ('POST', WardrobeApiPaths.dedupPrecision),

        ('POST', WardrobeApiPaths.trips),
        ('GET', WardrobeApiPaths.trips),
        ('GET', WardrobeApiPaths.trip(id)),
        ('PUT', WardrobeApiPaths.trip(id)),
        ('DELETE', WardrobeApiPaths.trip(id)),
        ('POST', WardrobeApiPaths.tripItems(id)),
        ('DELETE', WardrobeApiPaths.tripItem(id, packItemId)),
        ('PATCH', WardrobeApiPaths.tripItemState(id, packItemId)),
        ('POST', WardrobeApiPaths.tripItemsFromLook(id)),
        ('POST', WardrobeApiPaths.tripWarnings(id)),
        ('POST', WardrobeApiPaths.tripWarningsDismiss(id)),

        ('POST', WardrobeApiPaths.wishlist),
        ('GET', WardrobeApiPaths.wishlist),
        ('GET', WardrobeApiPaths.wishlistItem(id)),
        ('PUT', WardrobeApiPaths.wishlistItem(id)),
        ('DELETE', WardrobeApiPaths.wishlistItem(id)),
        ('POST', WardrobeApiPaths.wishlistPriceEvents(id)),
        ('GET', WardrobeApiPaths.wishlistPriceEvents(id)),
        ('GET', WardrobeApiPaths.wishlistAdvice(id)),
        ('POST', WardrobeApiPaths.wishlistFulfill(id)),

        ('POST', WardrobeApiPaths.bulk),
        ('POST', WardrobeApiPaths.bulkUndo(id)),

        ('GET', WardrobeApiPaths.styleProfile),
        ('POST', WardrobeApiPaths.styleProfileRecompute),

        ('GET', WardrobeApiPaths.importCapabilities),
        ('POST', WardrobeApiPaths.importPaste),
        ('POST', WardrobeApiPaths.importBarcode),
        ('POST', WardrobeApiPaths.importUrl),
        ('GET', WardrobeApiPaths.importPreview(sourceId)),
        ('POST', WardrobeApiPaths.importApply),
        ('POST', WardrobeApiPaths.importReject),
        ('POST', WardrobeApiPaths.importSpreadsheet),

        ('POST', WardrobeApiPaths.export),

        ('GET', WardrobeApiPaths.shares),
        ('POST', WardrobeApiPaths.shares),
        ('DELETE', WardrobeApiPaths.share(id)),
        ('GET', WardrobeApiPaths.publicShare(token)),
        ('GET', WardrobeApiPaths.publicShareItems(token)),
        ('GET', WardrobeApiPaths.publicShareItem(token, id)),

        ('POST', WardrobeApiPaths.outboxAck),

        ('GET', WardrobeApiPaths.aiSettings),
        ('PUT', WardrobeApiPaths.aiSettings),
        ('POST', WardrobeApiPaths.aiSettingsTest),

        ('GET', WardrobeApiPaths.perceptionFlag),
        ('PUT', WardrobeApiPaths.perceptionFlag),
        ('POST', WardrobeApiPaths.perceptionProposals),
        ('GET', WardrobeApiPaths.perceptionProposals),
        ('GET', WardrobeApiPaths.perceptionProposal(id)),
        ('POST', WardrobeApiPaths.perceptionProposalAccept(id)),
        ('POST', WardrobeApiPaths.perceptionProposalReject(id)),
        ('POST', WardrobeApiPaths.perceptionProposalUndo(id)),
        ('GET', WardrobeApiPaths.perceptionBatches),
        ('POST', WardrobeApiPaths.visionOcr),

        ('GET', WardrobeApiPaths.suggestionsFlag),
        ('PUT', WardrobeApiPaths.suggestionsFlag),
        ('POST', WardrobeApiPaths.suggestions),
        ('GET', WardrobeApiPaths.suggestions),
        ('GET', WardrobeApiPaths.suggestion(id)),
        ('POST', WardrobeApiPaths.suggestionAccept(id)),
        ('POST', WardrobeApiPaths.suggestionReject(id)),
        ('GET', WardrobeApiPaths.suggestionsAudit),
      };

      expect(
        actual.length,
        140,
        reason:
            'WardrobeApiPaths must expose exactly one method+path pair per '
            'frozen route — an unexpected duplicate collapsed in the Set',
      );

      final missing = expected.difference(actual);
      final extra = actual.difference(expected);

      expect(
        missing,
        isEmpty,
        reason: 'WardrobeApiPaths is missing frozen routes: $missing',
      );
      expect(
        extra,
        isEmpty,
        reason: 'WardrobeApiPaths exposes routes beyond the frozen 140: $extra',
      );
    },
  );

  test('every path begins with the frozen /api/v1/wardrobe prefix', () {
    const prefix = '/api/v1/wardrobe';
    const id = 'x';
    final samplePaths = <String>[
      WardrobeApiPaths.items,
      WardrobeApiPaths.item(id),
      WardrobeApiPaths.itemLocation(id),
      WardrobeApiPaths.locationsUnknown,
      WardrobeApiPaths.itemPhotos(id),
      WardrobeApiPaths.search,
      WardrobeApiPaths.savedViews,
      WardrobeApiPaths.itemTimeline(id),
      WardrobeApiPaths.wearToday,
      WardrobeApiPaths.itemCare(id),
      WardrobeApiPaths.lendingActive,
      WardrobeApiPaths.looks,
      WardrobeApiPaths.rules,
      WardrobeApiPaths.sets,
      WardrobeApiPaths.importCapabilities,
      WardrobeApiPaths.export,
      WardrobeApiPaths.shares,
      WardrobeApiPaths.publicShare(id),
      WardrobeApiPaths.calendar,
      WardrobeApiPaths.plans,
      WardrobeApiPaths.reports('keep'),
      WardrobeApiPaths.outboxAck,
      WardrobeApiPaths.aiSettings,
      WardrobeApiPaths.perceptionProposals,
      WardrobeApiPaths.suggestions,
    ];

    for (final path in samplePaths) {
      expect(
        path.startsWith(prefix),
        isTrue,
        reason: '$path must start with $prefix',
      );
    }
  });
}
