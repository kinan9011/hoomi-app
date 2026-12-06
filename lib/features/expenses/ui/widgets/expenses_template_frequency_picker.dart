// Frequency picker for the template form. Supports:
//
//   - Schedule type (daily / weekly / monthly / yearly / every N days).
//   - Interval ("repeat every N <unit>", 1..N).
//   - Weekly days (chips, only when scheduleType == weekly).
//   - Monthly: "on day N" (scheduleDayOfMonth) or "on the Nth <weekday>"
//     (scheduleMonthAnchor = 1..5, scheduleDayAnchor = 1..7, Mon = 1).
//   - Yearly: month (scheduleMonthAnchor = 1..12) + day of month.
//   - Optional start date, end condition (never / on date / after N times)
//     and IANA timezone.
//
// Wire formats follow the Vue `FrequencyPicker.vue` so templates round-trip
// between clients: `scheduleDaysOfWeek` is a comma-separated list of English
// weekday names ("monday,wednesday"), dates are epoch ms at local midnight.
//
// The widget is a pure controlled form: it mutates the parent `TemplateForm`
// via [onChanged] (one callback per update). It does not own validation; the
// parent form sheet owns validation.

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:intl/intl.dart';

import '../../../../core/theme/hoomi_spacing.dart';
import '../../../../core/widgets/glass/glass.dart';
import '../../../../l10n/app_localizations.dart';
import '../../models/expenses_models.dart';
import '../../data/expenses_templates_page_controller.dart';

/// Wire names for `scheduleDaysOfWeek`, index 0 = Monday.
const List<String> kTemplateWeekdayWire = <String>[
  'monday',
  'tuesday',
  'wednesday',
  'thursday',
  'friday',
  'saturday',
  'sunday',
];

/// Parses `scheduleDaysOfWeek` into ISO weekday numbers (Mon = 1 … Sun = 7).
/// Accepts the Vue wire format (names) and the legacy numeric format.
Set<int> parseTemplateDaysOfWeek(String csv) {
  final out = <int>{};
  for (final raw in csv.split(',')) {
    final s = raw.trim().toLowerCase();
    if (s.isEmpty) continue;
    final n = int.tryParse(s);
    if (n != null) {
      if (n >= 1 && n <= 7) out.add(n);
      continue;
    }
    final idx = kTemplateWeekdayWire.indexWhere(
      (w) => w == s || w.startsWith(s),
    );
    if (idx >= 0) out.add(idx + 1);
  }
  return out;
}

/// Serialises ISO weekday numbers into the Vue wire format.
String formatTemplateDaysOfWeek(Set<int> days) {
  final sorted = days.where((d) => d >= 1 && d <= 7).toList()..sort();
  return sorted.map((d) => kTemplateWeekdayWire[d - 1]).join(',');
}

/// Localised weekday name for ISO weekday [day] (Mon = 1).
String templateWeekdayName(String locale, int day, {bool short = false}) {
  // 2024-01-01 was a Monday.
  final date = DateTime(2024, 1, day);
  return (short ? DateFormat.E(locale) : DateFormat.EEEE(locale)).format(date);
}

/// Epoch-ms of local midnight for [d].
int templateDateToMs(DateTime d) =>
    DateTime(d.year, d.month, d.day).millisecondsSinceEpoch;

enum _EndCondition { never, onDate, after }

class TemplateFrequencyPicker extends StatelessWidget {
  const TemplateFrequencyPicker({
    super.key,
    required this.form,
    required this.onChanged,
  });

  final TemplateForm form;
  final ValueChanged<TemplateForm> onChanged;

  String _scheduleLabel(ScheduleType t, AppLocalizations l10n) => switch (t) {
    ScheduleType.daily => l10n.templatesCardScheduleDaily,
    ScheduleType.weekly => l10n.templatesCardScheduleWeekly,
    ScheduleType.monthly => l10n.templatesCardScheduleMonthly,
    ScheduleType.yearly => l10n.templatesCardScheduleYearly,
    ScheduleType.everyNdays => l10n.expensesTemplateScheduleEveryNDays,
  };

  String _unitLabel(AppLocalizations l10n) => switch (form.scheduleType) {
    ScheduleType.daily ||
    ScheduleType.everyNdays => l10n.expensesTemplateUnitDays,
    ScheduleType.weekly => l10n.expensesTemplateUnitWeeks,
    ScheduleType.monthly => l10n.expensesTemplateUnitMonths,
    ScheduleType.yearly => l10n.expensesTemplateUnitYears,
  };

