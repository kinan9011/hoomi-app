import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:qr_flutter/qr_flutter.dart';

import '../../../../core/theme/hoomi_colors.dart';
import '../../../../core/theme/hoomi_spacing.dart';
import '../../../../l10n/app_localizations.dart';
import '../controllers/label_sheet_controller.dart';

/// Label sheet card: asset ID range fields, columns selector,
/// Advanced Options ExpansionTile, Generate Labels button, and a hidden
/// RepaintBoundary for PNG capture.
///
/// Uses [ConsumerStatefulWidget] because it owns a [GlobalKey] for the
/// [RepaintBoundary] and [TextEditingController]s for the ID fields.
class LabelSheetCard extends ConsumerStatefulWidget {
  const LabelSheetCard({super.key});

  @override
  ConsumerState<LabelSheetCard> createState() => _LabelSheetCardState();
}

class _LabelSheetCardState extends ConsumerState<LabelSheetCard> {
  // MUST stay in tree — Offstage not conditional rendering (RESEARCH.md Pitfall 2)
  final GlobalKey _repaintKey = GlobalKey();

  late final TextEditingController _fromController;
  late final TextEditingController _toController;

  // Local validation errors (fires on button tap — not on-change).
  String? _fromError;
  String? _toError;

  @override
  void initState() {
    super.initState();
    _fromController = TextEditingController();
    _toController = TextEditingController();
  }

  @override
  void dispose() {
    _fromController.dispose();
    _toController.dispose();
    super.dispose();
  }

  /// Validates fields and calls generate().
  /// T-21-08: parse and validate integers; reject if range > 100.
  Future<void> _onGenerate(LabelSheetController notifier) async {
    final l10n = AppLocalizations.of(context)!;

    final fromText = _fromController.text.trim();
    final toText = _toController.text.trim();

    final from = int.tryParse(fromText);
    final to = int.tryParse(toText);

    String? fromErr;
    String? toErr;

    if (fromText.isEmpty || from == null) {
      fromErr = l10n.reportsLabelValidationRequired;
    }

    if (toText.isEmpty || to == null) {
      toErr = l10n.reportsLabelValidationRequired;
    } else if (from != null && to < from) {
      toErr = l10n.reportsLabelValidationRange;
    } else if (from != null && (to - from) > 100) {
      toErr = l10n.reportsLabelValidationMaxRange;
    }

    if (fromErr != null || toErr != null) {
      setState(() {
        _fromError = fromErr;
        _toError = toErr;
      });
      return;
    }

    // Clear local validation errors before calling controller.
    setState(() {
      _fromError = null;
      _toError = null;
    });

    // Parse text fields BEFORE calling notifier methods.
    notifier.setFromId(from);
    notifier.setToId(to);
    await notifier.generate(_repaintKey);
  }

  /// Numeric (decimal) text field helper — T-45-01-01 parse guard applied at onChanged.
  Widget _numericField(
    String label,
    String initial,
    void Function(String) onChanged,
  ) {
    return TextFormField(
      initialValue: initial,
      decoration: InputDecoration(
        labelText: label,
        isDense: true,
        contentPadding: const EdgeInsets.symmetric(
          vertical: 10,
          horizontal: HoomiSpacing.md,
        ),
        border: const OutlineInputBorder(),
      ),
      keyboardType: const TextInputType.numberWithOptions(decimal: true),
      inputFormatters: [
        FilteringTextInputFormatter.allow(RegExp(r'[0-9.]')),
      ],
      onChanged: onChanged,
    );
  }

