// Localized labels for the backend enums shown by the Looks, Rules and
// Calendar screens (lending conditions use wardrobeConditionLabel in
// wardrobe_item_format.dart). Wire values are the frozen ent enums (see
// test/features/wardrobe/fixtures/contracts/{looks,rules,lending}.md); an
// unknown value (a newer backend) falls back to the lightly formatted raw
// value instead of crashing.

import '../../../../l10n/app_localizations.dart';
import '../items/wardrobe_item_format.dart';

const List<String> kWardrobeLookOccasions = [
  'any',
  'casual',
  'work',
  'formal',
  'athletic',
  'loungewear',
  'outdoor',
  'wedding',
  'funeral',
  'date',
  'party',
  'travel',
];

const List<String> kWardrobeLookSeasons = [
  'all_season',
  'spring',
  'summer',
  'autumn',
  'winter',
];

const List<String> kWardrobeLookWeathers = [
  'any',
  'hot',
  'warm',
  'mild',
  'cool',
  'cold',
  'rainy',
  'snowy',
];

const List<String> kWardrobeLookDressCodes = [
  'none',
  'business',
  'business_casual',
  'smart_casual',
  'casual',
  'black_tie',
  'cocktail',
  'costume',
  'activewear',
];

const List<String> kWardrobeLookItemRoles = [
  'top',
  'bottom',
  'outerwear',
  'footwear',
  'accessory',
  'onesie',
  'other',
];

String wardrobeOccasionLabel(AppLocalizations l10n, String value) =>
    switch (value) {
      'any' => l10n.wardrobeLookOccasionAny,
      'casual' => l10n.wardrobeLookOccasionCasual,
      'work' => l10n.wardrobeLookOccasionWork,
      'formal' => l10n.wardrobeLookOccasionFormal,
      'athletic' => l10n.wardrobeLookOccasionAthletic,
      'loungewear' => l10n.wardrobeLookOccasionLoungewear,
      'outdoor' => l10n.wardrobeLookOccasionOutdoor,
      'wedding' => l10n.wardrobeLookOccasionWedding,
      'funeral' => l10n.wardrobeLookOccasionFuneral,
      'date' => l10n.wardrobeLookOccasionDate,
      'party' => l10n.wardrobeLookOccasionParty,
      'travel' => l10n.wardrobeLookOccasionTravel,
      _ => formatWardrobeEnumValue(value),
    };

String wardrobeSeasonLabel(AppLocalizations l10n, String value) =>
    switch (value) {
      'all_season' => l10n.wardrobeLookSeasonAllSeason,
      'spring' => l10n.wardrobeLookSeasonSpring,
      'summer' => l10n.wardrobeLookSeasonSummer,
      'autumn' => l10n.wardrobeLookSeasonAutumn,
      'winter' => l10n.wardrobeLookSeasonWinter,
      _ => formatWardrobeEnumValue(value),
    };

String wardrobeWeatherLabel(AppLocalizations l10n, String value) =>
    switch (value) {
      'any' => l10n.wardrobeLookWeatherAny,
      'hot' => l10n.wardrobeLookWeatherHot,
      'warm' => l10n.wardrobeLookWeatherWarm,
      'mild' => l10n.wardrobeLookWeatherMild,
      'cool' => l10n.wardrobeLookWeatherCool,
      'cold' => l10n.wardrobeLookWeatherCold,
      'rainy' => l10n.wardrobeLookWeatherRainy,
      'snowy' => l10n.wardrobeLookWeatherSnowy,
      _ => formatWardrobeEnumValue(value),
    };

String wardrobeDressCodeLabel(AppLocalizations l10n, String value) =>
    switch (value) {
      'none' => l10n.wardrobeLookDressCodeNone,
      'business' => l10n.wardrobeLookDressCodeBusiness,
      'business_casual' => l10n.wardrobeLookDressCodeBusinessCasual,
      'smart_casual' => l10n.wardrobeLookDressCodeSmartCasual,
      'casual' => l10n.wardrobeLookDressCodeCasual,
      'black_tie' => l10n.wardrobeLookDressCodeBlackTie,
      'cocktail' => l10n.wardrobeLookDressCodeCocktail,
      'costume' => l10n.wardrobeLookDressCodeCostume,
      'activewear' => l10n.wardrobeLookDressCodeActivewear,
      _ => formatWardrobeEnumValue(value),
    };

String wardrobeLookRoleLabel(AppLocalizations l10n, String value) =>
    switch (value) {
      'top' => l10n.wardrobeLookRoleTop,
      'bottom' => l10n.wardrobeLookRoleBottom,
      'outerwear' => l10n.wardrobeLookRoleOuterwear,
      'footwear' => l10n.wardrobeLookRoleFootwear,
      'accessory' => l10n.wardrobeLookRoleAccessory,
      'onesie' => l10n.wardrobeLookRoleOnesie,
      'other' => l10n.wardrobeLookRoleOther,
      _ => formatWardrobeEnumValue(value),
    };

/// Action-phrased rule kind ("Never wear together") for the Rules editor
/// and rule cards. The terse item-detail chip label is
/// `wardrobeRuleKindLabel` in wardrobe_item_format.dart.
String wardrobeRuleKindTitle(AppLocalizations l10n, String value) =>
    switch (value) {
      'excludes' => l10n.wardrobeRuleKindExcludes,
      'requires' => l10n.wardrobeRuleKindRequires,
      'clashes_with' => l10n.wardrobeRuleKindClashesWith,
      'restricted_to' => l10n.wardrobeRuleKindRestrictedTo,
      _ => formatWardrobeEnumValue(value),
    };

String? wardrobeRuleKindHelp(AppLocalizations l10n, String value) =>
    switch (value) {
      'excludes' => l10n.wardrobeRuleKindHelpExcludes,
      'requires' => l10n.wardrobeRuleKindHelpRequires,
      'clashes_with' => l10n.wardrobeRuleKindHelpClashesWith,
      'restricted_to' => l10n.wardrobeRuleKindHelpRestrictedTo,
      _ => null,
    };

/// Labels both `subject_kind` and `target_kind` values (overlapping sets).
String wardrobeRuleDimensionLabel(AppLocalizations l10n, String value) =>
    switch (value) {
      'item' => l10n.wardrobeRuleDimensionItem,
      'category' => l10n.wardrobeRuleDimensionCategory,
      'subcategory' => l10n.wardrobeRuleDimensionSubcategory,
      'colour' => l10n.wardrobeRuleDimensionColour,
      'season' => l10n.wardrobeRuleDimensionSeason,
      'formality' => l10n.wardrobeRuleDimensionFormality,
      'care_class' => l10n.wardrobeRuleDimensionCareClass,
      'any' => l10n.wardrobeRuleDimensionAny,
      _ => formatWardrobeEnumValue(value),
    };

String wardrobeRuleSeverityLabel(AppLocalizations l10n, String value) =>
    switch (value) {
      'warning' => l10n.wardrobeRuleSeverityWarning,
      'block' => l10n.wardrobeRuleSeverityBlock,
      _ => formatWardrobeEnumValue(value),
    };
