import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../l10n/app_localizations.dart';

import '../../../core/theme/hoomi_colors.dart';
import '../../../core/theme/hoomi_spacing.dart';
import '../../../core/widgets/confirm_delete_sheet.dart';
import '../../../core/widgets/empty_state_view.dart';
import '../../../core/widgets/error_view.dart';
import '../../items/models/item_models.dart';
// import '../data/expenses_template_detail_controller.dart';
import '../../templates/data/template_detail_controller.dart';
import 'widgets/expenses_template_form_sheet.dart';
// import 'widgets/expenses_template_location_picker_sheet.dart';
import '../../expenses/models/expenses_models.dart';

class TemplateDetailScreen extends ConsumerWidget {
  const TemplateDetailScreen({super.key, required this.templateId});

  final String templateId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(templateDetailControllerProvider(templateId));
    final controller = ref.read(
      templateDetailControllerProvider(templateId).notifier,
    );
    final theme = Theme.of(context);
    final colors = theme.extension<HoomiColors>()!;
    final textTheme = theme.textTheme;

    return Scaffold(
      backgroundColor: colors.bg,
      appBar: AppBar(
        title: Text(state.template?.name ?? '', style: textTheme.titleLarge),
        backgroundColor: colors.bgRaised,
        elevation: 0,
        actions: [
          if (state.status == TemplateDetailStatus.loaded)
            PopupMenuButton<String>(
              onSelected: (value) async {
                switch (value) {
                  case 'edit':
                    final result = await TemplateFormSheet.show(
                      context,
                      template: _toParityTemplate(state.template!),
                    );
                    if (result == true && context.mounted) controller.reload();
                  case 'delete':
                    if (!context.mounted) return;
                    await showModalBottomSheet<void>(
                      context: context,
                      backgroundColor: colors.surface,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.vertical(
                          top: Radius.circular(HoomiSpacing.radiusXl),
                        ),
                      ),
                      builder: (_) => ConfirmDeleteSheet(
                        icon: Icons.delete_outline,
                        title: 'Delete template?',
                        description:
                            'This action cannot be undone. Items created from this template will not be affected.',
                        onConfirm: () => controller.deleteTemplate(context),
                        destructiveLabel: 'Delete template',
                        keepLabel: 'Keep template',
                      ),
                    );
                }
              },
              itemBuilder: (_) => [
                PopupMenuItem<String>(
                  value: 'edit',
                  child: Row(
                    children: [
                      Icon(Icons.edit_outlined, size: 18, color: colors.ink),
                      SizedBox(width: HoomiSpacing.sm),
                      const Text('Edit template'),
                    ],
                  ),
                ),
                PopupMenuItem<String>(
                  value: 'delete',
                  child: Row(
                    children: [
                      Icon(
                        Icons.delete_outline,
                        size: 18,
                        color: colors.danger,
                      ),
                      SizedBox(width: HoomiSpacing.sm),
                      Text(
                        'Delete template',
                        style: TextStyle(color: colors.danger),
                      ),
                    ],
                  ),
                ),
              ],
            ),
        ],
      ),
      // floatingActionButton: state.status == TemplateDetailStatus.loaded
      //     ? FloatingActionButton.extended(
      //         backgroundColor: colors.accent,
      //         foregroundColor: colors.accentInk,
      //         icon: const Icon(Icons.add_outlined),
      //         label: Text(
      //           'Create item',
      //           style: textTheme.titleSmall?.copyWith(
      //             fontWeight: FontWeight.w700,
      //           ),
      //         ),
      //         onPressed: () =>
      //             TemplateLocationPickerSheet.show(context, templateId),
      //       )
      //     : null,
      body: SafeArea(
        child: CustomScrollView(
          slivers: _buildSlivers(
            context,
            state,
            controller,
            theme,
            colors,
            textTheme,
          ),
        ),
      ),
    );
  }

  List<Widget> _buildSlivers(
    BuildContext context,
    TemplateDetailState state,
    TemplateDetailController controller,
    ThemeData theme,
    HoomiColors colors,
    TextTheme textTheme,
  ) {
    switch (state.status) {
      case TemplateDetailStatus.initial:
      case TemplateDetailStatus.loading:
        return [
          SliverFillRemaining(
            child: Center(
              child: CircularProgressIndicator(color: colors.accent),
            ),
          ),
        ];
      case TemplateDetailStatus.notFound:
        return [
          SliverFillRemaining(
            child: EmptyStateView(
              icon: Icons.copy_all_outlined,
              title: 'Template not found',
              action: FilledButton(
                onPressed: () => context.pop(),
                child: const Text('Go back'),
              ),
            ),
          ),
        ];
      case TemplateDetailStatus.failure:
        return [
          SliverFillRemaining(
            child: ErrorView(
              message: AppLocalizations.of(context)!.couldNotLoadTemplate,
              onRetry: controller.load,
              retryLabel: 'Retry',
            ),
          ),
        ];
      case TemplateDetailStatus.loaded:
        final template = state.template!;
        return [
          SliverPadding(
            padding: const EdgeInsets.all(HoomiSpacing.md),
            sliver: SliverToBoxAdapter(
              child: Card(
                color: colors.surface,
                elevation: 0,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(HoomiSpacing.radiusLg),
                ),
                child: Padding(
                  padding: const EdgeInsets.all(HoomiSpacing.md),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Container(
                            width: 48,
                            height: 48,
                            decoration: BoxDecoration(
                              color: colors.accentSoft,
                              borderRadius: BorderRadius.circular(
                                HoomiSpacing.radiusFull,
                              ),
                            ),
                            child: Icon(
                              Icons.copy_all,
                              size: 24,
                              color: colors.accent,
                            ),
                          ),
                          SizedBox(width: HoomiSpacing.md),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  template.name,
                                  style: TextStyle(
                                    fontSize: 16,
                                    fontWeight: FontWeight.w700,
                                    color: colors.ink,
                                  ),
                                ),
                                if (template.description?.isNotEmpty == true)
                                  Padding(
                                    padding: const EdgeInsets.only(
                                      top: HoomiSpacing.xs,
                                    ),
                                    child: Text(
                                      template.description!,
                                      style: textTheme.bodyMedium?.copyWith(
                                        color: colors.inkSoft,
                                      ),
                                    ),
                                  ),
                              ],
                            ),
                          ),
                        ],
                      ),
                      SizedBox(height: HoomiSpacing.md),
                      Divider(height: 1, color: colors.hairlineSoft),
                      SizedBox(height: HoomiSpacing.md),
                      _MetaRow(
                        icon: Icons.inventory_2_outlined,
                        label: 'Items created',
                        value: '${template.itemCount ?? 0}',
                        colors: colors,
                        textTheme: textTheme,
                      ),
                      SizedBox(height: HoomiSpacing.sm),
                      _MetaRow(
                        icon: Icons.calendar_today_outlined,
                        label: 'Created',
                        value: _formatDate(template.createdAt),
                        colors: colors,
                        textTheme: textTheme,
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ];
    }
  }

  TemplateOut _toParityTemplate(ItemTemplateOut t) => TemplateOut(
    id: t.id,
    groupId: '',
    templateType: 'normal',
    name: t.name,
    transactionType: TransactionType.expense,
    amount: '0',
    scheduleType: ScheduleType.daily,
    scheduleInterval: 0,
    scheduleNextTime: '0',
  );

  String _formatDate(DateTime date) {
    return '${date.day}/${date.month}/${date.year}';
  }
}

class _MetaRow extends StatelessWidget {
  const _MetaRow({
    required this.icon,
    required this.label,
    required this.value,
    required this.colors,
    required this.textTheme,
  });

  final IconData icon;
  final String label;
  final String value;
  final HoomiColors colors;
  final TextTheme textTheme;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Icon(icon, size: 16, color: colors.inkMuted),
        SizedBox(width: HoomiSpacing.xs),
        Text(
          label,
          style: textTheme.bodyMedium?.copyWith(color: colors.inkMuted),
        ),
        const Spacer(),
        Text(
          value,
          style: textTheme.bodyMedium?.copyWith(
            color: colors.ink,
            fontWeight: FontWeight.w700,
          ),
        ),
      ],
    );
  }
}
