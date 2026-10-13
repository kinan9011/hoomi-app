import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/api/app_exception.dart';
import '../../../../core/theme/hoomi_colors.dart';
import '../../../../core/theme/hoomi_spacing.dart';
import '../../../../l10n/app_localizations.dart';
import '../../data/printing_spool_detail_controller.dart';
import '../../models/printing_models.dart';
import 'printing_number_input.dart';
import 'printing_weight_gauge.dart';

/// Modal bottom sheet for recording spool consumption.
///
/// 3 tabs (Phase 20 backend contract):
///   - By weight (used) — POST /use with useWeightG (delta)
///   - By length — POST /use with useLengthMm (delta)
///   - From scale — PUT /measure with grossWeightG (scale reading)
///
/// Each tab is independent. The backend enforces "exactly one" via 422;
/// the sheet also does a client-side check before submit.
class PrintingWeightAdjustSheet extends ConsumerStatefulWidget {
  const PrintingWeightAdjustSheet({
    super.key,
    required this.spoolId,
    required this.currentWeight,
  });

  final String spoolId;
  final double currentWeight;

  @override
  ConsumerState<PrintingWeightAdjustSheet> createState() =>
      _PrintingWeightAdjustSheetState();
}

class _PrintingWeightAdjustSheetState
    extends ConsumerState<PrintingWeightAdjustSheet>
    with SingleTickerProviderStateMixin {
  late final TabController _tabController;
  final _weightCtrl = TextEditingController();
  final _lengthCtrl = TextEditingController();
  final _grossCtrl = TextEditingController();

  String? _weightError;
  String? _lengthError;
  String? _grossError;
  String? _conflictMessage;
  bool _submitting = false;
  bool _retryAttempted = false;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 3, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    _weightCtrl.dispose();
    _lengthCtrl.dispose();
    _grossCtrl.dispose();
    super.dispose();
  }

  Future<void> _submitByWeight() async {
    final text = _weightCtrl.text.trim();
    final value = parsePrintingDecimal(text);
    final l10n = AppLocalizations.of(context)!;
    if (value == null || value < 0) {
      setState(() => _weightError = l10n.printingWeightAdjustErrorNegative);
      return;
    }
    if (value == 0) {
      // No-op close
      Navigator.of(context).pop();
      return;
    }
    setState(() {
      _weightError = null;
      _submitting = true;
      _conflictMessage = null;
    });
    await ref
        .read(printingSpoolDetailControllerProvider(widget.spoolId).notifier)
        .useSpool(SpoolUseRequest(useWeightG: value));
    if (!mounted) return;
    setState(() => _submitting = false);
    await _handleResult(_TabKind.byWeight);
  }

  Future<void> _submitByLength() async {
    final text = _lengthCtrl.text.trim();
    final value = parsePrintingDecimal(text);
    final l10n = AppLocalizations.of(context)!;
    if (value == null || value < 0) {
      setState(() => _lengthError = l10n.printingWeightAdjustErrorNegative);
      return;
    }
    if (value == 0) {
      Navigator.of(context).pop();
      return;
    }
    setState(() {
      _lengthError = null;
      _submitting = true;
      _conflictMessage = null;
    });
    await ref
        .read(printingSpoolDetailControllerProvider(widget.spoolId).notifier)
        .useSpool(SpoolUseRequest(useLengthMm: value));
    if (!mounted) return;
    setState(() => _submitting = false);
    await _handleResult(_TabKind.byLength);
  }

  Future<void> _submitByScale() async {
    final text = _grossCtrl.text.trim();
    final value = parsePrintingDecimal(text);
    final l10n = AppLocalizations.of(context)!;
    final spool = ref
        .read(printingSpoolDetailControllerProvider(widget.spoolId))
        .spool;
    final tare = spool?.emptySpoolWeight;
    if (value == null || value < 0) {
      setState(() => _grossError = l10n.printingWeightAdjustErrorNegative);
      return;
    }
    if (tare != null && value <= tare) {
      setState(() => _grossError = l10n.printingWeightAdjustErrorBelowTare);
      return;
    }
    setState(() {
      _grossError = null;
      _submitting = true;
      _conflictMessage = null;
    });
    await ref
        .read(printingSpoolDetailControllerProvider(widget.spoolId).notifier)
        .measureSpool(SpoolMeasureRequest(grossWeightG: value));
    if (!mounted) return;
    setState(() => _submitting = false);
    await _handleResult(_TabKind.byScale);
  }

  Future<void> _handleResult(_TabKind kind) async {
    if (!mounted) return;
    final l10n = AppLocalizations.of(context)!;
    final state = ref.read(
      printingSpoolDetailControllerProvider(widget.spoolId),
    );
    if (state.mutationStatus == PrintingMutationStatus.success) {
      final messenger = ScaffoldMessenger.of(context);
      Navigator.of(context).pop();
      messenger.showSnackBar(
        SnackBar(content: Text(l10n.printingWeightAdjustSuccess)),
      );
      return;
    }
    final err = state.error;
    if (err is ConflictException) {
      if (!_retryAttempted) {
        setState(() {
          _conflictMessage = l10n.printingWeightAdjustErrorConflict;
          _retryAttempted = true;
        });
        await ref
            .read(
              printingSpoolDetailControllerProvider(widget.spoolId).notifier,
            )
            .refresh();
        if (!mounted) return;
        // Auto re-submit after refresh
        switch (kind) {
          case _TabKind.byWeight:
            await _submitByWeight();
            break;
          case _TabKind.byLength:
            await _submitByLength();
            break;
          case _TabKind.byScale:
            await _submitByScale();
            break;
        }
      } else {
        setState(
          () => _conflictMessage = l10n.printingWeightAdjustErrorConflictFinal,
        );
      }
      return;
    }
    if (err is ValidationException) {
      final msg = l10n.printingWeightAdjustErrorGeneric;
      setState(() {
        switch (kind) {
          case _TabKind.byWeight:
            _weightError = msg;
            break;
          case _TabKind.byLength:
            _lengthError = msg;
            break;
          case _TabKind.byScale:
            _grossError = msg;
            break;
        }
      });
      return;
    }
    if (!mounted) return;
    ScaffoldMessenger.of(
      context,
    ).showSnackBar(SnackBar(content: Text(l10n.printingWeightAdjustError)));
  }

  Future<void> _onRetryPressed() async {
    setState(() {
      _conflictMessage = null;
      _retryAttempted = false;
    });
    switch (_tabController.index) {
      case 0:
        await _submitByWeight();
        break;
      case 1:
        await _submitByLength();
        break;
      case 2:
        await _submitByScale();
        break;
    }
  }

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).extension<HoomiColors>()!;
    final textTheme = Theme.of(context).textTheme;
    final l10n = AppLocalizations.of(context)!;
    final spoolState = ref.watch(
      printingSpoolDetailControllerProvider(widget.spoolId),
    );
    final s = spoolState.spool;
    final weightTotal = s?.weightTotal ?? widget.currentWeight;
    final weightUsed = s?.weightUsed ?? 0.0;
    final remaining = (weightTotal - weightUsed).clamp(0.0, weightTotal);

    return SafeArea(
      // Scrollable so the fixed-height tab body never overflows on short
      // screens, with the keyboard up, or at large text scales.
      child: SingleChildScrollView(
        padding: EdgeInsets.fromLTRB(
          HoomiSpacing.lg,
          HoomiSpacing.lg,
          HoomiSpacing.lg,
          MediaQuery.viewInsetsOf(context).bottom + HoomiSpacing.md,
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Center(
              child: Container(
                width: 32,
                height: 4,
                decoration: BoxDecoration(
                  color: colors.surfaceAlt,
                  borderRadius: BorderRadius.circular(HoomiSpacing.radiusFull),
                ),
              ),
            ),
            const SizedBox(height: HoomiSpacing.md),
            Text(
              l10n.printingWeightAdjustTitle,
              style: textTheme.titleLarge?.copyWith(
                fontWeight: FontWeight.w600,
              ),
            ),
            const SizedBox(height: HoomiSpacing.xs),
            Text(
              l10n.printingWeightAdjustCapacityHint(
                remaining.toStringAsFixed(0),
                weightTotal.toStringAsFixed(0),
                weightUsed.toStringAsFixed(0),
              ),
              style: textTheme.bodySmall?.copyWith(color: colors.inkMuted),
            ),
            const SizedBox(height: HoomiSpacing.md),
            PrintingWeightGauge(remaining: remaining, initial: weightTotal),
            const SizedBox(height: HoomiSpacing.md),
            TabBar(
              controller: _tabController,
              // Scrollable so long German/Arabic labels keep their width
              // instead of wrapping letter by letter.
              isScrollable: true,
              tabAlignment: TabAlignment.center,
              labelStyle: textTheme.titleSmall?.copyWith(
                fontWeight: FontWeight.w600,
              ),
              unselectedLabelStyle: textTheme.titleSmall,
              tabs: [
                Tab(text: l10n.printingWeightAdjustModeByWeight),
                Tab(text: l10n.printingWeightAdjustModeByLength),
                Tab(text: l10n.printingWeightAdjustModeFromScale),
              ],
            ),
            const SizedBox(height: HoomiSpacing.md),
            SizedBox(
              height: 220,
              child: TabBarView(
                controller: _tabController,
                children: [
                  _ByWeightTab(
                    controller: _weightCtrl,
                    errorText: _weightError,
                    submitting: _submitting,
                    onSubmit: _submitByWeight,
                  ),
                  _ByLengthTab(
                    controller: _lengthCtrl,
                    errorText: _lengthError,
                    submitting: _submitting,
                    spool: s,
                    onSubmit: _submitByLength,
                  ),
                  _FromScaleTab(
                    controller: _grossCtrl,
                    errorText: _grossError,
                    submitting: _submitting,
                    spool: s,
                    onSubmit: _submitByScale,
                  ),
                ],
              ),
            ),
            if (_conflictMessage != null) ...[
              const SizedBox(height: HoomiSpacing.sm),
              _InlineErrorChip(
                message: _conflictMessage!,
                onRetry: _retryAttempted ? null : _onRetryPressed,
                retryLabel: l10n.printingWeightAdjustRetry,
              ),
            ],
            const SizedBox(height: HoomiSpacing.sm),
            OutlinedButton(
              onPressed: () => Navigator.of(context).pop(),
              child: Text(l10n.printingWeightAdjustDismiss),
            ),
          ],
        ),
      ),
    );
  }
}

