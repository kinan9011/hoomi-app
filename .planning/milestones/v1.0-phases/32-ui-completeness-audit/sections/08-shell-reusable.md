# Section 08: Shell, Reusable Components, Permissions, and Responsive Behavior

**Audited:** 2026-05-17
**Handoff lines:** 18-82 (App Shell), 976-1060 (Reusable Components, Permissions, Responsive)
**Flutter app root:** `/home/kinan/Other/Develope/hoomi_app/`

---

## Sub-section A: App Shell Layout (Handoff lines 19-26)

| # | Feature | Status | Severity | Flutter Reference | Notes |
|---|---------|--------|----------|-------------------|-------|
| A1 | Collapsible left sidebar (LTR) / right sidebar (RTL) | EXISTS | -- | `lib/core/routing/adaptive_shell.dart`, `lib/core/routing/module_drawer.dart` | AdaptiveShell uses NavigationDrawer + NavigationRail |
| A2 | Top bar: mobile sidebar trigger | EXISTS | -- | `lib/core/routing/adaptive_shell.dart` (_DrawerButton widget) | Drawer button visible on mobile breakpoints |
| A3 | Top bar: global item search | EXISTS | -- | `lib/features/search/ui/global_search_overlay.dart`, `adaptive_shell.dart` (_SearchButton) | Search overlay triggered from app bar |
| A4 | Top bar: notification bell (when module enabled) | EXISTS | -- | `lib/features/shell/widgets/notification_bell.dart`, `adaptive_shell.dart` | NotificationBell widget in app bar |
| A5 | Top bar: scanner button | PARTIAL | Minor | `lib/features/scanner/ui/scanner_screen.dart` | Scanner is a full navigation tab (branch 3), not a top-bar button. Functionally equivalent but different UX pattern |
| A6 | Top bar: profile menu (popover) | PARTIAL | Minor | `lib/core/routing/adaptive_shell.dart` (branch 5: profile tab) | Profile is a bottom-nav tab, not a popover menu in the top bar. **Platform Adaptation** |
| A7 | Top bar: theme toggle | **MISSING** | Major | -- | No theme toggle found in shell widgets or adaptive_shell.dart. Grep for ThemeToggle/darkMode in shell returned empty |
| A8 | Top bar: help/support links | **MISSING** | Major | -- | No help/support links found in shell. Grep for helpSupport/help_support returned empty |
| A9 | Top bar: settings/admin links | EXISTS | -- | `lib/core/routing/module_drawer.dart:85` | Settings and admin nav in drawer (gated by isSuperuser) |
| A10 | Top bar: sign out | EXISTS | -- | `lib/features/profile/ui/profile_screen.dart` | Sign out available in profile screen (not top bar, but accessible via profile tab) |

**Sub-section A Coverage:** 7/10 (70%)

---

## Sub-section B: Sidebar (Handoff lines 27-41)

| # | Feature | Status | Severity | Flutter Reference | Notes |
|---|---------|--------|----------|-------------------|-------|
| B1 | Sidebar header greets user | **MISSING** | Minor | -- | No greeting text found in module_drawer.dart or shell widgets. Grep for greeting/greet/welcome returned empty |
| B2 | Collection selector | EXISTS | -- | `lib/features/shell/widgets/collection_switcher.dart`, `lib/features/shell/widgets/group_switcher_sheet.dart` | CollectionSwitcherTitle + GroupSwitcherSheet |
| B3 | Create dropdown (item, location, tag) | EXISTS | -- | `lib/features/shell/widgets/quick_create_fab.dart`, `lib/features/shell/widgets/quick_create_sheet.dart` | Implemented as FAB + bottom sheet instead of dropdown. **Platform Adaptation** |
| B4 | Create dropdown: permission gating | EXISTS | -- | `lib/features/shell/widgets/quick_create_sheet.dart` | Create actions gated by permissions |
| B5 | Nav items from modules (Home, Locations, Items, Templates, Maintenance, Calendar) | EXISTS | -- | `lib/core/routing/navigation_destinations.dart` | All 6 navigation destinations defined |
| B6 | Module states: locked icon not clickable | EXISTS | -- | `lib/core/routing/app_router.dart` (locked module handling) | Module gating in navigation destinations |
| B7 | Module states: warned icon with banner | PARTIAL | Minor | `lib/core/routing/module_drawer.dart:6` (subscription_guard import) | SubscriptionGuard widget exists but warned-state banner needs verification at screen level |
| B8 | Subscription banners (suspended, past-due) | **MISSING** | Major | -- | No SubscriptionBanner/subscription_banner found in shell or routing. Grep returned empty. Subscription status may be checked at route level but no visible banners in shell |

