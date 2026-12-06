import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import '../../../../core/theme/hoomi_colors.dart';
import '../../../../core/theme/hoomi_spacing.dart';
import '../../../../l10n/app_localizations.dart';
import '../../models/subscription_tracker_models.dart';
import 'billing_cycle_badge.dart';
import 'subscription_list_enums.dart';

class RenewalForecastHeader extends StatelessWidget {
  const RenewalForecastHeader({super.key, required this.forecast});

  final SubscriptionRenewalForecast forecast;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).extension<HoomiColors>()!;
    final l10n = AppLocalizations.of(context)!;
    final currency = forecast.currency;
    final money = currency == null || currency.isEmpty
        ? formatSubscriptionNumber(context, forecast.monthlyAmount)
        : formatSubscriptionMoney(context, forecast.monthlyAmount, currency);
    return Padding(
      padding: const EdgeInsets.all(HoomiSpacing.md),
      child: Row(
        children: [
          Icon(Icons.event_repeat, color: colors.primary),
          const SizedBox(width: HoomiSpacing.sm),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  l10n.stListRenewalInDays(forecast.daysUntil),
                  style: Theme.of(context).textTheme.titleSmall,
                ),
                const SizedBox(height: 2),
                Text(
                  l10n.subTrackerRenewalAmount(money),
                  style: Theme.of(context).textTheme.bodyMedium,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

/// Backend `paymentHealth`: ok | paused | cancelled | missing_payment_method.
class PaymentHealthPill extends StatelessWidget {
  const PaymentHealthPill({super.key, required this.health});

  final String health;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).extension<HoomiColors>()!;
    final l10n = AppLocalizations.of(context)!;
    final (label, color) = switch (health.toLowerCase()) {
      'ok' || 'good' || 'healthy' => (l10n.stListHealthOk, colors.success),
      'missing_payment_method' => (
        l10n.stListHealthMissingPayment,
        colors.warning,
      ),
      'paused' => (l10n.subTrackerStatusPaused, colors.warning),
      'cancelled' => (l10n.subTrackerStatusCancelled, colors.inkMuted),
      '' => ('—', colors.inkMuted),
      _ => (health, colors.inkMuted),
    };
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: HoomiSpacing.sm,
        vertical: HoomiSpacing.xs,
      ),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.15),
        borderRadius: BorderRadius.circular(HoomiSpacing.radiusFull),
      ),
      child: Text(
        label,
        maxLines: 1,
        overflow: TextOverflow.ellipsis,
        style: TextStyle(color: colors.ink, fontWeight: FontWeight.w600),
      ),
    );
  }
}

/// Localized label for a backend activity `eventType`.
String subscriptionActivityLabel(AppLocalizations l10n, String eventType) {
  return switch (eventType) {
    'created' => l10n.stListActivityCreated,
    'updated' => l10n.stListActivityUpdated,
    'paused' => l10n.stListActivityPaused,
    'resumed' => l10n.stListActivityResumed,
    'cancelled' => l10n.stListActivityCancelled,
    'reactivated' => l10n.stListActivityReactivated,
    'bulk_reminded' => l10n.stListActivityReminded,
    _ => eventType,
  };
}

class ActivityTimeline extends StatelessWidget {
  const ActivityTimeline({super.key, required this.events});

  final List<SubscriptionActivityEventOut> events;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).extension<HoomiColors>()!;
    final l10n = AppLocalizations.of(context)!;
    final fmt = DateFormat.yMMMd(subscriptionIntlLocale(context)).add_jm();
    if (events.isEmpty) {
      return Padding(
        padding: const EdgeInsets.symmetric(
          horizontal: HoomiSpacing.md,
          vertical: HoomiSpacing.sm,
        ),
        child: Text(
          l10n.subTrackerActivityEmpty,
          style: TextStyle(color: colors.inkMuted),
        ),
      );
    }
    return Column(
      children: events
          .map(
            (e) => Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: HoomiSpacing.md,
                vertical: HoomiSpacing.xs,
              ),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    width: 8,
                    height: 8,
                    margin: const EdgeInsetsDirectional.only(
                      top: 6,
                      end: HoomiSpacing.sm,
                    ),
                    decoration: BoxDecoration(
                      color: colors.primary,
                      shape: BoxShape.circle,
                    ),
                  ),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          subscriptionActivityLabel(l10n, e.eventType),
                          style: Theme.of(context).textTheme.labelLarge,
                        ),
                        if (e.message.isNotEmpty)
                          Text(
                            e.message,
                            style: Theme.of(context).textTheme.bodySmall,
                          ),
                        if (e.createdAt != null)
                          Text(
                            fmt.format(e.createdAt!.toLocal()),
                            style: TextStyle(color: colors.inkMuted),
                          ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          )
          .toList(growable: false),
    );
  }
}

