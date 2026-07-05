import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/theme/hoomi_colors.dart';
import '../../../core/theme/hoomi_spacing.dart';
import '../../../core/widgets/error_view.dart';
import '../../../core/widgets/hoomi_card.dart';
import '../../../core/widgets/loading_view.dart';
import '../../../l10n/app_localizations.dart';
import '../data/printing_dashboard_config_controller.dart';
import '../models/printing_models.dart';

/// Per-user dashboard layout editor for the 3D Printing module.
///
/// Drag-and-drop reorder + per-widget visibility toggle. Both edits auto-save
/// the full widget list (the backend is full-replace semantics).
class PrintingDashboardConfigScreen extends ConsumerWidget {
  const PrintingDashboardConfigScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final state = ref.watch(printingDashboardConfigControllerProvider);
    final notifier =
        ref.read(printingDashboardConfigControllerProvider.notifier);
    final colors = Theme.of(context).extension<HoomiColors>()!;

    ref.listen<PrintingDashboardConfigState>(
      printingDashboardConfigControllerProvider,
      (prev, next) {
        final wasClean = prev?.error == null;
        final nowDirty = next.error != null;
        if (wasClean && nowDirty && context.mounted) {
          ScaffoldMessenger.of(context)
            ..clearSnackBars()
            ..showSnackBar(
              SnackBar(content: Text(l10n.printingDashboardConfigSaveError)),
            );
        }
      },
    );

    if (state.status == PrintingDashboardConfigStatus.loading &&
        state.widgets.isEmpty) {
      return Scaffold(
        appBar: AppBar(title: Text(l10n.printingDashboardConfigTitle)),
        body: LoadingView(message: l10n.printingDashboardConfigLoading),
      );
    }

    if (state.status == PrintingDashboardConfigStatus.failure &&
        state.widgets.isEmpty) {
      return Scaffold(
        appBar: AppBar(title: Text(l10n.printingDashboardConfigTitle)),
        body: ErrorView(
          message: l10n.printingDashboardConfigError,
          retryLabel: l10n.retry,
          onRetry: notifier.refresh,
        ),
      );
    }

    if (state.widgets.isEmpty) {
      return Scaffold(
        appBar: AppBar(title: Text(l10n.printingDashboardConfigTitle)),
        body: LoadingView(message: l10n.printingDashboardConfigLoading),
      );
    }

    return Scaffold(
      appBar: AppBar(title: Text(l10n.printingDashboardConfigTitle)),
      body: SafeArea(
        child: ReorderableListView.builder(
          padding: const EdgeInsets.all(HoomiSpacing.md),
          buildDefaultDragHandles: false,
          itemCount: state.widgets.length,
          onReorder: notifier.reorder,
          proxyDecorator: (child, index, animation) => Material(
            color: Colors.transparent,
            child: HoomiCard(
              child: child,
            ),
          ),
          itemBuilder: (context, index) {
            final widget = state.widgets[index];
            return _WidgetRow(
              key: ValueKey(widget.id),
              index: index,
              widget: widget,
              colors: colors,
              title: widgetTitle(l10n, widget.id),
              onToggle: (v) => notifier.setVisible(widget.id, v),
            );
          },
        ),
      ),
    );
  }
}

String widgetTitle(AppLocalizations l10n, String id) {
  switch (id) {
    case 'stat_cards':
      return l10n.printingWidgetStatCardsTitle;
    case 'consumption_chart':
      return l10n.printingWidgetConsumptionTitle;
    case 'spend_chart':
      return l10n.printingWidgetSpendTitle;
    case 'usage_by_type':
      return l10n.printingWidgetUsageByTypeTitle;
    case 'cost_by_material':
      return l10n.printingWidgetCostByMaterialTitle;
    case 'time_by_material':
      return l10n.printingWidgetTimeByMaterialTitle;
    case 'time_by_printer':
      return l10n.printingWidgetTimeByPrinterTitle;
    default:
      // Backend accepts unknown ids; show raw id so the user sees the data.
      return id;
  }
}

// ─── Row ──────────────────────────────────────────────────────────────────────

class _WidgetRow extends StatelessWidget {
  const _WidgetRow({
    super.key,
    required this.index,
    required this.widget,
    required this.colors,
    required this.title,
    required this.onToggle,
  });

  final int index;
  final WidgetConfig widget;
  final HoomiColors colors;
  final String title;
  final ValueChanged<bool> onToggle;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: HoomiSpacing.sm),
      child: HoomiCard(
        child: Row(
          children: [
            ReorderableDragStartListener(
              index: index,
              child: Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: HoomiSpacing.xs,
                  vertical: HoomiSpacing.sm,
                ),
                child: Icon(
                  Icons.drag_handle,
                  color: colors.inkMuted,
                ),
              ),
            ),
            Expanded(
              child: Text(
                title,
                style: Theme.of(context).textTheme.titleSmall,
              ),
            ),
            Switch(
              value: widget.visible,
              onChanged: onToggle,
            ),
          ],
        ),
      ),
    );
  }
}