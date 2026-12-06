import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/routing/app_router.dart';
import '../../../core/theme/hoomi_glass.dart';
import '../../../core/theme/hoomi_spacing.dart';
import '../../../core/widgets/empty_state_view.dart';
import '../../../core/widgets/error_view.dart';
import '../../../core/widgets/glass/glass.dart';
import '../../../core/widgets/inline_error_banner.dart';
import '../../../core/widgets/loading_view.dart';
import '../../../l10n/app_localizations.dart';
import '../../_shared/module_definitions.dart';
import '../../shell/widgets/glass_top_bar.dart';
import '../data/shopping_lists_controller.dart';
import '../models/shopping_models.dart';

/// Shopping list templates (List pattern): big title, a count pill and glass
/// cards with "Use template" and a delete menu.
class ShoppingTemplatesScreen extends ConsumerStatefulWidget {
  /// [showAppBar] is kept for the route factory; the glass top bar is always
  /// drawn (the shell leaves it to the screen).
  const ShoppingTemplatesScreen({super.key, required this.showAppBar});

  final bool showAppBar;

  @override
  ConsumerState<ShoppingTemplatesScreen> createState() =>
      _ShoppingTemplatesScreenState();
}

class _ShoppingTemplatesScreenState
    extends ConsumerState<ShoppingTemplatesScreen> {
  final Set<String> _creatingTemplateIds = <String>{};
  final Set<String> _deletingTemplateIds = <String>{};

  bool get _hasActiveMutation =>
      _creatingTemplateIds.isNotEmpty || _deletingTemplateIds.isNotEmpty;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      final state = ref.read(shoppingListsControllerProvider);
      if (state.status == ShoppingListsStatus.initial) {
        ref.read(shoppingListsControllerProvider.notifier).load();
      }
    });
  }

  // The controller never throws; a failed refresh surfaces as the stale-data
  // banner driven by `state.error`.
  Future<void> _refresh() async {
    if (_hasActiveMutation) return;
    await ref.read(shoppingListsControllerProvider.notifier).refresh();
  }

  Future<void> _useTemplate(ShoppingListOut template) async {
    if (_hasActiveMutation) return;

    final l10n = AppLocalizations.of(context)!;
    setState(() => _creatingTemplateIds.add(template.id));
    final created = await ref
        .read(shoppingListsControllerProvider.notifier)
        .createFromTemplate(template.id);
    if (!mounted) return;
    setState(() => _creatingTemplateIds.remove(template.id));

    if (created == null) {
      _showSnackBar(l10n.shoppingTemplatesCreateFailure);
      return;
    }
    _showSnackBar(l10n.shoppingTemplatesCreatedSnackbar(template.name));
    // Open the fresh copy so the user can adjust it before shopping.
    context.push(Routes.shoppingListDetail_(id: created.id));
  }

  Future<void> _requestDelete(ShoppingListOut template) async {
    if (_hasActiveMutation) return;

    final l10n = AppLocalizations.of(context)!;
    final colorScheme = Theme.of(context).colorScheme;
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: Text(l10n.templatesDeleteConfirmTitle),
        content: Text(l10n.shoppingTemplatesDeleteConfirmBody(template.name)),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(dialogContext).pop(false),
            child: Text(l10n.templatesDeleteConfirmCancel),
          ),
          FilledButton(
            style: FilledButton.styleFrom(
              backgroundColor: colorScheme.error,
              foregroundColor: colorScheme.onError,
            ),
            onPressed: () => Navigator.of(dialogContext).pop(true),
            child: Text(l10n.templatesDeleteConfirmAction),
          ),
        ],
      ),
    );

    if (confirmed != true || !mounted) return;
    await _deleteTemplate(template);
  }

  Future<void> _deleteTemplate(ShoppingListOut template) async {
    final l10n = AppLocalizations.of(context)!;
    setState(() => _deletingTemplateIds.add(template.id));
    await ref
        .read(shoppingListsControllerProvider.notifier)
        .deleteList(template.id);
    if (!mounted) return;
    setState(() => _deletingTemplateIds.remove(template.id));

    final state = ref.read(shoppingListsControllerProvider);
    _showSnackBar(
      state.deleteStatus == ShoppingMutationStatus.success
          ? l10n.templatesDeletedSnackbar
          : l10n.templatesDeleteError,
    );
  }

  void _goToLists() {
    if (context.canPop()) {
      context.pop();
    } else {
      context.go(Routes.shoppingRoot_);
    }
  }

  void _showSnackBar(String message) {
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(SnackBar(content: Text(message)));
  }

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(shoppingListsControllerProvider);
    final templates = <ShoppingListOut>[
      for (final item in state.items)
        if (item.isTemplate) item,
    ];

    return Scaffold(
      backgroundColor: Colors.transparent,
      body: GlassScreen(
        top: shellTopBar(context),
        onRefresh: _refresh,
        children: _buildContent(context, state, templates),
      ),
    );
  }

  List<Widget> _buildContent(
    BuildContext context,
    ShoppingListsState state,
    List<ShoppingListOut> templates,
  ) {
    final l10n = AppLocalizations.of(context)!;
    final hasCachedItems = state.items.isNotEmpty;
    final isInitialLoading =
        (state.status == ShoppingListsStatus.initial ||
            state.status == ShoppingListsStatus.loading) &&
        !hasCachedItems;
    final isBlockingFailure =
        state.status == ShoppingListsStatus.failure && !hasCachedItems;
    // A failed reload keeps the previous status, so key off the error.
    final isPartialFailure = state.error != null && hasCachedItems;

    return [
      BigTitle(
        title: l10n.shoppingTemplatesTitle,
        subtitle: l10n.shoppingTemplatesDescription,
        module: HoomiModule.shopping,
      ),
      // The empty state already says there are none.
      if (templates.isNotEmpty)
        Padding(
          padding: const EdgeInsets.only(bottom: 14),
          child: Align(
            alignment: AlignmentDirectional.centerStart,
            child: HPill(
              label: l10n.shoppingTemplatesCount(templates.length),
              icon: Icons.dashboard_customize_outlined,
            ),
          ),
        ),
      if (isPartialFailure) ...[
        HoomiInlineErrorBanner(
          message: l10n.shoppingTemplatesRefreshFailed,
          retryLabel: l10n.shoppingRetry,
          onRetry: ref.read(shoppingListsControllerProvider.notifier).retry,
          icon: Icons.cloud_off_outlined,
        ),
        const SizedBox(height: 14),
      ],
      if (isInitialLoading)
        SizedBox(
          height: 320,
          child: LoadingView(message: l10n.shoppingTemplatesLoading),
        )
      else if (isBlockingFailure)
        ConstrainedBox(
          constraints: const BoxConstraints(minHeight: 320),
          child: ErrorView(
            message: l10n.templatesLoadError,
            retryLabel: l10n.shoppingRetry,
            onRetry: ref.read(shoppingListsControllerProvider.notifier).retry,
          ),
        )
      else if (templates.isEmpty)
        EmptyStateView(
          icon: Icons.dashboard_customize_outlined,
          title: l10n.templatesEmptyTitle,
          subtitle: l10n.shoppingTemplatesEmptyBody,
          action: HButton.tonal(
            icon: Icons.list_alt_outlined,
            label: l10n.shoppingTemplatesGoToLists,
            onPressed: _goToLists,
          ),
        )
      else
        LayoutBuilder(
          builder: (context, box) {
            final columns = box.maxWidth >= 640 ? 2 : 1;
            final rowCount = (templates.length / columns).ceil();
            Widget cell(int index) {
              if (index >= templates.length) return const SizedBox.shrink();
              final template = templates[index];
              return _TemplateCard(
                key: ValueKey(template.id),
                template: template,
                isCreating: _creatingTemplateIds.contains(template.id),
                isDeleting: _deletingTemplateIds.contains(template.id),
                interactionsLocked: _hasActiveMutation,
                onUse: () => _useTemplate(template),
                onDelete: () => _requestDelete(template),
              );
            }

            return Column(
              children: [
                for (var row = 0; row < rowCount; row++)
                  Padding(
                    padding: const EdgeInsets.only(bottom: 12),
                    child: IntrinsicHeight(
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          for (var c = 0; c < columns; c++) ...[
                            if (c > 0) const SizedBox(width: 12),
                            Expanded(child: cell(row * columns + c)),
                          ],
                        ],
                      ),
                    ),
                  ),
              ],
            );
          },
        ),
    ];
  }
}

