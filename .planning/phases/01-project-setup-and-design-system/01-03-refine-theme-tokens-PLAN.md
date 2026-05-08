---
phase: 1
plan: 01-03-refine-theme-tokens
type: execute
wave: 3
depends_on:
  - 01-01-clean-project-structure
files_modified:
  - lib/core/theme/app_theme.dart
  - lib/core/theme/hoomi_colors.dart
  - lib/core/theme/hoomi_spacing.dart
  - lib/core/theme/hoomi_typography.dart
  - lib/core/theme/hoomi_shadows.dart
autonomous: true
requirements:
  - DSGN-01
  - DSGN-02
  - DSGN-03
  - DSGN-04
---

<objective>
Refine the moved theme foundation into the approved Hoomi Material 3 design tokens: Terracotta accent, semantic status colors, density presets, card shadows, and Plus Jakarta Sans typography.
</objective>

<requirements_addressed>
DSGN-01, DSGN-02, DSGN-03, DSGN-04
</requirements_addressed>

<must_haves>
<truths>
- D-06: Use Terracotta as the default Hoomi brand accent.
- D-08: Define compact, comfortable, and cozy density tokens, but do not add runtime density settings.
- D-09: Approximate OKLCH values into stable Flutter `Color` constants.
- UI-SPEC: default card radius is 8px.
- UI-SPEC: use Plus Jakarta Sans via `google_fonts`.
</truths>
</must_haves>

<threat_model>
<assets>
- visual identity
- accessibility contrast
- design token consistency
</assets>
<threats>
- MEDIUM: Existing blue-first theme can leak into Phase 1 if seed colors are not changed.
- MEDIUM: Raw 10/14/18 density values from `tokens.jsx` conflict with the approved UI-SPEC spacing scale.
</threats>
<mitigations>
- Replace blue seed with `0xFFB86B45`.
- Encode density as compact `sm`, comfortable `md`, cozy `lg` plus list heights 56/64/72.
- Use semantic colors from UI-SPEC exactly.
</mitigations>
</threat_model>

<tasks>
<task id="01" type="execute">
<title>Update HoomiColors semantic and brand tokens</title>
<read_first>
- `lib/core/theme/hoomi_colors.dart`
- `.planning/phases/01-project-setup-and-design-system/01-UI-SPEC.md`
- `/home/kinan/Other/Develope/Design/hoomi app/project/tokens.jsx`
</read_first>
<action>
In `HoomiColors`, add fields for `success`, `successContainer`, `warning`, `warningContainer`, `danger`, `dangerContainer`, `info`, and `infoContainer`. Update the constructor, `copyWith`, and `lerp`.

Set light tokens to:
- `primary: Color(0xFFB86B45)`
- `primaryContainer: Color(0xFFF2DED2)`
- `surface: Color(0xFFFBFAF6)`
- `surfaceVariant: Color(0xFFF3F1EC)`
- `success: Color(0xFF2E7D32)`
- `successContainer: Color(0xFFE8F5E9)`
- `warning: Color(0xFFF9A825)`
- `warningContainer: Color(0xFFFFF8E1)`
- `danger: Color(0xFFC62828)`
- `dangerContainer: Color(0xFFFFEBEE)`
- `info: Color(0xFF1565C0)`
- `infoContainer: Color(0xFFE3F2FD)`

Set dark tokens to warm near-black surfaces and visible status colors:
- `primary: Color(0xFFD9946F)`
- `primaryContainer: Color(0xFF5C3323)`
- `surface: Color(0xFF24211D)`
- `surfaceVariant: Color(0xFF332F29)`
- `success: Color(0xFF81C784)`
- `successContainer: Color(0xFF1B5E20)`
- `warning: Color(0xFFFFD54F)`
- `warningContainer: Color(0xFF5D4037)`
- `danger: Color(0xFFEF9A9A)`
- `dangerContainer: Color(0xFF8C1D18)`
- `info: Color(0xFF64B5F6)`
- `infoContainer: Color(0xFF0D47A1)`
</action>
<acceptance_criteria>
- `grep -q "0xFFB86B45" lib/core/theme/hoomi_colors.dart` exits 0.
- `grep -q "final Color success;" lib/core/theme/hoomi_colors.dart` exits 0.
- `grep -q "final Color warning;" lib/core/theme/hoomi_colors.dart` exits 0.
- `grep -q "final Color danger;" lib/core/theme/hoomi_colors.dart` exits 0.
- `grep -q "final Color info;" lib/core/theme/hoomi_colors.dart` exits 0.
- `grep -q "0xFFFBFAF6" lib/core/theme/hoomi_colors.dart` exits 0.
</acceptance_criteria>
</task>

