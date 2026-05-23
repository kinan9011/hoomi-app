# Graph Report - .planning  (2026-05-23)

## Corpus Check
- 16 files · ~22,734 words
- Verdict: corpus is large enough that graph structure adds value.

## Summary
- 116 nodes · 133 edges · 17 communities detected
- Extraction: 80% EXTRACTED · 20% INFERRED · 0% AMBIGUOUS · INFERRED: 27 edges (avg confidence: 0.86)
- Token cost: 0 input · 0 output

## God Nodes (most connected - your core abstractions)
1. `Hoomi Flutter App` - 19 edges
2. `Milestone v1.0 MVP (Phases 1-31, shipped 2026-05-17)` - 10 edges
3. `Milestone v3.0 Complete Web Frontend Parity (Phases 41-48, shipped 2026-05-21)` - 10 edges
4. `Milestone v4.0 Pantry Module (Phases 49-61, shipped 2026-05-21)` - 8 edges
5. `Dio HTTP Client` - 7 edges
6. `Adaptive Navigation Shell (3 Breakpoints)` - 7 edges
7. `Milestone v5.0 Extended Modules (Phases 62-65, complete)` - 6 edges
8. `Phase 64: Subscription Tracker Models & Data (complete 2026-05-22)` - 6 edges
9. `Feature-First Clean Architecture` - 5 edges
10. `Riverpod State Management (StateNotifier + Codegen)` - 5 edges

## Surprising Connections (you probably didn't know these)
- `PrintingRepository (22+ endpoints)` --implements--> `Dio HTTP Client`  [INFERRED]
  .planning/REQUIREMENTS.md → .planning/research/STACK.md
- `TrackedSubscription Freezed Model` --implements--> `Freezed + json_serializable Code Generation`  [INFERRED]
  .planning/REQUIREMENTS.md → .planning/research/STACK.md
- `3D Printing Freezed Models (Filament, Spool, PrintJob + analytics DTOs)` --implements--> `Freezed + json_serializable Code Generation`  [INFERRED]
  .planning/REQUIREMENTS.md → .planning/research/STACK.md
- `Hoomi Flutter App` --implements--> `Drift Local SQLite Cache`  [EXTRACTED]
  .planning/PROJECT.md → .planning/research/STACK.md
- `Current Project State (post v5.0 complete)` --references--> `Hoomi Flutter App`  [EXTRACTED]
  .planning/STATE.md → .planning/PROJECT.md

## Hyperedges (group relationships)
- **Feature-First Clean Architecture Triad: Models + Data + UI layers per feature** — arch_models_layer, arch_data_layer, arch_ui_layer, arch_lib_features [EXTRACTED 1.00]
- **Code Generation Stack: Freezed + Riverpod + Drift all require build_runner** — stack_freezed, stack_riverpod, stack_drift, stack_build_runner [EXTRACTED 1.00]
- **Milestone Progression: v1.0 → v2.0 → v3.0 → v4.0 → v5.0 shipping sequence** — milestone_v1_mvp, milestone_v2_ui_redesign, milestone_v3_web_parity, milestone_v4_pantry, milestone_v5_extended [EXTRACTED 1.00]

## Communities

### Community 0 - "Core Infrastructure & Features"
Cohesion: 0.1
Nodes (21): lib/core/ Shared Infrastructure Layer, Feature: Analytics Module (fl_chart), Feature: Calendar & Maintenance Module, Feature: Scanner Module (QR/barcode), Pitfall: Platform Permissions (scanner, camera, storage), 24+ Product Feature Modules, Home Inventory Management Core Value, Rationale: Feature-First Architecture Decision (+13 more)

### Community 1 - "v3.0 Web Frontend Phases"
Cohesion: 0.13
Nodes (15): Milestone v3.0 Complete Web Frontend Parity (Phases 41-48, shipped 2026-05-21), Phase 42: Item Detail Completeness, Phase 43: Items List Completeness, Phase 44: Locations, Tags & Templates, Phase 45: Reports, Tools & Shared Links, Phase 47: Admin & Notifications, Phase 48: Calendar, Maintenance & Analytics, Hoomi Vue Web Frontend (+7 more)