enum _TemplateMenuAction { delete }

class _TemplateCard extends StatelessWidget {
  const _TemplateCard({
    super.key,
    required this.template,
    required this.isCreating,
    required this.isDeleting,
    required this.interactionsLocked,
    required this.onUse,
    required this.onDelete,
  });

  final ShoppingListOut template;
  final bool isCreating;
  final bool isDeleting;
  final bool interactionsLocked;
  final VoidCallback onUse;
  final VoidCallback onDelete;

  @override
  Widget build(BuildContext context) {
    final g = context.glass;
    final l10n = AppLocalizations.of(context)!;
    final isBusy = interactionsLocked;

    return GlassCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              ExcludeSemantics(
                child: HThumb(
                  icon: Icons.dashboard_customize_outlined,
                  hue: HoomiModule.shopping.hue,
                  size: 50,
                ),
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      template.name,
                      maxLines: 3,
                      overflow: TextOverflow.ellipsis,
                      style: hText(context, 17, weight: FontWeight.w800),
                    ),
                    if (template.description.isNotEmpty) ...[
                      const SizedBox(height: 3),
                      Text(
                        template.description,
                        style: hText(context, 14, color: g.inkSoft),
                        maxLines: 3,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ],
                    const SizedBox(height: 8),
                    HPill(
                      label: l10n.templatesItemCount(template.itemCount),
                      icon: Icons.format_list_bulleted_rounded,
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 8),
              if (isDeleting)
                const SizedBox.square(
                  dimension: 44,
                  child: Center(
                    child: SizedBox.square(
                      dimension: 20,
                      child: CircularProgressIndicator(strokeWidth: 2),
                    ),
                  ),
                )
              else
                PopupMenuButton<_TemplateMenuAction>(
                  enabled: !isBusy,
                  tooltip: l10n.shoppingTemplatesMoreActionsTooltip,
                  icon: Icon(Icons.more_horiz_rounded, color: g.inkSoft),
                  onSelected: (action) {
                    if (action == _TemplateMenuAction.delete) {
                      onDelete();
                    }
                  },
                  itemBuilder: (context) => [
                    PopupMenuItem<_TemplateMenuAction>(
                      value: _TemplateMenuAction.delete,
                      child: Row(
                        children: [
                          Icon(Icons.delete_outline, color: g.danger.fg),
                          const SizedBox(width: HoomiSpacing.sm),
                          Flexible(
                            child: Text(
                              l10n.templatesDeleteAction,
                              style: TextStyle(color: g.danger.fg),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
            ],
          ),
          const SizedBox(height: 14),
          // `loading` keeps the button's size and blocks further taps.
          HButton(
            full: true,
            icon: Icons.playlist_add_rounded,
            loading: isCreating,
            label: isCreating
                ? l10n.shoppingTemplatesCreatingAction
                : l10n.shoppingTemplatesUseAction,
            onPressed: isBusy && !isCreating ? null : onUse,
          ),
        ],
      ),
    );
  }
}
