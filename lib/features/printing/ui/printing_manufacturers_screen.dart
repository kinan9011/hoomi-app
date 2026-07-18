import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/theme/appearance_notifier.dart';
import '../../../core/theme/hoomi_colors.dart';
import '../../../core/theme/hoomi_spacing.dart';
import '../../../core/widgets/empty_state_view.dart';
import '../../../core/widgets/error_view.dart';
import '../../../core/widgets/loading_view.dart';
import '../data/printing_manufacturers_controller.dart';
import '../models/printing_models.dart';
import 'widgets/printing_manufacturer_form_dialog.dart';

/// Flat list of filament/printer manufacturers. CRUD via the
/// [PrintingManufacturerFormDialog] (create on FAB, edit on tap, delete on
/// long-press menu). Total count is small (~tens), so no search or filter.
class PrintingManufacturersScreen extends ConsumerWidget {
  const PrintingManufacturersScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(printingManufacturersControllerProvider);
    final notifier = ref.read(printingManufacturersControllerProvider.notifier);
    final density = ref.watch(appearanceNotifierProvider).density;

    if (state.status == PrintingManufacturersStatus.loading &&
        state.manufacturers.isEmpty) {
      return Scaffold(
        appBar: AppBar(title: const Text('Manufacturers')),
        body: const SafeArea(
          child: LoadingView(message: 'Loading manufacturers...'),
        ),
      );
    }

    if (state.status == PrintingManufacturersStatus.failure &&
        state.manufacturers.isEmpty) {
      return Scaffold(
        appBar: AppBar(title: const Text('Manufacturers')),
        body: SafeArea(
          child: ErrorView(
            message: 'Could not load manufacturers.',
            retryLabel: 'Retry',
            onRetry: notifier.load,
          ),
        ),
      );
    }

    return Scaffold(
      appBar: AppBar(
        title: const Text('Manufacturers'),
        actions: [
          IconButton(
            icon: const Icon(Icons.add),
            tooltip: 'Add manufacturer',
            onPressed: () => _showCreate(context),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        tooltip: 'Add manufacturer',
        onPressed: () => _showCreate(context),
        child: const Icon(Icons.add),
      ),
      body: SafeArea(
        child: RefreshIndicator(
          onRefresh: notifier.load,
          child: state.manufacturers.isEmpty
              ? _buildEmpty(context)
              : _buildList(context, ref, state.manufacturers, notifier, density),
        ),
      ),
    );
  }

  Widget _buildEmpty(BuildContext context) {
    return SingleChildScrollView(
      physics: const AlwaysScrollableScrollPhysics(),
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: HoomiSpacing.xl),
        child: Center(
          child: EmptyStateView(
            icon: Icons.business_outlined,
            title: 'No manufacturers yet',
            subtitle:
                'Add your filament/printer manufacturers here. Spools can link back to them.',
            action: FilledButton(
              onPressed: () => _showCreate(context),
              child: const Text('Add manufacturer'),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildList(
    BuildContext context,
    WidgetRef ref,
    List<ManufacturerOut> manufacturers,
    PrintingManufacturersController notifier,
    HoomiDensity density,
  ) {
    return ListView.separated(
      physics: const AlwaysScrollableScrollPhysics(),
      padding: const EdgeInsets.all(HoomiSpacing.md),
      itemCount: manufacturers.length,
      separatorBuilder: (context, index) => SizedBox(height: density.gap),
      itemBuilder: (context, index) {
        final m = manufacturers[index];
        return _ManufacturerRow(
          manufacturer: m,
          onEdit: () => _showEdit(context, m),
          onDelete: () => _confirmDelete(context, ref, notifier, m),
        );
      },
    );
  }

  void _showCreate(BuildContext context) {
    showDialog<void>(
      context: context,
      builder: (_) => const PrintingManufacturerFormDialog(),
    );
  }

  void _showEdit(BuildContext context, ManufacturerOut m) {
    showDialog<void>(
      context: context,
      builder: (_) => PrintingManufacturerFormDialog(existing: m),
    );
  }

  Future<void> _confirmDelete(
    BuildContext context,
    WidgetRef ref,
    PrintingManufacturersController notifier,
    ManufacturerOut m,
  ) async {
    final colors = Theme.of(context).extension<HoomiColors>()!;
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Delete manufacturer'),
        content: Text(
          'Delete "${m.name}"? Linked filaments must be removed first.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(false),
            child: const Text('Cancel'),
          ),
          FilledButton(
            onPressed: () => Navigator.of(ctx).pop(true),
            style: FilledButton.styleFrom(backgroundColor: colors.danger),
            child: const Text('Delete'),
          ),
        ],
      ),
    );

    if (confirmed != true) return;
    if (!context.mounted) return;

    try {
      await notifier.deleteManufacturer(m.id);
      if (!context.mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Manufacturer "${m.name}" deleted.')),
      );
    } catch (error) {
      if (!context.mounted) return;
      final message = error.toString().contains('linked')
          ? 'Cannot delete: filaments still reference this manufacturer.'
          : 'Failed to delete manufacturer. Try again.';
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text(message)));
    }
  }
}

class _ManufacturerRow extends StatelessWidget {
  const _ManufacturerRow({
    required this.manufacturer,
    required this.onEdit,
    required this.onDelete,
  });

  final ManufacturerOut manufacturer;
  final VoidCallback onEdit;
  final VoidCallback onDelete;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).extension<HoomiColors>()!;
    final textTheme = Theme.of(context).textTheme;

    return Card(
      margin: EdgeInsets.zero,
      child: ListTile(
        leading: CircleAvatar(
          backgroundColor: colors.accent.withValues(alpha: 0.15),
          child: Icon(Icons.business_outlined, color: colors.accent),
        ),
        title: Text(
          manufacturer.name.isEmpty ? '—' : manufacturer.name,
          style: textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w600),
        ),
        subtitle: manufacturer.comment.isEmpty
            ? null
            : Text(
                manufacturer.comment,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
        trailing: PopupMenuButton<_RowAction>(
          icon: const Icon(Icons.more_vert),
          onSelected: (action) {
            switch (action) {
              case _RowAction.edit:
                onEdit();
              case _RowAction.delete:
                onDelete();
            }
          },
          itemBuilder: (_) => [
            const PopupMenuItem(
              value: _RowAction.edit,
              child: Row(
                children: [
                  Icon(Icons.edit_outlined),
                  SizedBox(width: HoomiSpacing.sm),
                  Text('Edit'),
                ],
              ),
            ),
            PopupMenuItem(
              value: _RowAction.delete,
              child: Row(
                children: [
                  Icon(Icons.delete_outline, color: colors.danger),
                  const SizedBox(width: HoomiSpacing.sm),
                  Text('Delete', style: TextStyle(color: colors.danger)),
                ],
              ),
            ),
          ],
        ),
        onTap: onEdit,
      ),
    );
  }
}

enum _RowAction { edit, delete }