### Community 2 - "Clean Architecture Layers"
Cohesion: 0.16
Nodes (14): Feature Data Layer (data/ — repositories + controllers), lib/features/<feature>/ Module Layer, Feature Models Layer (models/), Feature UI Layer (ui/ — screens + widgets), Pitfall: Auth Token Format (Bearer prefix), Pitfall: Codegen Drift (Riverpod/Freezed/Drift regeneration), Rationale: Hand-Crafted Dio Repositories over Generated Client, Rationale: Riverpod StateNotifier Pattern Decision (+6 more)

### Community 3 - "v5.0 Extended Modules"
Cohesion: 0.21
Nodes (13): Feature: 3D Printing Module, Milestone v5.0 Extended Modules (Phases 62-65, complete), 3D Printing Freezed Models (Filament, Spool, PrintJob + analytics DTOs), Subscription Stats DTOs (CategoryTotal, CurrencyTotal, MonthlySpend), TrackedSubscription Freezed Model, Phase 62: 3D Printing Models & Data, Phase 63: 3D Printing UI Screens, Phase 64: Subscription Tracker Models & Data (complete 2026-05-22) (+5 more)

### Community 4 - "v1.0 MVP & Process Decisions"
Cohesion: 0.18
Nodes (11): v1.0 Milestone Audit — 61 Core Requirements Complete, Milestone v1.0 MVP (Phases 1-31, shipped 2026-05-17), Rationale: TDD-First Workflow from Phase 20 Decision, Rationale: Wave-Based Parallel Execution with Worktrees, v1.0 MVP Core (Phases 1-11), v1.0 Wave A (Phases 12-15): Item Screen Parity, v1.0 Wave B (Phases 16-19): New Standalone Pages, v1.0 Wave C (Phases 20-21): Analytics and Reports (+3 more)

### Community 5 - "Pantry Module & Food Domain"
Cohesion: 0.2
Nodes (10): Feature: Pantry Module (food, supplies, shopping, recipes), Milestone v2.0 UI Redesign (Phases 33-40, shipped 2026-05-20), Milestone v4.0 Pantry Module (Phases 49-61, shipped 2026-05-21), Food Domain Requirements (FOOD-01 to FOOD-10), Pantry Shared Infrastructure Requirements (PINF-01, PINF-02), Pantry Cross-Domain Integration Requirements (PINT-01 to PINT-03), Recipes & Meal Plan Requirements (RECP-01 to RECP-09, MEAL-01 to MEAL-02), Shopping Requirements (SHOP-01 to SHOP-09) (+2 more)

### Community 6 - "Adaptive Navigation Shell"
Cohesion: 0.25
Nodes (8): Adaptive Navigation Shell (3 Breakpoints), Module Drawer (Pinned + All Modules), Desktop Sidebar Navigation, Phone Bottom Navigation, Tablet Navigation Rail, Pitfall: Responsive UI Regressions (adaptive shell), Rationale: Adaptive Navigation 3 Breakpoints Decision, Navigation Requirements (NAV-01 to NAV-06)

### Community 7 - "Payments & Subscriptions"
Cohesion: 0.43
Nodes (7): SubscriptionGuard Premium Gate, Feature: Payments & Subscriptions Module, Feature: Subscription Tracker Module, Pitfall: Payment Divergence (mobile IAP vs desktop Stripe), Payments Requirements (PAY-01 to PAY-06), in_app_purchase Native Mobile Payments, Stripe Desktop Checkout via url_launcher

### Community 8 - "Auth & Security"
Cohesion: 0.4
Nodes (5): Feature: Auth Module (login, register, 2FA, paywall), Phase 41: Auth & Public Flows, Pitfall: 2FA Flow Incompleteness, v1.0 Auth/Networking Requirements (AUTH-01 to AUTH-08, 2FA), v3.0 AUTH Requirements (AUTH-01 to AUTH-04)

### Community 9 - "Backend & Settings"
Cohesion: 0.4
Nodes (5): v3.0 Audit: ACCT-02 Sessions Deferred (no backend API), Phase 46: Settings & Account, Pitfall: Backend Shape Mismatch (Go route handlers), Hoomi Go Backend REST API, Settings & Account Requirements (SET-01 to SET-03, ACCT-01 to ACCT-03)

### Community 10 - "Dashboard Module"
Cohesion: 1.0
Nodes (1): Feature: Dashboard Module

