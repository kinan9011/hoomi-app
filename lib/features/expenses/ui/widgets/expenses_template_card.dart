import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';

import '../../../../core/theme/hoomi_colors.dart';
import '../../../../core/theme/hoomi_spacing.dart';
import '../../../../core/widgets/confirm_delete_sheet.dart';
import '../../../../l10n/app_localizations.dart';
import '../../../expenses/models/expenses_models.dart';
import '../../data/expenses_templates_page_controller.dart';
import 'expenses_template_form_sheet.dart';
import '../../models/expenses_money.dart';

enum _CardAction { edit, duplicate, toggleActive, delete }

/// Template card driven by the parity [TemplatesPageController]. Renders
/// transaction metadata, tags, paused/automation badges, and the action menu
/// (edit / duplicate / pause-resume / delete).
class TemplateCard extends ConsumerWidget {
  const TemplateCard({super.key, required this.template});

  final TemplateOut template;

  bool get _isScheduled => template.templateType != 'normal';

  Future<void> _onAction(
    BuildContext context,
    WidgetRef ref,
    _CardAction action,
  ) async {
    final l10n = AppLocalizations.of(context)!;
    final messenger = ScaffoldMessenger.of(context);
    final notifier = ref.read(templatesPageControllerProvider.notifier);
    switch (action) {
      case _CardAction.edit:
        await _showEditSheet(context, ref);
      case _CardAction.duplicate:
        final copy = await notifier.duplicate(
          template.id,
          nameBuilder: l10n.expensesTemplateCopyName,
        );
        if (copy != null) {
          messenger.showSnackBar(
            SnackBar(content: Text(l10n.templatesDuplicatedSnackbar)),
          );
        }
      case _CardAction.toggleActive:
        final resume = !template.isActive;
        final ok = await notifier.setActive(template.id, resume);
        if (ok) {
          messenger.showSnackBar(
            SnackBar(
              content: Text(
                resume
                    ? l10n.expensesTemplateResumedSnackbar
                    : l10n.expensesTemplatePausedSnackbar,
              ),
            ),
          );
        }
      case _CardAction.delete:
        await showModalBottomSheet<void>(
          context: context,
          shape: const RoundedRectangleBorder(
            borderRadius: BorderRadius.vertical(
              top: Radius.circular(HoomiSpacing.radiusXl),
            ),
          ),
          builder: (_) => ConfirmDeleteSheet(
            icon: Icons.delete_outline,
            title: l10n.templatesDeleteConfirmTitle,
            description: l10n.expensesTemplateDeleteConfirmBody(template.name),
            destructiveLabel: l10n.templatesDeleteConfirmAction,
            keepLabel: l10n.templatesDeleteConfirmCancel,
            onConfirm: () async {
              if (await notifier.delete(template.id)) {
                messenger.showSnackBar(
                  SnackBar(content: Text(l10n.templatesDeletedSnackbar)),
                );
              }
            },
          ),
        );
    }
  }

