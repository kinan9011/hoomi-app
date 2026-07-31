import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/theme/hoomi_colors.dart';
import '../../../../core/theme/hoomi_spacing.dart';
import '../../../../l10n/app_localizations.dart';
import '../../../expenses/models/expenses_models.dart';
import '../../data/expenses_templates_page_controller.dart';
import 'expenses_template_form_sheet.dart';

/// Template card driven by the parity [TemplatesPageController]. Renders
/// transaction metadata, tags, paused/automation badges, and the standard
/// 4-item action menu.
class TemplateCard extends ConsumerWidget {
  const TemplateCard({super.key, required this.template});

  final TemplateOut template;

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

    return Semantics(
      label: template.name,
      button: true,
      child: GestureDetector(
        onTap: () => _showEditSheet(context, ref),
        child: Container(
          decoration: BoxDecoration(
            color: colors.surface,
            borderRadius: BorderRadius.circular(HoomiSpacing.radiusMd),
            border: Border.all(color: colors.hairlineSoft),
          ),
          padding: const EdgeInsets.all(HoomiSpacing.md),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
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
                ],
              ),
              const SizedBox(height: HoomiSpacing.xs),
              Text(
                _amountLine(l10n),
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
              const Spacer(),
              _scheduleLine(l10n, colors),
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

  String _amountLine(AppLocalizations l10n) {
    final amount = template.amount;
    switch (template.transactionType) {
      case TransactionType.income:
        return '+$amount';
      case TransactionType.expense:
      case TransactionType.modifyBalance:
        return '-$amount';
      case TransactionType.transfer:
        return amount;
    }
  }

  Widget _scheduleLine(AppLocalizations l10n, HoomiColors colors) {
    String label;
    switch (template.scheduleType) {
      case ScheduleType.daily:
        label = l10n.templatesCardScheduleDaily;
      case ScheduleType.weekly:
        label = l10n.templatesCardScheduleWeekly;
      case ScheduleType.monthly:
        label = l10n.templatesCardScheduleMonthly;
      case ScheduleType.yearly:
        label = l10n.templatesCardScheduleYearly;
      case ScheduleType.everyNdays:
        label = l10n.templatesCardScheduleEveryN(template.scheduleInterval);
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
