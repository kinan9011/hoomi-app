---
phase: 1
plan: 01-04-add-foundation-widgets
type: execute
wave: 4
depends_on:
  - 01-03-refine-theme-tokens
  - 01-05-extend-localization
files_modified:
  - lib/core/widgets/loading_view.dart
  - lib/core/widgets/error_view.dart
  - lib/core/widgets/empty_state_view.dart
  - lib/core/widgets/hoomi_card.dart
  - lib/core/app.dart
autonomous: true
requirements:
  - FOUND-05
  - DSGN-03
  - DSGN-04
  - L10N-01
---

<objective>
Create the minimal shared widget primitives required for Phase 1 and use them in the placeholder app shell without introducing later product screens.
</objective>

<requirements_addressed>
FOUND-05, DSGN-03, DSGN-04, L10N-01
</requirements_addressed>

<must_haves>
<truths>
- D-07: `HoomiCard` defaults to the elevated card style from the design reference.
- D-10: `LoadingView` is a centered spinner with optional localized message.
- D-11: `ErrorView` takes required localized message and optional retry callback.
- D-12: `EmptyStateView` exposes icon, title, optional subtitle, and optional action.
- D-13: `HoomiCard` supports child, style, padding, and optional tap handling only.
- UI-SPEC: `HoomiCard` defaults to elevated, uses 8px radius, and does not nest cards.
</truths>
</must_haves>

<threat_model>
<assets>
- localization boundary
- accessibility semantics
- reusable widget API stability
</assets>
<threats>
- MEDIUM: Hardcoded strings inside widgets would violate localization requirements.
- MEDIUM: GestureDetector-only cards would miss Material ink feedback.
</threats>
<mitigations>
- Widgets accept caller-provided strings and labels.
- Tappable cards use `Material` and `InkWell`.
- Loading semantics are supplied when no visible message exists.
</mitigations>
</threat_model>

<tasks>
<task id="01" type="execute">
<title>Create LoadingView, ErrorView, and EmptyStateView</title>
<read_first>
- `lib/core/theme/hoomi_spacing.dart`
- `lib/core/theme/hoomi_colors.dart`
- `.planning/phases/01-project-setup-and-design-system/01-UI-SPEC.md`
- `lib/l10n/app_localizations.dart`
</read_first>
<action>
Create `lib/core/widgets/loading_view.dart` with `class LoadingView extends StatelessWidget`, constructor `const LoadingView({super.key, this.message, this.semanticsLabel});`, fields `String? message` and `String? semanticsLabel`, centered spinner, optional body text below with `HoomiSpacing.md`, and `Semantics(label: semanticsLabel ?? message)`.

Create `lib/core/widgets/error_view.dart` with constructor `const ErrorView({super.key, required this.message, this.onRetry, this.retryLabel});`, fields `message`, `onRetry`, `retryLabel`, danger icon, centered message, and optional `FilledButton.icon`. Do not hardcode `Retry`; only render the button when both `onRetry` and `retryLabel` are non-null.

Create `lib/core/widgets/empty_state_view.dart` with constructor accepting required `IconData icon`, required `String title`, optional `String subtitle`, and optional `Widget action`.
</action>
<acceptance_criteria>
- `test -f lib/core/widgets/loading_view.dart` exits 0.
- `test -f lib/core/widgets/error_view.dart` exits 0.
- `test -f lib/core/widgets/empty_state_view.dart` exits 0.
- `grep -q "semanticsLabel" lib/core/widgets/loading_view.dart` exits 0.
- `grep -q "required this.message" lib/core/widgets/error_view.dart` exits 0.
- `grep -q "retryLabel" lib/core/widgets/error_view.dart` exits 0.
- `grep -q "required this.icon" lib/core/widgets/empty_state_view.dart` exits 0.
- `! grep -q "Text('Retry')" lib/core/widgets/error_view.dart` exits 0.
</acceptance_criteria>
</task>

<task id="02" type="execute">
<title>Create HoomiCard</title>
<read_first>
- `lib/core/theme/hoomi_spacing.dart`
- `lib/core/theme/hoomi_shadows.dart`
- `.planning/phases/01-project-setup-and-design-system/01-UI-SPEC.md`
</read_first>
<action>
Create `lib/core/widgets/hoomi_card.dart` with:

```dart
enum HoomiCardStyle { flat, outlined, elevated }
```

Create `class HoomiCard extends StatelessWidget` with constructor `const HoomiCard({super.key, required this.child, this.style = HoomiCardStyle.elevated, this.padding, this.onTap});`.

The widget must use 8px radius via `HoomiSpacing.radiusMd`, default padding `EdgeInsets.all(HoomiSpacing.md)`, styles `flat`, `outlined`, `elevated`, and `Material` plus `InkWell` when `onTap` is provided.
</action>
<acceptance_criteria>
- `test -f lib/core/widgets/hoomi_card.dart` exits 0.
- `grep -q "enum HoomiCardStyle" lib/core/widgets/hoomi_card.dart` exits 0.
- `grep -q "this.style = HoomiCardStyle.elevated" lib/core/widgets/hoomi_card.dart` exits 0.
- `grep -q "HoomiSpacing.radiusMd" lib/core/widgets/hoomi_card.dart` exits 0.
- `grep -q "InkWell" lib/core/widgets/hoomi_card.dart` exits 0.
- `grep -q "HoomiShadows.md" lib/core/widgets/hoomi_card.dart` exits 0.
</acceptance_criteria>
</task>

<task id="03" type="execute">
<title>Use foundation widgets in placeholder shell</title>
<read_first>
- `lib/core/app.dart`
- `lib/core/widgets/empty_state_view.dart`
- `lib/core/widgets/hoomi_card.dart`
- `lib/l10n/app_localizations.dart`
</read_first>
<action>
Update `lib/core/app.dart` so the home `Scaffold` body uses `HoomiCard` wrapping `EmptyStateView`. The placeholder must read `AppLocalizations.of(context)!.setupCompleteTitle` and `AppLocalizations.of(context)!.setupCompleteBody`. It may use `Icons.check_circle_outline` as the icon.
</action>
<acceptance_criteria>
- `grep -q "HoomiCard" lib/core/app.dart` exits 0.
- `grep -q "EmptyStateView" lib/core/app.dart` exits 0.
- `grep -q "setupCompleteTitle" lib/core/app.dart` exits 0.
- `grep -q "setupCompleteBody" lib/core/app.dart` exits 0.
- `! grep -q "Phase 1 Setup Complete" lib/core/app.dart` exits 0.
</acceptance_criteria>
</task>
</tasks>

<verification>
- `flutter analyze --no-fatal-infos`
- `test -f lib/core/widgets/loading_view.dart`
- `test -f lib/core/widgets/error_view.dart`
- `test -f lib/core/widgets/empty_state_view.dart`
- `test -f lib/core/widgets/hoomi_card.dart`
</verification>

<success_criteria>
- Required foundation widgets exist with minimal APIs.
- Widgets do not own localized copy.
- Placeholder app uses the new primitives without adding product screens.
</success_criteria>
