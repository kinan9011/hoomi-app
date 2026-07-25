import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/theme/appearance_notifier.dart';
import '../../../core/theme/hoomi_colors.dart';
import '../../../core/theme/hoomi_spacing.dart';
import '../../../core/widgets/empty_state_view.dart';
import '../../../core/widgets/error_view.dart';
import '../../../core/widgets/loading_view.dart';
import '../../../l10n/app_localizations.dart';
import '../data/shopping_lists_controller.dart';
import '../models/shopping_models.dart';

class ShoppingTemplatesScreen extends ConsumerStatefulWidget {
  const ShoppingTemplatesScreen({super.key});

  // Future optional app bar support:
  // final bool showAppBar;
  //
  // Add to the constructor later:
  // this.showAppBar = true,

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

  Future<void> _refresh() async {
    if (_hasActiveMutation) return;
    try {
      await ref.read(shoppingListsControllerProvider.notifier).refresh();
    } catch (_) {
      if (!mounted) return;
      _showSnackBar(
        AppLocalizations.of(context)!.shoppingTemplatesRefreshFailed,
      );
    }
  }

  Future<void> _useTemplate(ShoppingListOut template) async {
    if (_hasActiveMutation) return;

    setState(() => _creatingTemplateIds.add(template.id));
    try {
      await ref
          .read(shoppingListsControllerProvider.notifier)
          .createFromTemplate(template.id);
      if (!mounted) return;

      final l10n = AppLocalizations.of(context)!;
      final state = ref.read(shoppingListsControllerProvider);
      if (state.createStatus == ShoppingMutationStatus.success) {
        _showSnackBar(
          l10n.shoppingTemplatesCreatedSnackbar(template.name),
        );
      } else {
        _showSnackBar(l10n.shoppingTemplatesCreateFailure);
      }
    } catch (_) {
      if (!mounted) return;
      _showSnackBar(
        AppLocalizations.of(context)!.shoppingTemplatesCreateFailure,
      );
    } finally {
      if (mounted) {
        setState(() => _creatingTemplateIds.remove(template.id));
      }
    }
  }

