import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';

import '../../../../core/theme/hoomi_colors.dart';
import '../../../../core/theme/hoomi_glass.dart';
import '../../../../core/widgets/glass/glass.dart';
import '../../../../l10n/app_localizations.dart';
import '../../../_shared/module_definitions.dart';
import '../../data/shopping_analytics_controller.dart';
import 'shopping_ui_helpers.dart';

/// Material window size classes used to lay out the analytics sections.
enum ShoppingAnalyticsWindowClass {
  compact,
  medium,
  expanded;

  factory ShoppingAnalyticsWindowClass.fromWidth(double width) {
    if (width >= 840) return ShoppingAnalyticsWindowClass.expanded;
    if (width >= 600) return ShoppingAnalyticsWindowClass.medium;
    return ShoppingAnalyticsWindowClass.compact;
  }
}

/// One analytics section: header plus loading / error / stale / data states
/// for a single provider, so one failing endpoint never blanks the screen.
class ShoppingAnalyticsSection<T> extends StatelessWidget {
  const ShoppingAnalyticsSection({
    super.key,
    required this.title,
    this.subtitle,
    required this.value,
    required this.onRetry,
    required this.builder,
  });

  final String title;
  final String? subtitle;
  final AsyncValue<T> value;
  final VoidCallback onRetry;
  final Widget Function(BuildContext context, T data) builder;

  @override
  Widget build(BuildContext context) {
    final g = context.glass;
    final data = value.valueOrNull;

    final Widget body;
    if (data == null && value.hasError && !value.isLoading) {
      body = _SectionFailure(onRetry: onRetry);
    } else if (data == null) {
      body = const _SectionLoading();
    } else {
      body = Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          if (value.hasError && !value.isLoading)
            _SectionStaleError(onRetry: onRetry)
          else if (value.isLoading)
            const Padding(
              padding: EdgeInsetsDirectional.only(bottom: 8),
              child: _SectionRefreshProgress(),
            ),
          builder(context, data),
        ],
      );
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        SecTitle(title: title),
        if (subtitle != null) ...[
          Padding(
            padding: const EdgeInsetsDirectional.only(start: 4, bottom: 12),
            child: Text(subtitle!, style: hText(context, 14, color: g.inkSoft)),
          ),
        ],
        body,
      ],
    );
  }
}

/// Chart / list card (Charts pattern): a glass card with an optional
/// 16/800 [title] row.
class ShoppingAnalyticsCard extends StatelessWidget {
  const ShoppingAnalyticsCard({
    super.key,
    this.title,
    this.trailing,
    required this.child,
  });

  final String? title;
  final Widget? trailing;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return GlassCard(
      padding: const EdgeInsets.all(18),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          if (title != null) ...[
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  child: Semantics(
                    header: true,
                    child: Text(
                      title!,
                      style: hText(context, 16, weight: FontWeight.w800),
                    ),
                  ),
                ),
                if (trailing != null) ...[const SizedBox(width: 8), trailing!],
              ],
            ),
            const SizedBox(height: 14),
          ],
          child,
        ],
      ),
    );
  }
}

class ShoppingAnalyticsEmptyState extends StatelessWidget {
  const ShoppingAnalyticsEmptyState({
    super.key,
    required this.icon,
    required this.message,
  });

  final IconData icon;
  final String message;