  /// Integer-only text field helper — T-45-01-01 parse guard applied at onChanged.
  Widget _intField(
    String label,
    String initial,
    void Function(String) onChanged,
  ) {
    return TextFormField(
      initialValue: initial,
      decoration: InputDecoration(
        labelText: label,
        isDense: true,
        contentPadding: const EdgeInsets.symmetric(
          vertical: 10,
          horizontal: HoomiSpacing.md,
        ),
        border: const OutlineInputBorder(),
      ),
      keyboardType: TextInputType.number,
      inputFormatters: [FilteringTextInputFormatter.digitsOnly],
      onChanged: onChanged,
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final colors = Theme.of(context).extension<HoomiColors>()!;
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    final state = ref.watch(labelSheetControllerProvider);
    final notifier = ref.read(labelSheetControllerProvider.notifier);

    // Current values for the hidden QR grid.
    final fromId = state.fromId ?? 1;
    final toId = state.toId ?? 1;
    // cols drives the grid column count (advanced option mirrors columns segmented btn)
    final gridColumns = state.cols;

    return Column(
      children: [
        Container(
          padding: const EdgeInsets.all(HoomiSpacing.md),
          decoration: BoxDecoration(
            color: colors.surfaceAlt,
            borderRadius: BorderRadius.circular(HoomiSpacing.radiusMd),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Header row: icon circle + title/description
              Row(
                children: [
                  // Icon circle
                  Container(
                    width: 48,
                    height: 48,
                    decoration: BoxDecoration(
                      color: colors.accentSoft,
                      shape: BoxShape.circle,
                    ),
                    child: Icon(
                      Icons.label_outline,
                      color: colors.accent,
                      size: 24,
                    ),
                  ),
                  const SizedBox(width: HoomiSpacing.md),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          l10n.reportsLabelTitle,
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w700,
                            color: colors.ink,
                          ),
                        ),
                        const SizedBox(height: HoomiSpacing.xs),
                        Text(
                          l10n.reportsLabelDescription,
                          style: TextStyle(
                            fontSize: 13,
                            fontWeight: FontWeight.w400,
                            color: colors.inkSoft,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              const SizedBox(height: HoomiSpacing.md),

              // From ID / To ID fields — side by side
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(
                    child: TextField(
                      controller: _fromController,
                      keyboardType: TextInputType.number,
                      inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                      decoration: InputDecoration(
                        labelText: l10n.reportsLabelFromId,
                        errorText: _fromError,
                        contentPadding: const EdgeInsets.symmetric(
                          vertical: 12,
                          horizontal: HoomiSpacing.md,
                        ),
                        border: const OutlineInputBorder(),
                      ),
                    ),
                  ),
                  const SizedBox(width: HoomiSpacing.md),
                  Expanded(
                    child: TextField(
                      controller: _toController,
                      keyboardType: TextInputType.number,
                      inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                      decoration: InputDecoration(
                        labelText: l10n.reportsLabelToId,
                        errorText: _toError,
                        contentPadding: const EdgeInsets.symmetric(
                          vertical: 12,
                          horizontal: HoomiSpacing.md,
                        ),
                        border: const OutlineInputBorder(),
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: HoomiSpacing.md),

              // Columns label
              Text(
                l10n.reportsLabelColumnsLabel,
                style: theme.textTheme.bodySmall?.copyWith(
                  color: colorScheme.onSurfaceVariant,
                ),
              ),
              const SizedBox(height: HoomiSpacing.xs),

              // Columns segmented button (1-4) — controls state.columns AND syncs cols
              SegmentedButton<int>(
                segments: const [
                  ButtonSegment(value: 1, label: Text('1')),
                  ButtonSegment(value: 2, label: Text('2')),
                  ButtonSegment(value: 3, label: Text('3')),
                  ButtonSegment(value: 4, label: Text('4')),
                ],
                selected: {state.columns},
                onSelectionChanged: (selection) {
                  notifier.setColumns(selection.first);
                  notifier.setCols(selection.first);
                },
              ),
              const SizedBox(height: HoomiSpacing.md),

              // ── Advanced Options ─────────────────────────────────────────
              ExpansionTile(
                title: Text(
                  'Advanced Options',
                  style: theme.textTheme.bodyMedium?.copyWith(
                    fontWeight: FontWeight.w600,
                  ),
                ),
                tilePadding: EdgeInsets.zero,
                childrenPadding: const EdgeInsets.symmetric(
                  vertical: HoomiSpacing.sm,
                ),
                children: [
                  // Sheet dimensions row
                  Row(
                    children: [
                      Expanded(
                        child: _numericField(
                          'Sheet width (mm)',
                          state.sheetWidth.toString(),
                          (v) {
                            final parsed = double.tryParse(v);
                            if (parsed != null) notifier.setSheetWidth(parsed);
                          },
                        ),
                      ),
                      const SizedBox(width: HoomiSpacing.sm),
                      Expanded(
                        child: _numericField(
                          'Sheet height (mm)',
                          state.sheetHeight.toString(),
                          (v) {
                            final parsed = double.tryParse(v);
                            if (parsed != null) notifier.setSheetHeight(parsed);
                          },
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: HoomiSpacing.sm),

                  // Rows + Cols row
                  Row(
                    children: [
                      Expanded(
                        child: _intField(
                          'Rows',
                          state.rows.toString(),
                          (v) {
                            final parsed = int.tryParse(v);
                            if (parsed != null) notifier.setRows(parsed);
                          },
                        ),
                      ),
                      const SizedBox(width: HoomiSpacing.sm),
                      Expanded(
                        child: _intField(
                          'Cols',
                          state.cols.toString(),
                          (v) {
                            final parsed = int.tryParse(v);
                            if (parsed != null) notifier.setCols(parsed);
                          },
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: HoomiSpacing.sm),

                  // Margins row
                  Row(
                    children: [
                      Expanded(
                        child: _numericField(
                          'Top margin (mm)',
                          state.topMarginMm.toString(),
                          (v) {
                            final parsed = double.tryParse(v);
                            if (parsed != null) notifier.setTopMarginMm(parsed);
                          },
                        ),
                      ),
                      const SizedBox(width: HoomiSpacing.sm),
                      Expanded(
                        child: _numericField(
                          'Left margin (mm)',
                          state.leftMarginMm.toString(),
                          (v) {
                            final parsed = double.tryParse(v);
                            if (parsed != null) notifier.setLeftMarginMm(parsed);
                          },
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: HoomiSpacing.sm),

                  // QR size + start position row
                  Row(
                    children: [
                      Expanded(
                        child: _numericField(
                          'QR size (px)',
                          state.qrSizePx.toString(),
                          (v) {
                            final parsed = double.tryParse(v);
                            if (parsed != null) notifier.setQrSizePx(parsed);
                          },
                        ),
                      ),
                      const SizedBox(width: HoomiSpacing.sm),
                      Expanded(
                        child: _intField(
                          'Start position',
                          state.startPosition.toString(),
                          (v) {
                            final parsed = int.tryParse(v);
                            if (parsed != null) notifier.setStartPosition(parsed);
                          },
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: HoomiSpacing.sm),

                  // Replace-Hoomi mode dropdown (D-02)
                  DropdownButtonFormField<String>(
                    initialValue: state.replaceMode,
                    decoration: const InputDecoration(
                      labelText: 'Replace-Hoomi mode',
                      isDense: true,
                      contentPadding: EdgeInsets.symmetric(
                        vertical: 10,
                        horizontal: HoomiSpacing.md,
                      ),
                      border: OutlineInputBorder(),
                    ),
                    items: [
                      const DropdownMenuItem(
                        value: 'none',
                        child: Text('No replacement'),
                      ),
                      const DropdownMenuItem(
                        value: 'all',
                        child: Text('Replace all text'),
                      ),
                      DropdownMenuItem(
                        value: 'hoomi-only',
                        child: Text(l10n.replaceLabelBrandingHint),
                      ),
                      const DropdownMenuItem(
                        value: 'custom',
                        child: Text('Custom text replacement'),
                      ),
                      const DropdownMenuItem(
                        value: 'regex',
                        child: Text('Regex replacement'),
                      ),
                    ],
                    onChanged: (v) {
                      if (v != null) notifier.setReplaceMode(v);
                    },
                  ),

                  // Conditional custom/regex text field (D-02)
                  if (state.replaceMode == 'custom' ||
                      state.replaceMode == 'regex') ...[
                    const SizedBox(height: HoomiSpacing.sm),
                    TextFormField(
                      initialValue: state.customReplaceText,
                      decoration: InputDecoration(
                        labelText: state.replaceMode == 'regex'
                            ? 'Regex pattern'
                            : 'Replacement text',
                        isDense: true,
                        contentPadding: const EdgeInsets.symmetric(
                          vertical: 10,
                          horizontal: HoomiSpacing.md,
                        ),
                        border: const OutlineInputBorder(),
                      ),
                      onChanged: notifier.setCustomReplaceText,
                    ),
                  ],
                ],
              ),
              const SizedBox(height: HoomiSpacing.md),

              // Generate Labels button
              SizedBox(
                width: double.infinity,
                child: FilledButton(
                  onPressed: state.isLoading
                      ? null
                      : () => _onGenerate(notifier),
                  style: FilledButton.styleFrom(
                    backgroundColor: colors.accent,
                    foregroundColor: colors.accentInk,
                  ),
                  child: state.isLoading
                      ? SizedBox(
                          width: 16,
                          height: 16,
                          child: CircularProgressIndicator(
                            strokeWidth: 2,
                            color: colors.accentInk,
                          ),
                        )
                      : Text(l10n.reportsLabelGenerate),
                ),
              ),

              // Inline error row (controller-level errors, e.g. null repaintKey)
              if (state.error != null) ...[
                const SizedBox(height: HoomiSpacing.sm),
                _InlineErrorRow(
                  message: l10n.reportsLabelError,
                ),
              ],
            ],
          ),
        ),

        // CRITICAL: RepaintBoundary MUST stay in widget tree at all times.
        // Use Offstage (hidden but laid out + in render tree) so the controller
        // can call repaintKey.currentContext!.findRenderObject() successfully.
        // Never conditionally render this with if/else. (RESEARCH.md Pitfall 2)
        Offstage(
          // Always offstage: this widget is never meant to be visible.
          offstage: true,
          child: RepaintBoundary(
            key: _repaintKey,
            child: _QrLabelGrid(
              fromId: fromId,
              toId: toId,
              columns: gridColumns,
              qrSizePx: state.qrSizePx,
              sheetWidth: state.sheetWidth,
              sheetHeight: state.sheetHeight,
            ),
          ),
        ),
      ],
    );
  }
}

/// Inline error row for label sheet (no retry TextButton — button tap = retry).
class _InlineErrorRow extends StatelessWidget {
  const _InlineErrorRow({required this.message});

  final String message;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final dangerColor = theme.colorScheme.error;

    return Row(
      children: [
        Icon(Icons.error_outline, size: 16, color: dangerColor),
        const SizedBox(width: HoomiSpacing.xs),
        Expanded(
          child: Text(
            message,
            style: theme.textTheme.bodySmall?.copyWith(color: dangerColor),
          ),
        ),
      ],
    );
  }
}

/// Private widget that renders a grid of QR code labels for asset ID range
/// [fromId] to [toId] inclusive with [columns] columns per row.
///
/// This widget is always inside an Offstage RepaintBoundary and is never
/// directly visible to the user. The PNG bytes are captured via
/// [RenderRepaintBoundary.toImage] and shared externally.
///
/// [qrSizePx] controls QR code widget size. [sheetWidth]/[sheetHeight] define
/// the overall container proportions (mm values scaled to pixels at 72 dpi).
class _QrLabelGrid extends StatelessWidget {
  const _QrLabelGrid({
    required this.fromId,
    required this.toId,
    required this.columns,
    required this.qrSizePx,
    required this.sheetWidth,
    required this.sheetHeight,
  });

  final int fromId;
  final int toId;
  final int columns;
  final double qrSizePx;
  /// Sheet width in mm — used for preview container aspect ratio.
  final double sheetWidth;
  /// Sheet height in mm — used for preview container aspect ratio.
  final double sheetHeight;

  @override
  Widget build(BuildContext context) {
    // Clamp to safe range — extra OOM guard at render level.
    final effectiveTo = toId > fromId + 100 ? fromId + 100 : toId;
    final ids = List.generate(
      (effectiveTo - fromId + 1).clamp(0, 101),
      (i) => fromId + i,
    );

    // Scale mm → px at 72 dpi (1mm ≈ 2.835px) for preview container size.
    const mmToPx = 2.835;
    final containerWidth = sheetWidth * mmToPx;
    final containerHeight = sheetHeight * mmToPx;

    return Container(
      width: containerWidth,
      height: containerHeight,
      color: Colors.white,
      child: GridView.count(
        crossAxisCount: columns,
        shrinkWrap: true,
        physics: const NeverScrollableScrollPhysics(),
        children: ids.map((assetId) {
          return Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              QrImageView(
                data: assetId.toString(),
                version: QrVersions.auto,
                size: qrSizePx,
              ),
              const SizedBox(height: HoomiSpacing.xs),
              Text(
                assetId.toString(),
                style: Theme.of(context).textTheme.bodySmall,
              ),
            ],
          );
        }).toList(),
      ),
    );
  }
}
