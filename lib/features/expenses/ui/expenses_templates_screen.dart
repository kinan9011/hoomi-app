import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/routing/app_router.dart';
import '../../../core/theme/hoomi_colors.dart';
import '../../../core/theme/hoomi_spacing.dart';
import '../../../core/widgets/empty_state_view.dart';
import '../../../core/widgets/error_view.dart';
import '../../../core/widgets/loading_view.dart';
import '../../../core/widgets/one_ui.dart';
import '../../../l10n/app_localizations.dart';
import '../data/templates_list_controller.dart';
import '../models/expenses_models.dart';

/// Templates manager list — view, edit, delete recurring templates.
/// Phase 104 — UI-07.
class ExpensesTemplatesScreen extends ConsumerWidget {
  const ExpensesTemplatesScreen({super.key, this.showAppBar = false});

  final bool showAppBar;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final colors = Theme.of(context).extension<HoomiColors>()!;
    final state = ref.watch(templatesListControllerProvider);

    Widget sliverBody;
    switch (state.status) {
      case TemplatesListStatus.initial:
      case TemplatesListStatus.loading:
        sliverBody = const SliverFillRemaining(child: LoadingView());
      case TemplatesListStatus.error:
        sliverBody = SliverFillRemaining(
          child: ErrorView(
            message: l10n.expensesTemplateLoadError,
            onRetry: () =>
                ref.read(templatesListControllerProvider.notifier).load(),
          ),
        );
      case TemplatesListStatus.loaded:
        if (state.templates.isEmpty) {
          sliverBody = const SliverFillRemaining(
            hasScrollBody: false,
            child: _TemplatesEmptyState(),
          );
        } else {
          sliverBody = _TemplatesList(templates: state.templates);
        }
    }

    return Scaffold(
      appBar: showAppBar ? AppBar(title: Text(l10n.expensesTemplatesTitle)) : null,
      floatingActionButton: FloatingActionButton(
        tooltip: l10n.expensesAddTemplateCta,
        backgroundColor: colors.accent,
        foregroundColor: colors.accentInk,
        onPressed: () => context.push(Routes.expensesTemplateCreate_),
        child: const Icon(Icons.add),
      ),
      body: SafeArea(
        top: !showAppBar,
        child: HoomiOneUiResponsiveContent(
          child: CustomScrollView(
            slivers: [
              if (!showAppBar)
                SliverToBoxAdapter(
                  child: HoomiOneUiViewingHeader(
                    title: l10n.expensesTemplatesTitle,
                    subtitle: '',
                  ),
                ),
              sliverBody,
            ],
          ),
        ),
      ),
    );
  }
}

// ─── Empty State ──────────────────────────────────────────────────────────────

class _TemplatesEmptyState extends ConsumerWidget {
  const _TemplatesEmptyState();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;

    return EmptyStateView(
      icon: Icons.receipt_long,
      title: l10n.expensesTemplatesEmpty,
      subtitle: l10n.expensesTemplatesEmptyBody,
      action: FilledButton(
        onPressed: () => context.push(Routes.expensesTemplateCreate_),
        child: Text(l10n.expensesAddTemplateCta),
      ),
    );
  }
}

// ─── List ─────────────────────────────────────────────────────────────────────

class _TemplatesList extends ConsumerWidget {
  const _TemplatesList({required this.templates});

  final List<TemplateOut> templates;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return SliverPadding(
      padding: const EdgeInsets.symmetric(vertical: HoomiSpacing.sm),
      sliver: SliverList(
        delegate: SliverChildBuilderDelegate(
          (context, i) {
            final tpl = templates[i];
            return Padding(
              padding: const EdgeInsets.only(bottom: HoomiSpacing.xs),
              child: _TemplateRow(template: tpl),
            );
          },
          childCount: templates.length,
        ),
      ),
    );
  }
}

// ─── Row ──────────────────────────────────────────────────────────────────────

class _TemplateRow extends ConsumerWidget {
  const _TemplateRow({required this.template});

