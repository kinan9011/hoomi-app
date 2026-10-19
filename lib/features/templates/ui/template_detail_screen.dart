import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';

import '../../../core/api/app_exception.dart';
import '../../../core/routing/app_router.dart';
import '../../../core/theme/hoomi_colors.dart';
import '../../../core/theme/hoomi_spacing.dart';
import '../../../core/widgets/empty_state_view.dart';
import '../../../core/widgets/error_view.dart';
import '../../../core/widgets/loading_view.dart';
import '../../../l10n/app_localizations.dart';
import '../../items/models/item_models.dart';
import '../data/templates_providers.dart';
import 'widgets/template_actions.dart';
import 'widgets/template_create_item_sheet.dart';
import 'widgets/template_form_sheet.dart';

enum _DetailAction { duplicate, delete }

class TemplateDetailScreen extends ConsumerWidget {
  const TemplateDetailScreen({super.key, required this.templateId});

  final String templateId;

  void _leave(BuildContext context) {
    if (context.canPop()) {
      context.pop();
    } else {
      context.go(Routes.templatesRoot_);
    }
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final async = ref.watch(templateDetailProvider(templateId));
    final can = ref.watch(templatePermissionsProvider);
    final template = async.valueOrNull;

    return Scaffold(
      appBar: AppBar(
        title: Text(
          template?.name ?? l10n.templatesModule,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
        ),
        actions: [
          if (template != null && can.edit)
            IconButton(
              icon: const Icon(Icons.edit_outlined),
              tooltip: l10n.templatesEditAction,
              onPressed: () =>
                  TemplateFormSheet.show(context, template: template),
            ),
          if (template != null && (can.create || can.delete))
            PopupMenuButton<_DetailAction>(
              tooltip: l10n.itemTemplatesMoreActions(template.name),
              onSelected: (action) async {
                switch (action) {
                  case _DetailAction.duplicate:
                    await duplicateTemplateWithFeedback(
                      context,
                      id: template.id,
                      name: template.name,
                    );
                  case _DetailAction.delete:
                    final deleted = await deleteTemplateWithConfirm(
                      context,
                      id: template.id,
                      name: template.name,
                    );
                    if (deleted && context.mounted) _leave(context);
                }
              },
              itemBuilder: (_) => [
                if (can.create)
                  PopupMenuItem(
                    value: _DetailAction.duplicate,
                    child: Text(l10n.templatesDuplicateAction),
                  ),
                if (can.delete)
                  PopupMenuItem(
                    value: _DetailAction.delete,
                    child: Text(
                      l10n.templatesDeleteAction,
                      style: TextStyle(
                        color: Theme.of(context).colorScheme.error,
                      ),
                    ),
                  ),
              ],
            ),
        ],
      ),
      floatingActionButton: template != null && can.create
          ? FloatingActionButton.extended(
              icon: const Icon(Icons.add_box_outlined),
              label: Text(l10n.templatesCreateItemAction),
              onPressed: () => TemplateCreateItemSheet.show(context, template),
            )
          : null,
      body: SafeArea(
        child: async.when(
          skipError: true,
          loading: () => const LoadingView(),
          error: (error, _) => error is NotFoundException
              ? Center(
                  child: EmptyStateView(
                    icon: Icons.copy_all_outlined,
                    title: l10n.itemTemplatesNotFoundTitle,
                    subtitle: l10n.itemTemplatesNotFoundBody,
                    action: FilledButton(
                      onPressed: () => _leave(context),
                      child: Text(l10n.itemTemplatesBackToList),
                    ),
                  ),
                )
              : ErrorView(
                  message: l10n.itemTemplatesDetailLoadError,
                  onRetry: () =>
                      ref.invalidate(templateDetailProvider(templateId)),
                ),
          data: (t) => RefreshIndicator(
            onRefresh: () async {
              try {
                ref.invalidate(templateDetailProvider(templateId));
                await ref.read(templateDetailProvider(templateId).future);
              } catch (_) {
                // The error state takes over the screen.
              }
            },
            child: _TemplateDetailBody(template: t),
          ),
        ),
      ),
    );
  }
}

class _TemplateDetailBody extends StatelessWidget {
  const _TemplateDetailBody({required this.template});

  final ItemTemplateOut template;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final theme = Theme.of(context);
    final colors = theme.extension<HoomiColors>() ?? HoomiColors.light;
    final locale = Localizations.localeOf(context).toLanguageTag();
    final date = DateFormat.yMMMd(locale);
    final t = template;
    final description = t.description?.trim() ?? '';
    String yesNo(bool v) => v ? l10n.itemTemplatesYes : l10n.itemTemplatesNo;

