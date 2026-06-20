# Requirements: Hoomi Flutter App

**Defined:** 2026-06-20
**Core Value:** Users can reliably find, manage, and update their home inventory across devices while connected to the existing Hoomi backend.

## v7.0 Requirements

Requirements for milestone v7.0 — Module Expansion. Flutter frontend for two new backend modules (Utilities, Expenses) plus Printing v1.1 update.

### Utilities

- [ ] **UTIL-01**: User can view list of meters (electricity, gas, water, heating, other) for their group
- [ ] **UTIL-02**: User can create, edit, and delete meters (name, type, unit, icon, notes)
- [ ] **UTIL-03**: User can add and manage contracts for a meter (allowance units, cost tiers, standing charge, prepayment amount and cycle)
- [ ] **UTIL-04**: User can record meter readings (cumulative or delta entry, timestamp)
- [ ] **UTIL-05**: User can view and paginate the reading history log for a meter
- [ ] **UTIL-06**: User can add, rename, and remove devices associated with a meter
- [ ] **UTIL-07**: User can view cost engine output per meter: consumption to date, cost to date, prepayment balance, run-rate projection
- [ ] **UTIL-08**: User can view meter stats: usage trends chart and anomaly-flagged readings
- [ ] **UTIL-09**: Dashboard widget shows current-month cost, consumption, and prepayment balance for the primary meter
- [ ] **UTIL-10**: User can download all readings for a meter as a CSV file
- [ ] **UTIL-11**: App displays HomeAssistant-ingested per-device consumption on the meter detail screen
- [ ] **UTIL-12**: All utilities screens support English and Arabic localization

### Expenses

- [ ] **EXP-01**: User can create, edit, archive, and view wallets with per-wallet currency and running balance
- [ ] **EXP-02**: User can create, rename, recolor, and organize expense categories (icon, color, optional parent for hierarchy)
- [ ] **EXP-03**: User can add income, expense, and same-currency transfer transactions (amount, category, date, payee, notes, wallet)
- [ ] **EXP-04**: User can make cross-currency transfers between wallets with an explicit FX rate entry
- [ ] **EXP-05**: User can create and track budgets per category with configurable period, limit, and alert threshold
- [ ] **EXP-06**: User can define recurring rules (templates) that auto-post transactions on a schedule
- [ ] **EXP-07**: User can track debts (I owe / owed to me) with counterparty, amount, currency, due date, and settle action
- [ ] **EXP-08**: User can create finance events (trips, parties, projects) and link transactions to them
- [ ] **EXP-09**: User can import transactions from a CSV file and export filtered transactions to CSV
- [ ] **EXP-10**: User can attach photos or files (receipts, invoices) to transactions
- [ ] **EXP-11**: Dashboard widget shows wallet balances, current-month income/expense totals, and budget status
- [ ] **EXP-12**: User can open an in-app amount calculator when entering transaction values
- [ ] **EXP-13**: All expenses screens support English and Arabic localization

### Printing v1.1

- [ ] **PRINT-01**: User can create, edit, and delete filament manufacturers (name, country, website, notes)
- [ ] **PRINT-02**: Filament create/edit form includes manufacturer selection linked to the Manufacturers entity
- [ ] **PRINT-03**: Filament form exposes all v1.1 fields: diameter, density, print temperature range, translucent flag, gradient support flag
- [ ] **PRINT-04**: Spool form supports measured-weight mode with tare weight and full weight entry alongside a mode selector toggle
- [ ] **PRINT-05**: Filament model supports multi-color definitions (up to 4 colors) with gradient, stripe, and section display modes
- [ ] **PRINT-06**: Color picker component handles single-color and multi-color filament configuration with swatch preview (gradient and stripe)
- [ ] **PRINT-07**: Locations dashboard page shows spools grouped by location with per-location stats (spool count, total remaining weight, low-stock count)
- [ ] **PRINT-08**: Extra fields settings UI lets admin define custom field definitions per entity type (filament, spool, print job)
- [ ] **PRINT-09**: Dynamic form renderer displays and saves extra field values on create/edit forms for all entity types