  Future<void> _showEditSheet(BuildContext context, WidgetRef ref) async {
    final result = await TemplateFormSheet.show(context, template: template);
    if (!context.mounted) return;
    if (result == true) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(AppLocalizations.of(context)!.templatesUpdatedSnackbar),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final colors = Theme.of(context).extension<HoomiColors>()!;
    final state = ref.watch(templatesPageControllerProvider);

    final account = template.accountId == null
        ? null
        : state.accounts.firstWhere(
            (a) => a.id == template.accountId,
            orElse: () => const AccountOut(
              id: '',
              name: '',
              accountType: '',
              currency: '',
            ),
          );
    final relatedAccount = template.relatedAccountId == null
        ? null
        : state.accounts.firstWhere(
            (a) => a.id == template.relatedAccountId,
            orElse: () => const AccountOut(
              id: '',
              name: '',
              accountType: '',
              currency: '',
            ),
          );
    final category = template.categoryId == null
        ? null
        : state.categories.firstWhere(
            (c) => c.id == template.categoryId,
            orElse: () => const CategoryOut(id: '', name: ''),
          );

    final tags = template.tagIds
        .map(
          (id) => state.tags.firstWhere(
            (t) => t.id == id,
            orElse: () => TagOut(id: id, name: id),
          ),
        )
        .toList(growable: false);

    final busy = state.mutationInFlight;

    return Semantics(
      label: template.name,
      button: true,
      child: Material(
        color: colors.surface,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(HoomiSpacing.radiusMd),
          side: BorderSide(color: colors.hairlineSoft),
        ),
        clipBehavior: Clip.antiAlias,
        child: InkWell(
          onTap: () => _showEditSheet(context, ref),
          child: Padding(
            padding: const EdgeInsetsDirectional.fromSTEB(
              HoomiSpacing.md,
              HoomiSpacing.sm,
              HoomiSpacing.xs,
              HoomiSpacing.md,
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                Row(
                  children: [
                    _typeIcon(context, colors),
                    const SizedBox(width: HoomiSpacing.sm),
                    Expanded(
                      child: Text(
                        template.name,
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w700,
                          color: colors.ink,
                        ),
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                    PopupMenuButton<_CardAction>(
                      key: Key('templateCard.menu.${template.id}'),
                      tooltip: l10n.expensesTemplateActions,
                      enabled: !busy,
                      icon: Icon(Icons.more_vert, color: colors.inkMuted),
                      onSelected: (a) => _onAction(context, ref, a),
                      itemBuilder: (_) => [
                        PopupMenuItem(
                          value: _CardAction.edit,
                          child: ListTile(
                            leading: const Icon(Icons.edit_outlined),
                            title: Text(l10n.templatesEditAction),
                            contentPadding: EdgeInsets.zero,
                          ),
                        ),
                        PopupMenuItem(
                          value: _CardAction.duplicate,
                          child: ListTile(
                            leading: const Icon(Icons.copy_outlined),
                            title: Text(l10n.templatesDuplicateAction),
                            contentPadding: EdgeInsets.zero,
                          ),
                        ),
                        if (_isScheduled)
                          PopupMenuItem(
                            value: _CardAction.toggleActive,
                            child: ListTile(
                              leading: Icon(
                                template.isActive
                                    ? Icons.pause_circle_outline
                                    : Icons.play_circle_outline,
                              ),
                              title: Text(
                                template.isActive
                                    ? l10n.expensesTemplatePause
                                    : l10n.expensesTemplateResume,
                              ),
                              contentPadding: EdgeInsets.zero,
                            ),
                          ),
                        PopupMenuItem(
                          value: _CardAction.delete,
                          child: ListTile(
                            leading: Icon(
                              Icons.delete_outline,
                              color: colors.danger,
                            ),
                            title: Text(
                              l10n.templatesDeleteAction,
                              style: TextStyle(color: colors.danger),
                            ),
                            contentPadding: EdgeInsets.zero,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
                const SizedBox(height: HoomiSpacing.xs),
                Text(
                  _amountLine(context, account),
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.w800,
                    color: _amountColor(colors),
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
                if (account != null && account.id.isNotEmpty) ...[
                  const SizedBox(height: HoomiSpacing.xs),
                  Text(
                    template.transactionType == TransactionType.transfer &&
                            relatedAccount != null &&
                            relatedAccount.id.isNotEmpty
                        ? '${account.name} ${l10n.templatesCardRelated(relatedAccount.name)}'
                        : l10n.templatesCardAccount(account.name),
                    style: TextStyle(fontSize: 13, color: colors.inkMuted),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                ],
                if (category != null && category.id.isNotEmpty) ...[
                  const SizedBox(height: 2),
                  Text(
                    l10n.templatesCardCategory(category.name),
                    style: TextStyle(fontSize: 12, color: colors.inkMuted),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                ],
                if (template.comment.isNotEmpty) ...[
                  const SizedBox(height: 2),
                  Text(
                    l10n.templatesCardComment(template.comment),
                    style: TextStyle(
                      fontSize: 12,
                      color: colors.inkSoft,
                      fontStyle: FontStyle.italic,
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                ],
                if (_isScheduled) ...[
                  const SizedBox(height: HoomiSpacing.sm),
                  _scheduleLine(context, l10n, colors),
                ],
                const SizedBox(height: HoomiSpacing.xs),
                Row(
                  children: [
                    if (!template.isActive)
                      _badge(l10n.templatesBadgePaused, colors.warning),
                    if (!template.isActive && template.autoExecute)
                      const SizedBox(width: HoomiSpacing.xs),
                    if (template.autoExecute)
                      _badge(l10n.templatesBadgeAuto, colors.info),
                  ],
                ),
                if (tags.isNotEmpty) ...[
                  const SizedBox(height: HoomiSpacing.xs),
                  Wrap(
                    spacing: 4,
                    runSpacing: 4,
                    children: tags
                        .take(3)
                        .map((t) => _tagChip(t.name, colors))
                        .toList(growable: false),
                  ),
                ] else ...[
                  const SizedBox(height: HoomiSpacing.xs),
                  Text(
                    l10n.templatesCardTagsEmpty,
                    style: TextStyle(fontSize: 11, color: colors.inkMuted),
                  ),
                ],
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _typeIcon(BuildContext context, HoomiColors colors) {
    final IconData icon;
    final Color color;
    switch (template.transactionType) {
      case TransactionType.income:
        icon = Icons.arrow_downward;
        color = colors.success;
      case TransactionType.expense:
        icon = Icons.arrow_upward;
        color = colors.danger;
      case TransactionType.transfer:
        icon = Icons.swap_horiz;
        color = colors.info;
      case TransactionType.modifyBalance:
        icon = Icons.tune;
        color = colors.warning;
    }
    return Container(
      width: 40,
      height: 40,
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.15),
        borderRadius: BorderRadius.circular(HoomiSpacing.radiusMd),
      ),
      child: Icon(icon, size: 20, color: color),
    );
  }

  Color _amountColor(HoomiColors colors) {
    switch (template.transactionType) {
      case TransactionType.income:
        return colors.success;
      case TransactionType.expense:
      case TransactionType.modifyBalance:
        return colors.danger;
      case TransactionType.transfer:
        return colors.info;
    }
  }

  String _amountLine(BuildContext context, AccountOut? account) {
    // Wire amount is minor units (cents).
    final amount = formatExpensesMoney(
      context,
      templateAmountMajor(template.amount),
      currency: account == null || account.id.isEmpty ? null : account.currency,
    );
    switch (template.transactionType) {
      case TransactionType.income:
        return '+$amount';
      case TransactionType.expense:
        return '-$amount';
      case TransactionType.modifyBalance:
      case TransactionType.transfer:
        return amount;
    }
  }

  Widget _scheduleLine(
    BuildContext context,
    AppLocalizations l10n,
    HoomiColors colors,
  ) {
    var label = describeTemplateFrequency(
      l10n,
      template.scheduleType,
      template.scheduleInterval,
    );
    final next = int.tryParse(template.scheduleNextTime) ?? 0;
    if (next > 0 && template.isActive) {
      final date = DateFormat.yMMMd(
        Localizations.localeOf(context).toString(),
      ).format(DateTime.fromMillisecondsSinceEpoch(next));
      label = '$label · ${l10n.templatesCardScheduleNext(date)}';
    }
    return Row(
      children: [
        Icon(Icons.schedule, size: 14, color: colors.inkMuted),
        const SizedBox(width: 4),
        Expanded(
          child: Text(
            label,
            style: TextStyle(fontSize: 12, color: colors.inkMuted),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
        ),
      ],
    );
  }

  Widget _badge(String label, Color background) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
      decoration: BoxDecoration(
        color: background.withValues(alpha: 0.18),
        borderRadius: BorderRadius.circular(HoomiSpacing.radiusXs),
        border: Border.all(color: background.withValues(alpha: 0.5)),
      ),
      child: Text(
        label,
        style: TextStyle(
          fontSize: 10,
          fontWeight: FontWeight.w700,
          color: background,
        ),
      ),
    );
  }

  Widget _tagChip(String label, HoomiColors colors) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
      decoration: BoxDecoration(
        color: colors.accentSoft,
        borderRadius: BorderRadius.circular(HoomiSpacing.radiusXs),
      ),
      child: Text(
        label,
        style: TextStyle(
          fontSize: 10,
          color: colors.accent,
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }
}