    final defaults = <Widget>[
      if (t.defaultName.trim().isNotEmpty)
        _InfoRow(
          icon: Icons.label_outline,
          label: l10n.itemTemplatesItemName,
          value: t.defaultName,
        ),
      _InfoRow(
        icon: Icons.numbers,
        label: l10n.itemTemplatesQuantity,
        value: '${t.defaultQuantity}',
      ),
      if (t.defaultLocation != null)
        _InfoRow(
          icon: Icons.place_outlined,
          label: l10n.itemTemplatesLocation,
          value: t.defaultLocation!.name,
        ),
      if (t.defaultTags.isNotEmpty)
        _InfoRow(
          icon: Icons.sell_outlined,
          label: l10n.itemTemplatesTags,
          child: Wrap(
            spacing: HoomiSpacing.xs,
            runSpacing: HoomiSpacing.xs,
            children: [
              for (final tag in t.defaultTags)
                Chip(
                  label: Text(tag.name),
                  visualDensity: VisualDensity.compact,
                ),
            ],
          ),
        ),
      if (t.defaultDescription.trim().isNotEmpty)
        _InfoRow(
          icon: Icons.notes,
          label: l10n.itemTemplatesItemDescription,
          value: t.defaultDescription,
        ),
      if (t.defaultManufacturer.trim().isNotEmpty)
        _InfoRow(
          icon: Icons.factory_outlined,
          label: l10n.itemTemplatesManufacturer,
          value: t.defaultManufacturer,
        ),
      if (t.defaultModelNumber.trim().isNotEmpty)
        _InfoRow(
          icon: Icons.qr_code_2,
          label: l10n.itemTemplatesModelNumber,
          value: t.defaultModelNumber,
        ),
      _InfoRow(
        icon: Icons.verified_user_outlined,
        label: l10n.itemTemplatesInsured,
        value: yesNo(t.defaultInsured),
      ),
      _InfoRow(
        icon: Icons.workspace_premium_outlined,
        label: l10n.itemTemplatesLifetimeWarranty,
        value: yesNo(t.defaultLifetimeWarranty),
      ),
      if (t.defaultWarrantyDetails.trim().isNotEmpty)
        _InfoRow(
          icon: Icons.description_outlined,
          label: l10n.itemTemplatesWarrantyDetails,
          value: t.defaultWarrantyDetails,
        ),
    ];

    return LayoutBuilder(
      builder: (context, constraints) {
        final side =
            ((constraints.maxWidth - 720) / 2).clamp(
              HoomiSpacing.md,
              double.infinity,
            ) +
            0.0;
        return ListView(
          physics: const AlwaysScrollableScrollPhysics(),
          padding: EdgeInsets.fromLTRB(side, HoomiSpacing.md, side, 96),
          children: [
            Text(
              t.name,
              style: theme.textTheme.headlineSmall?.copyWith(
                fontWeight: FontWeight.w700,
                color: colors.ink,
              ),
            ),
            if (description.isNotEmpty) ...[
              const SizedBox(height: HoomiSpacing.xs),
              Text(
                description,
                style: theme.textTheme.bodyLarge?.copyWith(
                  color: colors.inkSoft,
                ),
              ),
            ],
            const SizedBox(height: HoomiSpacing.sm),
            Text(
              '${l10n.itemTemplatesCreatedOn(date.format(t.createdAt.toLocal()))}'
              ' · '
              '${l10n.itemTemplatesUpdatedOn(date.format(t.updatedAt.toLocal()))}',
              style: theme.textTheme.bodySmall?.copyWith(
                color: colors.inkMuted,
              ),
            ),
            const SizedBox(height: HoomiSpacing.md),
            _InfoRow(
              icon: Icons.inventory_2_outlined,
              label: l10n.itemTemplatesItemsCreated,
              value: '${t.usageCount}',
            ),
            const SizedBox(height: HoomiSpacing.lg),
            _Section(
              title: l10n.itemTemplatesDefaultsSection,
              subtitle: l10n.itemTemplatesDefaultsHint,
              children: defaults,
            ),
            if (t.fields.isNotEmpty) ...[
              const SizedBox(height: HoomiSpacing.md),
              _Section(
                title: l10n.itemTemplatesCustomFields,
                children: [
                  for (final f in t.fields)
                    _InfoRow(
                      icon: Icons.short_text,
                      label: f.name,
                      value: f.textValue.isEmpty ? '—' : f.textValue,
                    ),
                ],
              ),
            ],
            if (t.notes.trim().isNotEmpty) ...[
              const SizedBox(height: HoomiSpacing.md),
              _Section(
                title: l10n.itemTemplatesNotes,
                children: [Text(t.notes, style: theme.textTheme.bodyMedium)],
              ),
            ],
          ],
        );
      },
    );
  }
}

class _Section extends StatelessWidget {
  const _Section({required this.title, required this.children, this.subtitle});

  final String title;
  final String? subtitle;
  final List<Widget> children;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.extension<HoomiColors>() ?? HoomiColors.light;
    return Card(
      elevation: 0,
      margin: EdgeInsets.zero,
      color: colors.surfaceAlt,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(HoomiSpacing.radiusLg),
      ),
      child: Padding(
        padding: const EdgeInsets.all(HoomiSpacing.md),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Semantics(
              header: true,
              child: Text(title, style: theme.textTheme.titleMedium),
            ),
            if (subtitle != null) ...[
              const SizedBox(height: HoomiSpacing.xs),
              Text(
                subtitle!,
                style: theme.textTheme.bodySmall?.copyWith(
                  color: colors.inkMuted,
                ),
              ),
            ],
            for (final child in children) ...[
              const SizedBox(height: HoomiSpacing.md),
              child,
            ],
          ],
        ),
      ),
    );
  }
}

/// Label above value (not side by side), so long values and large text
/// wrap instead of squeezing either side to a letter per line.
class _InfoRow extends StatelessWidget {
  const _InfoRow({
    required this.icon,
    required this.label,
    this.value,
    this.child,
  });

  final IconData icon;
  final String label;
  final String? value;
  final Widget? child;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.extension<HoomiColors>() ?? HoomiColors.light;
    return MergeSemantics(
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, size: 20, color: colors.inkMuted),
          const SizedBox(width: HoomiSpacing.sm),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  label,
                  style: theme.textTheme.bodySmall?.copyWith(
                    color: colors.inkMuted,
                  ),
                ),
                const SizedBox(height: 2),
                child ??
                    Text(
                      value ?? '',
                      style: theme.textTheme.bodyLarge?.copyWith(
                        color: colors.ink,
                      ),
                    ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