**Sub-section B Coverage:** 5.5/8 (69%)

---

## Sub-section C: Global Singleton Modals/Dialogs (Handoff lines 42-53)

| # | Feature | Status | Severity | Flutter Reference | Notes |
|---|---------|--------|----------|-------------------|-------|
| C1 | Subscription blocked modal | **MISSING** | Critical | -- | No subscription blocked modal/dialog found. Users hitting subscription limits have no blocking modal |
| C2 | Confirm modal (generic) | EXISTS | -- | Ad-hoc `showDialog`/`AlertDialog` per screen (e.g., `lib/features/items/ui/widgets/item_delete_dialog.dart`) | Pattern exists across screens, not a singleton. Functionally equivalent |
| C3 | Outdated app modal | **MISSING** | Major | -- | No outdated/version check modal found anywhere in codebase |
| C4 | Item create modal | EXISTS | -- | `lib/features/shell/widgets/quick_create_sheet.dart` | QuickCreateSheet routes to /items/new. Navigates to form screen, not inline modal. **Platform Adaptation** |
| C5 | Wipe inventory dialog | EXISTS | -- | `lib/features/settings/ui/tools_screen.dart` | Confirmation dialog in tools screen |
| C6 | Tag create modal | EXISTS | -- | `lib/features/tags/ui/widgets/tag_inline_editor.dart` | Inline tag creation via TagInlineEditor, not a modal sheet |
| C7 | Location create modal | EXISTS | -- | `lib/features/locations/ui/` (LocationFormSheet referenced in RESEARCH) | Location form as bottom sheet |
| C8 | Barcode lookup modal | EXISTS | -- | `lib/features/scanner/ui/scanner_screen.dart` | Scanner screen handles barcode; lookup integrated in item form flow |
| C9 | Quick menu modal | EXISTS | -- | `lib/features/shell/widgets/quick_create_sheet.dart` | QuickCreateSheet with create + nav actions |
| C10 | Scanner modal | EXISTS | -- | `lib/features/scanner/ui/scanner_screen.dart` | Full tab, not modal. **Platform Adaptation** |
| C11 | Collection create modal | **MISSING** | Critical | -- | No collection create dialog/sheet found. Grep for CollectionCreate/CreateCollection returned empty |
| C12 | Collection join modal | **MISSING** | Critical | -- | No join collection dialog/sheet found. Grep for JoinCollection returned empty |
| C13 | Collection invite modal | EXISTS | -- | `lib/features/settings/ui/invites_screen.dart` | Invite creation exists in settings |

**Sub-section C Coverage:** 8/13 (62%)

---

## Sub-section D: Global Keyboard/Action Behavior (Handoff lines 55-60)

| # | Feature | Status | Severity | Flutter Reference | Notes |
|---|---------|--------|----------|-------------------|-------|
| D1 | Global search submits to /items?q=... | EXISTS | -- | `lib/features/search/ui/global_search_overlay.dart` | Search overlay navigates to items with query |
| D2 | Scanner requests camera permission | EXISTS | -- | `lib/features/scanner/ui/scanner_screen.dart` | Camera permission handling in scanner |
| D3 | Quick menu with create + nav actions | EXISTS | -- | `lib/features/shell/widgets/quick_create_sheet.dart` | QuickCreateSheet combines create and nav |
| D4 | Keyboard shortcuts (Shift+1/2/3) | EXISTS | -- | `lib/features/shell/widgets/keyboard_shortcuts_dialog.dart`, `lib/core/routing/adaptive_shell.dart` | Platform-adapted for desktop/web. **Platform Adaptation** |

**Sub-section D Coverage:** 4/4 (100%)

---

## Sub-section E: Reusable Components (Handoff lines 976-1018)

### Core Base Components

