// Frequency picker for the template form. Supports:
//
//   - Schedule type (daily / weekly / monthly / yearly / every N days).
//   - Interval (1..N).
//   - Weekly days (1..7 checkbox row, only when scheduleType == weekly).
//   - Day-of-month (1..31, only when scheduleType == monthly).
//   - Month anchor + day anchor (monthly/yearly anchors).
//   - Timezone (free-form string).
//   - Start date / end date (epoch-ms strings; optional).
//   - Occurrence count (optional).
//
// The widget is a pure controlled form: it mutates the parent `TemplateForm`
// via [onChanged] (one callback per update). It does not own validation; the
// parent form sheet owns validation.

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../../../core/theme/hoomi_colors.dart';
import '../../../../core/theme/hoomi_spacing.dart';
import '../../../../l10n/app_localizations.dart';
import '../../models/expenses_models.dart';
import '../../data/expenses_templates_page_controller.dart';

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
    ScheduleType.everyNdays => l10n.templatesCardScheduleEveryN(
      form.scheduleInterval,
    ),
  };

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final colors = Theme.of(context).extension<HoomiColors>()!;
    final isWeekly = form.scheduleType == ScheduleType.weekly;
    final isMonthly = form.scheduleType == ScheduleType.monthly;
    final isYearly = form.scheduleType == ScheduleType.yearly;
    final isEveryN = form.scheduleType == ScheduleType.everyNdays;

    final daysOfWeek = _parseDays(form.scheduleDaysOfWeek);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        DropdownButtonFormField<ScheduleType>(
          key: const Key('templateForm.scheduleType'),
          initialValue: form.scheduleType,
          decoration: InputDecoration(
            labelText: l10n.templatesFieldScheduleType,
            border: const OutlineInputBorder(),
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
            onChanged(form.copyWith(scheduleType: v));
          },
        ),
        const SizedBox(height: HoomiSpacing.md),
        TextFormField(
          key: const Key('templateForm.interval'),
          initialValue: form.scheduleInterval.toString(),
          decoration: InputDecoration(
            labelText: l10n.templatesFieldInterval,
            border: const OutlineInputBorder(),
          ),
          keyboardType: TextInputType.number,
          inputFormatters: [FilteringTextInputFormatter.digitsOnly],
          onChanged: (v) {
            final n = int.tryParse(v);
            final clamped = (n != null && n >= 1) ? n : 1;
            onChanged(form.copyWith(scheduleInterval: clamped));
          },
        ),
        if (isEveryN) ...[
          const SizedBox(height: HoomiSpacing.xs),
          Text(
            l10n.templatesFieldEveryNHelper,
            style: TextStyle(color: colors.inkMuted, fontSize: 12),
          ),
        ],
        if (isWeekly) ...[
          const SizedBox(height: HoomiSpacing.md),
          _WeeklyDaysField(
            selected: daysOfWeek,
            onChanged: (selected) {
              onChanged(
                form.copyWith(scheduleDaysOfWeek: _formatDays(selected)),
              );
            },
          ),
        ],
        if (isMonthly) ...[
          const SizedBox(height: HoomiSpacing.md),
          TextFormField(
            key: const Key('templateForm.dayOfMonth'),
            initialValue: form.scheduleDayOfMonth?.toString() ?? '',
            decoration: InputDecoration(
              labelText: l10n.templatesFieldDayOfMonth,
              border: const OutlineInputBorder(),
            ),
            keyboardType: TextInputType.number,
            inputFormatters: [FilteringTextInputFormatter.digitsOnly],
            onChanged: (v) {
              final n = int.tryParse(v);
              onChanged(
                form.copyWith(
                  scheduleDayOfMonth: n,
                  clearScheduleDayOfMonth: n == null,
                ),
              );
            },
          ),
        ],
        if (isMonthly || isYearly) ...[
          const SizedBox(height: HoomiSpacing.md),
          Row(
            children: [
              Expanded(
                child: TextFormField(
                  key: const Key('templateForm.monthAnchor'),
                  initialValue: form.scheduleMonthAnchor?.toString() ?? '',
                  decoration: InputDecoration(
                    labelText: l10n.templatesFieldMonthAnchor,
                    border: const OutlineInputBorder(),
                  ),
                  keyboardType: TextInputType.number,
                  inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                  onChanged: (v) {
                    final n = int.tryParse(v);
                    onChanged(
                      form.copyWith(
                        scheduleMonthAnchor: n,
                        clearScheduleMonthAnchor: n == null,
                      ),
                    );
                  },
                ),
              ),
              const SizedBox(width: HoomiSpacing.sm),
              Expanded(
                child: TextFormField(
                  key: const Key('templateForm.dayAnchor'),
                  initialValue: form.scheduleDayAnchor?.toString() ?? '',
                  decoration: InputDecoration(
                    labelText: l10n.templatesFieldDayAnchor,
                    border: const OutlineInputBorder(),
                  ),
                  keyboardType: TextInputType.number,
                  inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                  onChanged: (v) {
                    final n = int.tryParse(v);
                    onChanged(
                      form.copyWith(
                        scheduleDayAnchor: n,
                        clearScheduleDayAnchor: n == null,
                      ),
                    );
                  },
                ),
              ),
            ],
          ),
        ],
        const SizedBox(height: HoomiSpacing.md),
        TextFormField(
          key: const Key('templateForm.timezone'),
          initialValue: form.scheduleTimezone,
          decoration: InputDecoration(
            labelText: l10n.templatesFieldTimezone,
            border: const OutlineInputBorder(),
          ),
          onChanged: (v) => onChanged(form.copyWith(scheduleTimezone: v)),
        ),
        const SizedBox(height: HoomiSpacing.md),
        Row(
          children: [
            Expanded(
              child: TextFormField(
                key: const Key('templateForm.startDate'),
                initialValue: form.scheduleStartDate == 0
                    ? ''
                    : form.scheduleStartDate.toString(),
                decoration: InputDecoration(
                  labelText: l10n.templatesFieldStartDate,
                  border: const OutlineInputBorder(),
                ),
                keyboardType: TextInputType.number,
                inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                onChanged: (v) {
                  final n = int.tryParse(v) ?? 0;
                  onChanged(form.copyWith(scheduleStartDate: n));
                },
              ),
            ),
            const SizedBox(width: HoomiSpacing.sm),
            Expanded(
              child: TextFormField(
                key: const Key('templateForm.endDate'),
                initialValue: form.scheduleEndDate == 0
                    ? ''
                    : form.scheduleEndDate.toString(),
                decoration: InputDecoration(
                  labelText: l10n.templatesFieldEndDate,
                  border: const OutlineInputBorder(),
                ),
                keyboardType: TextInputType.number,
                inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                onChanged: (v) {
                  final n = int.tryParse(v) ?? 0;
                  onChanged(form.copyWith(scheduleEndDate: n));
                },
              ),
            ),
          ],
        ),
        const SizedBox(height: HoomiSpacing.md),
        TextFormField(
          key: const Key('templateForm.occurrenceCount'),
          initialValue: form.scheduleOccurrenceCount?.toString() ?? '',
          decoration: InputDecoration(
            labelText: l10n.templatesFieldOccurrenceCount,
            border: const OutlineInputBorder(),
          ),
          keyboardType: TextInputType.number,
          inputFormatters: [FilteringTextInputFormatter.digitsOnly],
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
    );
  }
}

