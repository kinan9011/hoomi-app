// Localized labels for the backend's item field-key vocabulary
// (`fieldkey/fieldkey.go`), shared by the import preview, the spreadsheet
// column mapping and the AI proposal inbox. Unknown keys fall back to
// [formatWardrobeEnumValue] (`care_wash` -> `Care wash`).

import '../../../../l10n/app_localizations.dart';
import '../items/wardrobe_item_format.dart';

String wardrobeFieldKeyLabel(AppLocalizations l10n, String key) {
  return switch (key) {
    'name' => l10n.wardrobeFormNameLabel,
    'brand' => l10n.wardrobeImportFieldBrand,
    'category' => l10n.wardrobeFormCategoryLabel,
    'subcategory' => l10n.wardrobeImportFieldSubcategory,
    'item_type' => l10n.wardrobeFormTypeLabel,
    'color' || 'primary_color' => l10n.wardrobeFormPrimaryColorLabel,
    'color_secondary' => l10n.wardrobeSharedViewerColors,
    'pattern' => l10n.wardrobeFormPatternLabel,
    'material' || 'materials' => l10n.wardrobeImportFieldMaterial,
    'size' || 'size_label' => l10n.wardrobeFormSizeLabelLabel,
    'size_system' => l10n.wardrobeFormSizeSystemLabel,
    'fit' => l10n.wardrobeFormFitLabel,
    'price' => l10n.wardrobeFormPriceLabel,
    'currency' => l10n.wardrobeFormCurrencyLabel,
    'purchase_date' => l10n.wardrobeFormPurchaseDateLabel,
    'store' => l10n.wardrobeFormStoreLabel,
    'description' => l10n.wardrobeFormDescriptionLabel,
    'ean' => l10n.wardrobeImportFieldEan,
    'sku' => l10n.wardrobeImportFieldSku,
    'season' => l10n.wardrobeSharedViewerSeasons,
    'occasion' => l10n.wardrobeSharedViewerOccasions,
    'style' => l10n.wardrobeSharedViewerStyle,
    'usage_frequency' => l10n.wardrobeFormUsageFrequencyLabel,
    _ => formatWardrobeEnumValue(key),
  };
}
