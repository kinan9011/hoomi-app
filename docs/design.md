---
name: Samsung One UI
design_system_name: Samsung One UI
slug: samsung-one-ui
language: en
document_type: ai-agent-design-contract
status: source-grounded
generated_date: "2026-07-27"
normative_source:
  file: oneui_design_guide_eng.pdf
  publisher: Samsung Electronics
  organization: Mobile UX Center, Mobile Communications Business
  edition_metadata: "PDF created 2019-10-29"
supplemental_sources:
  - samsung-one-ui.md
  - light.html
  - dark.html
source_precedence:
  1: official One UI Design Guidelines PDF
  2: verified product requirements and platform accessibility requirements
  3: attached modern One UI supplemental material
  4: preview-derived or inferred values, only when explicitly marked
target_platforms:
  - Android phone
  - foldable phone
  - tablet
  - Samsung DeX
  - responsive Flutter desktop and web windows
units:
  layout: dp
  typography: sp
---

# Samsung One UI Design System

This file is an implementation contract for human designers and AI coding agents.

The **official Samsung One UI Design Guidelines PDF is normative**. Rules in the official section must be followed unless a product requirement makes them impossible. The modern supplement at the end is non-normative and must never override the official rules.

The official guide covers:

- architecture;
- components;
- visual design;
- motion and interaction;
- auditory design;
- accessibility.

## 0. Agent Contract

Before creating or modifying UI:

1. Read this file completely.
2. Preserve existing business logic, routes, state-management contracts, controllers, providers, models, APIs, and persistence behavior.
3. Follow the source-precedence order in the front matter.
4. Build from a compact phone layout first, then adapt deliberately to foldables, tablets, landscape, split view, DeX, desktop, and web windows.
5. Use the official quantitative rules before inferred tokens.
6. Never replace One UI behavior with default Material behavior when this file specifies a different behavior.
7. Do not invent unsupported Samsung tokens, dimensions, motion durations, or component behavior.
8. Mark any project-specific extension separately from official One UI behavior.
9. Keep visible text, semantic labels, tooltips, errors, status messages, and spoken descriptions localized.
10. Verify light theme, dark theme, large text, screen readers, keyboard input, pointer input, RTL, and reduced-motion behavior.

## 1. Source Authority and Conflict Resolution

### 1.1 Normative rules

The following are normative because they come directly from the official PDF:

- Viewing Area and Interaction Area;
- focus blocks;
- theme and dark-mode behavior;
- responsive support for phone, foldable, tablet, multi-window, and DeX;
- minimum 24 dp side margins and safe areas;
- component behavior;
- official color categories and baseline values;
- official Roboto typography scale;
- thumbnail radii;
- motion principles;
- auditory-design principles;
- accessibility requirements and checklist.

### 1.2 Supplemental rules

The attached modern markdown and HTML previews contain newer or inferred patterns such as:

- Now Bar;
- Now Brief;
- modern squircle treatment;
- frosted surfaces;
- OKLCH preview palettes;
- inferred spacing, radius, elevation, and easing tokens.

These may be used only when:

- they do not conflict with the official guide;
- they are appropriate to the product;
- they are implemented as semantic tokens;
- they remain accessible;
- they are identified as supplemental rather than official.

### 1.3 Hard conflict rule

When sources conflict, use the official PDF.

Examples:

- Use **at least 24 dp side margins** for safe touch layouts, not a preview-derived 16 px page margin.
- Use the official typography scale as the baseline. Do not use 10-12 sp UI text merely because a web preview does.
- Place action-required dialogs at the bottom, not in a generic centered modal.
- Do not mix flat and contained button systems on the same screen.
- Use the official thumbnail radius rules before an inferred generic radius scale.

# Part I - Official One UI Design Guidelines

## 2. Overview

One UI is intended to:

- make Samsung-device applications easier to learn;
- provide a consistent experience with other applications on the device;
- provide a unified experience across multiple mobile-device types;
- optimize the interface for each device without forcing the user to relearn the platform.

The structure, hierarchy, and interaction of the main screens and components must remain compatible with Android design principles.

## 3. Architecture

### 3.1 Viewing Area and Interaction Area

Divide handheld screens according to comfortable finger reach.

**Viewing Area**

Place content that does not require frequent interaction, including:

- app or page title;
- context;
- summary;
- status;
- supporting content;
- visual orientation.

**Interaction Area**

Place frequently used controls, including:

- function buttons;
- navigation buttons and tabs;
- high-priority actions;
- controls requiring direct manipulation;
- dialogs requiring user action.

Do not interpret this as a rigid 50/50 split. It is a reachability and hierarchy rule.

### 3.2 Focus blocks

Use a focus block to emphasize important content.

A focus block:

- is a card-like container;
- uses large rounded corners;
- contrasts with surrounding blank space;
- may contain text, images, video, lists, or mixed content;
- should direct attention without adding unnecessary visual noise.

Do not turn every section into a focus block. Reserve it for content that requires emphasis or grouping.

### 3.3 Theme

Provide both light and dark experiences.

**Light theme**

- A lighter background can lower overall contrast and improve comfort and text legibility.
- Background color may vary according to the app's character.

**Dark theme**

