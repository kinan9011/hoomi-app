import 'dart:math' as math;

import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart' show NumberFormat;

import '../../../../core/theme/hoomi_colors.dart';
import '../../../../core/theme/hoomi_spacing.dart';
import '../../../../l10n/app_localizations.dart';

// Shared helpers for the analytics chart cards (bar / line / donut / list).

/// Y-axis bounds and grid step for a set of chart values.
class ChartYScale {
  const ChartYScale({
    required this.minY,
    required this.maxY,
    required this.interval,
  });

  final double minY;
  final double maxY;
  final double interval;
}

/// Rounds `range / targetTicks` up to a 1, 2 or 5 × 10ⁿ step so the grid
/// lines land on readable values. Never returns 0 (fl_chart asserts on it).
double niceChartInterval(double range, {int targetTicks = 4}) {
  if (!range.isFinite || range <= 0) return 1;
  final raw = range / targetTicks;
  final magnitude = math
      .pow(10, (math.log(raw) / math.ln10).floor())
      .toDouble();
  final normalized = raw / magnitude;
  final step = normalized <= 1
      ? 1
      : normalized <= 2
      ? 2
      : normalized <= 5
      ? 5
      : 10;
  return step * magnitude;
}

/// Bounds that always include 0, survive all-zero / single-value data and
/// ignore non-finite values.
ChartYScale chartYScale(Iterable<double> values) {
  final finite = values.where((v) => v.isFinite).toList(growable: false);
  var lo = 0.0;
  var hi = 0.0;
  for (final v in finite) {
    lo = math.min(lo, v);
    hi = math.max(hi, v);
  }
  if (hi == lo) hi = lo + 1;
  final interval = niceChartInterval(hi - lo);
  return ChartYScale(
    minY: (lo / interval).floor() * interval,
    maxY: (hi / interval).ceil() * interval,
    interval: interval,
  );
}

/// [base] scaled by the ambient text scaler and capped at [max], for chart
/// axis reserved sizes that must grow with large text.
double scaledChartExtent(BuildContext context, double base, {double? max}) {
  final scaled = MediaQuery.textScalerOf(context).scale(base);
  return scaled.clamp(base, max ?? base * 2).toDouble();
}

/// Money formatter for analytics amounts in the household [currencyCode].
/// Falls back to a plain locale number when the code is missing or unknown.
NumberFormat analyticsMoneyFormat(
  String locale,
  String? currencyCode, {
  bool compact = false,
}) {
  final code = currencyCode?.trim().toUpperCase() ?? '';
  if (code.isNotEmpty) {
    try {
      return compact
          ? NumberFormat.compactSimpleCurrency(locale: locale, name: code)
          : NumberFormat.simpleCurrency(locale: locale, name: code);
    } catch (_) {
      // Unknown ISO code — fall through to a plain number.
    }
  }
  return compact
      ? NumberFormat.compact(locale: locale)
      : NumberFormat.decimalPatternDigits(locale: locale, decimalDigits: 2);
}

/// `kind: title. a 1, b 2, … and N more` — a spoken summary for
/// screen readers, since the chart canvas itself is not accessible.
String chartSemanticsSummary(
  AppLocalizations l10n, {
  required String kind,
  required String title,
  required List<String> points,
  int maxPoints = 6,
}) {
  final buffer = StringBuffer('$kind: $title');
  if (points.isNotEmpty) {
    buffer.write('. ${points.take(maxPoints).join(', ')}');
    if (points.length > maxPoints) {
      buffer.write(
        ', ${l10n.dashboardChartMoreValues(points.length - maxPoints)}',
      );
    }
  }
  return buffer.toString();
}

/// Categorical series colors from the Hoomi tokens. The trailing neutral is
/// reserved for the "Other" bucket, so it never reads as a real category.
List<Color> analyticsCategoryPalette(HoomiColors colors) => [
  colors.accent,
  colors.info,
  colors.success,
  colors.warning,
  colors.danger,
];

Color analyticsOtherColor(HoomiColors colors) => colors.inkMuted;

/// One-line axis label that shrinks instead of wrapping (wrapping inside a
/// reserved axis box renders one glyph per line at large text scales).
///
/// The chart canvas runs in an LTR [Directionality] (see
/// [AnalyticsChartFrame]); pass the reading direction as [textDirection] so
/// mixed Arabic text and digits still shape correctly.
class ChartAxisLabel extends StatelessWidget {
  const ChartAxisLabel(this.text, {super.key, this.textDirection});

  final String text;
  final TextDirection? textDirection;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return FittedBox(
      fit: BoxFit.scaleDown,
      child: Text(
        text,
        maxLines: 1,
        softWrap: false,
        textDirection: textDirection,
        style: theme.textTheme.labelSmall?.copyWith(
          color: theme.colorScheme.onSurfaceVariant,
        ),
      ),
    );
  }
}

/// Whether a chart built in [context] should read right-to-left. Call it
/// outside [AnalyticsChartFrame], which forces LTR for its child.
bool chartIsRtl(BuildContext context) =>
    Directionality.maybeOf(context) == TextDirection.rtl;

/// Mirrors [x] within `[minX, maxX]`, so the first value lands on the right.
double mirrorChartX(double x, double minX, double maxX) => minX + maxX - x;

/// [FlTitlesData] with the value (y) axis on the reading-start side: left in
/// LTR, right in RTL. Top titles are hidden.
FlTitlesData chartTitles({
  required AxisTitles bottom,
  required AxisTitles valueAxis,
  required bool rtl,
}) {
  const hidden = AxisTitles(sideTitles: SideTitles(showTitles: false));
  return FlTitlesData(
    bottomTitles: bottom,
    leftTitles: rtl ? hidden : valueAxis,
    rightTitles: rtl ? valueAxis : hidden,
    topTitles: hidden,
  );
}

/// Padding + accessible summary + fixed height for a chart canvas.
///
/// fl_chart does not mirror its painter, so the canvas itself is always laid
/// out LTR and the cards mirror the data instead in RTL locales: x runs
/// right → left (oldest point on the right) and the value axis moves to the
/// right edge via [chartTitles] / [mirrorChartX].
class AnalyticsChartFrame extends StatelessWidget {
  const AnalyticsChartFrame({
    super.key,
    required this.semanticsLabel,
    required this.height,
    required this.child,
  });

  final String semanticsLabel;
  final double height;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsetsDirectional.fromSTEB(
        HoomiSpacing.md,
        HoomiSpacing.sm,
        HoomiSpacing.md,
        HoomiSpacing.md,
      ),
      child: Semantics(
        container: true,
        label: semanticsLabel,
        excludeSemantics: true,
        child: SizedBox(
          height: height,
          child: Directionality(textDirection: TextDirection.ltr, child: child),
        ),
      ),
    );
  }
}
