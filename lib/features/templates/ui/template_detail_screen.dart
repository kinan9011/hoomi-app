import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';

import '../../../core/api/app_exception.dart';
import '../../../core/routing/app_router.dart';
import '../../../core/theme/hoomi_glass.dart';
import '../../../core/widgets/empty_state_view.dart';
import '../../../core/widgets/error_view.dart';
import '../../../core/widgets/glass/glass.dart';
import '../../../core/widgets/loading_view.dart';
import '../../../l10n/app_localizations.dart';
import '../../items/models/item_models.dart';
import '../../shell/widgets/glass_top_bar.dart';
import '../data/templates_providers.dart';
import 'widgets/template_actions.dart';
import 'widgets/template_create_item_sheet.dart';
import 'widgets/template_form_sheet.dart';

enum _DetailAction { duplicate, delete }

/// Template detail (Detail pattern): name, description, usage and the
/// primary "Create item" in the hero; the defaults as fact tiles below.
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
    final g = context.glass;
    final async = ref.watch(templateDetailProvider(templateId));
    final can = ref.watch(templatePermissionsProvider);
    final template = async.valueOrNull;

    final top = shellTopBar(
      context,
      actions: [
        if (template != null && can.edit)
          HIconButton(
            icon: Icons.edit_outlined,
            label: l10n.templatesEditAction,
            onPressed: () =>
                TemplateFormSheet.show(context, template: template),
          ),
        if (template != null && (can.create || can.delete))
          PopupMenuButton<_DetailAction>(
            tooltip: l10n.itemTemplatesMoreActions(template.name),
            icon: const Icon(Icons.more_horiz_rounded),
            style: IconButton.styleFrom(
              backgroundColor: g.bar.color,
              side: BorderSide(color: g.rim),
              fixedSize: const Size.square(44),
            ),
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
                    style: TextStyle(color: g.danger.fg),
                  ),
                ),
            ],
          ),
      ],
    );

    final children = async.when(
      skipError: true,
      loading: () => [const SizedBox(height: 320, child: LoadingView())],
      error: (error, _) => [
        if (error is NotFoundException)
          EmptyStateView(
            icon: Icons.copy_all_outlined,
            title: l10n.itemTemplatesNotFoundTitle,
            subtitle: l10n.itemTemplatesNotFoundBody,
            actionLabel: l10n.itemTemplatesBackToList,
            onAction: () => _leave(context),
          )
        else
          ErrorView(
            message: l10n.itemTemplatesDetailLoadError,
            onRetry: () => ref.invalidate(templateDetailProvider(templateId)),
          ),
      ],
      data: (t) => [
        _TemplateDetailBody(
          template: t,
          onCreateItem: can.create
              ? () => TemplateCreateItemSheet.show(context, t)
              : null,
        ),
      ],
    );

    return Scaffold(
      backgroundColor: Colors.transparent,
      body: GlassScreen(
        top: top,
        onRefresh: template == null
            ? null
            : () async {
                try {
                  ref.invalidate(templateDetailProvider(templateId));
                  await ref.read(templateDetailProvider(templateId).future);
                } catch (_) {
                  // The error state takes over the screen.
                }
              },
        children: children,
      ),
    );
  }
}

class _TemplateDetailBody extends StatelessWidget {
  const _TemplateDetailBody({required this.template, this.onCreateItem});

  final ItemTemplateOut template;
  final VoidCallback? onCreateItem;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final g = context.glass;
    final date = DateFormat.yMMMd(
      Localizations.localeOf(context).toLanguageTag(),
    );
    final t = template;
    final description = t.description?.trim() ?? '';
    String yesNo(bool v) => v ? l10n.itemTemplatesYes : l10n.itemTemplatesNo;