enum _TabKind { byWeight, byLength, byScale }

class _ByWeightTab extends StatelessWidget {
  const _ByWeightTab({
    required this.controller,
    required this.errorText,
    required this.submitting,
    required this.onSubmit,
  });

  final TextEditingController controller;
  final String? errorText;
  final bool submitting;
  final VoidCallback onSubmit;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final textTheme = Theme.of(context).textTheme;
    return SingleChildScrollView(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          TextField(
            controller: controller,
            keyboardType: const TextInputType.numberWithOptions(decimal: true),
            inputFormatters: [printingDecimalFormatter],
            decoration: InputDecoration(
              labelText: l10n.printingWeightAdjustFieldWeightUsed,
              errorText: errorText,
            ),
            style: textTheme.bodyLarge,
          ),
          const SizedBox(height: HoomiSpacing.md),
          FilledButton(
            onPressed: submitting ? null : onSubmit,
            child: submitting
                ? const SizedBox(
                    width: 18,
                    height: 18,
                    child: CircularProgressIndicator(strokeWidth: 2),
                  )
                : Text(
                    l10n.printingWeightAdjustSubmitUse(
                      l10n.printingWeightAdjustModeByWeight,
                    ),
                  ),
          ),
        ],
      ),
    );
  }
}

class _ByLengthTab extends StatelessWidget {
  const _ByLengthTab({
    required this.controller,
    required this.errorText,
    required this.submitting,
    required this.spool,
    required this.onSubmit,
  });

