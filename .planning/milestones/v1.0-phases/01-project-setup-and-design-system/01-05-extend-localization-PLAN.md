---
phase: 1
plan: 01-05-extend-localization
type: execute
wave: 3
depends_on:
  - 01-01-clean-project-structure
files_modified:
  - l10n.yaml
  - lib/l10n/app_en.arb
  - lib/l10n/app_ar.arb
  - lib/l10n/app_localizations.dart
  - lib/l10n/app_localizations_en.dart
  - lib/l10n/app_localizations_ar.dart
autonomous: true
requirements:
  - L10N-01
  - L10N-02
---

<objective>
Seed English and Arabic localization keys required by Phase 1 and later MVP foundations, then regenerate Flutter localization output.
</objective>

<requirements_addressed>
L10N-01, L10N-02
</requirements_addressed>

<must_haves>
<truths>
- D-14: Seed localization keys for auth, navigation, settings, common actions, item count, and total value.
- D-15: Add matching Arabic translations for every new English key.
- D-16: New core app code and shared widgets should avoid hardcoded user-facing strings where practical.
- D-17: Placeholder app displays localized app title and localized setup-complete message.
</truths>
</must_haves>

<threat_model>
<assets>
- generated localization API
- Arabic RTL support
- placeholder copy contract
</assets>
<threats>
- MEDIUM: English/Arabic key mismatch breaks localization generation.
- LOW: Missing placeholder keys blocks `lib/core/app.dart`.
</threats>
<mitigations>
- Keep identical key sets in `app_en.arb` and `app_ar.arb`.
- Run `flutter gen-l10n`.
- Verify generated getters.
</mitigations>
</threat_model>

<tasks>
<task id="01" type="execute">
<title>Verify localization configuration</title>
<read_first>
- `l10n.yaml`
- `lib/l10n/app_en.arb`
- `lib/l10n/app_ar.arb`
</read_first>
<action>
Ensure `l10n.yaml` contains:

```yaml
arb-dir: lib/l10n
template-arb-file: app_en.arb
output-localization-file: app_localizations.dart
```
</action>
<acceptance_criteria>
- `grep -q "arb-dir: lib/l10n" l10n.yaml` exits 0.
- `grep -q "template-arb-file: app_en.arb" l10n.yaml` exits 0.
- `grep -q "output-localization-file: app_localizations.dart" l10n.yaml` exits 0.
</acceptance_criteria>
</task>

<task id="02" type="execute">
<title>Add English localization keys</title>
<read_first>
- `lib/l10n/app_en.arb`
- `.planning/phases/01-project-setup-and-design-system/01-UI-SPEC.md`
- `.planning/REQUIREMENTS.md`
</read_first>
<action>
Add these English keys to `lib/l10n/app_en.arb`, preserving valid JSON:

- `setupCompleteTitle`: `Hoomi is ready`
- `setupCompleteBody`: `The app foundation is set up. Inventory features will appear as they are added.`
- `setupStatusAction`: `Check Setup Status`
- `settingUpHoomi`: `Setting up Hoomi...`
- `emptyInventoryScreensTitle`: `No inventory screens yet`
- `emptyInventoryScreensBody`: `The foundation is ready. Feature screens will appear in the next phases.`
- `setupScreenError`: `Hoomi could not load the setup screen. Try again.`
- `tryLoadingAgain`: `Try Loading Again`
- auth keys: `signIn`, `signUp`, `email`, `password`, `forgotPassword`, `keepMeSignedIn`, `serverUrl`, `connected`, `noAccount`, `alreadyHaveAccount`, `twoFactorTitle`, `twoFactorSubtitle`, `verifyCode`
- navigation/settings keys: `dashboard`, `items`, `scan`, `analytics`, `profile`, `settings`, `signOut`
- common keys: `cancel`, `save`, `delete`, `edit`, `search`, `filter`, `sort`, `all`, `noResults`
- plural/format seed keys: `totalItems` with int placeholder `count`, and `totalValue` with String placeholder `value`
</action>
<acceptance_criteria>
- `grep -q "\"setupCompleteTitle\"" lib/l10n/app_en.arb` exits 0.
- `grep -q "\"signIn\"" lib/l10n/app_en.arb` exits 0.
- `grep -q "\"dashboard\"" lib/l10n/app_en.arb` exits 0.
- `grep -q "\"settings\"" lib/l10n/app_en.arb` exits 0.
- `grep -q "\"totalItems\"" lib/l10n/app_en.arb` exits 0.
- `grep -q "\"@totalItems\"" lib/l10n/app_en.arb` exits 0.
- `grep -q "\"totalValue\"" lib/l10n/app_en.arb` exits 0.
</acceptance_criteria>
</task>

