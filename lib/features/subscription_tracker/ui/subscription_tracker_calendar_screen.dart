import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';

import '../../../core/theme/hoomi_colors.dart';
import '../../../core/theme/hoomi_spacing.dart';
import '../../../core/widgets/error_view.dart';
import '../../../core/widgets/loading_view.dart';
import '../../../l10n/app_localizations.dart';
import '../data/subscription_tracker_repository.dart';
import '../models/subscription_tracker_models.dart';

final subscriptionTrackerCalendarProvider =
    FutureProvider.autoDispose<SubscriptionCalendarOut>((ref) {
      final now = DateTime.now();
      return ref
          .read(subscriptionTrackerRepositoryProvider)
          .fetchCalendar(year: now.year, month: now.month + 1);
    });

class SubscriptionTrackerCalendarScreen extends ConsumerWidget {
  const SubscriptionTrackerCalendarScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final async = ref.watch(subscriptionTrackerCalendarProvider);
    return Scaffold(
      appBar: AppBar(title: Text(l10n.subTrackerCalendarTitle)),
      body: SafeArea(
        child: async.when(
          data: (cal) => _MonthGrid(days: cal.days),
          loading: () => const LoadingView(),
          error: (e, _) => ErrorView(
            message: e.toString(),
            retryLabel: 'Retry',
            onRetry: () => ref.invalidate(subscriptionTrackerCalendarProvider),
          ),
        ),
      ),
    );
  }
}

class _MonthGrid extends StatelessWidget {
  const _MonthGrid({required this.days});
  final Map<String, List<TrackedSubscriptionOut>> days;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).extension<HoomiColors>()!;
    final money = NumberFormat.simpleCurrency(name: 'USD');
    if (days.isEmpty) {
      return Center(
        child: Text(
          AppLocalizations.of(context)!.subTrackerCalendarEmpty,
          style: TextStyle(color: colors.inkMuted),
        ),
      );
    }
    return GridView.builder(
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 7,
        childAspectRatio: 1.0,
      ),
      itemCount: days.length,
      itemBuilder: (context, i) {
        final entry = days.entries.elementAt(i);
        final sum = entry.value.fold<double>(
          0,
          (acc, s) => acc + s.monthlyAmount,
        );
        return Container(
          margin: const EdgeInsets.all(2),
          padding: const EdgeInsets.all(4),
          decoration: BoxDecoration(
            color: colors.surface,
            borderRadius: BorderRadius.circular(HoomiSpacing.radiusMd),
            border: Border.all(color: colors.outlineVariant),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(entry.key, style: Theme.of(context).textTheme.labelSmall),
              const SizedBox(height: 4),
              Text(
                '${entry.value.length} • ${money.format(sum)}',
                style: Theme.of(
                  context,
                ).textTheme.bodySmall?.copyWith(color: colors.inkMuted),
              ),
            ],
          ),
        );
      },
    );
  }
}