class PriceHistoryList extends StatelessWidget {
  const PriceHistoryList({super.key, required this.events});

  final List<SubscriptionPriceEventOut> events;

  @override
  Widget build(BuildContext context) {
    if (events.isEmpty) {
      return const SizedBox.shrink();
    }
    final l10n = AppLocalizations.of(context)!;
    return Column(
      children: events
          .map(
            (e) => ListTile(
              dense: true,
              title: Text(
                formatSubscriptionMoney(context, e.amount, e.currency),
              ),
              // Date on its own subtitle line: as a trailing widget it ate
              // the whole tile width at 320dp / 200% text and threw.
              subtitle: Text(
                [
                  l10n.subTrackerPriceHistoryCurrency(
                    subscriptionCycleLabel(l10n, e.billingCycle),
                    e.currency.toUpperCase(),
                  ),
                  if (e.createdAt != null)
                    formatSubscriptionDate(context, e.createdAt!.toLocal()),
                ].join('\n'),
              ),
            ),
          )
          .toList(growable: false),
    );
  }
}

class DocumentsSummaryTile extends StatelessWidget {
  const DocumentsSummaryTile({
    super.key,
    required this.summary,
    required this.onTap,
  });

  final SubscriptionDocumentsSummary summary;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).extension<HoomiColors>()!;
    final l10n = AppLocalizations.of(context)!;
    return ListTile(
      leading: Icon(Icons.description_outlined, color: colors.primary),
      title: Text(l10n.subTrackerDocumentsCount(summary.count)),
      subtitle: summary.latest != null
          ? Text(
              summary.latest!.title,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            )
          : null,
      trailing: const Icon(Icons.chevron_right),
      onTap: onTap,
    );
  }
}

class CancelReminderBanner extends StatelessWidget {
  const CancelReminderBanner({super.key, required this.deadline});

  final DateTime? deadline;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).extension<HoomiColors>()!;
    if (deadline == null) return const SizedBox.shrink();
    return Container(
      width: double.infinity,
      margin: const EdgeInsets.symmetric(
        horizontal: HoomiSpacing.md,
        vertical: HoomiSpacing.sm,
      ),
      padding: const EdgeInsets.all(HoomiSpacing.sm),
      decoration: BoxDecoration(
        color: colors.warning.withValues(alpha: 0.15),
        borderRadius: BorderRadius.circular(HoomiSpacing.radiusMd),
      ),
      child: Row(
        children: [
          Icon(Icons.alarm, color: colors.warning),
          const SizedBox(width: HoomiSpacing.sm),
          Expanded(
            child: Text(
              AppLocalizations.of(context)!.subTrackerCancelReminder(
                formatSubscriptionDate(context, deadline!),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class TagsChipRow extends StatelessWidget {
  const TagsChipRow({super.key, required this.tags});

  final List<String> tags;

  @override
  Widget build(BuildContext context) {
    if (tags.isEmpty) return const SizedBox.shrink();
    return Padding(
      padding: const EdgeInsets.symmetric(
        horizontal: HoomiSpacing.md,
        vertical: HoomiSpacing.xs,
      ),
      child: Wrap(
        spacing: HoomiSpacing.xs,
        runSpacing: HoomiSpacing.xs,
        children: tags
            .map(
              (t) => Chip(
                label: Text(t, maxLines: 1, overflow: TextOverflow.ellipsis),
              ),
            )
            .toList(),
      ),
    );
  }
}