  final TemplateOut template;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final colors = Theme.of(context).extension<HoomiColors>()!;
    final subtitle = _describeSchedule(template, l10n);
    
    Color semanticColor = template.transactionType == TransactionType.income
        ? colors.success
        : colors.danger;
        
    IconData iconData = template.transactionType == TransactionType.income
        ? Icons.arrow_downward
        : Icons.arrow_upward;

    return Dismissible(
      key: ValueKey(template.id),
      direction: DismissDirection.endToStart,
      confirmDismiss: (_) => _confirmDelete(context, ref),
      background: Container(
        alignment: AlignmentDirectional.centerEnd,
        padding: const EdgeInsets.symmetric(horizontal: HoomiSpacing.lg),
        color: colors.danger,
        child: Icon(Icons.delete_outline, color: colors.surface),
      ),
      child: Semantics(
        label: '${template.name}, $subtitle',
        button: true,
        child: Padding(
          padding: const EdgeInsets.symmetric(
            horizontal: HoomiOneUi.minimumSideMargin,
          ),
          child: HoomiOneUiInteractionBlock(
            padding: EdgeInsets.zero,
            child: ListTile(
              contentPadding: const EdgeInsets.symmetric(
                horizontal: HoomiSpacing.md,
                vertical: HoomiSpacing.xs,
              ),
              minVerticalPadding: 0,
              minTileHeight: HoomiOneUi.minimumTouchTarget,
              leading: CircleAvatar(
                backgroundColor: semanticColor.withOpacity(0.15),
                foregroundColor: semanticColor,
                child: Icon(iconData),
              ),
              title: Text(
                template.name,
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                  color: colors.ink,
                ),
              ),
              subtitle: Text(
                subtitle,
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w400,
                  color: colors.inkMuted,
                ),
              ),
              trailing: FilledButton.tonal(
                onPressed: () {
                  // "Use" action button action placeholder
                  context.push(Routes.expensesTemplateEdit_(templateId: template.id));
                },
                child: Text(l10n.expensesEditTemplateCta),
              ),
              onTap: () => context.push(
                Routes.expensesTemplateEdit_(templateId: template.id),
              ),
            ),
          ),
        ),
      ),
    );
  }

  Future<bool?> _confirmDelete(BuildContext context, WidgetRef ref) async {
    final l10n = AppLocalizations.of(context)!;
    final colors = Theme.of(context).extension<HoomiColors>()!;
    final ok = await showModalBottomSheet<bool>(
      context: context,
      isScrollControlled: false,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(
          top: Radius.circular(HoomiSpacing.radiusLg),
        ),
      ),
      builder: (sheetCtx) => Padding(
        padding: const EdgeInsets.all(HoomiSpacing.lg),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(Icons.delete_outline, size: 48, color: colors.danger),
            const SizedBox(height: HoomiSpacing.md),
            Text(
              l10n.expensesTemplateDeleteTitle,
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.w600,
                color: colors.ink,
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: HoomiSpacing.xl),
            SizedBox(
              width: double.infinity,
              child: FilledButton(
                style: FilledButton.styleFrom(backgroundColor: colors.danger),
                onPressed: () => Navigator.pop(sheetCtx, true),
                child: Text(l10n.expensesTemplateDeleteConfirm),
              ),
            ),
            const SizedBox(height: HoomiSpacing.sm),
            TextButton(
              onPressed: () => Navigator.pop(sheetCtx, false),
              child: Text(l10n.expensesTemplateDeleteCancel),
            ),
            const SizedBox(height: HoomiSpacing.lg),
          ],
        ),
      ),
    );
    if (ok != true) return false;
    try {
      await ref
          .read(templatesListControllerProvider.notifier)
          .delete(template.id);
      return true;
    } catch (_) {
      if (context.mounted) {
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(SnackBar(content: Text(l10n.expensesTemplateSaveError)));
      }
      return false;
    }
  }
}

/// Localized description of a template's schedule.
String _describeSchedule(TemplateOut t, AppLocalizations l10n) {
  return '${t.scheduleType.name} · every ${t.scheduleInterval}';
}
