import '../../../core/widgets/glass/glass.dart';
import '../../../l10n/app_localizations.dart';

/// Design expiry wording (`hoomi-screens2.jsx:5`): Expired / Today /
/// Tomorrow / N days (≤ 14) / N weeks (< 60) / N months.
String expiryLabel(int days, AppLocalizations l10n) {
  if (days < 0) return l10n.foodExpiredWarning;
  if (days == 0) return l10n.pantryExpiryToday;
  if (days == 1) return l10n.pantryExpiryTomorrow;
  if (days <= 14) return l10n.pantryExpiryDays(days);
  if (days < 60) return l10n.pantryExpiryWeeks((days / 7).round());
  return l10n.pantryExpiryMonths((days / 30).round());
}

/// Design expiry tone (`hoomi-screens2.jsx:6`): danger < 0, warn ≤ 3, ok.
HTone expiryTone(int days) => days < 0
    ? HTone.danger
    : days <= 3
    ? HTone.warn
    : HTone.ok;