  final TextEditingController controller;
  final String? errorText;
  final bool submitting;
  final SpoolOut? spool;
  final VoidCallback onSubmit;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final textTheme = Theme.of(context).textTheme;
    final filament = spool?.filament;
    final density = filament?.density;
    final diameter = filament?.diameter;
    final hasHelper = density != null && diameter != null;
    return SingleChildScrollView(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          TextField(
            controller: controller,
            keyboardType: const TextInputType.numberWithOptions(decimal: true),
            inputFormatters: [printingDecimalFormatter],
            decoration: InputDecoration(
              labelText: l10n.printingWeightAdjustFieldLengthUsed,
              errorText: errorText,
            ),
            style: textTheme.bodyLarge,
          ),
          if (hasHelper) ...[
            const SizedBox(height: HoomiSpacing.xs),
            Text(
              l10n.printingWeightAdjustHelperDensity(
                density.toStringAsFixed(2),
                diameter.toStringAsFixed(2),
              ),
              style: textTheme.bodySmall,
            ),
          ],
          const SizedBox(height: HoomiSpacing.md),
          FilledButton(
            onPressed: submitting ? null : onSubmit,
            child: submitting
                ? const SizedBox(
                    width: 18,
                    height: 18,
                    child: CircularProgressIndicator(strokeWidth: 2),
                  )
                : Text(
                    l10n.printingWeightAdjustSubmitUse(
                      l10n.printingWeightAdjustModeByLength,
                    ),
                  ),
          ),
        ],
      ),
    );
  }
}

