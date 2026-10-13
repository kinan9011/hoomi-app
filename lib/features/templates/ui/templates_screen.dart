import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/routing/adaptive_shell.dart';
import '../../../core/theme/hoomi_spacing.dart';
import '../../../core/widgets/empty_state_view.dart';
import '../../../core/widgets/error_view.dart';
import '../../../core/widgets/loading_view.dart';
import '../../../l10n/app_localizations.dart';
import '../../items/models/item_models.dart';
import '../data/templates_providers.dart';
import 'widgets/template_card.dart';
import 'widgets/template_form_sheet.dart';

/// Content column cap so rows stay readable on tablets and desktop.
const double _maxContentWidth = 720;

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
    final hasTemplates = templates.valueOrNull?.isNotEmpty ?? false;

    return Scaffold(
      appBar: AppBar(
        leading: shellLeading(context),
        title: Text(l10n.templatesModule),
      ),
      floatingActionButton: canCreate && hasTemplates
          ? FloatingActionButton.extended(
              icon: const Icon(Icons.add),
              label: Text(l10n.templatesCreateAction),
              onPressed: () => TemplateFormSheet.show(context),
            )
          : null,
      body: SafeArea(
        child: templates.when(
          skipError: true,
          loading: () => const LoadingView(),
          error: (_, _) => ErrorView(
            message: l10n.templatesLoadError,
            onRetry: () => ref.invalidate(templatesListProvider),
          ),
          data: (list) => list.isEmpty
              ? _EmptyTemplates(canCreate: canCreate, onRefresh: _refresh)
              : _buildList(context, l10n, list),
        ),
      ),
    );
  }

  Widget _buildList(
    BuildContext context,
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

    return LayoutBuilder(
      builder: (context, constraints) {
        final side =
            ((constraints.maxWidth - _maxContentWidth) / 2).clamp(
              HoomiSpacing.md,
              double.infinity,
            ) +
            0.0;
        return RefreshIndicator(
          onRefresh: _refresh,
          child: ListView(
            physics: const AlwaysScrollableScrollPhysics(),
            // Bottom inset keeps the last row clear of the FAB.
            padding: EdgeInsets.fromLTRB(side, HoomiSpacing.sm, side, 96),
            children: [
              TextField(
                controller: _search,
                onChanged: (v) => setState(() => _query = v),
                textInputAction: TextInputAction.search,
                decoration: InputDecoration(
                  hintText: l10n.templatesSearchHint,
                  prefixIcon: const Icon(Icons.search),
                  suffixIcon: _query.isEmpty
                      ? null
                      : IconButton(
                          icon: const Icon(Icons.close),
                          tooltip: MaterialLocalizations.of(
                            context,
                          ).deleteButtonTooltip,
                          onPressed: () {
                            _search.clear();
                            setState(() => _query = '');
                          },
                        ),
                ),
              ),
              const SizedBox(height: HoomiSpacing.md),
              if (shown.isEmpty)
                EmptyStateView(
                  icon: Icons.search_off,
                  title: l10n.templatesNoMatchTitle,
                  subtitle: l10n.templatesNoMatchBody,
                )
              else
                for (final t in shown) ...[
                  TemplateCard(key: ValueKey(t.id), template: t),
                  const SizedBox(height: HoomiSpacing.sm),
                ],
            ],
          ),
        );
      },
    );
  }
}

class _EmptyTemplates extends StatelessWidget {
  const _EmptyTemplates({required this.canCreate, required this.onRefresh});

  final bool canCreate;
  final Future<void> Function() onRefresh;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return RefreshIndicator(
      onRefresh: onRefresh,
      child: LayoutBuilder(
        builder: (context, constraints) => SingleChildScrollView(
          physics: const AlwaysScrollableScrollPhysics(),
          child: ConstrainedBox(
            constraints: BoxConstraints(minHeight: constraints.maxHeight),
            child: Center(
              child: EmptyStateView(
                icon: Icons.copy_all_outlined,
                title: l10n.templatesEmptyTitle,
                subtitle: l10n.templatesEmptyBody,
                action: canCreate
                    ? FilledButton.icon(
                        icon: const Icon(Icons.add),
                        onPressed: () => TemplateFormSheet.show(context),
                        label: Text(l10n.templatesCreateAction),
                      )
                    : null,
              ),
            ),
          ),
        ),
      ),
    );
  }
}