<task id="03" type="execute">
<title>Add matching Arabic localization keys</title>
<read_first>
- `lib/l10n/app_ar.arb`
- `lib/l10n/app_en.arb`
</read_first>
<action>
Add matching Arabic keys to `lib/l10n/app_ar.arb`. Use these values for the Phase 1 placeholder:

- `setupCompleteTitle`: `هومي جاهز`
- `setupCompleteBody`: `تم إعداد أساس التطبيق. ستظهر ميزات المخزون عند إضافتها.`
- `setupStatusAction`: `تحقق من حالة الإعداد`
- `settingUpHoomi`: `جاري إعداد هومي...`
- `emptyInventoryScreensTitle`: `لا توجد شاشات مخزون بعد`
- `emptyInventoryScreensBody`: `الأساس جاهز. ستظهر شاشات الميزات في المراحل التالية.`
- `setupScreenError`: `تعذر على هومي تحميل شاشة الإعداد. حاول مرة أخرى.`
- `tryLoadingAgain`: `حاول التحميل مرة أخرى`

Add Arabic translations for all auth, navigation, settings, common, `totalItems`, and `totalValue` keys from the English file. Include matching placeholder metadata for `@totalItems` and `@totalValue`.
</action>
<acceptance_criteria>
- `grep -q "\"setupCompleteTitle\"" lib/l10n/app_ar.arb` exits 0.
- `grep -q "\"signIn\"" lib/l10n/app_ar.arb` exits 0.
- `grep -q "\"dashboard\"" lib/l10n/app_ar.arb` exits 0.
- `grep -q "\"settings\"" lib/l10n/app_ar.arb` exits 0.
- `grep -q "\"totalItems\"" lib/l10n/app_ar.arb` exits 0.
- `grep -q "\"@totalItems\"" lib/l10n/app_ar.arb` exits 0.
- `grep -q "\"totalValue\"" lib/l10n/app_ar.arb` exits 0.
</acceptance_criteria>
</task>

<task id="04" type="execute">
<title>Regenerate Flutter localizations</title>
<read_first>
- `l10n.yaml`
- `lib/l10n/app_en.arb`
- `lib/l10n/app_ar.arb`
</read_first>
<action>
Run `flutter gen-l10n`. Review generated `lib/l10n/app_localizations.dart`, `app_localizations_en.dart`, and `app_localizations_ar.dart`.
</action>
<acceptance_criteria>
- `flutter gen-l10n` exits 0.
- `grep -q "String get setupCompleteTitle" lib/l10n/app_localizations.dart` exits 0.
- `grep -q "String get signIn" lib/l10n/app_localizations.dart` exits 0.
- `grep -q "String totalItems(int count)" lib/l10n/app_localizations.dart` exits 0.
- `grep -q "String totalValue(String value)" lib/l10n/app_localizations.dart` exits 0.
</acceptance_criteria>
</task>
</tasks>

<verification>
- `flutter gen-l10n`
- `grep -q "setupCompleteTitle" lib/l10n/app_en.arb`
- `grep -q "setupCompleteTitle" lib/l10n/app_ar.arb`
- `grep -q "String totalItems(int count)" lib/l10n/app_localizations.dart`
</verification>

<success_criteria>
- English and Arabic key sets cover Phase 1 UI and required seed scopes.
- Generated localization API exposes the new keys.
- Shared widgets and app shell can consume localized strings.
</success_criteria>