class _FromScaleTab extends StatelessWidget {
  const _FromScaleTab({
    required this.controller,
    required this.errorText,
    required this.submitting,
    required this.spool,
    required this.onSubmit,
  });

  final TextEditingController controller;
  final String? errorText;
  final bool submitting;
  final SpoolOut? spool;
  final VoidCallback onSubmit;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final textTheme = Theme.of(context).textTheme;
    final tare = spool?.emptySpoolWeight;
    return SingleChildScrollView(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          TextField(
            controller: controller,
            keyboardType: const TextInputType.numberWithOptions(decimal: true),
            inputFormatters: [printingDecimalFormatter],
            decoration: InputDecoration(
              labelText: l10n.printingWeightAdjustFieldGrossWeight,
              errorText: errorText,
            ),
            style: textTheme.bodyLarge,
          ),
          if (tare != null) ...[
            const SizedBox(height: HoomiSpacing.xs),
            Text(
              l10n.printingWeightAdjustHelperTare(tare.toStringAsFixed(0)),
              style: textTheme.bodySmall,
            ),
          ],
          const SizedBox(height: HoomiSpacing.md),
          FilledButton(
            onPressed: submitting ? null : onSubmit,
            child: submitting
                ? const SizedBox(
                    width: 18,
                    height: 18,
                    child: CircularProgressIndicator(strokeWidth: 2),
                  )
                : Text(l10n.printingWeightAdjustSubmitRecord),
          ),
        ],
      ),
    );
  }
}

class _InlineErrorChip extends StatelessWidget {
  const _InlineErrorChip({
    required this.message,
    required this.retryLabel,
    this.onRetry,
  });

  final String message;
  final String retryLabel;
  final VoidCallback? onRetry;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).extension<HoomiColors>()!;
    final textTheme = Theme.of(context).textTheme;
    return Container(
      decoration: BoxDecoration(
        color: colors.error.withValues(alpha: 0.10),
        borderRadius: BorderRadius.circular(HoomiSpacing.radiusMd),
      ),
      padding: const EdgeInsets.symmetric(
        horizontal: HoomiSpacing.md,
        vertical: HoomiSpacing.sm,
      ),
      child: Row(
        children: [
          Icon(Icons.error_outline, size: 18, color: colors.error),
          const SizedBox(width: HoomiSpacing.xs),
          Expanded(
            child: Text(
              message,
              style: textTheme.bodySmall?.copyWith(
                color: colors.error,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
          if (onRetry != null)
            TextButton(
              onPressed: onRetry,
              style: TextButton.styleFrom(foregroundColor: colors.error),
              child: Text(retryLabel),
            ),
        ],
      ),
    );
  }
}