| # | Feature | Status | Severity | Flutter Reference | Notes |
|---|---------|--------|----------|-------------------|-------|
| E1 | Base container/page wrapper | **MISSING** | Minor | -- | No BaseContainer/PageWrapper found. Screens use Scaffold directly. Fix: Extract common Scaffold wrapper |
| E2 | Card with collapsible, title actions, slots | EXISTS | -- | `lib/core/widgets/hoomi_card.dart` | HoomiCard serves as base card widget |
| E3 | Section header | EXISTS | -- | Used in `lib/features/settings/ui/settings_screen.dart`, `tools_screen.dart` | Pattern exists as inline widget, not extracted as standalone |
| E4 | Detail rows (label/value) | EXISTS | -- | Various detail screens use label/value rows inline | Pattern exists but not extracted as reusable widget |
| E5 | Stat card | EXISTS | -- | `lib/features/dashboard/ui/widgets/stat_card.dart` | StatCard widget in dashboard |
| E6 | Copy-to-clipboard | EXISTS | -- | `lib/features/settings/ui/api_keys_screen.dart`, `invitation_list_tile.dart`, `share_list_tile.dart` | Clipboard.setData used inline, not extracted as CopyText widget |
| E7 | Currency and DateTime formatters | EXISTS | -- | `lib/features/settings/ui/subscription_screen.dart`, `trash_screen.dart`, `api_keys_screen.dart` | Formatting via intl/DateFormat, not extracted components |
| E8 | Markdown renderer | **MISSING** | Minor | -- | No markdown rendering found. Grep returned empty. Fix: Add flutter_markdown package |
| E9 | Drop zone (drag-drop target) | **MISSING** | Minor | -- | No DropZone/DragTarget found. Grep returned empty. Fix: Add DragTarget widget for attachment uploads |
| E10 | QR/label utilities | EXISTS | -- | `lib/features/scanner/ui/qr_label/qr_label_button.dart` | QR label generation in scanner module |

### Selector Components

| # | Feature | Status | Severity | Flutter Reference | Notes |
|---|---------|--------|----------|-------------------|-------|
| E11 | Location selector (combobox) | **MISSING** | Major | -- | No LocationSelector widget found. Locations selected via tree/list, not combobox selector. Fix: Create LocationSelector combobox |
| E12 | Item selector (async search) | **MISSING** | Major | -- | No ItemSelector widget found. Fix: Create ItemSelector with async search |
| E13 | Tag selector | EXISTS | -- | `lib/features/tags/ui/widgets/tag_inline_editor.dart` | Tag selection via inline editor |
| E14 | Template selector | **MISSING** | Minor | -- | No TemplateSelector combobox found. Templates selected from list. Fix: Create TemplateSelector combobox |
| E15 | Collection selector | EXISTS | -- | `lib/features/shell/widgets/collection_switcher.dart` | CollectionSwitcherTitle in sidebar |

### Inventory Views

| # | Feature | Status | Severity | Flutter Reference | Notes |
|---|---------|--------|----------|-------------------|-------|
| E16 | Item card (compact with image/metadata) | EXISTS | -- | `lib/features/items/ui/widgets/` (item card widgets) | Item cards in items list |
| E17 | Item view selectable (card/table toggle) | EXISTS | -- | `lib/features/items/ui/items_list_screen.dart` | Card/table view toggle in items list |
| E18 | Table view (columns, pagination, actions, row selection, bulk bar, expansion) | EXISTS | -- | `lib/features/items/ui/items_list_screen.dart` | Table view with pagination and actions |
| E19 | Bulk action bar | EXISTS | -- | `lib/features/items/ui/widgets/bulk_action_sheet.dart` | BulkActionSheet for bulk operations |
| E20 | Image dialog (preview/delete) | **MISSING** | Minor | -- | No ImageDialog/ImagePreview widget found. Fix: Create image preview dialog |
| E21 | Barcode modal (product lookup) | EXISTS | -- | `lib/features/scanner/ui/scanner_screen.dart` | Barcode scanning in scanner screen |
| E22 | Receipt OCR | **MISSING** | Major | -- | No ReceiptOCR component found. Grep returned empty. Fix: Implement receipt OCR upload flow |
| E23 | Camera capture | EXISTS | -- | `lib/features/items/ui/widgets/attachment_source_sheet.dart`, `lib/features/locations/ui/floor_plan_screen.dart` | Camera capture via image_picker in attachment flow |
| E24 | Duplicate settings dialog | **MISSING** | Minor | -- | No DuplicateSettings dialog found. Grep returned empty. Fix: Add duplicate options dialog |

### Collection/Location/Tag Modals

| # | Feature | Status | Severity | Flutter Reference | Notes |
|---|---------|--------|----------|-------------------|-------|
| E25 | Create collection modal | **MISSING** | Critical | -- | No collection create dialog. Same as C11 |
| E26 | Join collection modal | **MISSING** | Critical | -- | No join collection dialog. Same as C12 |
| E27 | Create invite modal | EXISTS | -- | `lib/features/settings/ui/invites_screen.dart` | Invite creation in settings |
| E28 | Create location modal | EXISTS | -- | Location form sheet in locations module | LocationFormSheet |
| E29 | Create tag modal | EXISTS | -- | `lib/features/tags/ui/widgets/tag_inline_editor.dart` | Inline tag creation |

