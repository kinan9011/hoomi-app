// Phase 111 — UI-14. Format preferences screen (date / time / number / calendar / fiscal year).

import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';

import '../../../core/theme/hoomi_colors.dart';
import '../../../core/theme/hoomi_glass.dart';
import '../../../core/theme/hoomi_spacing.dart';
import '../../../core/widgets/error_view.dart';
import '../../../core/widgets/glass/glass.dart';
import '../../../core/widgets/inline_error_banner.dart';
import '../../../core/widgets/loading_view.dart';
import '../../../core/widgets/meta_chip.dart';
import '../../../core/widgets/one_ui.dart';
import '../../../l10n/app_localizations.dart';
import '../../_shared/module_definitions.dart';
import '../../shell/widgets/glass_top_bar.dart';
import '../data/format_preferences_controller.dart';
import '../models/expenses_models.dart';

/// Form screen for per-group display format preferences.
class ExpensesFormatPreferencesScreen extends ConsumerStatefulWidget {
  /// Whether to show the top [AppBar]. Defaults to `true`; the settings hub
  /// embeds this screen as a tab with `false`.
  final bool showAppBar;

  const ExpensesFormatPreferencesScreen({super.key, this.showAppBar = true});

  @override
  ConsumerState<ExpensesFormatPreferencesScreen> createState() =>
      _ExpensesFormatPreferencesScreenState();
}

