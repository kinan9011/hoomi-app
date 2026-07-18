import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/theme/appearance_notifier.dart';
import '../../../core/theme/hoomi_colors.dart';
import '../../../core/theme/hoomi_spacing.dart';
import '../../../core/widgets/empty_state_view.dart';
import '../../../core/widgets/error_view.dart';
import '../../../core/widgets/loading_view.dart';
import '../data/printing_extra_field_defs_controller.dart';
import '../models/printing_models.dart';
import 'widgets/printing_extra_field_def_form_dialog.dart';

/// Lists extra-field definitions for one entity type at a time.
///
/// A 3-segment switch at the top toggles between `manufacturer`, `filament`,
/// and `spool`; switching triggers a refetch. Each row shows the field name
/// plus its type as a badge.
class PrintingExtraFieldDefsScreen extends ConsumerWidget {
  const PrintingExtraFieldDefsScreen({super.key});

  static const _entityTypes = <String>['manufacturer', 'filament', 'spool'];

  String _label(String entityType) {
    switch (entityType) {
      case 'manufacturer':
        return 'Manufacturers';
      case 'filament':
        return 'Filaments';
      case 'spool':
      default:
        return 'Spools';
    }
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(printingExtraFieldDefsControllerProvider);
    final notifier = ref.read(
      printingExtraFieldDefsControllerProvider.notifier,
    );
    final density = ref.watch(appearanceNotifierProvider).density;

    if (state.status == PrintingExtraFieldDefsStatus.loading &&
        state.defs.isEmpty) {
      return Scaffold(
        appBar: AppBar(title: const Text('Extra Fields')),
        body: const SafeArea(
          child: LoadingView(message: 'Loading extra fields...'),
        ),
      );
    }

    if (state.status == PrintingExtraFieldDefsStatus.failure &&
        state.defs.isEmpty) {
      return Scaffold(
        appBar: AppBar(title: const Text('Extra Fields')),
        body: SafeArea(
          child: ErrorView(
            message: 'Could not load extra fields.',
            retryLabel: 'Retry',
            onRetry: notifier.load,
          ),
        ),
      );
    }

    return Scaffold(
      appBar: AppBar(
        title: const Text('Extra Fields'),
        actions: [
          IconButton(
            icon: const Icon(Icons.add),
            tooltip: 'Add extra field',
            onPressed: () => _showCreate(context, state.entityType),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        tooltip: 'Add extra field',
        onPressed: () => _showCreate(context, state.entityType),
        child: const Icon(Icons.add),
      ),
      body: SafeArea(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(
                HoomiSpacing.md,
                HoomiSpacing.sm,
                HoomiSpacing.md,
                HoomiSpacing.sm,
              ),
              child: SegmentedButton<String>(
                key: const ValueKey('extraFieldSegmented'),
                segments: [
                  for (final e in _entityTypes)
                    ButtonSegment<String>(value: e, label: Text(_label(e))),
                ],
                selected: {state.entityType},
                onSelectionChanged: (s) {
                  final next = s.first;
                  if (next != state.entityType) {
                    notifier.setEntityType(next);
                  }
                },
              ),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: HoomiSpacing.md),
              child: Row(
                children: [
                  Text(
                    '${_label(state.entityType)} extra fields',
                    style: Theme.of(context).textTheme.titleSmall,
                  ),
                  const Spacer(),
                  Text(
                    'Showing ${state.defs.length}',
                    style: Theme.of(context).textTheme.bodySmall,
                  ),
                ],
              ),
            ),
            const SizedBox(height: HoomiSpacing.xs),
            Expanded(
              child: RefreshIndicator(
                onRefresh: notifier.load,
                child: state.defs.isEmpty
                    ? _buildEmpty(context, state.entityType)
                    : _buildList(context, ref, state.defs, notifier, density),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildEmpty(BuildContext context, String entityType) {
    return SingleChildScrollView(
      physics: const AlwaysScrollableScrollPhysics(),
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: HoomiSpacing.xl),
        child: Center(
          child: EmptyStateView(
            icon: Icons.extension_outlined,
            title: 'No extra fields',
            subtitle:
                'Add custom fields that show up on the ${_label(entityType).toLowerCase()} form.',
            action: FilledButton(
              onPressed: () => _showCreate(context, entityType),
              child: const Text('Add extra field'),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildList(
    BuildContext context,
    WidgetRef ref,
    List<ExtraFieldDefOut> defs,
    PrintingExtraFieldDefsController notifier,
    HoomiDensity density,
  ) {
    return ListView.separated(
      physics: const AlwaysScrollableScrollPhysics(),
      padding: const EdgeInsets.all(HoomiSpacing.md),
      itemCount: defs.length,
      separatorBuilder: (context, index) => SizedBox(height: density.gap),
      itemBuilder: (context, index) {
        final def = defs[index];
        return _DefRow(
          def: def,
          onEdit: () => _showEdit(context, def),
          onDelete: () => _confirmDelete(context, ref, notifier, def),
        );
      },
    );
  }

  void _showCreate(BuildContext context, String entityType) {
    showDialog<void>(
      context: context,
      builder: (_) => PrintingExtraFieldDefFormDialog(entityType: entityType),
    );
  }

  void _showEdit(BuildContext context, ExtraFieldDefOut def) {
    showDialog<void>(
      context: context,
      builder: (_) => PrintingExtraFieldDefFormDialog(
        entityType: def.entityType,
        existing: def,
      ),
    );
  }

  Future<void> _confirmDelete(
    BuildContext context,
    WidgetRef ref,
    PrintingExtraFieldDefsController notifier,
    ExtraFieldDefOut def,
  ) async {
    final colors = Theme.of(context).extension<HoomiColors>()!;
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Delete extra field'),
        content: Text('Delete "${def.name}"? Existing values stay.'),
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
      await notifier.deleteExtraFieldDef(def.id);
      if (!context.mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Extra field "${def.name}" deleted.')),
      );
    } catch (_) {
      if (!context.mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Failed to delete extra field.')),
      );
    }
  }
}

class _DefRow extends StatelessWidget {
  const _DefRow({
    required this.def,
    required this.onEdit,
    required this.onDelete,
  });

  final ExtraFieldDefOut def;
  final VoidCallback onEdit;
  final VoidCallback onDelete;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).extension<HoomiColors>()!;
    final textTheme = Theme.of(context).textTheme;
    final unitSuffix = def.unit != null && def.unit!.isNotEmpty
        ? ' (${def.unit})'
        : '';

    return Card(
      margin: EdgeInsets.zero,
      child: ListTile(
        leading: CircleAvatar(
          backgroundColor: colors.accent.withValues(alpha: 0.15),
          child: Icon(Icons.extension_outlined, color: colors.accent),
        ),
        title: Text(
          def.name,
          style: textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w600),
        ),
        subtitle: Row(
          children: [
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
              decoration: BoxDecoration(
                color: colors.surface,
                border: Border.all(color: colors.hairline),
                borderRadius: BorderRadius.circular(HoomiSpacing.radiusXs),
              ),
              child: Text(
                '${def.fieldType}$unitSuffix',
                style: textTheme.labelSmall,
              ),
            ),
            if (def.choices.isNotEmpty) ...[
              const SizedBox(width: HoomiSpacing.xs),
              Flexible(
                child: Text(
                  '· ${def.choices.length} choices',
                  style: textTheme.bodySmall,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
            ],
          ],
        ),
        trailing: PopupMenuButton<_RowAction>(
          icon: const Icon(Icons.more_vert),
          onSelected: (a) {
            switch (a) {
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