  Future<void> _requestDelete(ShoppingListOut template) async {
    if (_hasActiveMutation) return;

    final l10n = AppLocalizations.of(context)!;
    final colorScheme = Theme.of(context).colorScheme;
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: Text(l10n.templatesDeleteConfirmTitle),
        content: Text(
          l10n.shoppingTemplatesDeleteConfirmBody(template.name),
        ),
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
    setState(() => _deletingTemplateIds.add(template.id));
    try {
      await ref
          .read(shoppingListsControllerProvider.notifier)
          .deleteList(template.id);
      if (!mounted) return;

      final l10n = AppLocalizations.of(context)!;
      final state = ref.read(shoppingListsControllerProvider);
      if (state.deleteStatus == ShoppingMutationStatus.success) {
        _showSnackBar(l10n.templatesDeletedSnackbar);
      } else {
        _showSnackBar(l10n.templatesDeleteError);
      }
    } catch (_) {
      if (!mounted) return;
      _showSnackBar(AppLocalizations.of(context)!.templatesDeleteError);
    } finally {
      if (mounted) {
        setState(() => _deletingTemplateIds.remove(template.id));
      }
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
    final density = ref.watch(appearanceNotifierProvider).density;
    final templates = <ShoppingListOut>[
      for (final item in state.items)
        if (item.isTemplate) item,
    ];

    return Scaffold(
      // appBar: showAppBar ? _buildAppBar(context) : null,
      body: SafeArea(
        child: _FoldAwareBody(
          childBuilder: (context, availableWidth) {
            final compactPadding = density.cardPad < HoomiSpacing.md
                ? HoomiSpacing.md
                : density.cardPad;
            final horizontalPadding =
            availableWidth < 600 ? compactPadding : HoomiSpacing.lg;
            final maxPageWidth = availableWidth >= 840 ? 1040.0 : 760.0;

            return Align(
              alignment: Alignment.topCenter,
              child: ConstrainedBox(
                constraints: BoxConstraints(maxWidth: maxPageWidth),
                child: _TemplatesContent(
                  state: state,
                  templates: templates,
                  horizontalPadding: horizontalPadding,
                  creatingTemplateIds: _creatingTemplateIds,
                  deletingTemplateIds: _deletingTemplateIds,
                  interactionsLocked: _hasActiveMutation,
                  onRefresh: _refresh,
                  onRetry: ref
                      .read(shoppingListsControllerProvider.notifier)
                      .retry,
                  onUseTemplate: _useTemplate,
                  onDeleteTemplate: _requestDelete,
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}

class _TemplatesContent extends StatelessWidget {
  const _TemplatesContent({
    required this.state,
    required this.templates,
    required this.horizontalPadding,
    required this.creatingTemplateIds,
    required this.deletingTemplateIds,
    required this.interactionsLocked,
    required this.onRefresh,
    required this.onRetry,
    required this.onUseTemplate,
    required this.onDeleteTemplate,
  });

  final ShoppingListsState state;
  final List<ShoppingListOut> templates;
  final double horizontalPadding;
  final Set<String> creatingTemplateIds;
  final Set<String> deletingTemplateIds;
  final bool interactionsLocked;
  final Future<void> Function() onRefresh;
  final VoidCallback onRetry;
  final ValueChanged<ShoppingListOut> onUseTemplate;
  final ValueChanged<ShoppingListOut> onDeleteTemplate;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final hasCachedItems = state.items.isNotEmpty;
    final isInitialLoading =
        (state.status == ShoppingListsStatus.initial ||
            state.status == ShoppingListsStatus.loading) &&
            !hasCachedItems;
    final isBlockingFailure =
        state.status == ShoppingListsStatus.failure && !hasCachedItems;
    final isPartialFailure =
        state.status == ShoppingListsStatus.failure && hasCachedItems;

    return RefreshIndicator(
      onRefresh: onRefresh,
      child: CustomScrollView(
        physics: const AlwaysScrollableScrollPhysics(),
        keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
        slivers: [
          SliverPadding(
            padding: EdgeInsetsDirectional.fromSTEB(
              horizontalPadding,
              HoomiSpacing.lg,
              horizontalPadding,
              HoomiSpacing.md,
            ),
            sliver: SliverToBoxAdapter(
              child: _TemplatesHeader(templateCount: templates.length),
            ),
          ),
          if (isPartialFailure)
            SliverPadding(
              padding: EdgeInsetsDirectional.fromSTEB(
                horizontalPadding,
                0,
                horizontalPadding,
                HoomiSpacing.md,
              ),
              sliver: SliverToBoxAdapter(
                child: _InlineErrorBanner(
                  message: l10n.shoppingTemplatesRefreshFailed,
                  retryLabel: l10n.shoppingRetry,
                  onRetry: onRetry,
                ),
              ),
            ),
          if (isInitialLoading)
            SliverFillRemaining(
              hasScrollBody: false,
              child: LoadingView(message: l10n.shoppingTemplatesLoading),
            )
          else if (isBlockingFailure)
            SliverFillRemaining(
              hasScrollBody: false,
              child: ErrorView(
                message: l10n.templatesLoadError,
                retryLabel: l10n.shoppingRetry,
                onRetry: onRetry,
              ),
            )
          else if (templates.isEmpty)
              SliverFillRemaining(
                hasScrollBody: false,
                child: Center(
                  child: Padding(
                    padding: EdgeInsetsDirectional.fromSTEB(
                      horizontalPadding,
                      HoomiSpacing.lg,
                      horizontalPadding,
                      HoomiSpacing.lg,
                    ),
                    child: EmptyStateView(
                      icon: Icons.dashboard_customize_outlined,
                      title: l10n.templatesEmptyTitle,
                      subtitle: l10n.shoppingTemplatesEmptyBody,
                    ),
                  ),
                ),
              )
            else
              SliverPadding(
                padding: EdgeInsetsDirectional.fromSTEB(
                  horizontalPadding,
                  0,
                  horizontalPadding,
                  HoomiSpacing.lg,
                ),
                sliver: SliverList(
                  delegate: SliverChildBuilderDelegate(
                        (context, index) {
                      final template = templates[index];
                      return Align(
                        alignment: AlignmentDirectional.topCenter,
                        child: ConstrainedBox(
                          constraints: const BoxConstraints(maxWidth: 760),
                          child: Padding(
                            padding: EdgeInsetsDirectional.only(
                              bottom: index == templates.length - 1
                                  ? 0
                                  : HoomiSpacing.md,
                            ),
                            child: _TemplateCard(
                              template: template,
                              isCreating: creatingTemplateIds.contains(
                                template.id,
                              ),
                              isDeleting: deletingTemplateIds.contains(
                                template.id,
                              ),
                              interactionsLocked: interactionsLocked,
                              onUse: () => onUseTemplate(template),
                              onDelete: () => onDeleteTemplate(template),
                            ),
                          ),
                        ),
                      );
                    },
                    childCount: templates.length,
                  ),
                ),
              ),
        ],
      ),
    );
  }
}

class _TemplatesHeader extends StatelessWidget {
  const _TemplatesHeader({required this.templateCount});

  final int templateCount;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final theme = Theme.of(context);

    return LayoutBuilder(
      builder: (context, constraints) {
        final useWideHeader =
            constraints.maxWidth >= 720 &&
                MediaQuery.textScalerOf(context).scale(16) / 16 <= 1.3;
        final titleBlock = Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              l10n.shoppingTemplatesTitle,
              style: theme.textTheme.headlineLarge?.copyWith(
                fontWeight: FontWeight.w700,
              ),
            ),
            const SizedBox(height: HoomiSpacing.sm),
            Text(
              l10n.shoppingTemplatesDescription,
              style: theme.textTheme.bodyLarge?.copyWith(
                color: theme.colorScheme.onSurfaceVariant,
              ),
            ),
          ],
        );
        final countChip = Chip(
          avatar: const Icon(Icons.dashboard_customize_outlined, size: 18),
          label: Text(l10n.shoppingTemplatesCount(templateCount)),
        );

        if (!useWideHeader) {
          return Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              titleBlock,
              const SizedBox(height: HoomiSpacing.md),
              countChip,
            ],
          );
        }

        return Row(
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            Expanded(child: titleBlock),
            const SizedBox(width: HoomiSpacing.lg),
            countChip,
          ],
        );
      },
    );
  }
}

enum _TemplateMenuAction { delete }

class _TemplateCard extends StatelessWidget {
  const _TemplateCard({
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
    final theme = Theme.of(context);
    final colors = theme.extension<HoomiColors>()!;
    final l10n = AppLocalizations.of(context)!;
    final isBusy = interactionsLocked;

    return Card(
      margin: EdgeInsets.zero,
      elevation: 0,
      color: colors.surface,
      clipBehavior: Clip.antiAlias,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(HoomiSpacing.radiusLg),
        side: BorderSide(color: colors.hairlineSoft),
      ),
      child: Padding(
        padding: const EdgeInsets.all(HoomiSpacing.lg),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                ExcludeSemantics(
                  child: Container(
                    width: 48,
                    height: 48,
                    decoration: BoxDecoration(
                      color: colors.surfaceAlt,
                      borderRadius: BorderRadius.circular(
                        HoomiSpacing.radiusMd,
                      ),
                    ),
                    child: Icon(
                      Icons.dashboard_customize_outlined,
                      color: colors.accent,
                    ),
                  ),
                ),
                const SizedBox(width: HoomiSpacing.md),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        template.name,
                        style: theme.textTheme.titleLarge?.copyWith(
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      if (template.description.isNotEmpty) ...[
                        const SizedBox(height: HoomiSpacing.xs),
                        Text(
                          template.description,
                          style: theme.textTheme.bodyMedium?.copyWith(
                            color: theme.colorScheme.onSurfaceVariant,
                          ),
                          maxLines: 3,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ],
                    ],
                  ),
                ),
                const SizedBox(width: HoomiSpacing.sm),
                if (isDeleting)
                  const Padding(
                    padding: EdgeInsets.all(HoomiSpacing.sm),
                    child: SizedBox.square(
                      dimension: 20,
                      child: CircularProgressIndicator(strokeWidth: 2),
                    ),
                  )
                else
                  PopupMenuButton<_TemplateMenuAction>(
                    enabled: !isBusy,
                    tooltip: l10n.shoppingTemplatesMoreActionsTooltip,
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
                            Icon(
                              Icons.delete_outline,
                              color: theme.colorScheme.error,
                            ),
                            const SizedBox(width: HoomiSpacing.sm),
                            Flexible(
                              child: Text(
                                l10n.templatesDeleteAction,
                                style: TextStyle(
                                  color: theme.colorScheme.error,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
              ],
            ),
            const SizedBox(height: HoomiSpacing.md),
            _TemplateMetadata(itemCount: template.itemCount),
            const SizedBox(height: HoomiSpacing.lg),
            LayoutBuilder(
              builder: (context, constraints) {
                final stackAction =
                    constraints.maxWidth < 360 ||
                        MediaQuery.textScalerOf(context).scale(16) / 16 > 1.3;
                final action = FilledButton.icon(
                  onPressed: isBusy ? null : onUse,
                  icon: isCreating
                      ? const SizedBox.square(
                    dimension: 18,
                    child: CircularProgressIndicator(strokeWidth: 2),
                  )
                      : const Icon(Icons.playlist_add_rounded),
                  label: Text(
                    isCreating
                        ? l10n.shoppingTemplatesCreatingAction
                        : l10n.shoppingTemplatesUseAction,
                  ),
                );

                if (stackAction) {
                  return SizedBox(width: double.infinity, child: action);
                }
                return Align(
                  alignment: AlignmentDirectional.centerEnd,
                  child: action,
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}

class _TemplateMetadata extends StatelessWidget {
  const _TemplateMetadata({required this.itemCount});

  final int itemCount;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final l10n = AppLocalizations.of(context)!;

    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(
          Icons.format_list_bulleted_rounded,
          size: 18,
          color: theme.colorScheme.onSurfaceVariant,
        ),
        const SizedBox(width: HoomiSpacing.xs),
        Flexible(
          child: Text(
            l10n.templatesItemCount(itemCount),
            style: theme.textTheme.labelLarge?.copyWith(
              color: theme.colorScheme.onSurfaceVariant,
            ),
          ),
        ),
      ],
    );
  }
}

class _InlineErrorBanner extends StatelessWidget {
  const _InlineErrorBanner({
    required this.message,
    required this.retryLabel,
    required this.onRetry,
  });

  final String message;
  final String retryLabel;
  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return DecoratedBox(
      decoration: BoxDecoration(
        color: theme.colorScheme.errorContainer,
        borderRadius: BorderRadius.circular(HoomiSpacing.radiusMd),
      ),
      child: Padding(
        padding: const EdgeInsets.all(HoomiSpacing.md),
        child: LayoutBuilder(
          builder: (context, constraints) {
            final stackContent =
                constraints.maxWidth < 520 ||
                    MediaQuery.textScalerOf(context).scale(16) / 16 > 1.3;
            final messageContent = Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Icon(
                  Icons.cloud_off_outlined,
                  color: theme.colorScheme.onErrorContainer,
                ),
                const SizedBox(width: HoomiSpacing.sm),
                Expanded(
                  child: Text(
                    message,
                    style: theme.textTheme.bodyMedium?.copyWith(
                      color: theme.colorScheme.onErrorContainer,
                    ),
                  ),
                ),
              ],
            );
            final retryButton = TextButton(
              style: TextButton.styleFrom(
                foregroundColor: theme.colorScheme.onErrorContainer,
              ),
              onPressed: onRetry,
              child: Text(retryLabel),
            );

            if (stackContent) {
              return Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  messageContent,
                  const SizedBox(height: HoomiSpacing.sm),
                  Align(
                    alignment: AlignmentDirectional.centerEnd,
                    child: retryButton,
                  ),
                ],
              );
            }

            return Row(
              children: [
                Expanded(child: messageContent),
                const SizedBox(width: HoomiSpacing.sm),
                retryButton,
              ],
            );
          },
        ),
      ),
    );
  }
}

