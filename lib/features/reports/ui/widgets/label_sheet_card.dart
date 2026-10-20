import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/theme/hoomi_glass.dart';
import '../../../../core/theme/hoomi_spacing.dart';
import '../../../../l10n/app_localizations.dart';
import '../controllers/label_sheet_controller.dart';
import 'report_card.dart';

/// Label sheet: asset-ID range + rows/columns, with the page setup folded
/// away. Produces a print-ready PDF at the sheet's real size.
class LabelSheetCard extends ConsumerWidget {
  const LabelSheetCard({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final theme = Theme.of(context);
    final state = ref.watch(labelSheetControllerProvider);
    final notifier = ref.read(labelSheetControllerProvider.notifier);
    final issues = state.showIssues ? state.issues : const <LabelSheetIssue>{};
    final error = state.error;

    String? rangeError() {
      if (issues.contains(LabelSheetIssue.toRequired)) {
        return l10n.reportsLabelValidationRequired;
      }
      if (issues.contains(LabelSheetIssue.rangeOrder)) {
        return l10n.reportsLabelValidationRange;
      }
      if (issues.contains(LabelSheetIssue.tooMany)) {
        return l10n.reportsLabelValidationMaxRange(LabelSheetState.maxLabels);
      }
      return null;
    }

    return ReportCard(
      icon: Icons.qr_code_2,
      title: l10n.reportsLabelTitle,
      description: l10n.reportsLabelDescription,
      actionLabel: l10n.reportsLabelGenerate,
      busyLabel: l10n.reportsLabelGenerating,
      actionIcon: Icons.qr_code_2,
      busy: state.isLoading,
      onAction: (origin) => notifier.generate(shareOrigin: origin),
      errorText: error == null ? null : l10n.reportsErrorGeneric,
      children: [
        _Pair(
          first: _NumberField(
            label: l10n.reportsLabelFromId,
            value: state.fromId?.toString() ?? '',
            errorText: issues.contains(LabelSheetIssue.fromRequired)
                ? l10n.reportsLabelValidationRequired
                : null,
            onChanged: (v) => notifier.setFromId(int.tryParse(v)),
          ),
          second: _NumberField(
            label: l10n.reportsLabelToId,
            value: state.toId?.toString() ?? '',
            errorText: rangeError(),
            onChanged: (v) => notifier.setToId(int.tryParse(v)),
          ),
        ),
        const SizedBox(height: HoomiSpacing.md),
        _Pair(
          first: _NumberField(
            label: l10n.reportsLabelRows,
            value: '${state.rows}',
            onChanged: (v) => notifier.setRows(int.tryParse(v) ?? 0),
          ),
          second: _NumberField(
            label: l10n.reportsLabelColumnsLabel,
            value: '${state.cols}',
            onChanged: (v) => notifier.setCols(int.tryParse(v) ?? 0),
          ),
        ),
        Theme(
          // ExpansionTile draws divider lines by default; not inside a card.
          data: theme.copyWith(dividerColor: Colors.transparent),
          child: ExpansionTile(
            title: Text(
              l10n.reportsLabelPageSetup,
              style: theme.textTheme.titleSmall,
            ),
            tilePadding: EdgeInsets.zero,
            childrenPadding: const EdgeInsets.only(bottom: HoomiSpacing.sm),
            initiallyExpanded: issues.contains(LabelSheetIssue.layout),
            children: [
              _Pair(
                first: _NumberField(
                  label: l10n.reportsLabelSheetWidth,
                  value: _mm(state.sheetWidth),
                  decimal: true,
                  onChanged: (v) => notifier.setSheetWidth(_parseMm(v)),
                ),
                second: _NumberField(
                  label: l10n.reportsLabelSheetHeight,
                  value: _mm(state.sheetHeight),
                  decimal: true,
                  onChanged: (v) => notifier.setSheetHeight(_parseMm(v)),
                ),
              ),
              const SizedBox(height: HoomiSpacing.md),
              _Pair(
                first: _NumberField(
                  label: l10n.reportsLabelTopMargin,
                  value: _mm(state.topMarginMm),
                  decimal: true,
                  onChanged: (v) => notifier.setTopMarginMm(_parseMm(v)),
                ),
                second: _NumberField(
                  label: l10n.reportsLabelSideMargin,
                  value: _mm(state.leftMarginMm),
                  decimal: true,
                  onChanged: (v) => notifier.setLeftMarginMm(_parseMm(v)),
                ),
              ),
              const SizedBox(height: HoomiSpacing.md),
              _NumberField(
                label: l10n.reportsLabelStartPosition,
                helperText: l10n.reportsLabelStartPositionHint,
                value: '${state.startPosition}',
                onChanged: (v) =>
                    notifier.setStartPosition(int.tryParse(v) ?? 0),
              ),
            ],
          ),
        ),
        if (issues.contains(LabelSheetIssue.layout))
          Padding(
            padding: const EdgeInsets.only(bottom: HoomiSpacing.sm),
            child: Text(
              l10n.reportsLabelLayoutInvalid(LabelSheetState.minCellMm.round()),
              style: theme.textTheme.bodySmall?.copyWith(
                color: theme.colorScheme.error,
              ),
            ),
          ),
        if (state.labelCount > 0 && state.issues.isEmpty)
          Text(
            '${l10n.reportsLabelCount(state.labelCount)} · '
            '${l10n.reportsLabelPages(state.pageCount)}',
            style: theme.textTheme.bodySmall?.copyWith(
              color: theme.colorScheme.onSurfaceVariant,
            ),
          ),
      ],
    );
  }

  static String _mm(double v) =>
      v == v.roundToDouble() ? v.toInt().toString() : v.toString();

  /// Accepts a decimal comma (German keyboards). Invalid → 0, which the
  /// layout validation then reports.
  static double _parseMm(String v) =>
      double.tryParse(v.replaceAll(',', '.')) ?? 0;
}

/// Two fields side by side; stacked when there isn't room for both labels
/// (narrow phones, large text) so labels never wrap letter by letter.
class _Pair extends StatelessWidget {
  const _Pair({required this.first, required this.second});

