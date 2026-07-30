// Phase 111 — UI-14. Format preferences screen (date / time / number / calendar).

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/theme/hoomi_colors.dart';
import '../../../core/theme/hoomi_spacing.dart';
import '../../../l10n/app_localizations.dart';
import '../data/format_preferences_controller.dart';
import '../models/expenses_models.dart';

/// Form screen for per-group display format preferences.
class ExpensesFormatPreferencesScreen extends ConsumerStatefulWidget {
  const ExpensesFormatPreferencesScreen({super.key, this.showAppBar = true});

  final bool showAppBar;

  @override
  ConsumerState<ExpensesFormatPreferencesScreen> createState() =>
      _ExpensesFormatPreferencesScreenState();
}

class _ExpensesFormatPreferencesScreenState
    extends ConsumerState<ExpensesFormatPreferencesScreen> {
  final _dateFmtCtrl = TextEditingController();
  final _numberFmtCtrl = TextEditingController();

  @override
  void dispose() {
    _dateFmtCtrl.dispose();
    _numberFmtCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final colors = Theme.of(context).extension<HoomiColors>()!;
    final state = ref.watch(formatPreferencesControllerProvider);
    final controller = ref.read(formatPreferencesControllerProvider.notifier);

    final prefs = state.preferences;
    // Lazy-init controllers once the prefs arrive.
    if (prefs != null && _dateFmtCtrl.text.isEmpty) {
      _dateFmtCtrl.text = prefs.dateFormat;
      _numberFmtCtrl.text = prefs.numberFormat;
    }

    return Scaffold(
      appBar: widget.showAppBar
          ? AppBar(
              title: Text(l10n.expensesFormatTitle),
              actions: [
                IconButton(
                  icon: const Icon(Icons.save_outlined),
                  onPressed:
                      prefs == null || state.status == FormatPreferencesStatus.saving
                      ? null
                      : () => _save(context, controller),
                ),
              ],
            )
          : null,
      body: SafeArea(
        top: !widget.showAppBar,
        child: _body(context, state, prefs, colors, l10n, controller),
      ),
    );
  }

  Widget _body(
    BuildContext context,
    FormatPreferencesState state,
    FormatPreferences? prefs,
    HoomiColors colors,
    AppLocalizations l10n,
    FormatPreferencesController controller,
  ) {
    switch (state.status) {
      case FormatPreferencesStatus.loading:
      case FormatPreferencesStatus.saving:
        if (prefs == null) {
          return const Center(child: CircularProgressIndicator());
        }
        return _form(context, prefs, colors, l10n, controller);
      case FormatPreferencesStatus.error:
        if (prefs == null) {
          return _ErrorState(message: state.error?.toString() ?? '');
        }
        return Column(
          children: [
            _Banner(
              text: state.error?.toString() ?? l10n.expensesFormatLoadError,
              colors: colors,
            ),
            Expanded(child: _form(context, prefs, colors, l10n, controller)),
          ],
        );
      case FormatPreferencesStatus.loaded:
      case FormatPreferencesStatus.saved:
        if (prefs == null) {
          return const Center(child: CircularProgressIndicator());
        }
        return _form(context, prefs, colors, l10n, controller);
    }
  }

  Widget _form(
    BuildContext context,
    FormatPreferences prefs,
    HoomiColors colors,
    AppLocalizations l10n,
    FormatPreferencesController controller,
  ) {
    return ListView(
      padding: const EdgeInsets.symmetric(
        horizontal: HoomiSpacing.md,
      ).copyWith(top: HoomiSpacing.lg, bottom: HoomiSpacing.xl),
      children: [
        _SectionTitle(text: l10n.expensesFormatDateSection),
        const SizedBox(height: HoomiSpacing.sm),
        TextField(
          controller: _dateFmtCtrl,
          decoration: InputDecoration(
            labelText: l10n.expensesFormatDateFormatLabel,
            helperText: l10n.expensesFormatDateFormatHelper,
            border: const OutlineInputBorder(),
          ),
          onChanged: (v) =>
              controller.updateDraft(prefs.copyWith(dateFormat: v)),
        ),
        const SizedBox(height: HoomiSpacing.md),
        _EnumChoice<TimeFormat>(
          label: l10n.expensesFormatTimeFormatLabel,
          value: prefs.timeFormat,
          options: TimeFormat.values,
          labelOf: (v) => v == TimeFormat.h12
              ? l10n.expensesFormatTime12h
              : l10n.expensesFormatTime24h,
          onChanged: (v) =>
              controller.updateDraft(prefs.copyWith(timeFormat: v)),
        ),
        const SizedBox(height: HoomiSpacing.md),
        _EnumChoice<FirstDayOfWeek>(
          label: l10n.expensesFormatFirstDayLabel,
          value: prefs.firstDayOfWeek,
          options: FirstDayOfWeek.values,
          labelOf: (v) => v == FirstDayOfWeek.sunday
              ? l10n.expensesFormatFirstDaySunday
              : l10n.expensesFormatFirstDayMonday,
          onChanged: (v) =>
              controller.updateDraft(prefs.copyWith(firstDayOfWeek: v)),
        ),
        const SizedBox(height: HoomiSpacing.md),
        _EnumChoice<CalendarSystem>(
          label: l10n.expensesFormatCalendarLabel,
          value: prefs.calendarSystem,
          options: CalendarSystem.values,
          labelOf: (v) => switch (v) {
            CalendarSystem.gregorian => l10n.expensesFormatCalendarGregorian,
            CalendarSystem.jalali => l10n.expensesFormatCalendarJalali,
            CalendarSystem.lunarAnnotation => l10n.expensesFormatCalendarLunar,
          },
          onChanged: (v) =>
              controller.updateDraft(prefs.copyWith(calendarSystem: v)),
        ),
        const SizedBox(height: HoomiSpacing.lg),
        _SectionTitle(text: l10n.expensesFormatNumberSection),
        const SizedBox(height: HoomiSpacing.sm),
        TextField(
          controller: _numberFmtCtrl,
          decoration: InputDecoration(
            labelText: l10n.expensesFormatNumberFormatLabel,
            helperText: l10n.expensesFormatNumberFormatHelper,
            border: const OutlineInputBorder(),
          ),
          onChanged: (v) =>
              controller.updateDraft(prefs.copyWith(numberFormat: v)),
        ),
        const SizedBox(height: HoomiSpacing.md),
        _EnumChoice<int>(
          label: l10n.expensesFormatDecimalPrecisionLabel,
          value: prefs.decimalPrecision,
          options: const <int>[0, 1, 2, 3],
          labelOf: (v) => v.toString(),
          onChanged: (v) =>
              controller.updateDraft(prefs.copyWith(decimalPrecision: v)),
        ),
        const SizedBox(height: HoomiSpacing.md),
        _EnumChoice<NegativeFormat>(
          label: l10n.expensesFormatNegativeFormatLabel,
          value: prefs.negativeFormat,
          options: NegativeFormat.values,
          labelOf: (v) => switch (v) {
            NegativeFormat.minus => l10n.expensesFormatNegativeMinus,
            NegativeFormat.parens => l10n.expensesFormatNegativeParens,
            NegativeFormat.none => l10n.expensesFormatNegativeNone,
          },
          onChanged: (v) =>
              controller.updateDraft(prefs.copyWith(negativeFormat: v)),
        ),
        const SizedBox(height: HoomiSpacing.lg),
        _SectionTitle(text: l10n.expensesFormatFiscalYearSection),
        const SizedBox(height: HoomiSpacing.sm),
        _EnumChoice<int>(
          label: l10n.expensesFormatFiscalYearStartLabel,
          value: prefs.fiscalYearStart,
          options: const <int>[0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12],
          labelOf: (v) => v == 0 ? l10n.expensesFormatFiscalYearNone : '$v',
          onChanged: (v) =>
              controller.updateDraft(prefs.copyWith(fiscalYearStart: v)),
        ),
        if (!widget.showAppBar) ...[
          const SizedBox(height: HoomiSpacing.lg),
          FilledButton.icon(
            onPressed: () => _save(context, controller, popOnSuccess: false),
            icon: const Icon(Icons.save_outlined),
            label: Text(l10n.expensesSettingsSaveCta),
          ),
        ],
      ],
    );
  }

  Future<void> _save(
    BuildContext context,
    FormatPreferencesController controller, {
    bool popOnSuccess = true,
  }) async {
    final l10n = AppLocalizations.of(context)!;
    final messenger = ScaffoldMessenger.of(context);
    final navigator = Navigator.of(context);
    final draft = ref.read(formatPreferencesControllerProvider).preferences;
    if (draft == null) return;
    final ok = await controller.save(draft);
    if (!mounted) return;
    messenger.showSnackBar(
      SnackBar(
        content: Text(
          ok ? l10n.expensesFormatSavedSuccess : l10n.expensesFormatSaveError,
        ),
      ),
    );
    if (ok && popOnSuccess) {
      navigator.maybePop();
    }
  }
}