### Notifications

| # | Feature | Status | Severity | Flutter Reference | Notes |
|---|---------|--------|----------|-------------------|-------|
| E30 | Notification bell | EXISTS | -- | `lib/features/shell/widgets/notification_bell.dart` | NotificationBell in app bar |
| E31 | Notification item | EXISTS | -- | `lib/features/notifications/ui/` | Notification list items in notifications screen |
| E32 | Notification preferences | EXISTS | -- | `lib/features/notifications/ui/notification_preferences_screen.dart` | Preferences screen |
| E33 | Telegram wizard | **MISSING** | Minor | -- | No Telegram wizard found. Grep returned empty. Fix: Add Telegram notification setup wizard |

### Backup

| # | Feature | Status | Severity | Flutter Reference | Notes |
|---|---------|--------|----------|-------------------|-------|
| E34 | Progress banner | **MISSING** | Minor | -- | No backup progress banner found. Fix: Add backup progress indicator |
| E35 | Module selector | **MISSING** | Minor | -- | No backup module selector found |
| E36 | Import config | **MISSING** | Minor | -- | No backup import config found |
| E37 | Schedule card/editor | **MISSING** | Minor | -- | No backup schedule components found |
| E38 | Destination form | **MISSING** | Minor | -- | No backup destination form found |
| E39 | Time picker | EXISTS | -- | Flutter built-in `showTimePicker` | Available via Flutter SDK |

**Sub-section E Coverage:** 19/39 (49%)

---

## Sub-section F: Permission and Subscription Rules (Handoff lines 1036-1046)

| # | Feature | Status | Severity | Flutter Reference | Notes |
|---|---------|--------|----------|-------------------|-------|
| F1 | Item create/edit/delete gated by permissions | EXISTS | -- | `lib/core/permissions/auth_user_permissions.dart` | Permission checks via resource:action strings |
| F2 | Location/tag/member/role/share/notifier/report/tool gated by permissions | EXISTS | -- | `lib/core/permissions/auth_user_permissions.dart` | Permission extension methods for all resource types |
| F3 | Settings nav gated by permission/admin role | EXISTS | -- | `lib/core/routing/module_drawer.dart:19-20` (isSuperuser check) | Admin nav items conditionally shown |
| F4 | Admin section requires auth + subscription + admin middleware | EXISTS | -- | `lib/core/routing/app_router.dart` (redirect logic), `module_drawer.dart:85` | Admin routes check isSuperuser in router redirect |
| F5 | Notifications UI gated by module enabled | EXISTS | -- | `lib/core/routing/navigation_destinations.dart:164` | Notification module in navigation destinations |
| F6 | Module nav/dashboard widgets gated by subscription/module status | EXISTS | -- | `lib/core/routing/navigation_destinations.dart`, `module_drawer.dart` (subscription_guard import) | SubscriptionGuard widget gates module access |
| F7 | Subscription suspended/past-due/warned banners | **MISSING** | Major | -- | No visible banner widgets for subscription status states. SubscriptionGuard exists for gating but no banner UI |

**Sub-section F Coverage:** 6/7 (86%)

---

## Sub-section G: Responsive and Accessibility (Handoff lines 1048-1060)

| # | Feature | Status | Severity | Flutter Reference | Notes |
|---|---------|--------|----------|-------------------|-------|
| G1 | Mobile sidebars for account/settings/admin | EXISTS | -- | `lib/core/routing/adaptive_shell.dart` | AdaptiveShell handles mobile drawer |
| G2 | Desktop sticky sidebars | EXISTS | -- | `lib/core/routing/adaptive_shell.dart` | NavigationRail for desktop breakpoint |
| G3 | Main sidebar collapses to icon rail | EXISTS | -- | `lib/core/routing/adaptive_shell.dart` | Responsive breakpoint switches drawer to rail |
| G4 | Tables have mobile card alternatives or horizontal scroll | EXISTS | -- | `lib/features/items/ui/items_list_screen.dart` | Card/table view toggle |
| G5 | Dialogs keyboard accessible | EXISTS | -- | Flutter AlertDialog/showDialog built-in | Flutter dialogs are keyboard accessible by default |
| G6 | Destructive actions require confirmation | EXISTS | -- | `lib/features/items/ui/widgets/item_delete_dialog.dart`, `tag_delete_dialog.dart`, multiple confirm dialogs | Confirmation pattern used consistently |
| G7 | Long text wraps/truncates | EXISTS | -- | Various screens use Text overflow/maxLines | Standard Flutter text handling |
| G8 | RTL support | EXISTS | -- | `lib/features/items/ui/widgets/attachment_saved_row.dart`, `item_form_fields.dart`, `scanner_screen.dart` | TextDirection handling found in multiple files. Flutter Directionality built-in |
| G9 | Loading states (skeletons/spinners) | EXISTS | -- | `lib/core/widgets/loading_view.dart`, `lib/features/analytics/ui/widgets/analytics_section_shell.dart` (Shimmer) | LoadingView + Shimmer widgets |
| G10 | Empty states provide next action | EXISTS | -- | `lib/core/widgets/empty_state_view.dart` | EmptyStateView reusable widget |

