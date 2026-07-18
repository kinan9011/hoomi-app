// import 'package:flutter/material.dart';
// import 'package:flutter_riverpod/flutter_riverpod.dart';
// import 'package:intl/intl.dart';
//
// import '../../../core/theme/hoomi_colors.dart';
// import '../../../core/theme/hoomi_spacing.dart';
// import '../../../core/widgets/error_view.dart';
// import '../../../core/widgets/loading_view.dart';
// import '../../../l10n/app_localizations.dart';
// import '../data/subscription_tracker_repository.dart';
// import '../models/subscription_tracker_models.dart';
//
// final calendarViewMonthProvider = StateProvider.autoDispose<DateTime>((ref) {
//   final now = DateTime.now();
//   return DateTime(now.year, now.month, 1);
// });
//
// final subscriptionTrackerCalendarProvider =
//     FutureProvider.autoDispose<SubscriptionCalendarOut>((ref) {
//   final viewMonth = ref.watch(calendarViewMonthProvider);
//   return ref
//       .read(subscriptionTrackerRepositoryProvider)
//       .fetchCalendar(year: viewMonth.year, month: viewMonth.month);
// });
//
// class SubscriptionTrackerCalendarScreen extends ConsumerWidget {
//   const SubscriptionTrackerCalendarScreen({super.key});
//
//   @override
//   Widget build(BuildContext context, WidgetRef ref) {
//     final l10n = AppLocalizations.of(context)!;
//     final async = ref.watch(subscriptionTrackerCalendarProvider);
//     final viewMonth = ref.watch(calendarViewMonthProvider);
//     final colors = Theme.of(context).extension<HoomiColors>()!;
//
//     return Scaffold(
//       backgroundColor: colors.surface,
//       appBar: AppBar(
//         title: Text(l10n.subTrackerCalendarTitle),
//         backgroundColor: colors.surface,
//         elevation: 0,
//         foregroundColor: colors.ink,
//       ),
//       body: SafeArea(
//         child: Column(
//           children: [
//             _CalendarHeader(viewMonth: viewMonth),
//             Expanded(
//               child: async.when(
//                 data: (cal) => _MonthGrid(
//                   days: cal.days,
//                   viewMonth: viewMonth,
//                 ),
//                 loading: () => const LoadingView(),
//                 error: (e, _) => ErrorView(
//                   message: e.toString(),
//                   retryLabel: l10n.commonRetry,
//                   onRetry: () =>
//                       ref.invalidate(subscriptionTrackerCalendarProvider),
//                 ),
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }
//
// class _CalendarHeader extends ConsumerWidget {
//   const _CalendarHeader({required this.viewMonth});
//   final DateTime viewMonth;
//
//   @override
//   Widget build(BuildContext context, WidgetRef ref) {
//     final l10n = AppLocalizations.of(context)!;
//     final locale = Localizations.localeOf(context).languageCode;
//     final monthFormat = DateFormat.yMMMM(locale);
//     final colors = Theme.of(context).extension<HoomiColors>()!;
//
//     return Padding(
//       padding: const EdgeInsets.symmetric(
//         horizontal: HoomiSpacing.md,
//         vertical: HoomiSpacing.sm,
//       ),
//       child: Row(
//         mainAxisAlignment: MainAxisAlignment.spaceBetween,
//         children: [
//           IconButton(
//             icon: Icon(Icons.chevron_left, color: colors.ink),
//             tooltip: l10n.subTrackerCalendarPrev,
//             onPressed: () {
//               ref.read(calendarViewMonthProvider.notifier).update(
//                     (state) => DateTime(state.year, state.month - 1, 1),
//                   );
//             },
//           ),
//           Text(
//             monthFormat.format(viewMonth),
//             style: Theme.of(context).textTheme.titleLarge?.copyWith(
//                   color: colors.ink,
//                   fontWeight: FontWeight.bold,
//                 ),
//           ),
//           IconButton(
//             icon: Icon(Icons.chevron_right, color: colors.ink),
//             tooltip: l10n.subTrackerCalendarNext,
//             onPressed: () {
//               ref.read(calendarViewMonthProvider.notifier).update(
//                     (state) => DateTime(state.year, state.month + 1, 1),
//                   );
//             },
//           ),
//         ],
//       ),
//     );
//   }
// }
//
// class _MonthGrid extends StatelessWidget {
//   const _MonthGrid({required this.days, required this.viewMonth});
//   final Map<String, List<TrackedSubscriptionOut>> days;
//   final DateTime viewMonth;
//
//   @override
//   Widget build(BuildContext context) {
//     final colors = Theme.of(context).extension<HoomiColors>()!;
//     final locale = Localizations.localeOf(context).languageCode;
//
//     // Calculate calendar days
//     final firstDayOfMonth = DateTime(viewMonth.year, viewMonth.month, 1);
//     final lastDayOfMonth = DateTime(viewMonth.year, viewMonth.month + 1, 0);
//
//     // Weekday is 1-7 (Mon-Sun). We want Monday to be index 0
//     final offset = firstDayOfMonth.weekday - 1;
//     final totalCells = offset + lastDayOfMonth.day;
//     final totalRows = (totalCells / 7).ceil();
//
//     final weekdays = List.generate(7, (index) {
//       // Create dates from a known Monday (e.g. 2026-07-06)
//       final date = DateTime(2026, 7, 6 + index);
//       return DateFormat.E(locale).format(date);
//     });
//
//     return Column(
//       children: [
//         // Weekday headers
//         Padding(
//           padding: const EdgeInsets.symmetric(horizontal: HoomiSpacing.md),
//           child: Row(
//             children: weekdays
//                 .map((day) => Expanded(
//                       child: Center(
//                         child: Text(
//                           day,
//                           style: Theme.of(context).textTheme.labelSmall?.copyWith(
//                                 color: colors.inkMuted,
//                                 fontWeight: FontWeight.bold,
//                               ),
//                         ),
//                       ),
//                     ))
//                 .toList(),
//           ),
//         ),
//         const SizedBox(height: HoomiSpacing.sm),
//         Expanded(
//           child: LayoutBuilder(
//             builder: (context, constraints) {
//               final isDesktop = constraints.maxWidth > 600;
//
//               return ListView.builder(
//                 padding: const EdgeInsets.symmetric(
//                     horizontal: HoomiSpacing.md, vertical: HoomiSpacing.lg),
//                 itemCount: totalRows,
//                 itemBuilder: (context, rowIndex) {
//                   return Row(
//                     children: List.generate(7, (colIndex) {
//                       final cellIndex = rowIndex * 7 + colIndex;
//                       final dayNum = cellIndex - offset + 1;
//
//                       if (dayNum < 1 || dayNum > lastDayOfMonth.day) {
//                         return Expanded(
//                           child: SizedBox(height: isDesktop ? 120 : 80),
//                         );
//                       }
//
//                       final dateStr = DateFormat('yyyy-MM-dd').format(
//                           DateTime(viewMonth.year, viewMonth.month, dayNum));
//                       final subs = days[dateStr] ?? [];
//
//                       return Expanded(
//                         child: _DayCell(
//                           date: DateTime(
//                               viewMonth.year, viewMonth.month, dayNum),
//                           subs: subs,
//                           isDesktop: isDesktop,
//                         ),
//                       );
//                     }),
//                   );
//                 },
//               );
//             },
//           ),
//         ),
//       ],
//     );
//   }
// }
//
// class _DayCell extends StatelessWidget {
//   const _DayCell({
//     required this.date,
//     required this.subs,
//     required this.isDesktop,
//   });
//
//   final DateTime date;
//   final List<TrackedSubscriptionOut> subs;
//   final bool isDesktop;
//
//   @override
//   Widget build(BuildContext context) {
//     final colors = Theme.of(context).extension<HoomiColors>()!;
//     final l10n = AppLocalizations.of(context)!;
//     final locale = Localizations.localeOf(context).languageCode;
//     final now = DateTime.now();
//     final isToday = date.year == now.year &&
//         date.month == now.month &&
//         date.day == now.day;
//     final hasSubs = subs.isNotEmpty;
//
//     // Format totals for multiple currencies if present
//     final formattedTotal = _formatTotalAmount(subs, locale);
//
//     return InkWell(
//       onTap: hasSubs ? () => _showDayDetails(context, subs, date) : null,
//       borderRadius: BorderRadius.circular(HoomiSpacing.radiusMd),
//       child: Container(
//         height: isDesktop ? 120 : 80,
//         margin: const EdgeInsets.all(2),
//         padding: const EdgeInsets.all(HoomiSpacing.xs),
//         decoration: BoxDecoration(
//           color: isToday ? colors.primary.withOpacity(0.1) : colors.surface,
//           borderRadius: BorderRadius.circular(HoomiSpacing.radiusMd),
//           border: Border.all(
//             color: isToday
//                 ? colors.primary
//                 : (hasSubs ? colors.outline : colors.outlineVariant),
//             width: isToday ? 2 : 1,
//           ),
//         ),
//         child: Column(
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [
//             Text(
//               '${date.day}',
//               style: Theme.of(context).textTheme.bodySmall?.copyWith(
//                     color: isToday ? colors.primary : colors.ink,
//                     fontWeight: isToday ? FontWeight.bold : FontWeight.normal,
//                   ),
//             ),
//             if (hasSubs) ...[
//               const SizedBox(height: 2),
//               if (isDesktop) ...[
//                 Text(
//                   l10n.subTrackerCalendarItems(subs.length),
//                   style: Theme.of(context)
//                       .textTheme
//                       .labelSmall
//                       ?.copyWith(color: colors.inkMuted),
//                   overflow: TextOverflow.ellipsis,
//                 ),
//                 Text(
//                   formattedTotal,
//                   style: Theme.of(context).textTheme.labelSmall?.copyWith(
//                         color: colors.ink,
//                         fontWeight: FontWeight.w600,
//                       ),
//                   overflow: TextOverflow.ellipsis,
//                 ),
//               ] else ...[
//                 const Spacer(),
//                 Align(
//                   alignment: Alignment.centerRight,
//                   child: Container(
//                     padding: const EdgeInsets.symmetric(
//                         horizontal: 4, vertical: 2),
//                     decoration: BoxDecoration(
//                       color: colors.primary.withOpacity(0.1),
//                       borderRadius: BorderRadius.circular(4),
//                     ),
//                     child: Text(
//                       '${subs.length}',
//                       style: Theme.of(context).textTheme.labelSmall?.copyWith(
//                             color: colors.primary,
//                             fontSize: 10,
//                             fontWeight: FontWeight.bold,
//                           ),
//                     ),
//                   ),
//                 ),
//               ],
//             ]
//           ],
//         ),
//       ),
//     );
//   }
//
//   String _formatTotalAmount(List<TrackedSubscriptionOut> subscriptions, String locale) {
//     if (subscriptions.isEmpty) return '';
//     final byCurrency = <String, double>{};
//     for (final s in subscriptions) {
//       byCurrency[s.currency] = (byCurrency[s.currency] ?? 0) + s.monthlyAmount;
//     }
//     return byCurrency.entries.map((e) {
//       final f = NumberFormat.simpleCurrency(name: e.key, locale: locale);
//       return f.format(e.value);
//     }).join(' + ');
//   }
//
//   void _showDayDetails(
//       BuildContext context, List<TrackedSubscriptionOut> daySubs, DateTime date) {
//     final colors = Theme.of(context).extension<HoomiColors>()!;
//     final locale = Localizations.localeOf(context).languageCode;
//     final dateStr = DateFormat.yMMMMd(locale).format(date);
//
//     showModalBottomSheet(
//       context: context,
//       backgroundColor: colors.surface,
//       shape: const RoundedRectangleBorder(
//         borderRadius: BorderRadius.vertical(
//             top: Radius.circular(HoomiSpacing.radiusLg)),
//       ),
//       builder: (context) {
//         return SafeArea(
//           child: Padding(
//             padding: const EdgeInsets.all(HoomiSpacing.md),
//             child: Column(
//               mainAxisSize: MainAxisSize.min,
//               crossAxisAlignment: CrossAxisAlignment.start,
//               children: [
//                 Text(
//                   dateStr,
//                   style: Theme.of(context).textTheme.titleMedium?.copyWith(
//                         color: colors.ink,
//                         fontWeight: FontWeight.bold,
//                       ),
//                 ),
//                 const SizedBox(height: HoomiSpacing.md),
//                 Flexible(
//                   child: ListView.builder(
//                     shrinkWrap: true,
//                     itemCount: daySubs.length,
//                     itemBuilder: (context, index) {
//                       final sub = daySubs[index];
//                       final f = NumberFormat.simpleCurrency(
//                           name: sub.currency, locale: locale);
//                       return ListTile(
//                         contentPadding: EdgeInsets.zero,
//                         title: Text(sub.name,
//                             style: TextStyle(color: colors.ink)),
//                         subtitle: Text(
//                             sub.provider.isNotEmpty ? sub.provider : sub.category,
//                             style: TextStyle(color: colors.inkMuted)),
//                         trailing: Text(
//                           f.format(sub.monthlyAmount),
//                           style: TextStyle(
//                               color: colors.ink, fontWeight: FontWeight.bold),
//                         ),
//                       );
//                     },
//                   ),
//                 ),
//               ],
//             ),
//           ),
//         );
//       },
//     );
//   }
// }
