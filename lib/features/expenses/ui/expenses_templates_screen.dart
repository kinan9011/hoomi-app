import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/routing/app_router.dart';
import '../../../core/theme/hoomi_colors.dart';
import '../../../core/theme/hoomi_spacing.dart';
import '../../../core/widgets/error_view.dart';
import '../../../core/widgets/loading_view.dart';
import '../../../l10n/app_localizations.dart';
import '../data/templates_list_controller.dart';
import '../models/expenses_models.dart';

/// Templates manager list — view, edit, delete recurring templates.
/// Phase 104 — UI-07.
class ExpensesTemplatesScreen extends ConsumerWidget {
  const ExpensesTemplatesScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final colors = Theme.of(context).extension<HoomiColors>()!;
    final state = ref.watch(templatesListControllerProvider);

    Widget body;
    switch (state.status) {
      case TemplatesListStatus.initial:
      case TemplatesListStatus.loading:
        body = const LoadingView();
      case TemplatesListStatus.error:
        body = ErrorView(
          message: l10n.expensesTemplateLoadError,
          onRetry: () =>
              ref.read(templatesListControllerProvider.notifier).load(),
        );
      case TemplatesListStatus.loaded:
        if (state.templates.isEmpty) {
          body = const _TemplatesEmptyState();
        } else {
          body = _TemplatesList(templates: state.templates);
        }
    }

    return Scaffold(
      appBar: AppBar(
        title: Text(l10n.expensesTemplatesTitle),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      floatingActionButton: FloatingActionButton(
        tooltip: l10n.expensesAddTemplateCta,
        backgroundColor: colors.accent,
        foregroundColor: colors.accentInk,
        onPressed: () => context.push(Routes.expensesTemplateCreate_),
        child: const Icon(Icons.add),
      ),
      body: SafeArea(child: body),
    );
  }
}

// ─── Empty State ──────────────────────────────────────────────────────────────

class _TemplatesEmptyState extends ConsumerWidget {
  const _TemplatesEmptyState();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final colors = Theme.of(context).extension<HoomiColors>()!;

    return Center(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: HoomiSpacing.xl),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(Icons.receipt_long, size: 64, color: colors.inkMuted),
            const SizedBox(height: HoomiSpacing.lg),
            Text(
              l10n.expensesTemplatesEmpty,
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.w600,
                color: colors.ink,
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: HoomiSpacing.sm),
            Text(
              l10n.expensesTemplatesEmptyBody,
              style: TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w400,
                color: colors.inkMuted,
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: HoomiSpacing.xl),
            FilledButton(
              onPressed: () => context.push(Routes.expensesTemplateCreate_),
              child: Text(l10n.expensesAddTemplateCta),
            ),
          ],
        ),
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
    return ListView.separated(
      padding: const EdgeInsets.symmetric(vertical: HoomiSpacing.sm),
      itemCount: templates.length,
      separatorBuilder: (_, _) => const SizedBox(height: HoomiSpacing.xs),
      itemBuilder: (context, i) {
        final tpl = templates[i];
        return _TemplateRow(template: tpl);
      },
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

    return Semantics(
      label: '${template.name}, $subtitle',
      button: true,
      child: Padding(
        padding: const EdgeInsets.symmetric(
          horizontal: HoomiSpacing.md,
          vertical: HoomiSpacing.xs,
        ),
        child: Row(
          children: [
            Expanded(
              child: InkWell(
                onTap: () => context.push(
                  Routes.expensesTemplateEdit_(templateId: template.id),
                ),
                child: Padding(
                  padding: const EdgeInsets.symmetric(
                    vertical: HoomiSpacing.sm,
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        template.name,
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                          color: colors.ink,
                        ),
                      ),
                      const SizedBox(height: HoomiSpacing.xs),
                      Text(
                        subtitle,
                        style: TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w400,
                          color: colors.inkMuted,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
            IconButton(
              tooltip: l10n.expensesTemplateDeleteConfirm,
              icon: Icon(Icons.delete_outline, color: colors.danger, size: 22),
              onPressed: () => _confirmDelete(context, ref),
            ),
          ],
        ),
      ),
    );
  }

  Future<void> _confirmDelete(BuildContext context, WidgetRef ref) async {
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
    if (ok != true) return;
    try {
      await ref
          .read(templatesListControllerProvider.notifier)
          .delete(template.id);
    } catch (_) {
      if (context.mounted) {
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(SnackBar(content: Text(l10n.expensesTemplateSaveError)));
      }
    }
  }
}

/// Localized description of a template's schedule.
String _describeSchedule(TemplateOut t, AppLocalizations l10n) {
  return '${t.scheduleType.name} · every ${t.scheduleInterval}';
}
