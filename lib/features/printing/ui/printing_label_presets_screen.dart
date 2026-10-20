import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/theme/hoomi_glass.dart';
import '../../../core/widgets/empty_state_view.dart';
import '../../../core/widgets/error_view.dart';
import '../../../core/widgets/glass/glass.dart';
import '../../../core/widgets/loading_view.dart';
import '../../../l10n/app_localizations.dart';
import '../../_shared/module_definitions.dart';
import '../../shell/widgets/glass_top_bar.dart';
import '../data/printing_label_presets_controller.dart';
import '../models/printing_models.dart';
import 'widgets/printing_label_preset_form_dialog.dart';

/// List of label presets for the current group (List pattern). CRUD via the
/// [PrintingLabelPresetFormDialog] (create on FAB, edit on row tap, delete
/// via the trailing popup menu). Total count is small (~tens), so no search
/// or filter; pull-to-refresh re-runs `controller.refresh()`.
class PrintingLabelPresetsScreen extends ConsumerWidget {
  const PrintingLabelPresetsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final state = ref.watch(printingLabelPresetsControllerProvider);
    final notifier = ref.read(printingLabelPresetsControllerProvider.notifier);
    final hasList =
        state.status == PrintingLabelPresetsStatus.refreshing ||
        state.status == PrintingLabelPresetsStatus.loaded;

    return Scaffold(
      backgroundColor: Colors.transparent,
      floatingActionButton: HFab(
        key: const ValueKey('labelPresetFab'),
        label: l10n.printingLabelPresetsNew,
        onPressed: () => _openCreateDialog(context),
      ),
      body: GlassScreen(
        top: shellTopBar(context),
        onRefresh: notifier.refresh,
        children: [
          BigTitle(
            title: l10n.printingLabelPresetsTitle,
            subtitle: hasList
                ? l10n.printingLabelPresetsCount(state.presets.length)
                : null,
            module: HoomiModule.printing,
          ),
          switch (state.status) {
            PrintingLabelPresetsStatus.initial ||
            PrintingLabelPresetsStatus.loading => SizedBox(
              height: 320,
              child: LoadingView(message: l10n.printingSettingsLoading),
            ),
            PrintingLabelPresetsStatus.failure => SizedBox(
              height: 320,
              child: ErrorView(
                message: l10n.printingLabelPresetsListError,
                retryLabel: l10n.retry,
                onRetry: notifier.refresh,
              ),
            ),
            PrintingLabelPresetsStatus.empty => EmptyStateView(
              icon: Icons.label_outline,
              title: l10n.printingLabelPresetsTitle,
              subtitle: l10n.printingLabelPresetsListEmpty,
              action: HButton(
                icon: Icons.add_rounded,
                label: l10n.printingLabelPresetsNew,
                onPressed: () => _openCreateDialog(context),
              ),
            ),
            PrintingLabelPresetsStatus.refreshing ||
            PrintingLabelPresetsStatus.loaded => GlassList(
              children: [
                for (final (i, p) in state.presets.indexed)
                  _PresetRow(
                    preset: p,
                    divider: i > 0,
                    onTap: () => _openEditDialog(context, p),
                    onDelete: () => _confirmDelete(context, ref, p),
                  ),
              ],
            ),
          },
          // Keeps the last row clear of the FAB.
          const SizedBox(height: 72),
        ],
      ),
    );
  }

  Future<void> _openCreateDialog(BuildContext context) async {
    await showDialog<bool>(
      context: context,
      builder: (_) => const PrintingLabelPresetFormDialog(),
    );
  }

  Future<void> _openEditDialog(BuildContext context, LabelPreset p) async {
    await showDialog<bool>(
      context: context,
      builder: (_) => PrintingLabelPresetFormDialog(existing: p),
    );
  }

  Future<void> _confirmDelete(
    BuildContext context,
    WidgetRef ref,
    LabelPreset p,
  ) async {
    final l10n = AppLocalizations.of(context)!;
    final colors = Theme.of(context).colorScheme;
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text(l10n.printingLabelPresetDeleteTitle),
        content: Text(l10n.printingLabelPresetDeleteBody),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(false),
            child: Text(l10n.cancel),
          ),
          FilledButton(
            onPressed: () => Navigator.of(ctx).pop(true),
            style: FilledButton.styleFrom(backgroundColor: colors.error),
            child: Text(l10n.printingLabelPresetDeleteCta),
          ),
        ],
      ),
    );
    if (confirmed != true || !context.mounted) return;
    try {
      await ref
          .read(printingLabelPresetsControllerProvider.notifier)
          .deletePreset(p.id);
    } catch (_) {
      if (!context.mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(l10n.printingLabelPresetSaveError)),
      );
    }
  }
}

class _PresetRow extends StatelessWidget {
  const _PresetRow({
    required this.preset,
    required this.divider,
    required this.onTap,
    required this.onDelete,
  });

  final LabelPreset preset;
  final bool divider;
  final VoidCallback onTap;
  final VoidCallback onDelete;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final g = context.glass;
    return HRow(
      divider: divider,
      onTap: onTap,
      leading: Container(
        width: 40,
        height: 40,
        decoration: BoxDecoration(
          color: g.accentSoft,
          borderRadius: BorderRadius.circular(12),
        ),
        child: Icon(Icons.label_outline, size: 20, color: g.accentText),
      ),
      title: Text(preset.name),
      subtitle: Text('${_paperSizeLabel(preset, l10n)} · ${preset.template}'),
      trailing: PopupMenuButton<String>(
        icon: Icon(Icons.more_vert_rounded, color: g.inkMuted),
        onSelected: (v) {
          if (v == 'delete') onDelete();
        },
        itemBuilder: (_) => [
          PopupMenuItem(
            value: 'delete',
            child: Text(
              l10n.printingLabelPresetDeleteCta,
              style: TextStyle(color: g.danger.fg),
            ),
          ),
        ],
      ),
    );
  }

  String _paperSizeLabel(LabelPreset p, AppLocalizations l10n) {
    switch (p.paperSize) {
      case PaperSize.a4:
        return l10n.printingLabelPresetPaperSizeA4;
      case PaperSize.letter:
        return l10n.printingLabelPresetPaperSizeLetter;
      case PaperSize.mm62:
        return l10n.printingLabelPresetPaperSize62mm;
      case PaperSize.custom:
        final w = p.widthMm?.toStringAsFixed(0) ?? '?';
        final h = p.heightMm?.toStringAsFixed(0) ?? '?';
        return '${l10n.printingLabelPresetPaperSizeCustom} $w×$h';
    }
  }
}