class _SectionTitle extends StatelessWidget {
  const _SectionTitle({required this.text});
  final String text;

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      style: Theme.of(
        context,
      ).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w600),
    );
  }
}

class _EnumChoice<T> extends StatelessWidget {
  const _EnumChoice({
    required this.label,
    required this.value,
    required this.options,
    required this.labelOf,
    required this.onChanged,
  });

  final String label;
  final T value;
  final List<T> options;
  final String Function(T) labelOf;
  final ValueChanged<T> onChanged;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label),
        const SizedBox(height: HoomiSpacing.xs),
        Wrap(
          spacing: HoomiSpacing.xs,
          children: options
              .map(
                (o) => ChoiceChip(
                  label: Text(labelOf(o)),
                  selected: o == value,
                  onSelected: (_) => onChanged(o),
                ),
              )
              .toList(growable: false),
        ),
      ],
    );
  }
}

class _Banner extends StatelessWidget {
  const _Banner({required this.text, required this.colors});

  final String text;
  final HoomiColors colors;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      color: colors.danger,
      padding: const EdgeInsets.all(HoomiSpacing.md),
      child: Text(text),
    );
  }
}

class _ErrorState extends StatelessWidget {
  const _ErrorState({required this.message});
  final String message;

  @override
  Widget build(BuildContext context) {
    return Center(child: Text(message));
  }
}