<task id="02" type="execute">
<title>Update AppTheme and typography</title>
<read_first>
- `lib/core/theme/app_theme.dart`
- `lib/core/theme/hoomi_typography.dart`
- `lib/core/theme/hoomi_colors.dart`
- `.planning/phases/01-project-setup-and-design-system/01-UI-SPEC.md`
</read_first>
<action>
Update `AppTheme` to use `seedColor: const Color(0xFFB86B45)` for light and dark themes. Map `colorScheme.error` to `HoomiColors.light.danger` / `HoomiColors.dark.danger`.

Update `HoomiTypography` to use `GoogleFonts.plusJakartaSansTextTheme()`. Phase 1 role sizes must include label 14/600/1.43, body 16/400/1.50, heading 20/600/1.30, and display 28/600/1.20. Custom letter spacing should be `0`.
</action>
<acceptance_criteria>
- `grep -q "0xFFB86B45" lib/core/theme/app_theme.dart` exits 0.
- `grep -q "danger" lib/core/theme/app_theme.dart` exits 0.
- `grep -q "plusJakartaSansTextTheme" lib/core/theme/hoomi_typography.dart` exits 0.
- `! grep -q "GoogleFonts.interTextTheme" lib/core/theme/hoomi_typography.dart` exits 0.
- `grep -q "letterSpacing: 0" lib/core/theme/hoomi_typography.dart` exits 0.
</acceptance_criteria>
</task>

<task id="03" type="execute">
<title>Add density and shadow tokens</title>
<read_first>
- `lib/core/theme/hoomi_spacing.dart`
- `.planning/phases/01-project-setup-and-design-system/01-UI-SPEC.md`
- `/home/kinan/Other/Develope/Design/hoomi app/project/tokens.jsx`
</read_first>
<action>
In `hoomi_spacing.dart`, add:

```dart
enum HoomiDensity { compact, comfortable, cozy }
```

Add an extension where compact uses `padding = HoomiSpacing.sm`, `gap = HoomiSpacing.sm`, `listItemHeight = 56.0`; comfortable uses `md`, `md`, `64.0`; cozy uses `lg`, `lg`, `72.0`.

Create `lib/core/theme/hoomi_shadows.dart` with `HoomiShadows.sm` and `HoomiShadows.md` using warm `Color(0x0A281E14)` and `Color(0x0F281E14)` shadow colors.
</action>
<acceptance_criteria>
- `grep -q "enum HoomiDensity" lib/core/theme/hoomi_spacing.dart` exits 0.
- `grep -q "listItemHeight" lib/core/theme/hoomi_spacing.dart` exits 0.
- `grep -q "56.0" lib/core/theme/hoomi_spacing.dart` exits 0.
- `grep -q "72.0" lib/core/theme/hoomi_spacing.dart` exits 0.
- `test -f lib/core/theme/hoomi_shadows.dart` exits 0.
- `grep -q "0x0F281E14" lib/core/theme/hoomi_shadows.dart` exits 0.
</acceptance_criteria>
</task>
</tasks>

<verification>
- `flutter analyze --no-fatal-infos`
- `grep -q "0xFFB86B45" lib/core/theme/hoomi_colors.dart`
- `grep -q "enum HoomiDensity" lib/core/theme/hoomi_spacing.dart`
- `test -f lib/core/theme/hoomi_shadows.dart`
</verification>

<success_criteria>
- Theme no longer reads as blue-first.
- Semantic status colors exist.
- Density presets and card shadow tokens exist.
- Typography matches the approved Phase 1 UI-SPEC.
</success_criteria>
