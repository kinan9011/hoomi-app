# Wardrobe Contract — Reports (Phase 0 freeze)

Backend HEAD: 9a049aadcacc69ae38f07a3c51f476b934990ae4
hoomi_app HEAD: e8e27df8ef91c9d72b6843e8ca1244dd2f0b252f
Contract authority order: live routes_host.go > handler request/response code > service/DTO + tests > module.json > docs/plan.md (never docs/api/openapi.yaml).

Source files: backend/handlers/wardrobe_report.go, backend/service/reportsvc/{service.go,dto.go,service_test.go,keep.go,sell.go,donate.go,replace.go,repair.go,buy.go}, backend/service/statsvc/service.go.

## Route inventory
| Method | Path (absolute, /api/v1 prefix) | Handler func (file:line) | Auth (actual, verified in code) | module.json declared? | Success codes | Failure codes |
|---|---|---|---|---|---|---|
| GET | /api/v1/wardrobe/reports/{verb} | WardrobeReport.Report (wardrobe_report.go:43) | Any authenticated (never owner-restricted — handler doc comment: "every report is informational") | Yes — auth: authenticated | 200 | 400, 422 |

Declared in module.json and matches actual code exactly — no drift for this route.

## Route: GET /api/v1/wardrobe/reports/{verb}
### Request
Path param {verb} — closed set, validated server-side against validReportVerbs (wardrobe_report.go:31-38):
```
keep, repair, sell, donate, replace, buy
```
Any other value returns 400 "unknown report verb: <verb>". This exact set matches module.json's description string ("verb in {keep,repair,sell,donate,replace,buy}") — confirmed against code, not just trusted from the doc.

### Response (success) — identical Report shape for all six verbs
```json
{
  "verb": "sell",
  "reason": "Underused with recoverable value.",
  "coverage": {
    "worn_at_least_once": 42,
    "never_worn": 8,
    "days_since_first_log": 120,
    "wears_last_30_days": 37,
    "gaps_in_last_90": 2,
    "stale": false,
    "logged_fraction": 0.84
  },
  "candidates": [
    {
      "item_id": "8f14e45f-ceea-4b6d-8e0c-1a2b3c4d5e6f",
      "name": "Wool Overcoat",
      "reason": "Not worn in 180+ days, valued over 20.00",
      "metric": "28.40 per wear",
      "days_owned": 412,
      "wears": 3,
      "cost_per_wear_minor": 2840,
      "source_rule_id": null,
      "currency": "EUR",
      "code": "sell_underused",
      "params": { "days_owned": 412, "stale_days": 180, "price_minor": 8500 }
    }
  ]
}
```
- Status: 200 for any of the six valid verbs, even when candidates is empty (empty list is a valid, non-error result).
- Report.reason (top level) is populated by every verb with a short English summary of the verb (e.g. sell: "Underused with recoverable value."). It is an English fallback only — the UI should show its own localized description per verb (updated 2026-10-19, WR39; the earlier "always empty" note was wrong).
- candidates[].code / candidates[].params are the machine-readable reason (WR37); candidates[].reason and metric stay as English fallbacks. candidates[].currency (omitempty) is the item's purchase currency and applies to cost_per_wear_minor and any price in params (WR38).
- candidates[].metric is omitempty — absent (not null, not empty string) when the item has zero wears; the UI must render its own "Never worn" copy for that case rather than expecting a server-provided string (dto.go comment, Candidate.Metric).
- candidates[].cost_per_wear_minor is omitempty and a nullable pointer (*int64) — absent when TimesWorn == 0 (confirmed by TestReports_NeverWornRendering, service_test.go:374-407: a never-worn item's candidate must NOT carry cost_per_wear_minor). This is integer minor units (matches the plan's "nullable money in minor units" convention) — no currency code in the payload; currency is presumably the group/host default, not carried per-candidate (not independently verified — flag below).
- candidates[].source_rule_id is omitempty nullable UUID — populated only for Repair (a fired rule) and Buy (a category-gap rule's target), null/absent for Keep/Sell/Donate/Replace (dto.go comment, confirmed by TestRepair_RuleFiresSourceRuleIDSet and TestBuy_CategoryGapFromRule, service_test.go:263-358).
- candidates[].name for a Buy "gap" candidate (no existing item) may be a synthesized label from the rule's target/slot rather than a real item name — Buy is the one verb where a candidate does not necessarily correspond to an existing wardrobe item (service_test.go:349-353 comment: "Buy never invents a product name — names are rules/roles only").

### Failure modes
- 400: {verb} outside the six-value closed set.
- 422: "reportsvc: missing group context" (should not occur through normal auth) or a DB query error in loadProfilesForGroup/loadRules/etc.

### Owner/member/public behavior
Read-only for any authenticated group member — no owner gate anywhere in this handler; this is intentional per the doc comment ("informational").

### Notes — thresholds (server-side, not client-configurable; informative for UI copy only)
From reportsvc/service.go:26-34:
- Keep: item must have 4+ wears in the last 90 days (keepMinWears, keepWindowDays).
- Sell: stale 180+ days (sellStaleDays) AND price >= 20.00 currency units / 2000 minor units (sellPriceMinorMin).
- Donate: stale 180+ days (donateStaleDays) AND price <= 20.00 currency units / 2000 minor units (donatePriceMinorMax) — Sell and Donate are price-disjoint at exactly this threshold (confirmed by TestSellVsDonate_Disjoint).
- Replace: requires 3+ recent wears (replaceMinWears) AND a damage-note signal (damage/wear-driven, not purely age-driven).
- Repair/Buy: driven by fired WardrobeOutfitRule rows (via looksvc.EvaluateRules), not by simple wear/price thresholds.
- These specific numeric thresholds are backend business logic, not part of the wire contract — do not hardcode them into Flutter for anything beyond optional explanatory copy; always trust the server's candidates list as authoritative.
- coverage is the exact same shared statsvc.Coverage shape as calendar.md's GET /calendar response (and the Wear/Dashboard capability per that file's cross-reference note) — model it once in Flutter, reuse across all three.
- No date-only fields in this response; days_owned/wears are plain integers, not dates.
- Enums: only the verb path param (closed 6-value set above); nothing else in the response is enum-typed.

## Capability blockers
- resolved — auth matches module.json exactly, no owner-role drift risk (route never owner-gated by design, consistent everywhere).
- deferred-out-of-scope — the six verbs' internal eligibility thresholds (wear counts, day windows, price cutoffs) are pure backend business rules with no client-facing configuration surface; nothing to freeze beyond documenting them for UI copy.
- could not verify — whether cost_per_wear_minor's currency is always the group's configured currency vs. a hardcoded assumption; no currency code travels in this payload and the currency-resolution path was not traced beyond this handler/service pair in this pass. Flag as an open question if the Flutter money-formatting layer needs an explicit currency code rather than inferring it from group settings elsewhere in the app.
- resolved (2026-10-19, WR39) — Report.reason (top-level) is always populated (English summary per verb); see the note above.
