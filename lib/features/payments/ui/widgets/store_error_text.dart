import '../../../../l10n/app_localizations.dart';

/// Localized text for a store purchase the Hoomi server refused to verify
/// (POST /subscription/store-receipt error codes), or null for any other
/// failure so callers keep their generic message.
String? payStoreErrorText(AppLocalizations l10n, String? code) =>
    switch (code) {
      'store_receipt_in_use' => l10n.payStoreReceiptInUse,
      'store_purchase_pending' => l10n.payStorePending,
      'store_unavailable' ||
      'store_verification_not_configured' ||
      'store_tier_not_configured' => l10n.payStoreVerifyLater,
      'store_receipt_invalid' ||
      'store_product_unknown' ||
      'store_purchase_inactive' => l10n.payStoreReceiptInvalid,
      _ => null,
    };