  @override
  Widget build(BuildContext context) {
    final g = context.glass;

    return ConstrainedBox(
      constraints: const BoxConstraints(minHeight: 132),
      child: Center(
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 12),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(icon, size: 36, color: g.inkMuted),
              const SizedBox(height: 8),
              Text(
                message,
                textAlign: TextAlign.center,
                style: hText(context, 14, color: g.inkSoft),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _SectionLoading extends StatelessWidget {
  const _SectionLoading();

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final g = context.glass;

    return ShoppingAnalyticsCard(
      child: SizedBox(
        height: 180,
        child: Center(
          child: Semantics(
            label: l10n.shoppingAnalyticsLoading,
            excludeSemantics: true,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                const CircularProgressIndicator(),
                const SizedBox(height: 14),
                Text(
                  l10n.shoppingAnalyticsLoading,
                  textAlign: TextAlign.center,
                  style: hText(context, 14, color: g.inkSoft),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _SectionRefreshProgress extends StatelessWidget {
  const _SectionRefreshProgress();

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return Semantics(
      label: l10n.shoppingAnalyticsRefreshing,
      excludeSemantics: true,
      child: const LinearProgressIndicator(
        minHeight: 2,
        borderRadius: BorderRadius.all(Radius.circular(4)),
      ),
    );
  }
}

class _SectionStaleError extends StatelessWidget {
  const _SectionStaleError({required this.onRetry});

  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;

    return HBanner(
      tone: HTone.warn,
      icon: Icons.info_outline_rounded,
      title: l10n.shoppingAnalyticsStaleDataError,
      actionLabel: l10n.shoppingAnalyticsRetry,
      onAction: onRetry,
      margin: const EdgeInsetsDirectional.only(bottom: 12),
    );
  }
}

class _SectionFailure extends StatelessWidget {
  const _SectionFailure({required this.onRetry});

  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context) {
    final g = context.glass;
    final l10n = AppLocalizations.of(context)!;

    return ShoppingAnalyticsCard(
      child: Column(
        children: [
          Icon(Icons.cloud_off_outlined, size: 36, color: g.danger.fg),
          const SizedBox(height: 8),
          Text(
            l10n.shoppingAnalyticsSectionLoadError,
            textAlign: TextAlign.center,
            style: hText(context, 14.5),
          ),
          const SizedBox(height: 14),
          HButton.tonal(
            icon: Icons.refresh_rounded,
            label: l10n.shoppingAnalyticsRetry,
            onPressed: onRetry,
          ),
        ],
      ),
    );
  }
}

/// Locale-aware number/date formatting for the analytics screen. Amounts are
/// minor units (cents) like everywhere else in the shopping module, shown in
/// the household currency (`shoppingCurrencyProvider`) when it is known.
class ShoppingAnalyticsFormatters {
  ShoppingAnalyticsFormatters._(this._l10n, String locale, String? currency)
    : _locale = locale,
      _amount = shoppingAmountFormat(locale, currency),
      _compact = NumberFormat.compact(locale: locale),
      _integer = NumberFormat.decimalPattern(locale),
      _date = DateFormat.yMMMd(locale);

  factory ShoppingAnalyticsFormatters.of(
    BuildContext context, {
    String? currency,
  }) {
    return ShoppingAnalyticsFormatters._(
      AppLocalizations.of(context)!,
      Localizations.localeOf(context).toLanguageTag(),
      currency,
    );
  }

  final AppLocalizations _l10n;
  final String _locale;
  final NumberFormat _amount;
  final NumberFormat _compact;
  final NumberFormat _integer;
  final DateFormat _date;

  double majorUnits(num minorUnits) => minorUnits.toDouble() / 100;

  String amountFromMinorUnits(num minorUnits) =>
      _amount.format(majorUnits(minorUnits)).trim();

  String compactAmount(num majorUnits) => _compact.format(majorUnits);

  String integer(num value) => _integer.format(value);

  String date(DateTime value) => _date.format(value.toLocal());

  String monthName(int month) =>
      DateFormat.MMMM(_locale).format(DateTime(2000, month));

  /// Human label for a backend period key (`2026-10`, `2026-W41`, `2026`).
  /// [short] drops the year from month labels for chart axes.
  String period(String key, {bool short = false}) {
    final parsed = parseSpendingPeriod(key);
    if (parsed == null) return key;
    if (parsed.week != null) {
      return _l10n.shoppingAnalyticsWeekLabel(integer(parsed.week!));
    }
    if (parsed.month != null) {
      final date = DateTime(parsed.year, parsed.month!);
      return short
          ? DateFormat.MMM(_locale).format(date)
          : DateFormat.yMMM(_locale).format(date);
    }
    return DateFormat.y(_locale).format(DateTime(parsed.year));
  }
}

/// Chart highlight: the shopping module hue (`oklch(0.66 0.16 hue)`).
Color shoppingAnalyticsHighlight() =>
    HoomiColors.oklch(0.66, 0.16, HoomiModule.shopping.hue);

/// Quiet bar fill for everything that is not the highlight (design
/// `MeterDetail` bars: white 16 % in dark, hue-tinted 20 % in light).
Color shoppingAnalyticsHair(HoomiGlass g) => g.dark
    ? HoomiColors.oklch(1, 0, 0, 0.16)
    : HoomiColors.oklch(0.5, 0.05, HoomiModule.shopping.hue, 0.2);

/// Hue offsets (degrees from the module highlight) of segments 1..: all at
/// least 60 degrees away from the highlight, widest gaps first.
const _segmentHueOffsets = <double>[
  180,
  60,
  240,
  120,
  300,
  90,
  210,
  150,
  270,
  330,
];

/// Segment colour [index] of a split: the module highlight first, then hues
/// well away from it at one lightness (0.60) that keeps >= 3:1 against both
/// light card bases (neutral and accent tint) and the dark cards, so every
/// store stays distinguishable and readable. Past the table the hues wrap
/// with a lower chroma.
Color shoppingAnalyticsSegmentColor(int index) {
  if (index == 0) return shoppingAnalyticsHighlight();
  final slot = index - 1;
  final lap = slot ~/ _segmentHueOffsets.length;
  return HoomiColors.oklch(
    0.6,
    lap.isEven ? 0.14 : 0.09,
    (HoomiModule.shopping.hue +
            _segmentHueOffsets[slot % _segmentHueOffsets.length]) %
        360,
  );
}