- Use darker backgrounds, focus blocks, dialogs, content surfaces, and controls.
- Dark mode should reduce glare and eye strain in low-light environments.
- Allow the user to switch dark mode at a desired or scheduled time where the platform supports it.
- A near-black screen can visually merge with a black bezel and reduce boundary interference.

Dark mode is not a simple inversion. Every surface and control must remain legible and appropriately dark.

### 3.4 Responsive UI

Support:

- phone;
- foldable phone;
- tablet;
- multiple aspect ratios;
- portrait and landscape;
- split view and multi-window;
- Samsung DeX;
- different resolutions and window sizes.

The layout must adapt its:

- component arrangement;
- information density;
- content volume;
- layering;
- window behavior;
- orientation behavior.

Large screens should display more useful content, not merely stretch phone controls.

Do not rely only on device names. Base adaptation on available width, height, orientation, safe insets, keyboard state, and window mode.

### 3.5 Margins, keylines, and safe areas

Use a minimum of **24 dp on each side** for layouts containing touch input.

Keep actionable and informational content inside the safe area.

For rounded-corner and edge displays:

- place controls before the curved area begins;
- prevent touch targets from reaching unstable edge zones;
- prevent content from being obscured by rounded corners;
- allow additional side clearance for sparse button layouts such as dialers.

```yaml
official_layout_tokens:
  minimum_side_margin: 24dp
  safe_area_required: true
```

The 24 dp rule is a minimum. Larger margins are allowed on larger screens.

### 3.6 Screen optimization

The interface must remain usable when users change:

- font size;
- screen zoom or magnification;
- screen resolution;
- home-screen grid or density.

Do not assume the default density or font setting.

## 4. Official Quantitative Baseline

### 4.1 Color categories

The guide uses categorized Android theme colors.

| Category | Intended use |
|---|---|
| `primary` | App icons, floating action buttons, input fields, focused items |
| `primaryDark` | App-bar text, text buttons, dialog buttons, no-items text |
| `colorControlActivated` | Checkboxes, radio buttons, switches, activated controls |
| `white` | Light foreground or surface role |
| `black` | Main dark/background role |

```yaml
official_light_palette:
  primary: "#0381FE"
  primaryDark: "#0072DE"
  colorControlActivated: "#3E91FF"
  white: "#FAFAFA"
  black: "#000000"

official_dark_palette:
  primary: "#0381FE"
  primaryDark: "#3E91FF"
  colorControlActivated: "#3E91FF"
  white: "#FAFAFA"
  black: "#080808"
```

These values are a baseline from the official guide. A product palette may vary, but semantic category behavior and accessibility must remain intact.

### 4.2 Color meaning

Use color in a way that matches its meaning and cultural context.

| Color | Typical meanings identified by the guide |
|---|---|
| Red | Warning, danger, prohibition, warmth, intensity, passion |
| Green | Safety, peace, goodness, nature, environment, abundance |
| Blue | Efficiency, intelligence, tranquility |

Do not rely on color alone to communicate state.

### 4.3 Typography

The official guide specifies **Roboto** as the default font.

Use sentence-style capitalization for component text:

- capitalize the first letter;
- keep remaining letters lowercase unless grammar, a proper noun, acronym, or locale requires otherwise;
- do not use all caps for app-bar titles, dialog buttons, tabs, or contained buttons.

```yaml
official_type_scale:
  expandedTitle:
    family: Roboto
    style: Light
    size: 40sp
  dialogTitle:
    family: Roboto
    style: Medium
    size: 20sp
  title:
    family: Roboto
    style: Regular
    size: 19sp
  mainList:
    family: Roboto
    style: Regular
    size: 18sp
  textButton:
    family: Roboto
    style: Regular
    size: 17sp
  bodyDescription:
    family: Roboto
    style: Regular
    size: 16sp
  raisedButton:
    family: Roboto
    style: Regular
    size: 15sp
  subheader:
    family: Roboto
    style: Medium
    size: 14sp
  subList:
    family: Roboto
    style: Regular
    size: 13sp
```

The official guide identifies 13 sp as the smallest recommended UI size for visibility. Do not introduce smaller persistent UI text without a documented exception and accessibility review.

### 4.4 Thumbnail and focus-block radius

Use radius according to grid density and target size.

```yaml
official_thumbnail_radius:
  large_single_or_two_column_target: 26dp
  medium_grid_target: 20dp
  compact_list_thumbnail: 12dp
```

The examples show:

- 26 dp for large focus blocks and large grid thumbnails;
- 20 dp for denser medium grid thumbnails;
- 12 dp for small list thumbnails.

Do not use one radius for every component.

### 4.5 Expandable app-bar dimensions

```yaml
official_expandable_app_bar:
  phone_expanded_height: 39.67% of screen height
  tablet_expanded_height: 18.78% of screen height
  multi_window_foldable_dex_min_height: 580dp
```

These values apply to the guide's expandable app-bar examples. Respect safe areas and window constraints.

### 4.6 Dialog minimum widths

```yaml
official_dialog_widths:
  phone_portrait: 100% of available content width
  phone_landscape: 60% of available width
  tablet_portrait: 60% of available width
  tablet_landscape: 37.5% of available width
```