class _WeeklyDaysField extends StatelessWidget {
  const _WeeklyDaysField({required this.selected, required this.onChanged});

  final Set<int> selected;
  final ValueChanged<Set<int>> onChanged;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final colors = Theme.of(context).extension<HoomiColors>()!;
    final labels = <String>[
      l10n.templatesWeekdayMon,
      l10n.templatesWeekdayTue,
      l10n.templatesWeekdayWed,
      l10n.templatesWeekdayThu,
      l10n.templatesWeekdayFri,
      l10n.templatesWeekdaySat,
      l10n.templatesWeekdaySun,
    ];
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(
          l10n.templatesFieldDaysOfWeek,
          style: TextStyle(
            color: colors.inkSoft,
            fontSize: 13,
            fontWeight: FontWeight.w600,
          ),
        ),
        const SizedBox(height: HoomiSpacing.xs),
        Wrap(
          spacing: HoomiSpacing.xs,
          runSpacing: HoomiSpacing.xs,
          children: List.generate(7, (i) {
            final day = i + 1;
            final isSelected = selected.contains(day);
            return FilterChip(
              label: Text(labels[i]),
              selected: isSelected,
              onSelected: (v) {
                final next = Set<int>.from(selected);
                if (v) {
                  next.add(day);
                } else {
                  next.remove(day);
                }
                onChanged(next);
              },
            );
          }),
        ),
      ],
    );
  }
}

Set<int> _parseDays(String csv) {
  if (csv.trim().isEmpty) return <int>{};
  return csv
      .split(',')
      .map((s) => int.tryParse(s.trim()))
      .whereType<int>()
      .where((n) => n >= 1 && n <= 7)
      .toSet();
}

String _formatDays(Set<int> days) {
  if (days.isEmpty) return '';
  final sorted = days.toList()..sort();
  return sorted.join(',');
}
