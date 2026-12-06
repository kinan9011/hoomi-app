// Localized labels and date helpers for the trips & packing screens.
//
// Trip dates are calendar days. They go out as `YYYY-MM-DD` and are read
// back from `start_day`/`end_day` (WR46), held as UTC-midnight values, so a
// trip never shifts by a day in time zones west or east of UTC.

import 'package:intl/intl.dart';

import '../../../../core/utils/calendar_days.dart';
import '../../../../l10n/app_localizations.dart';
import '../../models/wardrobe_secondary_models.dart';

String wardrobeLuggageLabel(AppLocalizations l10n, String capacity) {
  return switch (capacity) {
    WardrobeLuggageCapacity.carryOn => l10n.wardrobeTripLuggageCarryOn,
    WardrobeLuggageCapacity.small => l10n.wardrobeTripLuggageSmall,
    WardrobeLuggageCapacity.medium => l10n.wardrobeTripLuggageMedium,
    WardrobeLuggageCapacity.large => l10n.wardrobeTripLuggageLarge,
    _ => capacity,
  };
}

String wardrobePackStateLabel(AppLocalizations l10n, String state) {
  return switch (state) {
    WardrobePackState.planned => l10n.wardrobeTripStatePlanned,
    WardrobePackState.packed => l10n.wardrobeTripStatePacked,
    WardrobePackState.missing => l10n.wardrobeTripStateMissing,
    WardrobePackState.returned => l10n.wardrobeTripStateReturned,
    _ => state,
  };
}

/// The states a pack-list row may move to next. Mirrors the backend FSM
/// (packingsvc `isValidTransition`): planned -> packed|missing,
/// packed -> returned, missing -> packed, returned is terminal. Offering any
/// other move only produced a 422.
List<String> wardrobeNextPackStates(String current) {
  return switch (current) {
    WardrobePackState.planned => const [
      WardrobePackState.packed,
      WardrobePackState.missing,
    ],
    WardrobePackState.packed => const [WardrobePackState.returned],
    WardrobePackState.missing => const [WardrobePackState.packed],
    _ => const <String>[],
  };
}

/// A trip date as a calendar day (UTC midnight), see file comment.
DateTime wardrobeTripDay(DateTime value) => calendarDate(value);

/// The calendar day the user picked, as a UTC-midnight value.
DateTime wardrobeTripWireDate(DateTime picked) =>
    DateTime.utc(picked.year, picked.month, picked.day);

String formatWardrobeTripDate(DateTime value, String locale) =>
    DateFormat.yMMMd(locale).format(wardrobeTripDay(value));

String formatWardrobeTripRange(WardrobeTrip trip, String locale) {
  final start = formatWardrobeTripDate(trip.startDate, locale);
  final end = formatWardrobeTripDate(trip.endDate, locale);
  return start == end ? start : '$start – $end';
}

enum WardrobeTripTiming { upcoming, ongoing, past }

WardrobeTripTiming wardrobeTripTiming(WardrobeTrip trip, DateTime now) {
  final today = localToday(now);
  if (wardrobeTripDay(trip.endDate).isBefore(today)) {
    return WardrobeTripTiming.past;
  }
  if (wardrobeTripDay(trip.startDate).isAfter(today)) {
    return WardrobeTripTiming.upcoming;
  }
  return WardrobeTripTiming.ongoing;
}

String wardrobeTripTimingLabel(
  AppLocalizations l10n,
  WardrobeTrip trip,
  DateTime now,
) {
  return switch (wardrobeTripTiming(trip, now)) {
    WardrobeTripTiming.upcoming => l10n.wardrobeTripTimingUpcoming(
      wardrobeTripDay(trip.startDate).difference(localToday(now)).inDays,
    ),
    WardrobeTripTiming.ongoing => l10n.wardrobeTripTimingOngoing,
    WardrobeTripTiming.past => l10n.wardrobeTripTimingPast,
  };
}

/// Upcoming and ongoing trips first (soonest first), then past trips (most
/// recent first). The backend returns everything by start date ascending,
/// which buried the next trip under years of old ones.
List<WardrobeTrip> sortWardrobeTrips(List<WardrobeTrip> trips, DateTime now) {
  final current = <WardrobeTrip>[];
  final past = <WardrobeTrip>[];
  for (final trip in trips) {
    (wardrobeTripTiming(trip, now) == WardrobeTripTiming.past ? past : current)
        .add(trip);
  }
  current.sort((a, b) => a.startDate.compareTo(b.startDate));
  past.sort((a, b) => b.startDate.compareTo(a.startDate));
  return [...current, ...past];
}

/// Localized text for a packing finding, chosen by its stable `code` and
/// `params` (WR37). Unknown codes, or a row without one, show the server's
/// English text.
({String title, String? body}) wardrobePackingFindingText(
  AppLocalizations l10n,
  WardrobePackingFinding finding,
) {
  final subject = finding.subjectSummary;
  final explanation = finding.explanation;
  switch (finding.code) {
    case 'no_shoes_packed':
      return (
        title: l10n.wardrobeTripFindingNoShoesTitle,
        body: l10n.wardrobeTripFindingNoShoesBody,
      );
    case 'no_formal_outfit':
      return (
        title: l10n.wardrobeTripFindingNoFormalTitle,
        body: l10n.wardrobeTripFindingNoFormalBody,
      );
    case 'too_similar_items':
      return (
        title: l10n.wardrobeTripFindingSimilarTitle,
        body: l10n.wardrobeTripFindingSimilarBody,
      );
    case 'outfit_rule':
      final rule = (finding.params['subject'] as String?)?.trim() ?? '';
      if (rule.isNotEmpty) {
        return (
          title: l10n.wardrobeTripFindingRuleTitle(rule),
          body: explanation.isEmpty ? null : explanation,
        );
      }
  }
  return (title: subject, body: explanation.isEmpty ? null : explanation);
}
