import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';

import '../../../../core/theme/hoomi_glass.dart';
import '../../../../core/theme/hoomi_spacing.dart';
import '../../../../core/widgets/confirm_delete_sheet.dart';
import '../../../../core/widgets/glass/glass.dart';
import '../../../../l10n/app_localizations.dart';
import '../../../expenses/models/expenses_models.dart';
import '../../data/expenses_templates_page_controller.dart';
import 'expenses_template_form_sheet.dart';
import '../../models/expenses_money.dart';

enum _CardAction { edit, duplicate, toggleActive, delete }

/// Glass template card driven by the parity [TemplatesPageController].
/// Renders transaction metadata, tags, paused/automation pills, and the
/// action menu (edit / duplicate / pause-resume / delete).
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
        final confirmed = await ConfirmDeleteSheet.show(
          context,
          icon: Icons.delete_outline_rounded,
          title: l10n.templatesDeleteConfirmTitle,
          description: l10n.expensesTemplateDeleteConfirmBody(template.name),
          destructiveLabel: l10n.templatesDeleteConfirmAction,
          keepLabel: l10n.templatesDeleteConfirmCancel,
        );
        if (confirmed && await notifier.delete(template.id)) {
          messenger.showSnackBar(
            SnackBar(content: Text(l10n.templatesDeletedSnackbar)),
          );
        }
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
    final g = context.glass;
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
      child: GlassCard(
        onTap: () => _showEditSheet(context, ref),
        padding: const EdgeInsetsDirectional.fromSTEB(16, 10, 4, 16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            Row(
              children: [
                _typeIcon(g),
                const SizedBox(width: 12),
                Expanded(
                  child: Text(
                    template.name,
                    style: hText(context, 16, weight: FontWeight.w700),
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
                PopupMenuButton<_CardAction>(
                  key: Key('templateCard.menu.${template.id}'),
                  tooltip: l10n.expensesTemplateActions,
                  enabled: !busy,
                  icon: Icon(Icons.more_horiz_rounded, color: g.inkSoft),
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
                        leading: Icon(Icons.delete_outline, color: g.danger.fg),
                        title: Text(
                          l10n.templatesDeleteAction,
                          style: TextStyle(color: g.danger.fg),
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
              style: hText(
                context,
                22,
                weight: FontWeight.w800,
                color: _amountColor(g),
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
                style: hText(context, 13.5, color: g.inkSoft),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
            ],
            if (category != null && category.id.isNotEmpty) ...[
              const SizedBox(height: 2),
              Text(
                l10n.templatesCardCategory(category.name),
                style: hText(context, 13, color: g.inkSoft),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
            ],
            if (template.comment.isNotEmpty) ...[
              const SizedBox(height: 2),
              Text(
                l10n.templatesCardComment(template.comment),
                style: hText(
                  context,
                  13,
                  color: g.inkSoft,
                ).copyWith(fontStyle: FontStyle.italic),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
            ],
            if (_isScheduled) ...[
              const SizedBox(height: HoomiSpacing.sm),
              _scheduleLine(context, l10n, g),
            ],
            if (!template.isActive || template.autoExecute) ...[
              const SizedBox(height: HoomiSpacing.sm),
              Wrap(
                spacing: 6,
                runSpacing: 4,
                children: [
                  if (!template.isActive)
                    HPill(
                      label: l10n.templatesBadgePaused,
                      tone: HTone.warn,
                      icon: Icons.pause_rounded,
                    ),
                  if (template.autoExecute)
                    HPill(
                      label: l10n.templatesBadgeAuto,
                      icon: Icons.bolt_rounded,
                    ),
                ],
              ),
            ],
            if (tags.isNotEmpty) ...[
              const SizedBox(height: HoomiSpacing.xs),
              Wrap(
                spacing: 4,
                runSpacing: 4,
                children: tags
                    .take(3)
                    .map((t) => _tagChip(context, t.name, g))
                    .toList(growable: false),
              ),
            ] else ...[
              const SizedBox(height: HoomiSpacing.xs),
              Text(
                l10n.templatesCardTagsEmpty,
                style: hText(context, 12, color: g.inkMuted),
              ),
            ],
          ],
        ),
      ),
    );
  }

  Widget _typeIcon(HoomiGlass g) {
    final (IconData icon, HoomiTone tone) = switch (template.transactionType) {
      TransactionType.income => (Icons.arrow_downward_rounded, g.ok),
      TransactionType.expense => (Icons.arrow_upward_rounded, g.danger),
      TransactionType.transfer => (Icons.swap_horiz_rounded, g.info),
      TransactionType.modifyBalance => (Icons.tune_rounded, g.warn),
    };
    return Container(
      width: 44,
      height: 44,
      decoration: BoxDecoration(
        color: tone.bg,
        borderRadius: BorderRadius.circular(14),
      ),
      child: Icon(icon, size: 22, color: tone.fg),
    );
  }

  Color _amountColor(HoomiGlass g) => switch (template.transactionType) {
    TransactionType.income => g.ok.fg,
    TransactionType.expense || TransactionType.modifyBalance => g.danger.fg,
    TransactionType.transfer => g.info.fg,
  };

  /// Design `eur(n, sign)`: `+` for income, `−` (U+2212) for expenses.
  String _amountLine(BuildContext context, AccountOut? account) {
    // Wire amount is minor units (cents).
    final amount = formatExpensesMoney(
      context,
      templateAmountMajor(template.amount),
      currency: account == null || account.id.isEmpty ? null : account.currency,
    );
    return switch (template.transactionType) {
      TransactionType.income => '+$amount',
      TransactionType.expense => '\u2212$amount',
      TransactionType.modifyBalance || TransactionType.transfer => amount,
    };
  }

  Widget _scheduleLine(
    BuildContext context,
    AppLocalizations l10n,
    HoomiGlass g,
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
        Icon(Icons.schedule_rounded, size: 16, color: g.inkMuted),
        const SizedBox(width: 6),
        Expanded(
          child: Text(
            label,
            style: hText(context, 13, color: g.inkSoft),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
        ),
      ],
    );
  }

  Widget _tagChip(BuildContext context, String label, HoomiGlass g) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
      decoration: BoxDecoration(
        color: g.accentSoft,
        borderRadius: BorderRadius.circular(999),
      ),
      child: Text(
        label,
        style: hText(context, 12, weight: FontWeight.w700, color: g.accentText),
      ),
    );
  }
}
