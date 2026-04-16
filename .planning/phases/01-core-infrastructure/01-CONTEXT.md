# Phase 1: Core Infrastructure Context

## Decisions
- **Design Tokens Strategy**: Implement a strict custom `ThemeExtension` (`HoomiColors`, `HoomiSpacing`, etc.) instead of relying purely on default Material 3 tokens. This ensures a rigid, perfectly consistent premium feel across all platforms.
- **UI Error Presentation**: Use Bottom Snackbars/Toasts to display transient or unexpected API errors globally. This provides a clean, non-intrusive presentation that auto-dismisses without breaking the user flow.
- **Loading States**: Display skeletal loading screens that match the layout being fetched, instead of standard circular progress spinners. This makes the app feel faster and highly polished.
- **Empty States**: Use clean, minimalistic text (optionally with subtle/faded icons) for empty states across the app, avoiding heavily illustrated placeholders for a sleeker, utility-focused look.

## Scope Focus
- This phase focuses exclusively on the foundational scaffolding: defining the custom theme system, building the auth/error interceptors for the generated API client base, establishing layout breakpoints, and shipping the reusable state views (`LoadingView`, `EmptyStateView`).

## Canonical Refs
- `.planning/ROADMAP.md` (Phase 01)
- `.planning/REQUIREMENTS.md` (CORE-01 through CORE-06)
- `lib/src/theme/app_theme.dart` (target for the custom `ThemeExtension`)