"Available width" excludes safe-area insets and required margins.

### 4.7 Tablet list widths

```yaml
official_tablet_list_width:
  portrait: 90% of available width
  landscape: 75% of available width
```

Center or align the list consistently within the available layout.

## 5. Components

### 5.1 App bar

An app bar provides information about the current screen and its actions.

It may contain:

- back control;
- title;
- action buttons;
- More options;
- spinner or page filter.

**Title**

The title may be:

- app title;
- page title;
- page filter.

When the title and actions do not fit:

- move lower-priority actions from the far right into More options;
- preserve required actions under localization and large-font settings;
- do not silently remove required actions.

**Action buttons**

- Prefer icons when their meaning is clear.
- Use text when an action cannot be expressed clearly with an icon.
- Keep visible actions limited. The guide recommends three or fewer visible action controls.
- Do not display action buttons when no action is available.

**More options**

- Include options affecting the current app or selected component.
- Toggleable options may use checkboxes.
- Put remaining actions that are not displayed directly into More options.

**Spinner**

- Show the currently selected value in the default state.
- Open a dropdown containing all values when tapped.
- Close the dropdown when the user taps outside it.

### 5.2 Expandable app bar

The expandable app bar has two settled states:

- expanded;
- collapsed.

There is no persistent intermediate state.

**Core behavior**

- Scrolling upward from expanded collapses it.
- Scrolling downward from collapsed expands it.
- Hide the app bar for a true full-screen experience when appropriate.
- Expanded and collapsed titles may differ.
- The expanded state may show additional useful information.

**Form-factor support**

- Phone full-screen portrait: supported.
- Phone full-screen landscape: not supported.
- Tablet portrait and landscape: supported.
- Multi-window, foldable, and DeX: supported in portrait and landscape when screen height is above 580 dp.

**Where it is supported**

First-depth list/grid screens may use it with:

- tabs;
- search;
- a default collapsed state.

Second and later depths should normally open collapsed but remain expandable in:

- list/grid view;
- detail view;
- search view;
- multiselect view.

**Where it is not supported**

Do not use it when:

- the screen is dominated by keyboard-created content, except simple text input;
- media could be cropped or obstructed;
- a controller must fill the whole screen;
- another vertically scrolling component creates nested or conflicting expansion behavior.

**Opening defaults**

- First main screen: open expanded.
- Second and later depths: open collapsed by default.
- A later-depth screen may open expanded when the additional information is genuinely useful.

**Snap**

When the user releases in an intermediate position:

- compare the release point to a threshold;
- snap completely to expanded or collapsed;
- do not leave the app bar half expanded.

**Scroll-stop behavior**

When the default state is collapsed:

- scrolling toward the top stops at the top of the list;
- an additional downward scroll expands the app bar.

When the default state is expanded:

- scrolling toward the top may transition directly to expanded without an extra stop.

**Search inside an expandable app bar**

If search is essential:

- show it in the app bar;
- hide it while the list is actively scrolling;
- restore it after scrolling stops.

### 5.3 Bottom bar

Use a bottom bar for high-priority actions.

Rules:

- maximum five action buttons;
- icons and text may be combined;
- actions may show or hide during vertical scrolling when body-space needs justify it;
- no More options button;
- no horizontal scrolling;
- do not place it above the keyboard unless its controls are directly related to input, such as Cancel, Done, Save, or Next.

Distinguish clearly between:

- **bottom toolbar** for actions;
- **bottom navigation** for changing main views.

Placement guidance:

- high-priority detail or action-screen actions belong at the bottom;
- browsing-oriented list/grid actions generally belong at the top;
- navigation tabs remain navigation, not actions.

### 5.4 Bottom navigation

#### Main tabs

Use main tabs to switch between top-level views.

Rules:

- each tab owns its own view;
- tabs remain visible while vertically scrolling;
- recommend four or fewer;
- maximum five;
- screen title should match the corresponding tab;
- no More options tab;
- do not switch main tabs by horizontal swiping of the body;
- do not place tabs above the keyboard.

On phone portrait:

- omit a separate app title when the main tab already provides the screen identity;
- when the main tab represents the app itself, show the tab name as the top title.

On tablet landscape and split view:

- constrain the maximum spacing between tabs;
- do not spread tabs across the full width with excessive gaps.

#### Subtabs

Use subtabs to separate categories inside the current screen.

- Place text subtabs at the top.
- Fixed subtabs are preferred for fewer categories.
- Subtabs may scroll when there are five or more.
- Horizontal body swiping may switch subtabs.

#### Tab strings and localization

- All bottom tabs should fit on one screen at default font size.
- Prefer fixed tabs even after translation.
- Abbreviate only when necessary.
- When a tab label is abbreviated, use the complete label as the app-bar title.
- Show the complete label in landscape and tablet layouts.
- Scrolling is an exception for large text or unavoidable overflow, not the default.

### 5.5 Buttons

Choose one button system per screen:

- flat buttons; or
- contained buttons.

Do not mix flat and contained buttons on the same screen.

**Flat button**

Use in:

- toolbars;
- dialogs;
- layouts where another visual layer would be unnecessary.

**Contained button**

Use when:

