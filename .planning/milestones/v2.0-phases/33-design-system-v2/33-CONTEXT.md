# Phase 33: Design System v2 — Context

**Gathered:** 2026-05-18
**Status:** Ready for planning
**Mode:** Autonomous smart discuss — all 4 grey areas accepted

<domain>
## Phase Boundary

**Goal:** The app has a new token architecture that all subsequent phases consume — accent palettes switch globally, surface layers are visually distinct, typography and spacing match the prototype spec, and shadows adapt to mode.

**Requirements:** DSYS-01, DSYS-02, DSYS-03, DSYS-04, DSYS-05, DSYS-06, DSYS-07

**Success Criteria:**
1. Switching accent palette immediately repaints with terracotta/forest/indigo/graphite/tan color set across buttons, FAB, chips, and active nav items
2. Page background, sticky headers, cards, and alt-surface areas are visually distinct layers (bg vs bgRaised vs surface vs surfaceAlt)
3. Body text, section titles, display titles, value figures, labels, and muted/placeholder text render at spec weight/size using Plus Jakarta Sans
4. Switching density (compact/comfortable/cozy) repaints row padding and card padding throughout list screens without restart
5. Cards render flat/outlined/elevated per user preference; shadows darker in light mode and near-invisible in dark mode; inkMuted renders correctly for placeholder/disabled/timestamp text

**Scope — what Phase 33 touches:**
- `lib/core/theme/hoomi_colors.dart` — full v2 token rewrite
- `lib/core/theme/hoomi_shadows.dart` — mode-aware shadows
- `lib/core/theme/hoomi_typography.dart` — fontShift + semantic fields
- `lib/core/theme/hoomi_spacing.dart` — density tokens with fontShift
- `lib/core/theme/app_theme.dart` — dynamic buildTheme(accent, mode, cardStyle, density)
- `lib/core/widgets/hoomi_card.dart` — consume new HoomiColors v2 tokens
- `lib/features/settings/data/appearance_notifier.dart` — NEW: AppearanceNotifier
- `lib/core/app.dart` — wire dynamic theme from AppearanceNotifier

**Scope — what Phase 33 defers:**
- AppearanceScreen UI (Phase 34)
- Feature screen token migration (Phases 35-40)
- Feature code compiles as-is (feature widgets use colorScheme.primary / Material tokens, not HoomiColors directly)

</domain>

<decisions>
## Implementation Decisions

### Token Vocabulary & File Structure
- **Replace** HoomiColors fields with v2 names in-place: `bg`, `bgRaised`, `surface`, `surfaceAlt`, `ink`, `inkSoft`, `inkMuted`, `hairline`, `hairlineSoft`, `accent`, `accentSoft`, `accentInk`, `accentDeep`, `success`, `warning`, `danger`, `info`, `shadow` (String, CSS-compatible), `shadowSm`
- **Add** `HoomiAccentPalette` enum (terracotta/forest/indigo/graphite/tan) to `hoomi_colors.dart` — no separate file
- **No** backward aliases — clean break; feature code uses Material colorScheme, not HoomiColors directly

### Accent Palette State Management
- **Single** `AppearanceNotifier` StateNotifier holding `{accentPalette: HoomiAccentPalette, density: HoomiDensity, cardStyle: HoomiCardStyle, themeMode: ThemeMode}` — consolidates all appearance prefs in one notifier
- **Storage:** SharedPreferences via existing `appPreferencesStoreProvider` pattern (string serialization per existing ThemeModeNotifier conventions)
- **`app.dart`:** reads `ref.watch(appearanceNotifierProvider)` to get full appearance state, passes to `AppTheme.buildTheme()` — no separate DensityScope InheritedWidget
- **ThemeModeNotifier** replaced by AppearanceNotifier (themeMode field moves there)

