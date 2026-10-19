# Wave 2 — Glass Primitives & Shared-Widget Re-skin Implementation Plan

> **For agentic workers:** REQUIRED SUB-SKILL: Use superpowers:subagent-driven-development (recommended) or superpowers:executing-plans to implement this plan task-by-task. Steps use checkbox (`- [ ]`) syntax for tracking. Read `00-overview.md` first.

**Goal:** Build the design's component library as Flutter widgets and re-skin every existing shared widget on top of it, so the entire app (incl. screens no wave redesigns) adopts the glass look while keeping each widget's public API.

**Architecture:** New folder `lib/core/widgets/glass/` (one file per primitive family, barrel `glass.dart`). All primitives read `context.glass` (Wave 1). Existing shared widgets (`EmptyStateView`, `SettingsTile`, `HoomiCard`, …) keep their constructors and delegate to primitives → 150+ call sites restyle for free. The animated blob background is painted once in `MaterialApp.builder`; scaffolds become transparent.

**Tech Stack:** Flutter widgets, `BackdropGroup` + `BackdropFilter.grouped` (one blur pass per screen), `CustomPainter` for blobs/rings.

**Spec:** `hoomi-core.jsx:152-458` (primitives), `hoomi-details1.jsx:39-130` (detail primitives), `hoomi-details2.jsx:1-8` (Ring), `hoomi-screens2.jsx:221-229` (slider), `Hoomi Redesign.html:11-30` (motion + press scale).

## Global Constraints

See `00-overview.md`. Wave-specific:
- Every primitive takes design defaults as constructor defaults (e.g. `HIconButton.size = 44`, `ModIcon.size = 52`).
- Press feedback = scale 0.96 over 150 ms (`.hm-press`), disabled under reduce-motion.
- Radii derive from `glass.radius` exactly as the prototype computes them (e.g. `ModIcon` radius `min(size*0.34, r*size/52)`).

## Review Focus

1. Long lists of `GlassCard` tiles (items grid, wardrobe 60+ tiles) on a mid Android phone: blur must not drop frames → all blurs on a screen share one `BackdropGroup`; `blur == 0` or `cardStyle != glass` skips `BackdropFilter` entirely.
2. `GlassBackground` blobs must not animate when reduce-motion is on, and must not rebuild screens each frame (isolate animation in its own `RepaintBoundary`).
3. Existing widget tests that find widgets by type (`find.byType(Card)`, `ListTile`) inside `SettingsTile`/`HoomiCard` — update finders, never delete the test.
4. Arabic: `HRow` chevron and `HField` clear button mirror; `EditBadge` sits top-start.
5. Text size Largest: `HRow` title must wrap/ellipsis, not overflow the trailing widget.

---

### Task 2.1: Background + scaffold transparency

**Files:**
- Create: `lib/core/widgets/glass/glass_background.dart`
- Modify: `lib/app.dart` (`MaterialApp.router(builder:)` wraps child in `GlassBackground`)
- Modify: `lib/core/theme/app_theme.dart` (`scaffoldBackgroundColor: Colors.transparent`, `canvasColor` = bg for menus)
- Copy: `docs/design/project/assets/hoomi-logo.png` → `assets/branding/hoomi_logo.png` (+ `pubspec.yaml` assets entry)
- Test: `test/core/widgets/glass/glass_background_test.dart`

**Interfaces:**
- Produces: `class GlassBackground extends StatefulWidget { const GlassBackground({super.key, required this.child}); }` — plain/gradient/blobs per `hoomi-core.jsx:156-171`; blob layout switches to desktop set when `width >= 900`; 18 s drift loop (`hmDrift`, `Hoomi Redesign.html:17`) with per-blob `-i*4s` phase.

- [ ] **Step 1: Tests:** `plain style paints a single base colour`; `blobs style paints 4 blobs`; `no ticker runs when disableAnimations is true` (`tester.binding.hasScheduledFrame == false` after pump).
- [ ] **Step 2:** FAIL → **Step 3:** implement (blobs = `DecoratedBox` radial gradients in `Positioned`, animation via one `AnimationController` + `AnimatedBuilder` per blob inside `RepaintBoundary`) → **Step 4:** PASS.

### Task 2.2: Core primitives