class _ExpensesFormatPreferencesScreenState
    extends ConsumerState<ExpensesFormatPreferencesScreen> {
  final _dateFmtCtrl = TextEditingController();
  final _numberFmtCtrl = TextEditingController();
  final _dateFocusNode = FocusNode();
  final _numberFocusNode = FocusNode();

  @override
  void dispose() {
    _dateFmtCtrl.dispose();
    _numberFmtCtrl.dispose();
    _dateFocusNode.dispose();
    _numberFocusNode.dispose();
    super.dispose();
  }

  PreferredSizeWidget _buildAppBar(
    BuildContext context,
    AppLocalizations l10n,
    FormatPreferencesState state,
    FormatPreferencesController controller,
  ) {
    final prefs = state.preferences;
    final isSaving = state.status == FormatPreferencesStatus.saving;

    // Drawer entry point → branch root: menu at the root, Back otherwise.
    return shellTopBar(
      context,
      actions: [
        HIconButton(
          icon: Icons.save_rounded,
          label: l10n.expensesSettingsSaveCta,
          onPressed: prefs == null || isSaving
              ? null
              : () => _save(context, controller),
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final state = ref.watch(formatPreferencesControllerProvider);
    final controller = ref.read(formatPreferencesControllerProvider.notifier);
    final prefs = state.preferences;

    // Sync controllers when preferences arrive or change outside text input.
    if (prefs != null) {
      if (!_dateFocusNode.hasFocus && _dateFmtCtrl.text != prefs.dateFormat) {
        _dateFmtCtrl.text = prefs.dateFormat;
      }
      if (!_numberFocusNode.hasFocus &&
          _numberFmtCtrl.text != prefs.numberFormat) {
        _numberFmtCtrl.text = prefs.numberFormat;
      }
    }

    final top = widget.showAppBar
        ? _buildAppBar(context, l10n, state, controller)
        : null;
    final hasForm = prefs != null;
    return Scaffold(
      backgroundColor: Colors.transparent,
      body: hasForm
          ? _buildForm(context, state, prefs, l10n, controller, top)
          : Column(
              children: [
                ?top,
                Expanded(
                  child: _buildBody(context, state, prefs, l10n, controller),
                ),
              ],
            ),
    );
  }

  /// Loading / error states before preferences exist.
  Widget _buildBody(
    BuildContext context,
    FormatPreferencesState state,
    FormatPreferences? prefs,
    AppLocalizations l10n,
    FormatPreferencesController controller,
  ) {
    if (state.status == FormatPreferencesStatus.error) {
      return ErrorView(
        message: l10n.expensesFormatLoadError,
        onRetry: controller.load,
        retryLabel: l10n.expensesFormatRetry,
      );
    }
    return LoadingView(message: l10n.expensesFormatTitle);
  }

  Widget _buildForm(
    BuildContext context,
    FormatPreferencesState state,
    FormatPreferences prefs,
    AppLocalizations l10n,
    FormatPreferencesController controller,
    PreferredSizeWidget? top,
  ) {
    return Column(
      children: [
        Expanded(
          child: GlassScreen(
            top: top,
            children: [
              Center(
                child: ConstrainedBox(
                  constraints: const BoxConstraints(
                    maxWidth: HoomiOneUi.formMaxContentWidth,
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      BigTitle(
                        title: l10n.expensesFormatTitle,
                        subtitle: l10n.expensesFormatSubtitle,
                        module: HoomiModule.expenses,
                      ),

                      if (state.status == FormatPreferencesStatus.error &&
                          state.error != null) ...[
                        HoomiInlineErrorBanner(
                          message: l10n.expensesFormatSaveError,
                          retryLabel: l10n.expensesFormatRetry,
                          onRetry: () =>
                              _save(context, controller, popOnSuccess: false),
                        ),
                        const SizedBox(height: HoomiOneUi.sectionSpacing),
                      ],

                      LayoutBuilder(
                        builder: (context, constraints) {
                          final isWide = constraints.maxWidth >= 800;

                          if (isWide) {
                            return Row(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Expanded(
                                  child: Column(
                                    children: [
                                      _buildLivePreviewCard(
                                        context,
                                        prefs,
                                        l10n,
                                      ),
                                      const SizedBox(
                                        height: HoomiOneUi.sectionSpacing,
                                      ),
                                      _buildDateTimeSection(
                                        context,
                                        prefs,
                                        l10n,
                                        controller,
                                      ),
                                    ],
                                  ),
                                ),
                                const SizedBox(
                                  width: HoomiOneUi.sectionSpacing,
                                ),
                                Expanded(
                                  child: Column(
                                    children: [
                                      _buildNumberSection(
                                        context,
                                        prefs,
                                        l10n,
                                        controller,
                                      ),
                                      const SizedBox(
                                        height: HoomiOneUi.sectionSpacing,
                                      ),
                                      _buildFiscalYearSection(
                                        context,
                                        prefs,
                                        l10n,
                                        controller,
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            );
                          }

                          return Column(
                            crossAxisAlignment: CrossAxisAlignment.stretch,
                            children: [
                              _buildLivePreviewCard(context, prefs, l10n),
                              const SizedBox(height: HoomiOneUi.sectionSpacing),
                              _buildDateTimeSection(
                                context,
                                prefs,
                                l10n,
                                controller,
                              ),
                              const SizedBox(height: HoomiOneUi.sectionSpacing),
                              _buildNumberSection(
                                context,
                                prefs,
                                l10n,
                                controller,
                              ),
                              const SizedBox(height: HoomiOneUi.sectionSpacing),
                              _buildFiscalYearSection(
                                context,
                                prefs,
                                l10n,
                                controller,
                              ),
                            ],
                          );
                        },
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),

        // Bottom submit bar for save / reset actions
        HoomiOneUiSubmitBar(
          isSubmitting: state.status == FormatPreferencesStatus.saving,
          submitLabel: l10n.expensesSettingsSaveCta,
          cancelLabel: l10n.expensesFormatReset,
          onCancel: controller.load,
          onSubmit: state.status == FormatPreferencesStatus.saving
              ? null
              : () =>
                    _save(context, controller, popOnSuccess: widget.showAppBar),
        ),
      ],
    );
  }

  Widget _buildLivePreviewCard(
    BuildContext context,
    FormatPreferences prefs,
    AppLocalizations l10n,
  ) {
    final colors = Theme.of(context).extension<HoomiColors>()!;
    final g = context.glass;

    final locale = Localizations.localeOf(context).toLanguageTag();
    final sampleDate = _formatSampleDate(
      prefs.dateFormat,
      prefs.calendarSystem,
      l10n,
    );
    final sampleTime = _formatSampleTime(prefs.timeFormat, locale);
    final sampleNumber = _formatSampleNumber(
      prefs.numberFormat,
      prefs.decimalPrecision,
      123456.789,
    );
    final sampleNegative = _formatSampleNumber(
      prefs.numberFormat,
      prefs.decimalPrecision,
      -123456.789,
      isNegative: true,
      negativeFormat: prefs.negativeFormat,
    );

    return HoomiOneUiFocusBlock(
      padding: const EdgeInsets.all(HoomiOneUi.internalPadding),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(
                Icons.tune_rounded,
                color: g.modTone(HoomiModule.expenses.hue).fg,
              ),
              const SizedBox(width: 8),
              Expanded(
                child: Text(
                  l10n.expensesFormatPreviewSection,
                  style: HoomiOneUi.title(context),
                ),
              ),
            ],
          ),
          const SizedBox(height: 4),
          Text(
            l10n.expensesFormatPreviewSubtitle,
            style: hText(context, 14, color: g.inkSoft),
          ),
          const SizedBox(height: HoomiSpacing.md),

          // Grid of sample format previews
          LayoutBuilder(
            builder: (context, constraints) {
              final isCompact = constraints.maxWidth < 420;
              final tiles = [
                _PreviewTile(
                  label: l10n.expensesFormatPreviewDate,
                  value: sampleDate,
                  icon: Icons.calendar_today_outlined,
                  colors: colors,
                ),
                _PreviewTile(
                  label: l10n.expensesFormatPreviewTime,
                  value: sampleTime,
                  icon: Icons.access_time_outlined,
                  colors: colors,
                ),
                _PreviewTile(
                  label: l10n.expensesFormatPreviewNumber,
                  value: sampleNumber,
                  icon: Icons.pin_outlined,
                  colors: colors,
                ),
                _PreviewTile(
                  label: l10n.expensesFormatPreviewNegative,
                  value: sampleNegative,
                  icon: Icons.exposure_minus_1_outlined,
                  colors: colors,
                ),
              ];

              if (isCompact) {
                return Column(
                  children: [
                    for (final tile in tiles) ...[
                      tile,
                      const SizedBox(height: HoomiSpacing.xs),
                    ],
                  ],
                );
              }

              return GridView.count(
                crossAxisCount: 2,
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                mainAxisSpacing: HoomiSpacing.xs,
                crossAxisSpacing: HoomiSpacing.xs,
                childAspectRatio: 2.8,
                children: tiles,
              );
            },
          ),
          const SizedBox(height: HoomiSpacing.md),
          Wrap(
            spacing: HoomiSpacing.xs,
            runSpacing: HoomiSpacing.xs,
            children: [
              HoomiMetaChip(
                label: prefs.firstDayOfWeek == FirstDayOfWeek.sunday
                    ? l10n.expensesFormatFirstDaySunday
                    : l10n.expensesFormatFirstDayMonday,
                icon: Icons.today_outlined,
              ),
              HoomiMetaChip(
                label: switch (prefs.calendarSystem) {
                  CalendarSystem.gregorian =>
                    l10n.expensesFormatCalendarGregorian,
                  CalendarSystem.jalali => l10n.expensesFormatCalendarJalali,
                  CalendarSystem.lunarAnnotation =>
                    l10n.expensesFormatCalendarLunar,
                },
                icon: Icons.edit_calendar_outlined,
              ),
              HoomiMetaChip(
                label: prefs.fiscalYearStart == 0
                    ? l10n.expensesFormatFiscalYearNone
                    : _monthLabel(l10n, prefs.fiscalYearStart),
                icon: Icons.account_balance_outlined,
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildDateTimeSection(
    BuildContext context,
    FormatPreferences prefs,
    AppLocalizations l10n,
    FormatPreferencesController controller,
  ) {
    // Same token style as the backend default and the web client
    // (`DD/MM/YYYY`), so presets round-trip across clients.
    final datePresets = const [
      'YYYY-MM-DD',
      'DD/MM/YYYY',
      'MM/DD/YYYY',
      'DD.MM.YYYY',
    ];

    return HoomiOneUiFormSection(
      title: l10n.expensesFormatDateSection,
      description: l10n.expensesFormatDateFormatHelper,
      focus: true,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          TextField(
            controller: _dateFmtCtrl,
            focusNode: _dateFocusNode,
            decoration: InputDecoration(
              labelText: l10n.expensesFormatDateFormatLabel,
              helperText: l10n.expensesFormatDateTokensHelper,
              errorText: _dateFmtCtrl.text.trim().isEmpty
                  ? l10n.expensesFormatValueRequired
                  : null,
              suffixIcon: _dateFmtCtrl.text.isNotEmpty
                  ? IconButton(
                      icon: const Icon(Icons.clear),
                      tooltip: MaterialLocalizations.of(
                        context,
                      ).clearButtonTooltip,
                      onPressed: () {
                        _dateFmtCtrl.clear();
                        controller.updateDraft(prefs.copyWith(dateFormat: ''));
                      },
                    )
                  : null,
            ),
            onChanged: (v) =>
                controller.updateDraft(prefs.copyWith(dateFormat: v)),
          ),
          const SizedBox(height: HoomiSpacing.xs),
          Wrap(
            spacing: HoomiSpacing.xs,
            runSpacing: HoomiSpacing.xs,
            children: [
              for (final preset in datePresets)
                HChip(
                  label: preset,
                  icon: prefs.dateFormat == preset ? Icons.check_rounded : null,
                  selected: prefs.dateFormat == preset,
                  onTap: () {
                    _dateFmtCtrl.text = preset;
                    controller.updateDraft(prefs.copyWith(dateFormat: preset));
                  },
                ),
            ],
          ),
          const SizedBox(height: HoomiOneUi.sectionSpacing),

          _EnumSegmentChoice<TimeFormat>(
            label: l10n.expensesFormatTimeFormatLabel,
            value: prefs.timeFormat,
            options: TimeFormat.values,
            labelOf: (v) => v == TimeFormat.h12
                ? l10n.expensesFormatTime12h
                : l10n.expensesFormatTime24h,
            onChanged: (v) =>
                controller.updateDraft(prefs.copyWith(timeFormat: v)),
          ),
          const SizedBox(height: HoomiOneUi.sectionSpacing),

          _EnumSegmentChoice<FirstDayOfWeek>(
            label: l10n.expensesFormatFirstDayLabel,
            value: prefs.firstDayOfWeek,
            options: FirstDayOfWeek.values,
            labelOf: (v) => v == FirstDayOfWeek.sunday
                ? l10n.expensesFormatFirstDaySunday
                : l10n.expensesFormatFirstDayMonday,
            onChanged: (v) =>
                controller.updateDraft(prefs.copyWith(firstDayOfWeek: v)),
          ),
          const SizedBox(height: HoomiOneUi.sectionSpacing),

          _EnumSegmentChoice<CalendarSystem>(
            label: l10n.expensesFormatCalendarLabel,
            value: prefs.calendarSystem,
            options: CalendarSystem.values,
            labelOf: (v) => switch (v) {
              CalendarSystem.gregorian => l10n.expensesFormatCalendarGregorian,
              CalendarSystem.jalali => l10n.expensesFormatCalendarJalali,
              CalendarSystem.lunarAnnotation =>
                l10n.expensesFormatCalendarLunar,
            },
            onChanged: (v) =>
                controller.updateDraft(prefs.copyWith(calendarSystem: v)),
          ),
        ],
      ),
    );
  }

  Widget _buildNumberSection(
    BuildContext context,
    FormatPreferences prefs,
    AppLocalizations l10n,
    FormatPreferencesController controller,
  ) {
    final numberPresets = const [
      '1,234.56',
      '1.234,56',
      '1 234,56',
      '1\'234.56',
    ];

    return HoomiOneUiFormSection(
      title: l10n.expensesFormatNumberSection,
      description: l10n.expensesFormatNumberFormatHelper,
      focus: true,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          TextField(
            controller: _numberFmtCtrl,
            focusNode: _numberFocusNode,
            decoration: InputDecoration(
              labelText: l10n.expensesFormatNumberFormatLabel,
              helperText: l10n.expensesFormatNumberFormatHelper,
              errorText: _numberFmtCtrl.text.trim().isEmpty
                  ? l10n.expensesFormatValueRequired
                  : null,
              suffixIcon: _numberFmtCtrl.text.isNotEmpty
                  ? IconButton(
                      icon: const Icon(Icons.clear),
                      tooltip: MaterialLocalizations.of(
                        context,
                      ).clearButtonTooltip,
                      onPressed: () {
                        _numberFmtCtrl.clear();
                        controller.updateDraft(
                          prefs.copyWith(numberFormat: ''),
                        );
                      },
                    )
                  : null,
            ),
            onChanged: (v) =>
                controller.updateDraft(prefs.copyWith(numberFormat: v)),
          ),
          const SizedBox(height: HoomiSpacing.xs),
          Wrap(
            spacing: HoomiSpacing.xs,
            runSpacing: HoomiSpacing.xs,
            children: [
              for (final preset in numberPresets)
                HChip(
                  label: preset,
                  icon: prefs.numberFormat == preset
                      ? Icons.check_rounded
                      : null,
                  selected: prefs.numberFormat == preset,
                  onTap: () {
                    _numberFmtCtrl.text = preset;
                    controller.updateDraft(
                      prefs.copyWith(numberFormat: preset),
                    );
                  },
                ),
            ],
          ),
          const SizedBox(height: HoomiOneUi.sectionSpacing),

          _EnumSegmentChoice<int>(
            label: l10n.expensesFormatDecimalPrecisionLabel,
            value: prefs.decimalPrecision,
            options: const [0, 1, 2, 3],
            labelOf: (v) => '$v',
            onChanged: (v) =>
                controller.updateDraft(prefs.copyWith(decimalPrecision: v)),
          ),
          const SizedBox(height: HoomiOneUi.sectionSpacing),

          // The backend treats an empty value (NegativeFormat.none) as
          // "unset → minus", so only the two real styles are offered.
          _EnumSegmentChoice<NegativeFormat>(
            label: l10n.expensesFormatNegativeFormatLabel,
            value: prefs.negativeFormat == NegativeFormat.none
                ? NegativeFormat.minus
                : prefs.negativeFormat,
            options: const [NegativeFormat.minus, NegativeFormat.parens],
            labelOf: (v) => switch (v) {
              NegativeFormat.minus => l10n.expensesFormatNegativeMinus,
              NegativeFormat.parens => l10n.expensesFormatNegativeParens,
              NegativeFormat.none => l10n.expensesFormatNegativeMinus,
            },
            onChanged: (v) =>
                controller.updateDraft(prefs.copyWith(negativeFormat: v)),
          ),
        ],
      ),
    );
  }

  Widget _buildFiscalYearSection(
    BuildContext context,
    FormatPreferences prefs,
    AppLocalizations l10n,
    FormatPreferencesController controller,
  ) {
    return HoomiOneUiFormSection(
      title: l10n.expensesFormatFiscalYearSection,
      description: l10n.expensesFormatFiscalYearStartLabel,
      focus: true,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          DropdownButtonFormField<int>(
            initialValue: prefs.fiscalYearStart,
            decoration: InputDecoration(
              labelText: l10n.expensesFormatFiscalYearStartLabel,
              prefixIcon: const Icon(Icons.calendar_month_outlined),
            ),
            items: [
              DropdownMenuItem<int>(
                value: 0,
                child: Text(l10n.expensesFormatFiscalYearNone),
              ),
              for (var month = 1; month <= 12; month++)
                DropdownMenuItem<int>(
                  value: month,
                  child: Text(_monthLabel(l10n, month)),
                ),
            ],
            onChanged: (v) {
              if (v != null) {
                controller.updateDraft(prefs.copyWith(fiscalYearStart: v));
              }
            },
          ),
        ],
      ),
    );
  }

  String _monthLabel(AppLocalizations l10n, int month) {
    switch (month) {
      case 1:
        return l10n.expensesFormatMonthJan;
      case 2:
        return l10n.expensesFormatMonthFeb;
      case 3:
        return l10n.expensesFormatMonthMar;
      case 4:
        return l10n.expensesFormatMonthApr;
      case 5:
        return l10n.expensesFormatMonthMay;
      case 6:
        return l10n.expensesFormatMonthJun;
      case 7:
        return l10n.expensesFormatMonthJul;
      case 8:
        return l10n.expensesFormatMonthAug;
      case 9:
        return l10n.expensesFormatMonthSep;
      case 10:
        return l10n.expensesFormatMonthOct;
      case 11:
        return l10n.expensesFormatMonthNov;
      case 12:
        return l10n.expensesFormatMonthDec;
      default:
        return '$month';
    }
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
    if (draft.dateFormat.trim().isEmpty || draft.numberFormat.trim().isEmpty) {
      messenger.showSnackBar(
        SnackBar(content: Text(l10n.expensesFormatValueRequired)),
      );
      return;
    }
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

  /// Renders the sample date for a pattern in either token style the
  /// clients use (`DD/MM/YYYY` from the backend/web, `dd/MM/yyyy` ICU).
  String _formatSampleDate(
    String pattern,
    CalendarSystem calendar,
    AppLocalizations l10n,
  ) {
    final now = DateTime(2026, 8, 1);
    if (pattern.trim().isEmpty) return '2026-08-01';
    var s = pattern
        .replaceAll(RegExp('yyyy', caseSensitive: false), '${now.year}')
        .replaceAll(
          RegExp('yy', caseSensitive: false),
          (now.year % 100).toString().padLeft(2, '0'),
        )
        .replaceAll('MM', now.month.toString().padLeft(2, '0'))
        .replaceAll(
          RegExp('dd', caseSensitive: false),
          now.day.toString().padLeft(2, '0'),
        );
    s = s
        .replaceAll(RegExp(r'(?<![0-9])M(?![0-9])'), '${now.month}')
        .replaceAll(RegExp(r'(?<![0-9])[dD](?![0-9])'), '${now.day}');
    return switch (calendar) {
      CalendarSystem.gregorian => s,
      CalendarSystem.jalali => '$s (${l10n.expensesFormatCalendarJalali})',
      CalendarSystem.lunarAnnotation =>
        '$s (${l10n.expensesFormatCalendarLunar})',
    };
  }

  String _formatSampleTime(TimeFormat timeFormat, String locale) {
    final sample = DateTime(2026, 8, 1, 14, 35);
    final pattern = timeFormat == TimeFormat.h12 ? 'h:mm a' : 'HH:mm';
    return DateFormat(pattern, locale).format(sample);
  }

  String _formatSampleNumber(
    String formatPattern,
    int precision,
    double amount, {
    bool isNegative = false,
    NegativeFormat negativeFormat = NegativeFormat.minus,
  }) {
    // Read separators straight from a "1<group>234<decimal>56" pattern so
    // "1 234,56" and "1'234.56" preview with their own grouping character.
    final match = RegExp(r'^1(\D?)234(\D)\d+$').firstMatch(formatPattern);
    final thousandSep = match?.group(1) ?? ',';
    final decimalSep = match?.group(2) ?? '.';

    final absAmount = amount.abs();
    final integerPart = absAmount.truncate();
    final fractionalPart = ((absAmount - integerPart) * math.pow(10, precision))
        .round();

    final intStr = integerPart.toString();
    final buffer = StringBuffer();
    for (var i = 0; i < intStr.length; i++) {
      if (i > 0 && (intStr.length - i) % 3 == 0) {
        buffer.write(thousandSep);
      }
      buffer.write(intStr[i]);
    }

    String numStr = buffer.toString();
    if (precision > 0) {
      numStr +=
          '$decimalSep${fractionalPart.toString().padLeft(precision, '0')}';
    }

    if (isNegative) {
      switch (negativeFormat) {
        case NegativeFormat.parens:
          return '($numStr)';
        case NegativeFormat.minus:
        case NegativeFormat.none: // unset → backend default (minus)
          return '-$numStr';
      }
    }

    return numStr;
  }
}

class _PreviewTile extends StatelessWidget {
  const _PreviewTile({
    required this.label,
    required this.value,
    required this.icon,
    required this.colors,
  });

  final String label;
  final String value;
  final IconData icon;
  final HoomiColors colors;

  @override
  Widget build(BuildContext context) {
    final g = context.glass;

    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: HoomiSpacing.sm,
        vertical: HoomiSpacing.xs,
      ),
      decoration: BoxDecoration(
        color: g.field,
        borderRadius: BorderRadius.circular(HoomiOneUi.compactThumbnailRadius),
        border: Border.all(color: g.hair),
      ),
      child: Row(
        children: [
          Icon(icon, size: 20, color: g.modTone(HoomiModule.expenses.hue).fg),
          const SizedBox(width: HoomiSpacing.xs),
          Expanded(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  label,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: hText(context, 13, color: g.inkSoft),
                ),
                Text(
                  value,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: hText(context, 16, weight: FontWeight.w700),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _EnumSegmentChoice<T> extends StatelessWidget {
  const _EnumSegmentChoice({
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
        // Question-style label (Form pattern, 14.5/800).
        Text(label, style: hText(context, 14.5, weight: FontWeight.w800)),
        const SizedBox(height: HoomiSpacing.sm),
        Wrap(
          spacing: HoomiSpacing.xs,
          runSpacing: HoomiSpacing.xs,
          children: options
              .map(
                (o) => HChip(
                  label: labelOf(o),
                  selected: o == value,
                  onTap: () => onChanged(o),
                ),
              )
              .toList(growable: false),
        ),
      ],
    );
  }
}
