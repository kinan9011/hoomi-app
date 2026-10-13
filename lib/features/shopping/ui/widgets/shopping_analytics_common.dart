import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';

import '../../../../core/theme/hoomi_colors.dart';
import '../../../../core/theme/hoomi_spacing.dart';
import '../../../../core/widgets/section_header.dart';
import '../../../../l10n/app_localizations.dart';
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
    final theme = Theme.of(context);
    final colors = theme.extension<HoomiColors>()!;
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
            Padding(
              padding: const EdgeInsetsDirectional.only(
                bottom: HoomiSpacing.sm,
              ),
              child: _SectionStaleError(onRetry: onRetry),
            )
          else if (value.isLoading)
            const Padding(
              padding: EdgeInsetsDirectional.only(bottom: HoomiSpacing.sm),
              child: _SectionRefreshProgress(),
            ),
          builder(context, data),
        ],
      );
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Semantics(header: true, child: SectionHeader(label: title)),
        if (subtitle != null) ...[
          Text(
            subtitle!,
            style: theme.textTheme.bodyMedium?.copyWith(color: colors.inkMuted),
          ),
          const SizedBox(height: HoomiSpacing.md),
        ] else
          const SizedBox(height: HoomiSpacing.xs),
        body,
      ],
    );
  }
}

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
    final theme = Theme.of(context);
    final colors = theme.extension<HoomiColors>()!;

    return Card(
      elevation: 0,
      margin: EdgeInsets.zero,
      color: colors.surface,
      clipBehavior: Clip.antiAlias,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(HoomiSpacing.radiusXl),
        side: BorderSide(color: colors.hairlineSoft),
      ),
      child: Padding(
        padding: const EdgeInsets.all(HoomiSpacing.lg),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            if (title != null) ...[
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(
                    child: Text(
                      title!,
                      style: theme.textTheme.titleMedium?.copyWith(
                        color: colors.ink,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ),
                  if (trailing != null) ...[
                    const SizedBox(width: HoomiSpacing.sm),
                    trailing!,
                  ],
                ],
              ),
              const SizedBox(height: HoomiSpacing.md),
            ],
            child,
          ],
        ),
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
    final colors = Theme.of(context).extension<HoomiColors>()!;
    final textTheme = Theme.of(context).textTheme;

    return ConstrainedBox(
      constraints: const BoxConstraints(minHeight: 132),
      child: Center(
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: HoomiSpacing.md),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(icon, size: 36, color: colors.inkMuted),
              const SizedBox(height: HoomiSpacing.sm),
              Text(
                message,
                textAlign: TextAlign.center,
                style: textTheme.bodyMedium?.copyWith(color: colors.inkMuted),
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
    final textTheme = Theme.of(context).textTheme;
    final colors = Theme.of(context).extension<HoomiColors>()!;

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
                const SizedBox(height: HoomiSpacing.md),
                Text(
                  l10n.shoppingAnalyticsLoading,
                  textAlign: TextAlign.center,
                  style: textTheme.bodyMedium?.copyWith(color: colors.inkMuted),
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
      child: const LinearProgressIndicator(minHeight: 2),
    );
  }
}

class _SectionStaleError extends StatelessWidget {
  const _SectionStaleError({required this.onRetry});

  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).extension<HoomiColors>()!;
    final textTheme = Theme.of(context).textTheme;
    final l10n = AppLocalizations.of(context)!;

    return Container(
      padding: const EdgeInsetsDirectional.fromSTEB(
        HoomiSpacing.md,
        HoomiSpacing.xs,
        HoomiSpacing.xs,
        HoomiSpacing.xs,
      ),
      decoration: BoxDecoration(
        color: colors.warning.withValues(alpha: 0.12),
        borderRadius: BorderRadius.circular(HoomiSpacing.radiusLg),
        border: Border.all(color: colors.warning.withValues(alpha: 0.28)),
      ),
      child: Row(
        children: [
          Icon(Icons.info_outline, color: colors.warning),
          const SizedBox(width: HoomiSpacing.sm),
          Expanded(
            child: Text(
              l10n.shoppingAnalyticsStaleDataError,
              style: textTheme.bodySmall?.copyWith(color: colors.ink),
            ),
          ),
          const SizedBox(width: HoomiSpacing.xs),
          TextButton(
            onPressed: onRetry,
            child: Text(l10n.shoppingAnalyticsRetry),
          ),
        ],
      ),
    );
  }
}

class _SectionFailure extends StatelessWidget {
  const _SectionFailure({required this.onRetry});

  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).extension<HoomiColors>()!;
    final textTheme = Theme.of(context).textTheme;
    final l10n = AppLocalizations.of(context)!;

    return ShoppingAnalyticsCard(
      child: Column(
        children: [
          Icon(Icons.cloud_off_outlined, size: 36, color: colors.danger),
          const SizedBox(height: HoomiSpacing.sm),
          Text(
            l10n.shoppingAnalyticsSectionLoadError,
            textAlign: TextAlign.center,
            style: textTheme.bodyMedium?.copyWith(color: colors.ink),
          ),
          const SizedBox(height: HoomiSpacing.md),
          FilledButton.tonalIcon(
            onPressed: onRetry,
            icon: const Icon(Icons.refresh),
            label: Text(l10n.shoppingAnalyticsRetry),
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

const _segmentPalette = <Color Function(HoomiColors)>[
  _accent,
  _info,
  _success,
  _warning,
  _inkSoft,
  _danger,
];

/// Categorical color for chart segment [index], cycling through theme tokens.
Color shoppingAnalyticsSegmentColor(int index, HoomiColors colors) =>
    _segmentPalette[index % _segmentPalette.length](colors);

Color _accent(HoomiColors colors) => colors.accent;
Color _info(HoomiColors colors) => colors.info;
Color _success(HoomiColors colors) => colors.success;
Color _warning(HoomiColors colors) => colors.warning;
Color _inkSoft(HoomiColors colors) => colors.inkSoft;
Color _danger(HoomiColors colors) => colors.danger;