- a feature may be missed on a complex screen;
- the action cannot be distinguished from surrounding text or images;
- color is needed to establish the action clearly.

Do not create contained buttons merely for decoration.

### 5.6 Slider

Use a slider for a bounded value such as:

- volume;
- brightness;
- other continuous settings.

Requirements:

- give immediate feedback while the value changes;
- define normal, pressed, focused, and disabled states;
- enlarge the active slider control while touched for fine adjustment;
- return it to its normal size on release;
- keep the value and semantic state available to assistive technology.

### 5.7 Dialog

#### Placement

- Place dialogs requiring user action at the bottom.
- Place a non-actionable progress dialog in the center only when no other action, including cancel, is allowed.
- Place dropdown menus at the touched location.

#### When to show confirmation

Do not show a confirmation for low-importance deletion when:

- there is no meaningful content loss; or
- the item can be recreated or restored easily.

Do not launch a popup merely to:

- explain a feature in a simple sentence;
- confirm that the user has read something;
- provide nonessential feedback better handled inline or by a toast.

Important popups should appear whenever required. Avoid one-time-only popups except where legally necessary.

#### Dialog content

A dialog may contain:

- title;
- description;
- one or more content rows;
- actions.

Keep action priority explicit.

#### Chooser activity

Use a chooser-style bottom dialog for selecting among applications or targets.

#### Date/time picker

Use a bottom-aligned picker appropriate to the selected value type.

#### Contextual menu

- Trigger from long press on a list/grid item.
- Show related actions.
- Prefer a titleless dropdown menu.
- Anchor it to the relevant item or touch location.

#### Color picker

Provide:

- a compact color-bar picker when the user must see the edited image;
- an advanced picker for a wider range and precise selection.

#### Responsive widths

Follow the official width ratios in section 4.6.

### 5.8 List

Use a list for vertically adjacent items treated as one continuous component.

Rules:

- a primary list title is one line maximum;
- secondary text may wrap as needed;
- use subheaders for grouped items when useful;
- content such as messages or contacts may show a total counter at the bottom;
- use the official tablet width ratios;
- preserve grouping and layout when entering selection mode.

Do not turn every list row into a visually independent card unless the content requires focus blocks.

### 5.9 Search

Provide search when users must find content in a large information set.

A complete search experience should support:

- recent search terms;
- frequently used conditions;
- suggestions before input;
- autocomplete;
- clear input and cancellation behavior;
- stable results while the query changes.

### 5.10 Progress indicator

Use a progress indicator to communicate an ongoing action.

**Progress bar**

Use when:

- progress is measurable;
- completion time or status is known.

Place it in an isolated, relevant region such as:

- app bar;
- current content area;
- affected row.

Do not cover the whole screen unnecessarily.

**Progress circle**

Use when:

- the action cannot complete immediately;
- completion time is unknown.

**Placement**

- Navigate to the destination screen first when there is a clear landing page.
- Render the page's stable structure first.
- Show progress in the content area being updated.
- If the action affects the current screen or has no clear destination, show progress on the tapped action button.
- Avoid blocking full-screen progress overlays.
- Preserve the user's current flow and context.

### 5.11 First-time use

Use one of the following when appropriate:

**Welcome page**

- brief product introduction;
- legal notice;
- first-time explanation.

**Loading page**

- shown when initial app loading requires meaningful time.

**No-items page**

- describe the empty state;
- provide a shortcut to create or add the first item.

Do not use onboarding pages when the interface is already self-explanatory.

### 5.12 Label toast

A label toast provides text for a component whose meaning is not sufficiently visible.

It may be used for:

- icon-only controls;
- icon-plus-text controls when fixed screen constraints still require clarification;
- fixed-size text controls that cannot scale.

Behavior:

- show on tap and hold;
- place the description above the relevant component;
- dismiss after a few seconds or when the user touches the screen;
- tapping outside should still execute the action assigned to the tapped area.

Do not use it for:

- noninteractive indicators;
- ordinary text-only buttons;
- icon-plus-text buttons that can scale normally;
- controls whose long press already has a product action.

The product's long-press action has priority.

### 5.13 Action toast

An action toast contains:

- a text label;
- an optional related action.

Unlike a persistent snackbar, it disappears after a set time.

Rules:

- action must be directly related to the message;
- do not use Dismiss, Close, Done, or OK as the action merely to close the toast;
- provide no more than two actions;
- make the action touch area clear;
- do not require the action to dismiss the toast.

### 5.14 System navigation bar

Choose one style according to the app:

- opaque;
- translucent;
- transparent.

Rules:

- transparent and translucent styles are not changed by app background or theme settings;
- the navigation bar is always black at a 16:9 aspect ratio;
- choose icon contrast appropriate to the bar;
- preserve system navigation behavior and safe insets.

### 5.15 Edit mode

Edit mode is a temporary state where changes require an explicit trigger such as Save or Done, or may be canceled.

#### Phone

Portrait:

- place confirmation actions at the bottom.

Landscape:

- place confirmation actions at the top to preserve body space.

With keyboard:

- place confirmation actions above the keyboard.

#### Tablet create/compose

Portrait:

- fit the create/compose view to the screen.

Landscape:

- use a centered overlay window;
- keep its width consistent with the portrait content width;
- tapping outside functions like Back;
- use consistent titles and actions in both orientations.

#### Tablet edit

- Make the edit view resemble the normal displayed view.
- In split view, keep editing in the relevant pane.
- A create flow may fill the screen or use an overlay.
- Dim irrelevant areas.
- Tapping the dimmed area functions like Back.

### 5.16 Selection control

Enter selection mode by:

- choosing Edit; or
- long pressing an item.

Rules:

- do not show conflicting contextual menus before selection mode;
- switch both app bar and toolbar into selection mode;
- change actions based on selected items;
- show the selected count in the app bar;
- provide select-all through an app-bar checkbox or radio control when appropriate;
- do not display a selection toolbar when no items are selected.

#### Toolbar timing

When selection starts from Edit:

- show the toolbar immediately.

When selection starts from long press:

- select the item and show visual selection feedback;
- show the toolbar when the user lifts their finger;
- hide the toolbar during continuous selection scrolling;
- restore it on release;
- hide the ordinary tab toolbar while selection mode is active.

#### Layout stability

When search is used inside selection mode:

- keep the list layout stable;
- do not shift list rows merely because the selection app bar or search field appears.

## 6. Visual Design

### 6.1 Icons

Use icons that are:

- immediately recognizable;
- based on familiar metaphors;
- minimal;
- modular;
- constructed from a consistent set of shapes.

Avoid:

- excessive detail;
- mixed visual languages;
- complex silhouettes that are hard to recognize at a glance.

One UI combines softness and sharpness:

- use rounded stroke terminals;
- retain sharper stroke corners where contrast and detail require them.

### 6.2 Icon color

- Choose icon colors that express the app's character.
- Use a coordinated primary and secondary palette.
- Keep application-surface colors and icon colors in distinct tones.
- Verify legibility in both themes and under grayscale.

### 6.3 Color usage

Use semantic categories rather than raw color scattered through widgets.

Every state must remain distinguishable in:

- light theme;
- dark theme;
- grayscale;
- high contrast;
- selected;
- focused;
- pressed;
- disabled;
- error and success states.

### 6.4 Typography

Use the official scale from section 4.3.

Additional rules:

- allow text wrapping where the component permits it;
- do not clip translated labels;
- do not disable system font scaling;
- preserve content and functionality at 200% text size;
- use complete labels in larger layouts.

### 6.5 Focus-block and thumbnail shape

Use the official radius scale from section 4.4.

The larger the visual target and the lower the grid density, the larger the radius may be.

# Part II - Motion and Interaction

## 7. Motion Principles

Motion must help the user understand:

- structure;
- hierarchy;
- cause and effect;
- navigation direction;
- direct manipulation.

Motion is not decoration.

### 7.1 Intuitive

Use spatial motion consistent with the content hierarchy.

Official examples:

- opening a selected list/detail view moves the destination from bottom to top;
- returning moves it from top to bottom;
- switching between horizontally arranged app screens uses horizontal motion;
- action dialogs appear upward from the bottom and disappear downward.

### 7.2 Seamless

Transitions should feel connected to the user's touch.

Official examples:

- an app icon expands into the application while preserving its corner-radius identity;
- an expandable app bar tracks the user's finger and changes information by state;
- shared elements remain continuous during transitions;
- the same image persists across app or screen transitions where continuity is useful.

### 7.3 Tangible

Controls should respond immediately and physically to touch.

Official examples:

- a slider enlarges while touched and returns on release;
- a dragged gallery image follows the fingertip;
- surrounding depth or information is revealed according to drag direction;
- the recent-apps surface follows the finger and returns smoothly when released.

### 7.4 Motion implementation rules

- Tie motion to user input where possible.
- Preserve spatial continuity.
- Use complete expanded/collapsed states for app bars.
- Do not leave controls in ambiguous intermediate states.
- Keep transitions reversible and understandable.
- Provide reduced-motion behavior without removing essential state feedback.
- Do not invent a Samsung duration or easing token unless it is sourced and marked supplemental.

# Part III - Auditory Design

## 8. Auditory Principles

Sound supports visual information and can communicate:

- system or app state;
- interaction feedback;
- warnings;
- outcomes;
- information when visual channels are insufficient.

### 8.1 Use sound consistently

- Use sound in predictable situations.
- Inconsistent or unexpected sounds make the system feel unpredictable.
- Similar outcomes should use related auditory patterns.

### 8.2 Provide positive feedback

Use positive sound feedback when:

- a goal is achieved;
- a task completes;
- an important state transition succeeds.

The sound should reinforce the meaning of the action.

### 8.3 Avoid repetitive sound

- Do not play sound excessively.
- Do not repeat pleasant tones so often that they become irritating.
- For an upload, prefer one completion sound rather than repeated progress sounds.

## 9. Sound Feedback

### 9.1 General feedback

Use sound to increase certainty and help users predict outcomes.

Examples from the guide:

- rising melody for call connection;
- falling melody for call disconnection;
- a tone corresponding to the current ringtone volume;
- rising melody when wired or wireless charging begins.

### 9.2 Notifications and warnings

Sound may draw attention without forcing the user to leave the current task.