### Community 11 - "Items Inventory Module"
Cohesion: 1.0
Nodes (1): Feature: Items Inventory Module

### Community 12 - "Locations & Tags Module"
Cohesion: 1.0
Nodes (1): Feature: Locations & Tags Module

### Community 13 - "Templates Module"
Cohesion: 1.0
Nodes (1): Feature: Templates Module

### Community 14 - "Reports Module"
Cohesion: 1.0
Nodes (1): Feature: Reports & Shared Links Module

### Community 15 - "Settings Module"
Cohesion: 1.0
Nodes (1): Feature: Settings & Account Module

### Community 16 - "Admin Module"
Cohesion: 1.0
Nodes (1): Feature: Admin & Notifications Module

## Knowledge Gaps
- **57 isolated node(s):** `Home Inventory Management Core Value`, `Rationale: Feature-First Architecture Decision`, `Rationale: Hand-Crafted Dio Repositories over Generated Client`, `Rationale: Riverpod StateNotifier Pattern Decision`, `Rationale: Adaptive Navigation 3 Breakpoints Decision` (+52 more)
  These have ≤1 connection - possible missing edges or undocumented components.
- **Thin community `Dashboard Module`** (1 nodes): `Feature: Dashboard Module`
  Too small to be a meaningful cluster - may be noise or needs more connections extracted.
- **Thin community `Items Inventory Module`** (1 nodes): `Feature: Items Inventory Module`
  Too small to be a meaningful cluster - may be noise or needs more connections extracted.
- **Thin community `Locations & Tags Module`** (1 nodes): `Feature: Locations & Tags Module`
  Too small to be a meaningful cluster - may be noise or needs more connections extracted.
- **Thin community `Templates Module`** (1 nodes): `Feature: Templates Module`
  Too small to be a meaningful cluster - may be noise or needs more connections extracted.
- **Thin community `Reports Module`** (1 nodes): `Feature: Reports & Shared Links Module`
  Too small to be a meaningful cluster - may be noise or needs more connections extracted.
- **Thin community `Settings Module`** (1 nodes): `Feature: Settings & Account Module`
  Too small to be a meaningful cluster - may be noise or needs more connections extracted.
- **Thin community `Admin Module`** (1 nodes): `Feature: Admin & Notifications Module`
  Too small to be a meaningful cluster - may be noise or needs more connections extracted.

## Suggested Questions
_Questions this graph is uniquely positioned to answer:_

- **Why does `Hoomi Flutter App` connect `Core Infrastructure & Features` to `v3.0 Web Frontend Phases`, `Clean Architecture Layers`, `v5.0 Extended Modules`, `Payments & Subscriptions`, `Backend & Settings`?**
  _High betweenness centrality (0.425) - this node is a cross-community bridge._
- **Why does `Milestone v3.0 Complete Web Frontend Parity (Phases 41-48, shipped 2026-05-21)` connect `v3.0 Web Frontend Phases` to `Auth & Security`, `Backend & Settings`, `Pantry Module & Food Domain`?**
  _High betweenness centrality (0.323) - this node is a cross-community bridge._
- **Why does `Full Roadmap: All Phases 1-65` connect `Pantry Module & Food Domain` to `v3.0 Web Frontend Phases`, `v5.0 Extended Modules`, `v1.0 MVP & Process Decisions`?**
  _High betweenness centrality (0.300) - this node is a cross-community bridge._
- **Are the 4 inferred relationships involving `Dio HTTP Client` (e.g. with `lib/core/ Shared Infrastructure Layer` and `SubscriptionTrackerRepository (13+ endpoints)`) actually correct?**
  _`Dio HTTP Client` has 4 INFERRED edges - model-reasoned connections that need verification._
- **What connects `Home Inventory Management Core Value`, `Rationale: Feature-First Architecture Decision`, `Rationale: Hand-Crafted Dio Repositories over Generated Client` to the rest of the system?**
  _57 weakly-connected nodes found - possible documentation gaps or missing edges._
- **Should `Core Infrastructure & Features` be split into smaller, more focused modules?**
  _Cohesion score 0.1 - nodes in this community are weakly interconnected._
- **Should `v3.0 Web Frontend Phases` be split into smaller, more focused modules?**
  _Cohesion score 0.13 - nodes in this community are weakly interconnected._