**Files (create, all under `lib/core/widgets/glass/`):**
- `glass_card.dart` — `GlassCard`, `GlassList`, `GlassScreen`
- `glass_buttons.dart` — `HButton`, `HIconButton`, `HFab`
- `glass_chips.dart` — `HChip`, `HPill`, `HTone`
- `glass_inputs.dart` — `HField`, `HSeg`, `HSegOption`, `HToggle`, `HSlider`, `HStepper`
- `glass_text.dart` — `SecTitle`, `BigTitle`, `HeroTitle`
- `glass_rows.dart` — `HRow`, `ModIcon`, `HThumb`, `HPlaceholder`
- `glass_data.dart` — `HBar`, `HRing`, `MiniBars`
- `pressable.dart` — `Pressable` (scale .96)
- `glass.dart` — barrel export
- Test: `test/core/widgets/glass/primitives_test.dart`

**Interfaces (produced; later waves use exactly these names):**
```dart
class GlassCard  ({Widget child, EdgeInsetsGeometry padding = const EdgeInsets.all(16), double? radius, VoidCallback? onTap, VoidCallback? onLongPress, double? tintHue /* gradient wash like room/widget cards hoomi-home.jsx:108 */, bool flat = false /* boxShadow none */})
class GlassList  ({required List<Widget> children, EdgeInsetsGeometry padding = const EdgeInsetsDirectional.fromSTEB(14,2,14,2)}) // inserts hair dividers between rows
class GlassScreen({PreferredSizeWidget? top, required List<Widget> children, bool bottomBar = true, ScrollController? controller, Future<void> Function()? onRefresh})
   // phone padding 0/16/(bottomBar?130:40); desk 0/32/56, max width 1120 centred (hoomi-core.jsx:342-350); wraps body in BackdropGroup
enum HButtonKind { primary, tonal, glass, ghost, danger }
class HButton    ({HButtonKind kind = HButtonKind.primary, IconData? icon, String? label, VoidCallback? onPressed, bool small = false, bool full = false})   // 50/40 h, pill (hoomi-core.jsx:178)
class HIconButton({required IconData icon, required String label, VoidCallback? onPressed, bool badge = false, int? badgeCount, bool accent = false, double size = 44})  // (:194)
class HFab       ({IconData icon = Icons.add_rounded, required String label, required VoidCallback onPressed}) // 54 h, accent shadow (hoomi-screens1.jsx:8); position via Scaffold.floatingActionButton with bottom offset = barStyle floating ? 104 : 112 on phone, 32 on desk
enum HTone { ok, warn, danger, info }
class HChip      ({required String label, IconData? icon, bool selected = false, VoidCallback? onTap})   // 40 h (:204)
class HPill      ({required String label, HTone tone = HTone.info, IconData? icon})                       // (:213)
class HField     ({TextEditingController? controller, String? hint, IconData? icon, bool autofocus = false, ValueChanged<String>? onChanged, ValueChanged<String>? onSubmitted, TextInputType? keyboardType})  // 52 h pill, clear button (:252)
class HSegOption<T>({required T value, String? label, IconData? icon})
class HSeg<T>    ({required List<HSegOption<T>> options, required T value, required ValueChanged<T> onChanged})   // (:239)
class HToggle    ({required bool value, required ValueChanged<bool> onChanged, required String semanticLabel})  // 54×32 (:230)
class HSlider    ({required String label, required double value, required double min, required double max, double? step, String Function(double)? format, required ValueChanged<double> onChanged}) // (hoomi-screens2.jsx:221)
class HStepper   ({required num value, num min = 1, required ValueChanged<num> onChanged, String? unit, String decLabel, String incLabel}) // pill with ± (hoomi-screens1.jsx:151)
class SecTitle   ({required String title, String? actionLabel, VoidCallback? onAction})  // 18/800, margin 26/4/12 (:263)
class BigTitle   ({required String title, String? subtitle, HoomiModule? module})        // ModIcon 48 + 30/800 (:273) — module param typed after Wave 3; until then take `Widget? leading`
class HeroTitle  ({required String title, String? subtitle, List<Widget>? chips})          // hoomi-details1.jsx:50
class HRow       ({Widget? leading, required Widget title, Widget? subtitle, Widget? trailing, VoidCallback? onTap, bool divider = false})  // min h 56, gap 14 (:286)
class ModIcon    ({double hue, IconData icon, double size = 52})  + named ctor ModIcon.module(HoomiModule m, {double size}) added in Wave 3   // gradient 150° oklch(.8 .13 h)→(.6 .17 h) (:219)
class HThumb     ({required IconData icon, required double hue, double size = 52})       // (:300)
class HPlaceholder({required String label, double height = 200, double? radius})         // striped (:306)
class HBar       ({required double value, double? hue, double height = 10})              // >1 = danger (:313)
class HRing      ({required double value, double size = 170, Color? color, required Widget child}) // hoomi-details2.jsx:1
class MiniBars   ({required List<double> values, required List<String> labels, required double hue, double height = 80, bool showValues = false}) // last bar highlighted (hoomi-screens3.jsx:172)
```