### Migration Scope
- HoomiCard updated in Phase 33 — it's in core/widgets, used everywhere, must use new token names
- HoomiShadows updated to mode-aware in Phase 33 (darker in light, near-invisible in dark)
- All feature screens deferred to Phases 35-40

### Typography & Density Integration
- **fontShift** applied at theme-build time — theme rebuilds when density changes (reactive via AppearanceNotifier)
- **Semantic fields** added to HoomiTypography extension: `displayTitle`, `valueFigure`, `labelStrong`, `mutedText` (typed TextStyle)
- **Density accessed** via `ref.watch(appearanceNotifierProvider).density` — no separate provider

</decisions>

<code_context>
## Existing Code Insights

**Reusable assets:**
- `ThemeModeNotifier` + `appPreferencesStoreProvider` — exact pattern to follow for AppearanceNotifier
- `HoomiCard` with `HoomiCardStyle` enum — already has flat/outlined/elevated; just needs color token updates
- `HoomiDensity` enum exists in `hoomi_spacing.dart` with compact/comfortable/cozy — extend with `fontShift`
- `HoomiTypography` ThemeExtension — extend with semantic fields

**Established patterns:**
- StateNotifier + SharedPreferences for persistent app preferences
- ThemeExtension for custom token types (HoomiColors, HoomiTypography)
- `AppTheme.lightTheme` / `AppTheme.darkTheme` static getters — replace with `AppTheme.buildTheme(AppearanceState)`

**Integration points:**
- `app.dart` `build()` method: replace `AppTheme.lightTheme` with computed ThemeData
- `themeModeNotifierProvider` references across codebase — merge into AppearanceNotifier, keep `themeModeNotifierProvider` as forwarding alias for backward compat
- `HoomiColors.light` / `HoomiColors.dark` static consts — replaced by dynamic per-accent themes

**Design token source:** `docs/design/project/tokens.jsx`
- 5 accent palettes: terracotta (base oklch 0.65 0.14 38), forest (0.55 0.10 160), indigo (0.55 0.13 275), graphite (0.30 0.02 60), tan (0.58 0.09 65)
- Light bg: oklch(0.985 0.006 60), bgRaised: oklch(0.995 0.004 60), surface: white, surfaceAlt: oklch(0.965 0.008 60)
- Dark bg: oklch(0.18 0.008 50), bgRaised: oklch(0.22 0.01 50), surface: oklch(0.24 0.012 50), surfaceAlt: oklch(0.27 0.013 50)
- Density: compact {rowPad:10, cardPad:12, gap:10, listH:56, fontShift:-1}, comfortable {14,16,14,64,0}, cozy {18,20,18,72,+1}

</code_context>

<specifics>
## Specific Ideas

- `AppearanceNotifier` persists all 4 fields: `accentPalette`, `density`, `cardStyle`, `themeMode` under distinct SharedPreferences keys
- `AppTheme.buildTheme({required AppearanceState state, required Brightness brightness})` replaces static getters — computes ColorScheme from accent palette OKLCH values + v2 token names
- OKLCH colors need conversion to Flutter `Color` — implement `oklchToColor(L, C, H)` utility in `hoomi_colors.dart`
- `themeModeNotifierProvider` kept as `Provider<ThemeMode>` alias: `ref.watch(appearanceNotifierProvider).themeMode` for backward compat
- HoomiCard: replace `theme.colorScheme.surfaceContainerLow` → `colors.surfaceAlt`, `theme.colorScheme.surface` → `colors.surface`, `theme.colorScheme.outlineVariant` → `colors.hairline`
- Shadow strings from design tokens need BoxShadow conversion — keep HoomiShadows as static BoxShadow lists but add `lightSm`, `lightMd`, `darkSm`, `darkMd` variants

</specifics>

<deferred>
## Deferred Ideas

- AppearanceScreen UI (deferred to Phase 34)
- Per-feature token migration (deferred to Phases 35-40)
- Dynamic font loading beyond google_fonts (not needed)

</deferred>
