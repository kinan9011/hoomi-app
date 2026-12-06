import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/widgets/empty_state_view.dart';
import '../../../core/widgets/error_view.dart';
import '../../../core/widgets/glass/glass.dart';
import '../../../core/widgets/loading_view.dart';
import '../../../l10n/app_localizations.dart';
import '../../_shared/module_definitions.dart';
import '../../items/models/item_models.dart';
import '../../shell/widgets/glass_top_bar.dart';
import '../data/templates_providers.dart';
import 'widgets/template_card.dart';
import 'widgets/template_form_sheet.dart';

/// Templates (`TemplatesScreen`, `hoomi-screens3.jsx:319`): big title,
/// search, a glass list of template rows with "Use", and a "New template"
/// FAB.
class TemplatesScreen extends ConsumerStatefulWidget {
  const TemplatesScreen({super.key});

  @override
  ConsumerState<TemplatesScreen> createState() => _TemplatesScreenState();
}

class _TemplatesScreenState extends ConsumerState<TemplatesScreen> {
  final _search = TextEditingController();
  String _query = '';

  @override
  void dispose() {
    _search.dispose();
    super.dispose();
  }

  Future<void> _refresh() async {
    try {
      ref.invalidate(templatesListProvider);
      await ref.read(templatesListProvider.future);
    } catch (_) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(AppLocalizations.of(context)!.templatesLoadError),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final templates = ref.watch(templatesListProvider);
    final canCreate = ref.watch(templatePermissionsProvider).create;
    // The empty state carries its own create button.
    final showFab = canCreate && (templates.valueOrNull?.isNotEmpty ?? false);

    return Scaffold(
      backgroundColor: Colors.transparent,
      floatingActionButton: showFab
          ? HFab(
              label: l10n.templatesNewTemplate,
              onPressed: () => TemplateFormSheet.show(context),
            )
          : null,
      body: GlassScreen(
        top: shellTopBar(context),
        onRefresh: _refresh,
        children: [
          BigTitle(
            title: l10n.templatesModule,
            subtitle: l10n.moduleDescTemplates,
            module: HoomiModule.templates,
          ),
          ...templates.when(
            skipError: true,
            loading: () => [const SizedBox(height: 320, child: LoadingView())],
            error: (_, _) => [
              ErrorView(
                message: l10n.templatesLoadError,
                onRetry: () => ref.invalidate(templatesListProvider),
              ),
            ],
            data: (list) => list.isEmpty
                ? [
                    EmptyStateView(
                      icon: Icons.copy_all_outlined,
                      title: l10n.templatesEmptyTitle,
                      subtitle: l10n.templatesEmptyBody,
                      actionLabel: canCreate
                          ? l10n.templatesCreateAction
                          : null,
                      actionIcon: Icons.add_rounded,
                      onAction: canCreate
                          ? () => TemplateFormSheet.show(context)
                          : null,
                    ),
                  ]
                : _buildList(l10n, list),
          ),
          // Keeps the last row clear of the FAB.
          if (showFab) const SizedBox(height: 72),
        ],
      ),
    );
  }

  List<Widget> _buildList(
    AppLocalizations l10n,
    List<ItemTemplateSummary> all,
  ) {
    final q = _query.trim().toLowerCase();
    final shown = q.isEmpty
        ? all
        : all
              .where(
                (t) =>
                    t.name.toLowerCase().contains(q) ||
                    (t.description?.toLowerCase().contains(q) ?? false),
              )
              .toList(growable: false);

    return [
      HField(
        controller: _search,
        hint: l10n.templatesSearchHint,
        icon: Icons.search_rounded,
        onChanged: (v) => setState(() => _query = v),
      ),
      const SizedBox(height: 14),
      if (shown.isEmpty)
        EmptyStateView(
          icon: Icons.search_off,
          title: l10n.templatesNoMatchTitle,
          subtitle: l10n.templatesNoMatchBody,
        )
      else
        GlassList(
          children: [
            for (final t in shown)
              TemplateCard(key: ValueKey(t.id), template: t),
          ],
        ),
    ];
  }
}