- [ ] **Step 1: Failing tests** (one `testWidgets` per primitive, themed via `AppTheme.buildTheme`): `HButton small is 40 high and full stretches`; `HIconButton exposes tooltip/semantics label and shows badge dot`; `HChip selected uses accent fill`; `HPill danger uses danger tone`; `HField clear button empties text`; `HSeg calls onChanged with tapped value`; `HToggle semantics is a switch with checked state`; `HStepper does not go below min`; `HRow tap fires and divider draws hair top border`; `HBar over 1 paints danger colour`; `GlassList inserts n-1 dividers`; `GlassScreen centres content at max 1120 on 1440 width`; `GlassCard skips BackdropFilter when cardStyle is solid`.
- [ ] **Step 2:** FAIL → **Step 3:** implement → **Step 4:** PASS.

### Task 2.3: Overlay primitives (sheet, toast, detail building blocks)

**Files:**
- Create: `lib/core/widgets/glass/glass_sheet.dart`, `glass_toast.dart`, `glass_detail.dart`
- Test: `test/core/widgets/glass/overlays_test.dart`

**Interfaces:**
```dart
Future<T?> showGlassSheet<T>(BuildContext context, {required String title, required WidgetBuilder builder, bool tall = false});
   // compact/medium: modal bottom sheet, handle, title row (21/800) + close HIconButton 40, maxHeight 84% (tall: 90%, minHeight 70%) (hoomi-core.jsx:400-412)
   // expanded: centred dialog 560 wide, maxHeight 82%, radius r+6 (:388-399); scrim glass.scrim
void showHToast(BuildContext context, String message, {IconData icon = Icons.check_circle_rounded});   // SnackBar pill, 2200 ms (:455)
class HeroBox   ({required double hue, IconData? icon, double height = 200, Widget? child, String? photoLabel, VoidCallback? onPhoto})  // hoomi-details1.jsx:39 (child = real photo when present)
class HBanner   ({HTone tone = HTone.info, required IconData icon, required String title, String? subtitle, String? actionLabel, VoidCallback? onAction})  // :61
class HAction   ({required String label, required IconData icon, required VoidCallback onTap})
class HActions  ({required List<HAction> actions})        // 54 px accentSoft circles (:75)
class HFact     ({required String label, required String? value, required IconData icon})
class HFacts    ({required List<HFact> facts})            // 2-col grid (:88)
class HHistoryRow({required IconData icon, required String title, String? subtitle, Widget? trailing})
class HHistory  ({required List<HHistoryRow> rows})       // (:102)
class HSteps    ({required List<String> steps})           // numbered (:107)
class DetailLayout({required Widget hero, required List<Widget> body})   // desk: 400 px hero column + body, gap 32 (:121)
class DetailScreen({required DetailLayout child, List<Widget>? actions})  // back top bar + overflow (:127)
```
- [ ] **Step 1: Tests:** `showGlassSheet is a bottom sheet under 600 width and a dialog at 1200`; `sheet close button pops`; `showHToast shows message`; `HFacts renders "—" for null value`; `DetailLayout is two columns at 1440 and one column at 400`.
- [ ] **Step 2–4:** FAIL → implement → PASS.

### Task 2.4: Re-skin existing shared widgets (API unchanged)