  final Widget first;
  final Widget second;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final scale = MediaQuery.textScalerOf(context).scale(1);
        if (constraints.maxWidth / scale < 300) {
          return Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              first,
              const SizedBox(height: HoomiSpacing.md),
              second,
            ],
          );
        }
        return Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(child: first),
            const SizedBox(width: HoomiSpacing.md),
            Expanded(child: second),
          ],
        );
      },
    );
  }
}

/// Numeric text field seeded from the controller state; it then owns the
/// text so parsing never rewrites what the user is typing.
class _NumberField extends StatefulWidget {
  const _NumberField({
    required this.label,
    required this.value,
    required this.onChanged,
    this.errorText,
    this.helperText,
    this.decimal = false,
  });

  final String label;
  final String value;
  final ValueChanged<String> onChanged;
  final String? errorText;
  final String? helperText;
  final bool decimal;

  @override
  State<_NumberField> createState() => _NumberFieldState();
}

class _NumberFieldState extends State<_NumberField> {
  late final _controller = TextEditingController(text: widget.value);

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final g = context.glass;
    OutlineInputBorder border(Color color, [double width = 1]) =>
        OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: BorderSide(color: color, width: width),
        );
    return TextField(
      controller: _controller,
      keyboardType: TextInputType.numberWithOptions(decimal: widget.decimal),
      inputFormatters: [
        FilteringTextInputFormatter.allow(
          // Arabic keyboards type ٠-٩ and the ٫ decimal separator.
          widget.decimal ? RegExp(r'[0-9٠-٩.,٫]') : RegExp(r'[0-9٠-٩]'),
        ),
      ],
      decoration: InputDecoration(
        labelText: widget.label,
        errorText: widget.errorText,
        helperText: widget.helperText,
        helperMaxLines: 2,
        errorMaxLines: 2,
        // Glass field (`Field`, `hoomi-core.jsx:251`), keeping the floating
        // label and inline error text.
        filled: true,
        fillColor: g.field,
        border: border(g.hair),
        enabledBorder: border(g.hair),
        focusedBorder: border(g.accent, 2),
      ),
      onChanged: (v) => widget.onChanged(_westernDigits(v)),
    );
  }
}

String _westernDigits(String v) => v
    .replaceAll('٫', '.')
    .replaceAllMapped(
      RegExp('[٠-٩]'),
      (m) => '${m[0]!.codeUnitAt(0) - 0x0660}',
    );