  _EndCondition get _endCondition {
    if (form.scheduleOccurrenceCount != null) return _EndCondition.after;
    if (form.scheduleEndDate > 0) return _EndCondition.onDate;
    return _EndCondition.never;
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final locale = Localizations.localeOf(context).toString();
    final isWeekly = form.scheduleType == ScheduleType.weekly;
    final isMonthly = form.scheduleType == ScheduleType.monthly;
    final isYearly = form.scheduleType == ScheduleType.yearly;
    final monthlyByWeekday = isMonthly && form.scheduleMonthAnchor != null;
    final end = _endCondition;

    final dayItems = [
      for (var d = 1; d <= 31; d++)
        DropdownMenuItem<int>(value: d, child: Text('$d')),
    ];
    final dom = form.scheduleDayOfMonth;
    final domValue = dom != null && dom >= 1 && dom <= 31 ? dom : null;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      mainAxisSize: MainAxisSize.min,
      children: [
        DropdownButtonFormField<ScheduleType>(
          key: const Key('templateForm.scheduleType'),
          initialValue: form.scheduleType,
          isExpanded: true,
          decoration: InputDecoration(
            labelText: l10n.templatesFieldScheduleType,
          ),
          items: ScheduleType.values
              .map(
                (t) => DropdownMenuItem(
                  value: t,
                  child: Text(_scheduleLabel(t, l10n)),
                ),
              )
              .toList(),
          onChanged: (v) {
            if (v == null) return;
            // Anchors mean different things per type (Nth weekday vs month);
            // reset them so a stale value never leaks into the new type.
            onChanged(
              form.copyWith(
                scheduleType: v,
                clearScheduleMonthAnchor: true,
                clearScheduleDayAnchor: true,
              ),
            );
          },
        ),
        const SizedBox(height: HoomiSpacing.md),
        TextFormField(
          key: const Key('templateForm.interval'),
          initialValue: form.scheduleInterval < 1
              ? '1'
              : form.scheduleInterval.toString(),
          decoration: InputDecoration(
            labelText: l10n.expensesTemplateRepeatEvery,
            suffixText: _unitLabel(l10n),
          ),
          keyboardType: TextInputType.number,
          textInputAction: TextInputAction.next,
          inputFormatters: [
            FilteringTextInputFormatter.digitsOnly,
            LengthLimitingTextInputFormatter(3),
          ],
          onChanged: (v) {
            final n = int.tryParse(v);
            final clamped = (n != null && n >= 1) ? n : 1;
            onChanged(form.copyWith(scheduleInterval: clamped));
          },
        ),
        if (isWeekly) ...[
          const SizedBox(height: HoomiSpacing.md),
          _WeeklyDaysField(
            locale: locale,
            selected: parseTemplateDaysOfWeek(form.scheduleDaysOfWeek),
            onChanged: (selected) {
              onChanged(
                form.copyWith(
                  scheduleDaysOfWeek: formatTemplateDaysOfWeek(selected),
                ),
              );
            },
          ),
        ],
        if (isMonthly) ...[
          const SizedBox(height: HoomiSpacing.md),
          HSeg<bool>(
            options: [
              HSegOption(
                value: false,
                label: l10n.expensesTemplateMonthlyOnDay,
              ),
              HSegOption(
                value: true,
                label: l10n.expensesTemplateMonthlyOnWeekday,
              ),
            ],
            value: monthlyByWeekday,
            onChanged: (byWeekday) {
              onChanged(
                byWeekday
                    ? form.copyWith(
                        clearScheduleDayOfMonth: true,
                        scheduleMonthAnchor: form.scheduleMonthAnchor ?? 1,
                        scheduleDayAnchor: form.scheduleDayAnchor ?? 1,
                      )
                    : form.copyWith(
                        clearScheduleMonthAnchor: true,
                        clearScheduleDayAnchor: true,
                      ),
              );
            },
          ),
          const SizedBox(height: HoomiSpacing.md),
          if (!monthlyByWeekday)
            DropdownButtonFormField<int>(
              key: const Key('templateForm.dayOfMonth'),
              initialValue: domValue,
              isExpanded: true,
              decoration: InputDecoration(
                labelText: l10n.templatesFieldDayOfMonth,
                helperText: l10n.expensesTemplateDayOfMonthHelper,
                helperMaxLines: 2,
              ),
              items: dayItems,
              onChanged: (v) => onChanged(
                form.copyWith(
                  scheduleDayOfMonth: v,
                  clearScheduleDayOfMonth: v == null,
                ),
              ),
            )
          else
            Row(
              children: [
                Expanded(
                  child: DropdownButtonFormField<int>(
                    key: const Key('templateForm.monthAnchor'),
                    initialValue: (form.scheduleMonthAnchor ?? 1).clamp(1, 5),
                    isExpanded: true,
                    items: [
                      for (var n = 1; n <= 5; n++)
                        DropdownMenuItem(
                          value: n,
                          child: Text(_ordinal(n, l10n)),
                        ),
                    ],
                    onChanged: (v) =>
                        onChanged(form.copyWith(scheduleMonthAnchor: v ?? 1)),
                  ),
                ),
                const SizedBox(width: HoomiSpacing.sm),
                Expanded(
                  child: DropdownButtonFormField<int>(
                    key: const Key('templateForm.dayAnchor'),
                    initialValue: (form.scheduleDayAnchor ?? 1).clamp(1, 7),
                    isExpanded: true,
                    items: [
                      for (var d = 1; d <= 7; d++)
                        DropdownMenuItem(
                          value: d,
                          child: Text(templateWeekdayName(locale, d)),
                        ),
                    ],
                    onChanged: (v) =>
                        onChanged(form.copyWith(scheduleDayAnchor: v ?? 1)),
                  ),
                ),
              ],
            ),
        ],
        if (isYearly) ...[
          const SizedBox(height: HoomiSpacing.md),
          Row(
            children: [
              Expanded(
                child: DropdownButtonFormField<int>(
                  key: const Key('templateForm.monthAnchor'),
                  initialValue:
                      form.scheduleMonthAnchor != null &&
                          form.scheduleMonthAnchor! >= 1 &&
                          form.scheduleMonthAnchor! <= 12
                      ? form.scheduleMonthAnchor
                      : null,
                  isExpanded: true,
                  decoration: InputDecoration(
                    labelText: l10n.expensesTemplateMonth,
                  ),
                  items: [
                    for (var m = 1; m <= 12; m++)
                      DropdownMenuItem(
                        value: m,
                        child: Text(
                          DateFormat.MMMM(locale).format(DateTime(2024, m)),
                        ),
                      ),
                  ],
                  onChanged: (v) => onChanged(
                    form.copyWith(
                      scheduleMonthAnchor: v,
                      clearScheduleMonthAnchor: v == null,
                    ),
                  ),
                ),
              ),
              const SizedBox(width: HoomiSpacing.sm),
              Expanded(
                child: DropdownButtonFormField<int>(
                  key: const Key('templateForm.dayOfMonth'),
                  initialValue: domValue,
                  isExpanded: true,
                  decoration: InputDecoration(
                    labelText: l10n.templatesFieldDayOfMonth,
                  ),
                  items: dayItems,
                  onChanged: (v) => onChanged(
                    form.copyWith(
                      scheduleDayOfMonth: v,
                      clearScheduleDayOfMonth: v == null,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ],
        const SizedBox(height: HoomiSpacing.md),
        TemplateDateField(
          fieldKey: const Key('templateForm.startDate'),
          label: l10n.expensesTemplateStartDate,
          valueMs: form.scheduleStartDate,
          clearable: true,
          onChanged: (ms) => onChanged(form.copyWith(scheduleStartDate: ms)),
        ),
        const SizedBox(height: HoomiSpacing.md),
        Text(
          l10n.expensesTemplateEnds,
          style: hText(context, 14.5, weight: FontWeight.w800),
        ),
        const SizedBox(height: HoomiSpacing.sm),
        HSeg<_EndCondition>(
          key: const Key('templateForm.endCondition'),
          options: [
            HSegOption(
              value: _EndCondition.never,
              label: l10n.expensesTemplateEndsNever,
            ),
            HSegOption(
              value: _EndCondition.onDate,
              label: l10n.expensesTemplateEndsOnDate,
            ),
            HSegOption(
              value: _EndCondition.after,
              label: l10n.expensesTemplateEndsAfter,
            ),
          ],
          value: end,
          onChanged: (condition) {
            switch (condition) {
              case _EndCondition.never:
                onChanged(
                  form.copyWith(
                    scheduleEndDate: 0,
                    clearScheduleOccurrenceCount: true,
                  ),
                );
              case _EndCondition.onDate:
                final base = DateTime.now().add(const Duration(days: 365));
                onChanged(
                  form.copyWith(
                    clearScheduleOccurrenceCount: true,
                    scheduleEndDate: form.scheduleEndDate > 0
                        ? form.scheduleEndDate
                        : templateDateToMs(base),
                  ),
                );
              case _EndCondition.after:
                onChanged(
                  form.copyWith(
                    scheduleEndDate: 0,
                    scheduleOccurrenceCount: form.scheduleOccurrenceCount ?? 12,
                  ),
                );
            }
          },
        ),
        if (end == _EndCondition.onDate) ...[
          const SizedBox(height: HoomiSpacing.md),
          TemplateDateField(
            fieldKey: const Key('templateForm.endDate'),
            label: l10n.expensesTemplateEndDate,
            valueMs: form.scheduleEndDate,
            onChanged: (ms) => onChanged(form.copyWith(scheduleEndDate: ms)),
          ),
        ],
        if (end == _EndCondition.after) ...[
          const SizedBox(height: HoomiSpacing.md),
          TextFormField(
            key: const Key('templateForm.occurrenceCount'),
            initialValue: form.scheduleOccurrenceCount?.toString() ?? '',
            decoration: InputDecoration(
              labelText: l10n.expensesTemplateOccurrences,
            ),
            keyboardType: TextInputType.number,
            inputFormatters: [
              FilteringTextInputFormatter.digitsOnly,
              LengthLimitingTextInputFormatter(4),
            ],
            onChanged: (v) {
              final n = int.tryParse(v);
              onChanged(
                form.copyWith(
                  scheduleOccurrenceCount: n,
                  clearScheduleOccurrenceCount: n == null,
                ),
              );
            },
          ),
        ],
        const SizedBox(height: HoomiSpacing.md),
        TextFormField(
          key: const Key('templateForm.timezone'),
          initialValue: form.scheduleTimezone,
          decoration: InputDecoration(
            labelText:
                '${l10n.templatesFieldTimezone} '
                '(${l10n.commonOptional})',
            hintText: l10n.expensesTemplateTimezoneHint,
          ),
          autocorrect: false,
          onChanged: (v) =>
              onChanged(form.copyWith(scheduleTimezone: v.trim())),
        ),
      ],
    );
  }

  String _ordinal(int n, AppLocalizations l10n) => switch (n) {
    1 => l10n.expensesTemplateOrdinal1,
    2 => l10n.expensesTemplateOrdinal2,
    3 => l10n.expensesTemplateOrdinal3,
    4 => l10n.expensesTemplateOrdinal4,
    _ => l10n.expensesTemplateOrdinal5,
  };
}

/// Read-only date field that opens a date picker. [valueMs] of 0 means
/// "not set"; with [clearable] a clear button resets it to 0.
class TemplateDateField extends StatelessWidget {
  const TemplateDateField({
    super.key,
    required this.fieldKey,
    required this.label,
    required this.valueMs,
    required this.onChanged,
    this.clearable = false,
    this.errorText,
  });

  final Key fieldKey;
  final String label;
  final int valueMs;
  final ValueChanged<int> onChanged;
  final bool clearable;
  final String? errorText;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final locale = Localizations.localeOf(context).toString();
    final hasValue = valueMs > 0;
    final display = hasValue
        ? DateFormat.yMMMEd(
            locale,
          ).format(DateTime.fromMillisecondsSinceEpoch(valueMs))
        : '—';
    return InkWell(
      key: fieldKey,
      borderRadius: BorderRadius.circular(HoomiSpacing.radiusXs),
      onTap: () async {
        final now = DateTime.now();
        final initial = hasValue
            ? DateTime.fromMillisecondsSinceEpoch(valueMs)
            : now;
        final picked = await showDatePicker(
          context: context,
          initialDate: initial,
          firstDate: DateTime(2000),
          lastDate: DateTime(2100),
        );
        if (picked != null) onChanged(templateDateToMs(picked));
      },
      child: InputDecorator(
        decoration: InputDecoration(
          labelText: label,
          errorText: errorText,
          suffixIcon: clearable && hasValue
              ? IconButton(
                  tooltip: l10n.expensesTemplateClearDate,
                  icon: const Icon(Icons.clear),
                  onPressed: () => onChanged(0),
                )
              : const Icon(Icons.calendar_today_outlined),
        ),
        child: Text(display),
      ),
    );
  }
}

class _WeeklyDaysField extends StatelessWidget {
  const _WeeklyDaysField({
    required this.locale,
    required this.selected,
    required this.onChanged,
  });

  final String locale;
  final Set<int> selected;
  final ValueChanged<Set<int>> onChanged;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(
          l10n.templatesFieldDaysOfWeek,
          style: hText(context, 14.5, weight: FontWeight.w800),
        ),
        const SizedBox(height: HoomiSpacing.sm),
        Wrap(
          spacing: HoomiSpacing.sm,
          runSpacing: HoomiSpacing.sm,
          children: List.generate(7, (i) {
            final day = i + 1;
            final isSelected = selected.contains(day);
            return Tooltip(
              message: templateWeekdayName(locale, day),
              child: HChip(
                label: templateWeekdayName(locale, day, short: true),
                selected: isSelected,
                onTap: () {
                  final next = Set<int>.from(selected);
                  if (isSelected) {
                    next.remove(day);
                  } else {
                    next.add(day);
                  }
                  onChanged(next);
                },
              ),
            );
          }),
        ),
      ],
    );
  }
}