**Files (modify):** `lib/core/widgets/empty_state_view.dart`, `error_view.dart`, `loading_view.dart`, `section_header.dart`, `settings_card.dart`, `settings_tile.dart`, `hoomi_card.dart`, `meta_chip.dart` (+ `HoomiStatusPill` wherever defined), `quick_action_card.dart`, `confirm_delete_sheet.dart`, `inline_error_banner.dart`, `one_ui.dart` (all `HoomiOneUi*` helpers), `responsive_scaffold.dart`, `hoomi_mark.dart`, `filter_controls.dart`, `shimmer_box.dart`.
**Test:** existing tests under `test/core/widgets/` must pass (update type finders only); add `test/core/widgets/reskin_test.dart`.

Mapping (keep constructors; change build):
- `EmptyStateView` → `GlassCard` centred: icon 40 accentText, title 17/800, subtitle 14.5 inkSoft, optional `HButton(full)` + optional ghost secondary (`GenericModule` `hoomi-screens2.jsx:341`).
- `ErrorView` → same card, icon `error_rounded` danger, "Retry" `HButton(icon: refresh)`.
- `LoadingView` → accent `CircularProgressIndicator` (unchanged layout); `ShimmerBox` base colour = `glass.field`.
- `SectionHeader` → `SecTitle` (sentence case, no uppercase/letter-spacing; same `actionLabel/onAction`).
- `SettingsCard` → `GlassList`; `SettingsTile` → `HRow` with 40 px accentSoft r12 leading icon, chevron trailing, destructive = danger tone text/icon (`MoreScreen` rows `hoomi-screens2.jsx:319`).
- `HoomiCard` → `GlassCard` (style param maps to cardStyle override; density padding preserved).
- `HoomiMetaChip`/`HoomiStatusPill` → `HPill` look (coloured → nearest `HTone` by semantic, neutral → field + hair).
- `QuickActionCard` → `GlassCard` with `ModIcon`-style tile.
- `ConfirmDeleteSheet` → `showGlassSheet` + `HButton.danger(full)` + `HButton.glass(full, "Keep")`.
- `InlineErrorBanner` → `HBanner(tone: danger)`; Retry = banner action.
- `HoomiOneUiViewingHeader` → `BigTitle`; `HoomiOneUiFocusBlock` → `GlassCard(radius: glass.radius)`; `HoomiOneUiFormSection` → `SecTitle` + `GlassCard`; `HoomiOneUiSubmitBar` → glass Cancel + primary Submit `HButton`s; One UI Roboto styles → theme text styles.
- `ResponsiveScaffold` → transparent, padding 16 phone / 32 desk, max width 1120 (detail 1180 → 1120 for consistency).
- `HoomiMark` → `Image.asset('assets/branding/hoomi_logo.png')` on white/`oklch(1 0 0/.08)` rounded square (`hoomi-core.jsx:431`).
- `HoomiFilterButton` → `HButton.tonal(small, icon: tune)` + count badge; `HoomiViewToggle` → `HSeg` with list/grid icons (`hoomi-screens1.jsx:34`).

- [ ] **Step 1:** Write `reskin_test.dart`: `SettingsTile renders an HRow with chevron`; `EmptyStateView action is an HButton`; `SectionHeader text is not uppercased`; `ConfirmDeleteSheet confirm returns true`.
- [ ] **Step 2:** FAIL → **Step 3:** implement mapping → **Step 4:** `flutter test -j 2 test/core test/features` → ≤ baseline failures.

### Task 2.5: Debug gallery

**Files:**
- Create: `lib/core/widgets/glass/glass_gallery_screen.dart`
- Modify: `lib/core/routing/standalone_routes.dart` (route `/dev/glass`, only registered when `kDebugMode`)

- [ ] **Step 1:** Screen shows every primitive in both sizes/kinds plus an inline mini Look & feel (hue slider, dark toggle, card style seg, text size seg) so each later wave can eyeball tokens.
- [ ] **Step 2:** `flutter test test/routing/` passes (standalone route registered).

### Task 2.6: Wave exit

- [ ] Wave exit checklist (`00-overview.md`). Commit `feat(redesign): wave 2 — glass primitives & shared re-skin`.

**Smoke script:** whole app shows drifting blobs behind content; settings screens show glass rounded groups with 40 px tinted icons; empty/error states are glass cards; delete confirmation is a glass sheet (phone) / centred dialog (desktop); `/dev/glass` renders all primitives; reduce-motion (Android "Remove animations") stops blobs.