    // Empty text defaults are left out; the yes/no ones always show.
    final defaults = [
      if (t.defaultName.trim().isNotEmpty)
        HFact(
          label: l10n.itemTemplatesItemName,
          value: t.defaultName,
          icon: Icons.label_outline,
        ),
      if (t.defaultLocation != null)
        HFact(
          label: l10n.itemTemplatesLocation,
          value: t.defaultLocation!.name,
          icon: Icons.place_outlined,
        ),
      if (t.defaultTags.isNotEmpty)
        HFact(
          label: l10n.itemTemplatesTags,
          value: t.defaultTags.map((tag) => tag.name).join(', '),
          icon: Icons.sell_outlined,
        ),
      if (t.defaultDescription.trim().isNotEmpty)
        HFact(
          label: l10n.itemTemplatesItemDescription,
          value: t.defaultDescription,
          icon: Icons.notes,
        ),
      if (t.defaultManufacturer.trim().isNotEmpty)
        HFact(
          label: l10n.itemTemplatesManufacturer,
          value: t.defaultManufacturer,
          icon: Icons.factory_outlined,
        ),
      if (t.defaultModelNumber.trim().isNotEmpty)
        HFact(
          label: l10n.itemTemplatesModelNumber,
          value: t.defaultModelNumber,
          icon: Icons.qr_code_2,
        ),
      HFact(
        label: l10n.itemTemplatesInsured,
        value: yesNo(t.defaultInsured),
        icon: Icons.verified_user_outlined,
      ),
      HFact(
        label: l10n.itemTemplatesLifetimeWarranty,
        value: yesNo(t.defaultLifetimeWarranty),
        icon: Icons.workspace_premium_outlined,
      ),
      if (t.defaultWarrantyDetails.trim().isNotEmpty)
        HFact(
          label: l10n.itemTemplatesWarrantyDetails,
          value: t.defaultWarrantyDetails,
          icon: Icons.description_outlined,
        ),
    ];

    return DetailLayout(
      hero: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          HeroTitle(
            title: t.name,
            subtitle: description.isEmpty ? null : description,
          ),
          Padding(
            padding: const EdgeInsetsDirectional.fromSTEB(4, 6, 4, 16),
            child: Text(
              '${l10n.itemTemplatesCreatedOn(date.format(t.createdAt.toLocal()))}'
              ' · '
              '${l10n.itemTemplatesUpdatedOn(date.format(t.updatedAt.toLocal()))}',
              style: hText(context, 13, color: g.inkMuted),
            ),
          ),
          HFacts(
            facts: [
              HFact(
                label: l10n.itemTemplatesItemsCreated,
                value: '${t.usageCount}',
                icon: Icons.inventory_2_outlined,
              ),
              HFact(
                label: l10n.itemTemplatesQuantity,
                value: '${t.defaultQuantity}',
                icon: Icons.numbers,
              ),
            ],
          ),
          if (onCreateItem != null) ...[
            const SizedBox(height: 16),
            HButton(
              full: true,
              icon: Icons.add_box_outlined,
              label: l10n.templatesCreateItemAction,
              onPressed: onCreateItem,
            ),
          ],
        ],
      ),
      body: [
        SecTitle(title: l10n.itemTemplatesDefaultsSection),
        Padding(
          padding: const EdgeInsetsDirectional.fromSTEB(4, 0, 4, 12),
          child: Text(
            l10n.itemTemplatesDefaultsHint,
            style: hText(context, 14, color: g.inkSoft),
          ),
        ),
        HFacts(facts: defaults),
        if (t.fields.isNotEmpty) ...[
          SecTitle(title: l10n.itemTemplatesCustomFields),
          HFacts(
            facts: [
              for (final f in t.fields)
                HFact(
                  label: f.name,
                  value: f.textValue,
                  icon: Icons.short_text,
                ),
            ],
          ),
        ],
        if (t.notes.trim().isNotEmpty) ...[
          SecTitle(title: l10n.itemTemplatesNotes),
          GlassCard(
            padding: const EdgeInsets.all(16),
            child: Text(t.notes, style: hText(context, 15)),
          ),
        ],
      ],
    );
  }
}
