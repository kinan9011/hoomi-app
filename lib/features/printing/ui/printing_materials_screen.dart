import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/routing/app_router.dart';
import '../../../core/theme/hoomi_spacing.dart';
import '../../../core/widgets/empty_state_view.dart';
import '../../../core/widgets/error_view.dart';
import '../../../core/widgets/loading_view.dart';
import '../../../l10n/app_localizations.dart';
import '../../../core/theme/appearance_notifier.dart';
import '../data/printing_filaments_controller.dart';
import '../models/printing_models.dart';
import 'widgets/printing_filament_card.dart';
import 'widgets/printing_filament_form_dialog.dart';

/// Screen displaying the list of filament/material entries with CRUD operations.
///
/// - FAB and AppBar icon open [PrintingFilamentFormDialog] in create mode.
/// - Tapping a card opens [PrintingFilamentFormDialog] in edit mode.
/// - Long-press menu on each card provides Edit and Delete options.
class PrintingMaterialsScreen extends ConsumerWidget {
  const PrintingMaterialsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final state = ref.watch(printingFilamentsControllerProvider);
    final notifier = ref.read(printingFilamentsControllerProvider.notifier);
    final density = ref.watch(appearanceNotifierProvider).density;

    // Loading guard — show full-screen spinner when no data yet
    if (state.status == PrintingFilamentsStatus.loading &&
        state.filaments.isEmpty) {
      return Scaffold(
        appBar: AppBar(title: Text(l10n.printingMaterialsTitle)),
        body: SafeArea(
          child: LoadingView(message: l10n.printingLoadingMaterials),
        ),
      );
    }

    // Failure guard — show error + retry when no cached data
    if (state.status == PrintingFilamentsStatus.failure &&
        state.filaments.isEmpty) {
      return Scaffold(
        appBar: AppBar(title: Text(l10n.printingMaterialsTitle)),
        body: SafeArea(
          child: ErrorView(
            message: l10n.printingMaterialsErrorState,
            retryLabel: l10n.retry,
            onRetry: notifier.refresh,
          ),
        ),
      );
    }

    return Scaffold(
      appBar: AppBar(
        title: Text(l10n.printingMaterialsTitle),
        actions: [
          IconButton(
            icon: const Icon(Icons.inventory_2_outlined),
            tooltip: l10n.printingCatalogBrowseSemantic,
            onPressed: () => context.push(Routes.printingCatalog_),
          ),
          IconButton(
            icon: const Icon(Icons.business_outlined),
            tooltip: 'Manufacturers',
            onPressed: () => context.push(Routes.printingManufacturers_),
          ),
          IconButton(
            icon: const Icon(Icons.add),
            tooltip: l10n.printingAddMaterialTooltip,
            onPressed: () => _showCreateDialog(context),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        tooltip: l10n.printingAddMaterialFabTooltip,
        onPressed: () => _showCreateDialog(context),
        child: const Icon(Icons.add),
      ),
      body: SafeArea(
        child: RefreshIndicator(
          onRefresh: notifier.refresh,
          child: state.filaments.isEmpty
              ? _buildEmptyState(context, l10n)
              : _buildList(
                  context,
                  ref,
                  l10n,
                  state.filaments,
                  notifier,
                  density,
                ),
        ),
      ),
    );
  }

  Widget _buildEmptyState(BuildContext context, AppLocalizations l10n) {
    return SingleChildScrollView(
      physics: const AlwaysScrollableScrollPhysics(),
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: HoomiSpacing.xl),
        child: Center(
          child: EmptyStateView(
            icon: Icons.science_outlined,
            title: l10n.printingMaterialsEmptyHeading,
            subtitle: l10n.printingMaterialsEmptyBody,
            action: FilledButton(
              onPressed: () => _showCreateDialog(context),
              child: Text(l10n.printingMaterialsEmptyCta),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildList(
    BuildContext context,
    WidgetRef ref,
    AppLocalizations l10n,
    List<FilamentOut> filaments,
    PrintingFilamentsController notifier,
    HoomiDensity density,
  ) {
    return ListView.separated(
      physics: const AlwaysScrollableScrollPhysics(),
      padding: const EdgeInsets.all(HoomiSpacing.md),
      itemCount: filaments.length,
      separatorBuilder: (context, index) => SizedBox(height: density.gap),
      itemBuilder: (context, index) {
        final filament = filaments[index];
        return _FilamentCardWithMenu(
          filament: filament,
          onEdit: () => _showEditDialog(context, filament),
          onDelete: () =>
              _showDeleteConfirm(context, ref, l10n, notifier, filament),
        );
      },
    );
  }

  void _showCreateDialog(BuildContext context) {
    showDialog<void>(
      context: context,
      builder: (_) => const PrintingFilamentFormDialog(),
    );
  }

  void _showEditDialog(BuildContext context, FilamentOut filament) {
    showDialog<void>(
      context: context,
      builder: (_) => PrintingFilamentFormDialog(existing: filament),
    );
  }

  Future<void> _showDeleteConfirm(
    BuildContext context,
    WidgetRef ref,
    AppLocalizations l10n,
    PrintingFilamentsController notifier,
    FilamentOut filament,
  ) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: Text(l10n.delete),
        content: Text(l10n.printingDeleteFilamentConfirm(filament.name)),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(dialogContext).pop(false),
            child: Text(l10n.cancel),
          ),
          FilledButton(
            onPressed: () => Navigator.of(dialogContext).pop(true),
            child: Text(l10n.delete),
          ),
        ],
      ),
    );

    if (confirmed == true) {
      await notifier.deleteFilament(filament.id);
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(l10n.printingFilamentDeletedSnackbar)),
        );
      }
    }
  }
}

// ─── Private card wrapper with popup menu ────────────────────────────────────

class _FilamentCardWithMenu extends StatelessWidget {
  const _FilamentCardWithMenu({
    required this.filament,
    required this.onEdit,
    required this.onDelete,
  });

  final FilamentOut filament;
  final VoidCallback onEdit;
  final VoidCallback onDelete;

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        PrintingFilamentCard(filament: filament, onTap: onEdit),
        Positioned(
          top: 0,
          right: 0,
          child: PopupMenuButton<_CardAction>(
            icon: const Icon(Icons.more_vert),
            onSelected: (action) {
              switch (action) {
                case _CardAction.edit:
                  onEdit();
                case _CardAction.delete:
                  onDelete();
              }
            },
            itemBuilder: (_) => [
              PopupMenuItem(
                value: _CardAction.edit,
                child: const Row(
                  children: [
                    Icon(Icons.edit_outlined),
                    SizedBox(width: HoomiSpacing.sm),
                    Text('Edit'),
                  ],
                ),
              ),
              PopupMenuItem(
                value: _CardAction.delete,
                child: const Row(
                  children: [
                    Icon(Icons.delete_outline),
                    SizedBox(width: HoomiSpacing.sm),
                    Text('Delete'),
                  ],
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

enum _CardAction { edit, delete }
