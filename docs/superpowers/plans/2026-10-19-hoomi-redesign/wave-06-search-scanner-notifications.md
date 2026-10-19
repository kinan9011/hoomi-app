# Wave 6 — Search, Scanner & Notifications Implementation Plan

> **For agentic workers:** REQUIRED SUB-SKILL: Use superpowers:subagent-driven-development (recommended) or superpowers:executing-plans to implement this plan task-by-task. Steps use checkbox (`- [ ]`) syntax for tracking. Read `00-overview.md` first.

**Goal:** Rebuild the global search overlay, the phone + desktop scanner and the notifications inbox in the new design, keeping every existing search source, scan flow (item lookup, food barcode, spool QR, label printing) and notification setting.

**Architecture:** Keep data layers (`lib/features/search/data/*`, `lib/features/scanner/data/*`, notifications controller) untouched; rewrite UI files. Scanner keeps `mobile_scanner`; the camera preview replaces the prototype's striped placeholder.

**Tech Stack:** mobile_scanner, Riverpod, Wave 2/4 primitives.

**Spec:** `hoomi-home.jsx:231-278` (SearchOverlay), `hoomi-screens1.jsx:213-313` (DeskScanner, PhoneScanner), `hoomi-screens3.jsx:332-361` (NotificationsScreen), `Hoomi Redesign.html:27-28` (scanline anim).

## Global Constraints

See `00-overview.md`. Wave-specific:
- Search chips: All · Apps · Items · Food · Rooms · Money, **plus** a chip per extra source the current search repository already returns (e.g. Recipes, Wardrobe, Expenses categories…) — never drop a source. Min query length 2.
- Scanner keeps all current result paths (found item → open; unknown code → create; food barcode → product lookup + add to pantry; spool QR → `/scan/printing`), torch, manual entry.

## Review Focus

1. Camera permission denied → glass explainer card with "Open settings" and "Type the code instead", never a black screen.
2. Desktop/web without camera → `DeskScanner` layout (type code + "Use this computer's camera").
3. Search typing fast → debounced, stale results never overwrite newer ones (keep existing repository behaviour).
4. Notification tap for a module that is disabled → toast + stay, no dead route.
5. Arabic: search field clear button and result chevrons mirror.

---

### Task 6.1: Search overlay

**Files:**
- Modify: `lib/features/search/ui/global_search_overlay.dart`, `search_result_tile.dart`
- Test: `test/features/search/global_search_overlay_test.dart` (extend)

**Interfaces:** keep the overlay's public open function (whatever `AdaptiveShell` calls today). Layout: phone full-screen sheet colour; top row `HField(autofocus, search, "Search items, food, rooms…")` + ghost "Cancel"; chips row; idle state = "Recent" chips (existing `recent_searches_store.dart`) + illustration text "Find anything in your home / Type a name, a room or an app."; results grouped in `GlassCard` lists with group label 13/800 inkMuted; "Apps" group = usable modules matching name/description → `context.go(rootRoute)`; no-results state "Nothing found for “q” / Check the spelling or try another word.". Desktop: centred 680×600 panel at top 70, "Esc" ghost button.

- [ ] **Step 1: Tests:** `typing 2 chars shows grouped results`; `Apps group matches module description`; `chip filters to one group`; `recent chip fills query`; `no results message`; `desktop renders centred panel at 1440`.
- [ ] **Step 2–4:** FAIL → implement → PASS.

### Task 6.2: Phone scanner

**Files:**
- Modify: `lib/features/scanner/ui/scanner_screen.dart`, `lib/features/scanner/ui/widgets/*` (overlay pieces)
- Modify: `lib/features/food/ui/food_barcode_scan_screen.dart` (reuse the same overlay widget)
- Test: `test/features/scanner/scanner_screen_test.dart` (extend; camera mocked)

**Interfaces:**
- Produces: `class ScanOverlay({required ScanMode mode, required ValueChanged<ScanMode> onMode, required bool torch, required VoidCallback onTorch, required VoidCallback onClose, required VoidCallback onType, ScanResultView? result})` with `enum ScanMode { things, food }`.
- Visuals (`hoomi-screens1.jsx:257-311`): dark translucent controls (`oklch(.25 .01 0/.55)` + blur 16, white text), Close + Light buttons at top 56, Things/Food segmented pill at 120, 260×260 frame (corners 34 px, 5 px, radius 28, outside dim `oklch(0 0 0/.45)`), accent scanline 2.4 s (hidden under reduce-motion), hint text 17/700 + "It scans by itself. No button needed.", "Type the code instead" button bottom 40.
- Results as bottom glass card (found / product recognised with "You already have N" from pantry / new code with Add as new); typed-code sheet with "Back to camera" + "Look up".

- [ ] **Step 1: Tests:** `mode toggle switches hint text`; `found result shows Open and Scan again`; `unknown code offers Add as new → item form with barcode prefilled`; `food result offers Add to pantry`; `type code sheet submits lookup`; `permission denied shows explainer`.
- [ ] **Step 2–4:** FAIL → implement → PASS.

### Task 6.3: Desktop scanner + spool scanner + QR label sheet

**Files:**
- Modify: `scanner_screen.dart` (branch on `context.breakpoint == expanded || !cameraAvailable` → `DeskScanner`), `printing_qr_scan_screen.dart` (reuse `ScanOverlay` with spool hint), `lib/features/scanner/ui/qr_label/*` (glass sheet)
- Test: extend scanner tests

- [ ] **Step 1:** Tests `desktop shows type-code card and phone-QR card`; `look up found shows Found it row with Open`; `spool scan uses spool hint copy`.
- [ ] **Step 2–4:** FAIL → implement (`hoomi-screens1.jsx:213-238`; QR card renders a real QR via existing `qr_flutter` pointing at the app's `/scan` deep link) → PASS.

### Task 6.4: Notifications inbox + preferences

**Files:**
- Modify: `lib/features/notifications/ui/notifications_screen.dart`, `notification_preferences_screen.dart`, `notification_channel_settings_screen.dart`, `ui/widgets/*`
- Test: extend `test/features/notifications/*`

Inbox (`hoomi-screens3.jsx:332-361`): top bar back (desk none) + ghost "Mark all read"; `BigTitle("Notifications", "{n} new")`; groups Today / Earlier (date buckets from `createdAt`); rows `ModIcon.module(42)` with unread accent dot, title 800 when unread else 600, sub, time 12.5/700. Tap → mark read + open the notification's target (existing routing) else module root. Keep existing pagination/limit param, pull-to-refresh, empty state. Preferences/channels → Hub pattern with `HToggle` rows grouped per module (autosave kept).

- [ ] **Step 1:** Tests `groups into Today and Earlier`; `unread dot and bold title`; `mark all read clears dots`; `tap marks read and navigates`; `preferences toggle autosaves`.
- [ ] **Step 2–4:** FAIL → implement → PASS.

### Task 6.5: Wave exit

- [ ] Wave exit checklist. Commit `feat(redesign): wave 6 — search, scanner & notifications`.

**Smoke script:** Ctrl+K → type "dr" → Items group shows drill → Enter opens it; phone Scan → Things/Food toggle → scan an item label → Found it → Open; type unknown code → Add as new; food barcode → Add to pantry; notifications: Mark all read; preferences toggle persists.
