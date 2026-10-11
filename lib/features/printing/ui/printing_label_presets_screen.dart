// ToDo: Feature to implement later
// import 'package:flutter/material.dart';
// import 'package:flutter_riverpod/flutter_riverpod.dart';
// import 'package:go_router/go_router.dart';
//
// import '../../../core/theme/hoomi_spacing.dart';
// import '../../../core/widgets/empty_state_view.dart';
// import '../../../core/widgets/error_view.dart';
// import '../../../core/widgets/loading_view.dart';
// import '../../../l10n/app_localizations.dart';
// import '../data/printing_label_presets_controller.dart';
// import '../models/printing_models.dart';
// // Plan 03 will fill in the dialog imports.
// // ignore: unused_import
// import 'widgets/printing_label_preset_form_dialog.dart';
//
// /// Flat list of label presets for the current group. CRUD via the
// /// [PrintingLabelPresetFormDialog] (create on FAB, edit on row tap, delete
// /// via the trailing popup menu). Total count is small (~tens), so no search
// /// or filter; pull-to-refresh re-runs `controller.refresh()`.
// class PrintingLabelPresetsScreen extends ConsumerWidget {
//   const PrintingLabelPresetsScreen({super.key});
//
//   @override
//   Widget build(BuildContext context, WidgetRef ref) {
//     final l10n = AppLocalizations.of(context)!;
//     final state = ref.watch(printingLabelPresetsControllerProvider);
//     final notifier =
//         ref.read(printingLabelPresetsControllerProvider.notifier);
//
//     return Scaffold(
//       appBar: AppBar(title: Text(l10n.printingLabelPresetsTitle)),
//       floatingActionButton: FloatingActionButton.extended(
//         key: const ValueKey('labelPresetFab'),
//         onPressed: () => _openCreateDialog(context),
//         icon: const Icon(Icons.add),
//         label: Text(l10n.printingLabelPresetsNew),
//       ),
//       body: SafeArea(
//         child: switch (state.status) {
//           PrintingLabelPresetsStatus.initial ||
//           PrintingLabelPresetsStatus.loading =>
//             LoadingView(message: l10n.printingSettingsLoading),
//           PrintingLabelPresetsStatus.failure =>
//             ErrorView(
//               message: l10n.printingLabelPresetsListError,
//               retryLabel: l10n.retry,
//               onRetry: notifier.refresh,
//             ),
//           PrintingLabelPresetsStatus.empty =>
//             _emptyState(context, l10n),
//           PrintingLabelPresetsStatus.refreshing ||
//           PrintingLabelPresetsStatus.loaded =>
//             RefreshIndicator(
//               onRefresh: notifier.refresh,
//               child: ListView.separated(
//                 physics: const AlwaysScrollableScrollPhysics(),
//                 itemCount: state.presets.length,
//                 separatorBuilder: (_, __) =>
//                     const Divider(height: 1),
//                 itemBuilder: (context, i) {
//                   final p = state.presets[i];
//                   return _PresetRow(
//                     preset: p,
//                     onTap: () => _openEditDialog(context, p),
//                     onDelete: () => _confirmDelete(context, ref, p),
//                   );
//                 },
//               ),
//             ),
//         },
//       ),
//     );
//   }
//
//   Widget _emptyState(BuildContext context, AppLocalizations l10n) {
//     return SingleChildScrollView(
//       physics: const AlwaysScrollableScrollPhysics(),
//       child: Padding(
//         padding: const EdgeInsets.symmetric(vertical: HoomiSpacing.xl),
//         child: Center(
//           child: EmptyStateView(
//             icon: Icons.label_outline,
//             title: l10n.printingLabelPresetsTitle,
//             subtitle: l10n.printingLabelPresetsListEmpty,
//             action: FilledButton.icon(
//               icon: const Icon(Icons.add),
//               label: Text(l10n.printingLabelPresetsNew),
//               onPressed: () => _openCreateDialog(context),
//             ),
//           ),
//         ),
//       ),
//     );
//   }
//
//   Future<void> _openCreateDialog(BuildContext context) async {
//     await showDialog<bool>(
//       context: context,
//       builder: (_) => const PrintingLabelPresetFormDialog(),
//     );
//   }
//
//   Future<void> _openEditDialog(BuildContext context, LabelPreset p) async {
//     await showDialog<bool>(
//       context: context,
//       builder: (_) => PrintingLabelPresetFormDialog(existing: p),
//     );
//   }
//
//   Future<void> _confirmDelete(
//     BuildContext context,
//     WidgetRef ref,
//     LabelPreset p,
//   ) async {
//     final l10n = AppLocalizations.of(context)!;
//     final colors = Theme.of(context).colorScheme;
//     final confirmed = await showDialog<bool>(
//       context: context,
//       builder: (ctx) => AlertDialog(
//         title: Text(l10n.printingLabelPresetDeleteTitle),
//         content: Text(l10n.printingLabelPresetDeleteBody),
//         actions: [
//           TextButton(
//             onPressed: () => Navigator.of(ctx).pop(false),
//             child: Text(l10n.cancel),
//           ),
//           FilledButton(
//             onPressed: () => Navigator.of(ctx).pop(true),
//             style: FilledButton.styleFrom(backgroundColor: colors.error),
//             child: Text(l10n.printingLabelPresetDeleteCta),
//           ),
//         ],
//       ),
//     );
//     if (confirmed != true || !context.mounted) return;
//     try {
//       await ref
//           .read(printingLabelPresetsControllerProvider.notifier)
//           .deletePreset(p.id);
//     } catch (_) {
//       if (!context.mounted) return;
//       ScaffoldMessenger.of(context).showSnackBar(
//         SnackBar(content: Text(l10n.printingLabelPresetSaveError)),
//       );
//     }
//   }
// }
//
// class _PresetRow extends StatelessWidget {
//   const _PresetRow({
//     required this.preset,
//     required this.onTap,
//     required this.onDelete,
//   });
//
//   final LabelPreset preset;
//   final VoidCallback onTap;
//   final VoidCallback onDelete;
//
//   @override
//   Widget build(BuildContext context) {
//     final l10n = AppLocalizations.of(context)!;
//     final theme = Theme.of(context);
//     final colors = theme.colorScheme;
//     return ListTile(
//       onTap: onTap,
//       leading: const Icon(Icons.label_outline),
//       title: Text(preset.name, style: theme.textTheme.titleSmall),
//       subtitle: Text(
//         '${_paperSizeLabel(preset, l10n)} · ${preset.template}',
//         style: theme.textTheme.bodySmall,
//       ),
//       trailing: PopupMenuButton<String>(
//         onSelected: (v) {
//           if (v == 'delete') onDelete();
//         },
//         itemBuilder: (_) => [
//           PopupMenuItem(
//             value: 'delete',
//             child: Text(
//               l10n.printingLabelPresetDeleteCta,
//               style: TextStyle(color: colors.error),
//             ),
//           ),
//         ],
//       ),
//     );
//   }
//
//   String _paperSizeLabel(LabelPreset p, AppLocalizations l10n) {
//     switch (p.paperSize) {
//       case PaperSize.a4:
//         return l10n.printingLabelPresetPaperSizeA4;
//       case PaperSize.letter:
//         return l10n.printingLabelPresetPaperSizeLetter;
//       case PaperSize.mm62:
//         return l10n.printingLabelPresetPaperSize62mm;
//       case PaperSize.custom:
//         final w = p.widthMm?.toStringAsFixed(0) ?? '?';
//         final h = p.heightMm?.toStringAsFixed(0) ?? '?';
//         return '${l10n.printingLabelPresetPaperSizeCustom} $w×$h';
//     }
//   }
// }
