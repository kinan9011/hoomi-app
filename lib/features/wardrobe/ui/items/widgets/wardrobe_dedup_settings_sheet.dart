// Dedup settings sheet (Wave 5): the perceptual-similarity flag kill switch
// + precision measurement logging. Owner-only — the backend double-checks
// (group role AND the global JWT `IsOwner` claim), so a group owner who
// isn't the account owner still gets a 403 here; surfaced via
// userErrorMessage rather than a silent failure.

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';

import '../../../../../core/api/app_exception.dart';
import '../../../../../core/theme/hoomi_spacing.dart';
import '../../../../../core/widgets/error_view.dart';
import '../../../../../core/widgets/loading_view.dart';
import '../../../../../l10n/app_localizations.dart';
import '../../../controllers/wardrobe_dedup_controller.dart';
import '../../../data/wardrobe_dedup_repository.dart';
import '../../../models/wardrobe_secondary_models.dart';
import 'wardrobe_dedup_precision_math.dart';

class WardrobeDedupSettingsSheet extends ConsumerWidget {
  const WardrobeDedupSettingsSheet({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final statusAsync = ref.watch(wardrobeDedupFlagStatusProvider);

    return DraggableScrollableSheet(
      initialChildSize: 0.6,
      minChildSize: 0.3,
      maxChildSize: 0.9,
      expand: false,
      builder: (context, scrollController) {
        return SingleChildScrollView(
          controller: scrollController,
          padding: const EdgeInsets.all(HoomiSpacing.lg),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Row(
                children: [
                  Expanded(
                    child: Text(
                      l10n.wardrobeDedupSettingsHeading,
                      style: Theme.of(context).textTheme.titleLarge,
                    ),
                  ),
                  IconButton(
                    icon: const Icon(Icons.close),
                    onPressed: () => Navigator.of(context).pop(),
                  ),
                ],
              ),
              const SizedBox(height: HoomiSpacing.md),
              statusAsync.when(
                data: (value) => _DedupSettingsBody(status: value),
                error: (_, _) => Padding(
                  padding: const EdgeInsets.symmetric(
                    vertical: HoomiSpacing.lg,
                  ),
                  child: ErrorView(
                    message: l10n.wardrobeDedupSettingsLoadError,
                    retryLabel: l10n.retry,
                    onRetry: () =>
                        ref.invalidate(wardrobeDedupFlagStatusProvider),
                  ),
                ),
                loading: () => const Padding(
                  padding: EdgeInsets.symmetric(vertical: HoomiSpacing.lg),
                  child: LoadingView(),
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}

class _DedupSettingsBody extends ConsumerStatefulWidget {
  const _DedupSettingsBody({required this.status});

  final WardrobeDedupFlagStatus status;

  @override
  ConsumerState<_DedupSettingsBody> createState() => _DedupSettingsBodyState();
}

class _DedupSettingsBodyState extends ConsumerState<_DedupSettingsBody> {
  bool _toggling = false;
  bool _measurementExpanded = false;
  bool _submittingMeasurement = false;

  final _corpusSizeCtrl = TextEditingController();
  final _thresholdCtrl = TextEditingController(text: '10');
  final _tpCtrl = TextEditingController();
  final _fpCtrl = TextEditingController();
  final _tnCtrl = TextEditingController();
  final _fnCtrl = TextEditingController();

  @override
  void dispose() {
    _corpusSizeCtrl.dispose();
    _thresholdCtrl.dispose();
    _tpCtrl.dispose();
    _fpCtrl.dispose();
    _tnCtrl.dispose();
    _fnCtrl.dispose();
    super.dispose();
  }

  int _intOf(TextEditingController c) => int.tryParse(c.text.trim()) ?? 0;

  Future<void> _toggle(bool value) async {
    final l10n = AppLocalizations.of(context)!;
    final messenger = ScaffoldMessenger.of(context);
    setState(() => _toggling = true);
    try {
      await ref.read(wardrobeDedupRepositoryProvider).setFlagEnabled(value);
      ref.invalidate(wardrobeDedupFlagStatusProvider);
    } catch (error) {
      messenger.showSnackBar(
        SnackBar(
          content: Text(
            userErrorMessage(error, l10n.wardrobeDedupSettingsToggleError),
          ),
        ),
      );
    } finally {
      if (mounted) setState(() => _toggling = false);
    }
  }

  Future<void> _submitMeasurement() async {
    final l10n = AppLocalizations.of(context)!;
    final messenger = ScaffoldMessenger.of(context);
    final tp = _intOf(_tpCtrl);
    final fp = _intOf(_fpCtrl);
    final tn = _intOf(_tnCtrl);
    final fn = _intOf(_fnCtrl);
    final result = computeDedupPrecisionRecall(
      truePositive: tp,
      falsePositive: fp,
      falseNegative: fn,
    );

    setState(() => _submittingMeasurement = true);
    try {
      await ref
          .read(wardrobeDedupRepositoryProvider)
          .logPrecision(
            WardrobeDedupLogPrecisionRequest(
              corpusSize: _intOf(_corpusSizeCtrl),
              thresholdDhash: _intOf(_thresholdCtrl),
              precision: result.precision,
              recall: result.recall,
              truePositive: tp,
              falsePositive: fp,
              trueNegative: tn,
              falseNegative: fn,
              corpusSource: 'manual',
            ),
          );
      ref.invalidate(wardrobeDedupFlagStatusProvider);
      if (mounted) {
        messenger.showSnackBar(
          SnackBar(content: Text(l10n.wardrobeDedupSettingsMeasurementSaved)),
        );
        setState(() => _measurementExpanded = false);
      }
    } catch (error) {
      messenger.showSnackBar(
        SnackBar(
          content: Text(
            userErrorMessage(error, l10n.wardrobeDedupSettingsToggleError),
          ),
        ),
      );
    } finally {
      if (mounted) setState(() => _submittingMeasurement = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final status = widget.status;
    final canEnable = status.qualifiesToEnable || status.enabled;
    final preview = computeDedupPrecisionRecall(
      truePositive: _intOf(_tpCtrl),
      falsePositive: _intOf(_fpCtrl),
      falseNegative: _intOf(_fnCtrl),
    );

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Card(
          child: Padding(
            padding: const EdgeInsets.all(HoomiSpacing.md),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  l10n.wardrobeDedupSettingsLastMeasurementHeading,
                  style: Theme.of(context).textTheme.titleSmall,
                ),
                const SizedBox(height: HoomiSpacing.xs),
                if (status.lastMeasuredAt == null)
                  Text(l10n.wardrobeDedupSettingsNoMeasurement)
                else ...[
                  Text(
                    l10n.wardrobeDedupSettingsPrecisionRecall(
                      ((status.lastPrecision ?? 0) * 100).toStringAsFixed(1),
                      ((status.lastRecall ?? 0) * 100).toStringAsFixed(1),
                    ),
                  ),
                  Text(
                    l10n.wardrobeDedupSettingsCorpusThreshold(
                      status.lastCorpusSize ?? 0,
                      status.lastThreshold ?? 0,
                    ),
                  ),
                  Text(
                    DateFormat.yMMMd().add_Hm().format(
                      status.lastMeasuredAt!.toLocal(),
                    ),
                    style: Theme.of(context).textTheme.bodySmall,
                  ),
                ],
              ],
            ),
          ),
        ),
        const SizedBox(height: HoomiSpacing.sm),
        SwitchListTile(
          title: Text(l10n.wardrobeDedupSettingsEnableToggle),
          subtitle: canEnable
              ? null
              : Text(l10n.wardrobeDedupSettingsNotQualified),
          value: status.enabled,
          onChanged: (!canEnable || _toggling) ? null : _toggle,
        ),
        const SizedBox(height: HoomiSpacing.sm),
        OutlinedButton(
          onPressed: () =>
              setState(() => _measurementExpanded = !_measurementExpanded),
          child: Text(l10n.wardrobeDedupSettingsRecordMeasurementAction),
        ),
        if (_measurementExpanded) ...[
          const SizedBox(height: HoomiSpacing.md),
          Row(
            children: [
              Expanded(
                child: TextField(
                  controller: _corpusSizeCtrl,
                  keyboardType: TextInputType.number,
                  decoration: InputDecoration(
                    labelText: l10n.wardrobeDedupSettingsCorpusSizeLabel,
                  ),
                  onChanged: (_) => setState(() {}),
                ),
              ),
              const SizedBox(width: HoomiSpacing.sm),
              Expanded(
                child: TextField(
                  controller: _thresholdCtrl,
                  keyboardType: TextInputType.number,
                  decoration: InputDecoration(
                    labelText: l10n.wardrobeDedupSettingsThresholdLabel,
                  ),
                  onChanged: (_) => setState(() {}),
                ),
              ),
            ],
          ),
          const SizedBox(height: HoomiSpacing.sm),
          Row(
            children: [
              Expanded(
                child: TextField(
                  controller: _tpCtrl,
                  keyboardType: TextInputType.number,
                  decoration: InputDecoration(
                    labelText: l10n.wardrobeDedupSettingsTruePositiveLabel,
                  ),
                  onChanged: (_) => setState(() {}),
                ),
              ),
              const SizedBox(width: HoomiSpacing.sm),
              Expanded(
                child: TextField(
                  controller: _fpCtrl,
                  keyboardType: TextInputType.number,
                  decoration: InputDecoration(
                    labelText: l10n.wardrobeDedupSettingsFalsePositiveLabel,
                  ),
                  onChanged: (_) => setState(() {}),
                ),
              ),
            ],
          ),
          const SizedBox(height: HoomiSpacing.sm),
          Row(
            children: [
              Expanded(
                child: TextField(
                  controller: _tnCtrl,
                  keyboardType: TextInputType.number,
                  decoration: InputDecoration(
                    labelText: l10n.wardrobeDedupSettingsTrueNegativeLabel,
                  ),
                  onChanged: (_) => setState(() {}),
                ),
              ),
              const SizedBox(width: HoomiSpacing.sm),
              Expanded(
                child: TextField(
                  controller: _fnCtrl,
                  keyboardType: TextInputType.number,
                  decoration: InputDecoration(
                    labelText: l10n.wardrobeDedupSettingsFalseNegativeLabel,
                  ),
                  onChanged: (_) => setState(() {}),
                ),
              ),
            ],
          ),
          const SizedBox(height: HoomiSpacing.sm),
          Text(
            l10n.wardrobeDedupSettingsPrecisionRecall(
              (preview.precision * 100).toStringAsFixed(1),
              (preview.recall * 100).toStringAsFixed(1),
            ),
            style: Theme.of(context).textTheme.bodySmall,
          ),
          const SizedBox(height: HoomiSpacing.md),
          FilledButton(
            onPressed: _submittingMeasurement ? null : _submitMeasurement,
            child: _submittingMeasurement
                ? const SizedBox.square(
                    dimension: 20,
                    child: CircularProgressIndicator(
                      strokeWidth: 2,
                      color: Colors.white,
                    ),
                  )
                : Text(l10n.wardrobeDedupSettingsSaveMeasurementAction),
          ),
        ],
      ],
    );
  }
}