class _FoldAwareBody extends StatelessWidget {
  const _FoldAwareBody({required this.childBuilder});

  final Widget Function(BuildContext context, double availableWidth)
  childBuilder;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        Rect? verticalObstruction;
        for (final feature in MediaQuery.displayFeaturesOf(context)) {
          final bounds = feature.bounds;
          final spansMostOfHeight =
              bounds.height >= constraints.maxHeight * 0.7;
          if (bounds.width > 0 && spansMostOfHeight) {
            verticalObstruction = bounds;
            break;
          }
        }

        if (verticalObstruction == null) {
          return childBuilder(context, constraints.maxWidth);
        }

        final leftPaneWidth = verticalObstruction.left
            .clamp(0.0, constraints.maxWidth)
            .toDouble();
        final rightPaneWidth =
        (constraints.maxWidth - verticalObstruction.right)
            .clamp(0.0, constraints.maxWidth)
            .toDouble();
        final useLeftPane = leftPaneWidth >= rightPaneWidth;
        final paneWidth = useLeftPane ? leftPaneWidth : rightPaneWidth;

        if (paneWidth < 320) {
          return childBuilder(context, constraints.maxWidth);
        }

        return Align(
          alignment: useLeftPane ? Alignment.topLeft : Alignment.topRight,
          child: SizedBox(
            width: paneWidth,
            child: childBuilder(context, paneWidth),
          ),
        );
      },
    );
  }
}