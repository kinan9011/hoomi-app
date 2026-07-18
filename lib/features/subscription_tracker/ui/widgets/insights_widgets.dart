import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import '../../../../core/theme/hoomi_colors.dart';
import '../../../../core/theme/hoomi_spacing.dart';
import '../../../../l10n/app_localizations.dart';
import '../../models/subscription_tracker_models.dart';

class RenewalForecastHeader extends StatelessWidget {
  const RenewalForecastHeader({super.key, required this.forecast});

  final SubscriptionRenewalForecast forecast;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).extension<HoomiColors>()!;
    final l10n = AppLocalizations.of(context)!;
    final money = NumberFormat.simpleCurrency(
      name: 'USD',
    ).format(forecast.monthlyAmount);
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
                  l10n.subTrackerRenewalInDays(forecast.daysUntil),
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

class PaymentHealthPill extends StatelessWidget {
  const PaymentHealthPill({super.key, required this.health});

  final String health;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).extension<HoomiColors>()!;
    final color = switch (health.toLowerCase()) {
      'good' || 'healthy' => colors.success,
      'risk' || 'attention' => colors.warning,
      _ => colors.inkMuted,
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
        health.isEmpty ? '—' : health,
        style: TextStyle(color: color, fontWeight: FontWeight.w600),
      ),
    );
  }
}

class ActivityTimeline extends StatelessWidget {
  const ActivityTimeline({super.key, required this.events});

  final List<SubscriptionActivityEventOut> events;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).extension<HoomiColors>()!;
    final fmt = DateFormat.yMMMd().add_jm();
    if (events.isEmpty) {
      return Padding(
        padding: const EdgeInsets.symmetric(
          horizontal: HoomiSpacing.md,
          vertical: HoomiSpacing.sm,
        ),
        child: Text(
          AppLocalizations.of(context)!.subTrackerActivityEmpty,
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
                    margin: const EdgeInsets.only(top: 6, right: 8),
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
                          e.eventType,
                          style: Theme.of(context).textTheme.labelLarge,
                        ),
                        if (e.message.isNotEmpty)
                          Text(
                            e.message,
                            style: Theme.of(context).textTheme.bodySmall,
                          ),
                        Text(
                          e.createdAt != null
                              ? fmt.format(e.createdAt!.toLocal())
                              : '',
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
    final fmt = DateFormat.yMMMd();
    final money = NumberFormat.simpleCurrency(name: 'USD');
    if (events.isEmpty) {
      return const SizedBox.shrink();
    }
    return Column(
      children: events
          .map(
            (e) => ListTile(
              dense: true,
              title: Text(money.format(e.amount)),
              subtitle: Text(
                AppLocalizations.of(
                  context,
                )!.subTrackerPriceHistoryCurrency(e.billingCycle, e.currency),
              ),
              trailing: Text(
                e.createdAt != null ? fmt.format(e.createdAt!) : '',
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
      subtitle: summary.latest != null ? Text(summary.latest!.title) : null,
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
    final fmt = DateFormat.yMMMd();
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
              AppLocalizations.of(
                context,
              )!.subTrackerCancelReminder(fmt.format(deadline!)),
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
        children: tags.map((t) => Chip(label: Text(t))).toList(),
      ),
    );
  }
}