**Sub-section G Coverage:** 10/10 (100%)

---

## Platform Adaptations

| Handoff Feature | Flutter Adaptation | Rationale |
|---|---|---|
| Profile as top-bar popover menu | Profile as bottom-nav tab (branch 5) | Mobile-first pattern; bottom nav preferred over popover |
| Scanner as button-triggered modal | Scanner as full navigation tab (branch 3) | Full-screen scanner better for mobile camera UX |
| Create dropdown in sidebar | QuickCreateFab + QuickCreateSheet | FAB + bottom sheet is standard mobile pattern |
| Keyboard shortcuts (Shift+1/2/3) | KeyboardShortcutsDialog (desktop/web only) | Mobile has no physical keyboard; shortcuts desktop-only |
| Item create as modal dialog | QuickCreateSheet navigates to /items/new form screen | Full form screen better for complex item creation |

---

## Gap Summary

### Critical Gaps (4)

| ID | Feature | Sub-section | Fix Recommendation |
|---|---|---|---|
| C11/E25 | Collection create modal | C, E | Create CollectionCreateSheet with name/description form |
| C12/E26 | Collection join modal | C, E | Create CollectionJoinSheet with invite code input |
| C1 | Subscription blocked modal | C | Create SubscriptionBlockedDialog shown when limits hit |

### Major Gaps (6)

| ID | Feature | Sub-section | Fix Recommendation |
|---|---|---|---|
| A7 | Theme toggle in shell | A | Add ThemeToggle widget to app bar or settings |
| A8 | Help/support links in shell | A | Add help icon/link to app bar or drawer |
| B8 | Subscription status banners (suspended/past-due) | B | Create SubscriptionBanner widget in shell |
| E11 | Location selector combobox | E | Create LocationSelector with search/clear |
| E12 | Item selector combobox | E | Create ItemSelector with async search |
| E22 | Receipt OCR component | E | Implement ReceiptOCR upload + field extraction |
| F7 | Subscription warned/suspended banners | F | Same as B8 |

### Minor Gaps (13)

| ID | Feature | Sub-section | Fix Recommendation |
|---|---|---|---|
| B1 | Sidebar greeting | B | Add greeting text to drawer header |
| C3 | Outdated app modal | C | Add version check + update prompt dialog |
| E1 | Base container/page wrapper | E | Extract common Scaffold wrapper |
| E8 | Markdown renderer | E | Add flutter_markdown package |
| E9 | Drop zone (drag-drop) | E | Add DragTarget for attachment uploads |
| E14 | Template selector combobox | E | Create TemplateSelector with search |
| E20 | Image dialog (preview/delete) | E | Create ImagePreviewDialog |
| E24 | Duplicate settings dialog | E | Add DuplicateOptionsDialog |
| E33 | Telegram wizard | E | Add Telegram notification setup flow |
| E34-E38 | Backup components (5 items) | E | Implement backup progress/schedule/destination UI |

---

## Overall Coverage

| Sub-section | Exists | Total | Percentage |
|---|---|---|---|
| A: App Shell Layout | 7 | 10 | 70% |
| B: Sidebar | 5.5 | 8 | 69% |
| C: Global Modals/Dialogs | 8 | 13 | 62% |
| D: Keyboard/Action | 4 | 4 | 100% |
| E: Reusable Components | 19 | 39 | 49% |
| F: Permissions/Subscription | 6 | 7 | 86% |
| G: Responsive/Accessibility | 10 | 10 | 100% |

**Coverage: 59.5/91 (65%)**

The weakest area is Reusable Components (49%), driven by missing backup components, selector comboboxes, and specialized dialogs. Permission gating (86%) and responsive behavior (100%) are strong. Shell layout gaps are primarily cosmetic (theme toggle, help links) except for the critical missing collection create/join modals and subscription banners.