Examples:

- during a call, use a repeated tone that is audible without interrupting the call;
- when changing from mute to sound, use a rising melody so the new state is clear.

### 9.3 Branding

- Use a creative and consistent tone for brand identity.
- Keep One UI-style sounds mild and soft.
- Do not make branding sounds louder or more frequent than functional feedback.

### 9.4 Accessibility requirements for sound

- Never make sound the only channel for essential information.
- Pair important sound with visual and/or vibration feedback.
- Respect mute-all-sounds settings.
- Do not autoplay background music unless the product explicitly requires it and users can control it.

# Part IV - Accessibility

## 10. Accessibility Principles

The guide organizes accessibility around four principles.

### 10.1 Consideration

Design empathetically and in detail for all users, including users with disabilities.

### 10.2 Comprehensiveness

Provide a balanced and equal interface from the planning stage, not as a late patch.

### 10.3 Coherence

Provide consistent accessibility behavior across products and features.

### 10.4 Co-creation

Include people with disabilities, specialists, research organizations, and relevant communities in design and evaluation.

## 11. Vision

### 11.1 Text resizing

Except for captions and images of text:

- text must resize to at least 200%;
- no content may be lost;
- no function may become unavailable.

### 11.2 Use of color

Color must not be the only way to:

- convey information;
- indicate an action;
- prompt a response;
- distinguish an element.

Verify the interface in grayscale.

### 11.3 Contrast

Minimum contrast:

```yaml
accessibility_contrast:
  small_text: "4.5:1"
  large_regular_text_18dp_or_more: "3:1"
  large_bold_text_14dp_or_more: "3:1"
```

The guide's table applies 4.5:1 to smaller regular text and allows 3:1 for sufficiently large text.

### 11.4 Show button shapes

Support a mode or visual treatment that adds colored background shapes to button components so users can identify actionable elements.

Do not rely on plain text position alone to indicate a button.

## 12. Hearing

Support users who cannot detect or localize sound.

### 12.1 Sound detectors

When relevant sounds are detected, provide:

- visual alert;
- vibration alert;
- or both.

### 12.2 Mute all sounds

Respect a setting that suppresses unexpected system and application sounds.

### 12.3 Left/right sound balance

Allow users to change the left/right volume ratio.

### 12.4 Mono audio

Allow stereo output to be converted to mono for users with hearing loss in one ear.

## 13. Interaction and Dexterity

### 13.1 Universal switch

Allow users to:

- choose a convenient input method;
- move focus through the interface;
- open an action menu;
- execute actions using touch, peripherals, switches, or camera-based input.

### 13.2 Submenus and alternatives

Provide accessible submenus or alternatives for actions that otherwise require:

- physical keys;
- reaching difficult screen areas;
- complex gestures;
- multi-finger movement;
- fine motor control.

Do not make drag, swipe, or long press the only way to perform an essential action.

## 14. Accessibility Checklist

The following is a normalized English version of the official 27-item checklist.

1. Provide alternative text for non-text content.
2. Keep voice guidance concise and specific.
3. Give repeated or similar controls specific labels that distinguish them.
4. When text is embedded in an image, expose the full textual meaning.
5. Provide complete alternative text for abbreviations, badges, and shortened text buttons.
6. Provide detailed and intuitive descriptions for emoji, GIFs, and stickers.
7. Provide usage hints when an action is not self-explanatory.
8. Provide text labels for ongoing work and progress.
9. Announce changed status and results.
10. Announce dynamically changed content.
11. Provide accessible descriptions for selected tables and charts.
12. Give all interactive elements a logical sequential focus order.
13. Do not focus decorative elements or irrelevant images.
14. Make the current focus position visually and programmatically clear.
15. Group and focus related elements coherently.
16. Do not automatically hide required controls without giving the user control.
17. Provide an alternative to complex actions such as drag.
18. Ensure instructions do not depend only on shape, size, location, direction, color, or sound.
19. Provide important notifications through at least two channels, such as visual, sound, or vibration.
20. Help users prevent and correct typing errors.
21. Avoid automatic background music, or provide immediate control when it exists.
22. Make unexpected transitions or events understandable.
23. Ensure assistive technology can identify UI components and their states.
24. Provide captions, transcripts, or sign-language alternatives for multimedia where appropriate.
25. Place UI components consistently.
26. Allow users to control content with time limits.
27. Allow users to pause, stop, or control automatically changing content.

# Part V - Project Implementation Requirements

The official guide is mobile-centered and does not define every Flutter, desktop, web, localization, or code-architecture detail. The following rules are project implementation requirements, not claims from the PDF.

## 15. Responsive Flutter Behavior

### 15.1 Mobile-first

Start with phone portrait.

Then test:

- narrow phone;
- tall phone;
- phone landscape;
- foldable outer display;
- foldable inner display;
- tablet portrait;
- tablet landscape;
- split screen;
- DeX or desktop-sized window;
- resized web window.

Use `LayoutBuilder`, `MediaQuery`, safe insets, and available dimensions. Do not make layout decisions from device model names.

### 15.2 Large screens

On wider screens:

- constrain readable content;
- use extra columns only when they improve workflow;
- preserve the Viewing/Interaction hierarchy;
- avoid stretching buttons and form fields across the full monitor;
- consider navigation rails or master-detail layouts only as project adaptations;
- keep the official bottom-navigation behavior on compact layouts.

### 15.3 Keyboard and pointer

Desktop and web adaptations must support:

- logical keyboard traversal;
- visible focus;
- Enter and Space activation;
- Escape or Back behavior for overlays;
- pointer hover where useful;
- scroll wheel;
- context menus without removing touch support.

## 16. Localization and RTL

No user-facing string may be hard-coded in UI files.

Localize:

- titles;
- labels;
- hints;
- tooltips;
- actions;
- dialogs;
- toasts;
- validation;
- loading;
- empty states;
- status messages;
- accessibility labels;
- counts and plural forms.

For Arabic and other RTL locales:

- use directional padding and alignment;
- mirror directional navigation icons;
- do not mirror nondirectional symbols;
- test mixed text and numbers;
- preserve semantic leading and trailing positions;
- use locale-aware formatting.

Translated labels must be tested at default and large text sizes. Use the complete title in app bars when a compact tab label is abbreviated.

## 17. Semantic Theme Architecture

Use semantic tokens, not raw colors inside components.

Minimum roles:

```yaml
semantic_color_roles:
  background:
  surface:
  focusBlock:
  primary:
  primaryDark:
  controlActivated:
  onPrimary:
  textPrimary:
  textSecondary:
  divider:
  disabled:
  error:
  warning:
  success:
  focusRing:
  scrim:
```

Every role must be defined separately for light and dark mode.

### 17.1 Shared Flutter implementation

Feature UIs must consume the shared implementation instead of creating
feature-prefixed copies of these patterns:

- `lib/core/widgets/one_ui.dart` — One UI spacing, typography, responsive
  content, viewing and interaction blocks, selection rows, form sections, and
  bottom actions;
- `lib/core/widgets/inline_error_banner.dart` — accessible, non-blocking
  recoverable errors;
- `lib/core/widgets/filter_controls.dart` — filter actions and minimum-target
  view toggles;
- `lib/core/widgets/meta_chip.dart` — metadata chips and status pills;
- `lib/core/widgets/fold_aware_pane.dart` — fold, hinge, and display-feature
  avoidance.

Keep business models, localized labels, and callbacks in the owning feature.
Move a widget into `lib/core/widgets` when its inputs can be expressed with
Flutter primitives and it is useful in more than one feature.

## 18. Accessibility Implementation

In Flutter:

- prefer native semantic controls where they fit;
- expose label, value, state, role, hint, and action;
- merge semantics only when the combined spoken result is correct;
- exclude decorative graphics from semantics;
- announce asynchronous results when required;
- preserve focus after updates;
- support text scaling to 200%;
- provide alternatives to drag and long press;
- avoid time limits, or make them controllable;
- respect reduced motion and mute settings.

The official PDF does not specify a universal touch-target size. Follow the current platform accessibility target used by the project and document it in the implementation layer.

## 19. Async, Loading, Empty, and Error States

Apply the official progress rules:

- known progress: progress bar;
- unknown progress: progress circle;
- show progress in the affected content or action;
- avoid full-screen blocking overlays.

Project additions:

- prevent duplicate submissions;
- preserve entered data after recoverable failure;
- show localized field errors;
- provide retry for recoverable errors;
- do not expose raw backend exceptions;
- debounce remote search;
- prevent stale responses from replacing newer results.

## 20. Testing Matrix

Every redesigned screen must be checked for:

```yaml
themes:
  - light
  - dark
sizes:
  - narrow phone
  - standard phone
  - phone landscape
  - foldable
  - tablet portrait
  - tablet landscape
  - desktop window
text_scale:
  - 100%
  - 150%
  - 200%
locales:
  - English
  - German or another long-string locale
  - Arabic RTL
inputs:
  - touch
  - keyboard
  - pointer
accessibility:
  - screen reader
  - grayscale
  - high contrast
  - reduced motion
  - mute all sounds
states:
  - loading
  - empty
  - content
  - error
  - disabled
  - selection mode
  - edit mode
```

# Part VI - Modern One UI Supplemental Patterns

This section is derived from the attached modern markdown and light/dark previews. It is **non-normative**.

## 21. Supplemental Signatures

### 21.1 Now Bar

A pill-shaped live-information surface near the bottom of the lock screen or another reachable region.

Use only for genuinely live content such as:

- media;
- timer;
- transport;
- sports;
- ongoing device activity.

It must not replace normal navigation or become a decorative banner.

### 21.2 Now Brief

A rounded summary surface that combines relevant information such as:

- schedule;
- weather;
- health;
- contextual recommendations.

Use clear grouping and do not overload it with unrelated metrics.

### 21.3 Squircle app icons

Modern sources show a more unified squircle app-icon container.

Use:

- consistent silhouette;
- simple internal glyphs;
- coordinated icon palettes;
- clear contrast.

Do not substitute an arbitrary rounded rectangle for a designed app-icon mask.

### 21.4 Frosted surfaces

Modern previews use subtle blur and translucency for attached or floating surfaces.

Use blur only when:

- content remains readable;
- performance is acceptable;
- the surface relationship is clearer;
- reduced-transparency modes have a solid fallback.

The preview uses an 8 px blur, but this is not an official native token in the attached PDF.

## 22. Preview-Derived Tokens

These tokens are optional and may be used only after applying the official rules.

```yaml
supplemental_spacing:
  internal_small: 16dp
  section_medium: 24dp
  section_large: 32dp

supplemental_radius:
  small: 8dp
  medium: 12dp
  large: 20dp
  xlarge: 24dp
  pill: full
```

Important:

- `16dp` may be used for internal padding.
- It must not replace the official `24dp` minimum side margin for touch layouts.
- Official thumbnail radii remain 26/20/12 dp according to target density.

### 22.1 Preview-derived motion curves

The modern preview references:

```yaml
supplemental_motion:
  easeOutCubic: "cubic-bezier(0.215, 0.610, 0.355, 1.000)"
  easeOutQuint: "cubic-bezier(0.230, 1.000, 0.320, 1.000)"
  easeInOutQuart: "cubic-bezier(0.770, 0, 0.175, 1)"
  easeOutSine: "cubic-bezier(0.390, 0.575, 0.565, 1.000)"
```

These are preview-derived, not normative values from the official PDF.

### 22.2 Preview-derived OKLCH palette

The attached HTML previews define an OKLCH palette. Treat it as a visual reference, not as the official baseline.

If adopted:

- map it through semantic theme roles;
- verify sRGB conversion;
- verify contrast;
- do not use small preview typography;
- retain official component behavior.

# Part VII - Do and Do Not

## 23. Do

- Separate Viewing and Interaction Areas.
- Use focus blocks selectively.
- Support dark mode.
- Keep actionable content inside safe areas.
- Use at least 24 dp side margins for safe touch layouts.
- Adapt to phone, foldable, tablet, multi-window, and DeX.
- Use official typography and color categories as the baseline.
- Keep main tabs persistent.
- Put high-priority detail actions at the bottom.
- Use bottom action dialogs.
- Use progress in the affected content or action.
- Provide immediate slider feedback.
- Keep motion spatial, continuous, and touch-responsive.
- Pair sound with visual or vibration feedback.
- Support 200% text scaling.
- Provide alternatives to gestures.
- Use the 27-item accessibility checklist before release.

## 24. Do Not

- Do not treat One UI as generic rounded Material UI.
- Do not use less than 24 dp page-side safety margins for touch layouts.
- Do not center every actionable dialog.
- Do not mix flat and contained button systems on one screen.
- Do not use more than five bottom-bar actions.
- Do not add More options to the bottom bar or bottom tabs.
- Do not horizontally scroll the bottom action bar.
- Do not switch main tabs by swiping the body.
- Do not leave expandable app bars half expanded.
- Do not use expandable app bars where media or full-screen controllers would be obstructed.
- Do not block the whole screen for ordinary loading.
- Do not use color or sound as the only state signal.
- Do not make long press, drag, or complex gestures the only path.
- Do not autoplay repetitive sound or background music without control.
- Do not shrink persistent UI text below the official 13 sp visibility recommendation without a documented exception.
- Do not let modern preview tokens override official behavior.

# Part VIII - Definition of Done

A screen is compliant only when all applicable items pass.

## 25. Architecture

- Viewing and Interaction Areas are clear.
- Frequent controls are reachable.
- Focus blocks are purposeful.
- Side margins and safe areas are correct.
- Large-screen behavior adds useful information.

## 26. Components

- App-bar actions and overflow are correct.
- Expandable app bar follows support and snap rules.
- Bottom toolbar and bottom navigation are not confused.
- Button system is consistent on the screen.
- Dialog placement matches action requirements.
- Progress is contextual.
- Selection and edit modes preserve layout and state.

## 27. Visual

- Official color roles are used.
- Light and dark modes are independently legible.
- Typography uses the official baseline.
- Text capitalization is correct for the locale.
- Icon metaphors are recognizable.
- Thumbnail radius matches target density.

## 28. Motion and Sound

- Motion explains structure and responds to touch.
- Reduced motion still communicates state.
- Sound is consistent, positive where useful, and nonrepetitive.
- Essential sound has a visual or vibration equivalent.
- Mute settings are respected.

## 29. Accessibility

- Text scales to 200%.
- Contrast meets 4.5:1 or 3:1 where permitted.
- Color is not the only signal.
- Focus order is logical.
- Decorative content is excluded from focus.
- Dynamic changes are announced.
- Gesture alternatives exist.
- Time-limited and auto-changing content is controllable.
- All 27 checklist items have been reviewed.

## 30. Source Notes and Known Limits

- The official PDF is a 2019-era One UI guide and does not document all later One UI features.
- The PDF does not publish a complete spacing, elevation, animation-duration, or modern native radius token set.
- The attached modern previews provide inferred web-oriented values, not authoritative native tokens.
- The official guide names Roboto as the default font. Proprietary Samsung fonts may be used only when licensed and must not reduce accessibility.
- The official guide does not provide a universal touch-target dimension. Use the project's current platform accessibility requirement and keep it separate from official One UI claims.
- When a newer official Samsung document contradicts this file, update this file and record the source and change.