## Future Requirements

### Utilities v2

- **UTIL-F01**: Automatic tariff import from utility providers
- **UTIL-F02**: Advanced forecasting beyond linear run-rate
- **UTIL-F03**: Real-time streaming readings
- **UTIL-F04**: Multi-currency meters

### Expenses v2

- **EXP-F01**: Split transactions across multiple categories
- **EXP-F02**: Payee auto-suggestion (remember last category per payee)
- **EXP-F03**: Savings goals / piggy banks
- **EXP-F04**: In-app notification center for budget/debt/recurring alerts
- **EXP-F05**: Advanced reporting charts (pie, income vs expense over time, balance trend)
- **EXP-F06**: Full-text search across transactions, payees, notes

### Printing v2

- **PRINT-F01**: Bulk spool label print
- **PRINT-F02**: Spool inventory CSV export
- **PRINT-F03**: Low-stock push notifications

## Out of Scope

| Feature | Reason |
|---------|--------|
| Backend implementation changes | Backend APIs already built in Hoomi-Modules; this milestone is Flutter frontend only |
| Live bank aggregation for expenses | Manual entry + CSV is sufficient; no GoCardless/Nordigen integration |
| Automatic FX rate fetching | User enters FX rate explicitly on cross-currency transfers |
| Cross-currency consolidated net worth | Balances shown per-wallet per-currency; no aggregation view |
| Automatic tariff import | Not supported by Hoomi backend in v1 |
| Real-time streaming readings | Polling via HomeAssistant ingest endpoint is sufficient for v1 |
| HomeAssistant write-back (pulling stats) | Read-only ingest display only; bidirectional sync deferred |

## Traceability

Requirements map to roadmap phases. Updated 2026-06-20.

| Requirement | Phase | Status |
|-------------|-------|--------|
| UTIL-01 | Phase 78 | Pending |
| UTIL-02 | Phase 78 | Pending |
| UTIL-03 | Phase 79 | Pending |
| UTIL-04 | Phase 79 | Pending |
| UTIL-05 | Phase 79 | Pending |
| UTIL-06 | Phase 79 | Pending |
| UTIL-07 | Phase 80 | Pending |
| UTIL-08 | Phase 80 | Pending |
| UTIL-09 | Phase 80 | Pending |
| UTIL-10 | Phase 80 | Pending |
| UTIL-11 | Phase 80 | Pending |
| UTIL-12 | Phase 78 | Pending |
| EXP-01 | Phase 81 | Pending |
| EXP-02 | Phase 81 | Pending |
| EXP-03 | Phase 82 | Pending |
| EXP-04 | Phase 82 | Pending |
| EXP-05 | Phase 83 | Pending |
| EXP-06 | Phase 83 | Pending |
| EXP-07 | Phase 83 | Pending |
| EXP-08 | Phase 83 | Pending |
| EXP-09 | Phase 84 | Pending |
| EXP-10 | Phase 82 | Pending |
| EXP-11 | Phase 84 | Pending |
| EXP-12 | Phase 82 | Pending |
| EXP-13 | Phase 81 | Pending |
| PRINT-01 | Phase 85 | Pending |
| PRINT-02 | Phase 85 | Pending |
| PRINT-03 | Phase 85 | Pending |
| PRINT-04 | Phase 85 | Pending |
| PRINT-05 | Phase 86 | Pending |
| PRINT-06 | Phase 86 | Pending |
| PRINT-07 | Phase 87 | Pending |
| PRINT-08 | Phase 87 | Pending |
| PRINT-09 | Phase 87 | Pending |

**Coverage:**
- v7.0 requirements: 34 total
- Mapped to phases: 34 ✓
- Unmapped: 0 ✓

---
*Requirements defined: 2026-06-20*
*Last updated: 2026-06-20 — traceability table populated after roadmap creation*
