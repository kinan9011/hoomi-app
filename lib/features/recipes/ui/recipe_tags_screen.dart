import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/routing/adaptive_shell.dart';
import '../../../core/routing/app_router.dart';
import '../../../core/theme/hoomi_colors.dart';
import '../../../core/theme/hoomi_spacing.dart';
import '../../../core/widgets/confirm_delete_sheet.dart';
import '../../../core/widgets/empty_state_view.dart';
import '../../../core/widgets/error_view.dart';
import '../../../core/widgets/inline_error_banner.dart';
import '../../../core/widgets/loading_view.dart';
import '../../../l10n/app_localizations.dart';
import '../data/recipe_list_controller.dart';
import '../data/recipe_tags_controller.dart';
import '../models/recipe_models.dart';

class RecipeTagsScreen extends ConsumerStatefulWidget {
  const RecipeTagsScreen({super.key, required this.showAppBar});

  final bool showAppBar;

  @override
  ConsumerState<RecipeTagsScreen> createState() => _RecipeTagsScreenState();
}

class _RecipeTagsScreenState extends ConsumerState<RecipeTagsScreen> {
  static const double _mediumBreakpoint = 600;
  static const double _expandedBreakpoint = 840;
  static const double _singlePaneMaxWidth = 760;
  static const double _expandedMaxWidth = 1120;
  static const double _overviewPaneWidth = 320;

  final Set<String> _busyTagIds = <String>{};
  bool _creatingTag = false;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      final status = ref.read(recipeTagsControllerProvider).status;
      if (status == RecipeTagsStatus.initial) {
        final controller = ref.read(recipeTagsControllerProvider.notifier);
        unawaited(Future<void>.sync(controller.load));
      }
    });
  }

  Future<void> _reload() async {
    final controller = ref.read(recipeTagsControllerProvider.notifier);
    try {
      await Future<void>.sync(controller.load);
    } catch (_) {
      if (!mounted) return;
      _showMessage(
        AppLocalizations.of(context)!.recipeTagsLoadError,
        isError: true,
      );
    }
  }

  /// Runs a tag mutation and reports whether it succeeded.
  ///
  /// The controller swallows errors and records them in `mutationStatus`
  /// (not `status`, which tracks list loading), so success is read from there.
  Future<bool> _runMutation(FutureOr<void> Function() mutation) async {
    try {
      await Future<void>.sync(mutation);
      if (!mounted) return false;
      return ref.read(recipeTagsControllerProvider).mutationStatus ==
          RecipeTagMutationStatus.success;
    } catch (_) {
      return false;
    }
  }

  /// Opens the recipe list filtered by [tag].
  void _showRecipesWithTag(TagOut tag) {
    unawaited(
      ref
          .read(recipeListControllerProvider.notifier)
          .applyQuery(RecipeQuery(tag: [tag.name])),
    );
    context.go(Routes.recipesRoot_);
  }

  /// [fallback], or the duplicate-name text when the last create/rename
  /// failed on a name clash (the server's 409 included).
  String _failureMessage(String fallback) {
    final error = ref.read(recipeTagsControllerProvider).mutationError;
    return RecipeTagsController.isDuplicateName(error)
        ? AppLocalizations.of(context)!.recipeTagsNameDuplicate
        : fallback;
  }

  /// Lower-cased names of the other tags, for duplicate-name validation.
  Set<String> _otherTagNames({String? exceptId}) => {
    for (final tag in ref.read(recipeTagsControllerProvider).tags)
      if (tag.id != exceptId) tag.name.trim().toLowerCase(),
  };

  void _showMessage(String message, {bool isError = false}) {
    if (!mounted) return;
    final colors = Theme.of(context).extension<HoomiColors>()!;
    final messenger = ScaffoldMessenger.of(context);
    messenger
      ..clearSnackBars()
      ..showSnackBar(
        SnackBar(
          content: Text(message),
          backgroundColor: isError ? colors.danger : null,
        ),
      );
  }

  Future<bool> _createTag(String name) async {
    if (_creatingTag) return false;
    setState(() => _creatingTag = true);

    final controller = ref.read(recipeTagsControllerProvider.notifier);
    final succeeded = await _runMutation(
      () => controller.createTag(TagCreate(name: name)),
    );

    if (!mounted) return false;
    setState(() => _creatingTag = false);

    final l10n = AppLocalizations.of(context)!;
    if (succeeded) {
      _showMessage(l10n.recipeTagsCreated(name));
    }
    return succeeded;
  }

  Future<bool> _renameTag(TagOut tag, String name) async {
    if (name == tag.name) return true;
    if (_busyTagIds.contains(tag.id)) return false;

    setState(() => _busyTagIds.add(tag.id));
    final controller = ref.read(recipeTagsControllerProvider.notifier);
    final succeeded = await _runMutation(
      () => controller.updateTag(tag.id, TagUpdate(name: name)),
    );

    if (!mounted) return false;
    setState(() => _busyTagIds.remove(tag.id));

    final l10n = AppLocalizations.of(context)!;
    if (succeeded) {
      _showMessage(l10n.recipeTagsRenamed(name));
    }
    return succeeded;
  }

  Future<void> _deleteTag(TagOut tag) async {
    if (_busyTagIds.contains(tag.id)) return;

    setState(() => _busyTagIds.add(tag.id));
    final controller = ref.read(recipeTagsControllerProvider.notifier);
    final succeeded = await _runMutation(() => controller.deleteTag(tag.id));

    if (!mounted) return;
    setState(() => _busyTagIds.remove(tag.id));

    final l10n = AppLocalizations.of(context)!;
    _showMessage(
      succeeded ? l10n.recipeTagsDeleted(tag.name) : l10n.recipeTagsDeleteError,
      isError: !succeeded,
    );
  }

  Future<void> _showCreateTagEditor() async {
    final l10n = AppLocalizations.of(context)!;
    await _showTagEditor(
      title: l10n.recipeTagsNewTitle,
      helper: l10n.recipeTagsNewHelper,
      actionLabel: l10n.recipeTagsCreateAction,
      failureMessage: () => _failureMessage(l10n.recipeTagsCreateError),
      takenNames: _otherTagNames(),
      onSubmit: _createTag,
    );
  }

  Future<void> _showRenameTagEditor(TagOut tag) async {
    final l10n = AppLocalizations.of(context)!;
    await _showTagEditor(
      title: l10n.recipeTagsEditTitle,
      helper: l10n.recipeTagsEditHelper,
      actionLabel: l10n.recipeTagsSaveAction,
      failureMessage: () => _failureMessage(l10n.recipeTagsRenameError),
      initialName: tag.name,
      takenNames: _otherTagNames(exceptId: tag.id),
      onSubmit: (name) => _renameTag(tag, name),
    );
  }

  Future<void> _showTagEditor({
    required String title,
    required String helper,
    required String actionLabel,
    required String Function() failureMessage,
    required Future<bool> Function(String name) onSubmit,
    required Set<String> takenNames,
    String initialName = '',
  }) async {
    final useBottomSheet = MediaQuery.sizeOf(context).width < _mediumBreakpoint;

    if (useBottomSheet) {
      await showModalBottomSheet<void>(
        context: context,
        isScrollControlled: true,
        useSafeArea: true,
        constraints: const BoxConstraints(maxWidth: _singlePaneMaxWidth),
        shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(
            top: Radius.circular(HoomiSpacing.radiusXl),
          ),
        ),
        builder: (_) => _TagNameEditor(
          title: title,
          helper: helper,
          actionLabel: actionLabel,
          failureMessage: failureMessage,
          initialName: initialName,
          takenNames: takenNames,
          showDragHandle: true,
          onSubmit: onSubmit,
        ),
      );
      return;
    }

    await showDialog<void>(
      context: context,
      builder: (_) => Dialog(
        clipBehavior: Clip.antiAlias,
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 520),
          child: _TagNameEditor(
            title: title,
            helper: helper,
            actionLabel: actionLabel,
            failureMessage: failureMessage,
            initialName: initialName,
            takenNames: takenNames,
            showDragHandle: false,
            onSubmit: onSubmit,
          ),
        ),
      ),
    );
  }

  Future<void> _showDeleteTag(TagOut tag) async {
    final l10n = AppLocalizations.of(context)!;
    await showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      useSafeArea: true,
      constraints: const BoxConstraints(maxWidth: 640),
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(
          top: Radius.circular(HoomiSpacing.radiusXl),
        ),
      ),
      builder: (_) => ConfirmDeleteSheet(
        icon: Icons.label_off_outlined,
        title: l10n.recipeTagsDeleteTitle(tag.name),
        description: l10n.recipeTagsDeleteBody(tag.recipeCount),
        destructiveLabel: l10n.recipeTagsDeleteConfirm,
        keepLabel: l10n.recipeTagsDeleteKeep,
        onConfirm: () => unawaited(_deleteTag(tag)),
      ),
    );
  }

  Rect? _verticalDisplayFeatureBounds(
    BuildContext context,
    BoxConstraints constraints,
  ) {
    final mediaQuery = MediaQuery.of(context);
    final leftInset = mediaQuery.padding.left;
    final availableHeight = constraints.maxHeight;

    for (final feature in mediaQuery.displayFeatures) {
      final bounds = feature.bounds.shift(Offset(-leftInset, 0));
      final separatesHorizontally =
          bounds.left > 0 && bounds.right < constraints.maxWidth;
      final spansMostOfHeight = bounds.height >= availableHeight * 0.5;
      if (separatesHorizontally && spansMostOfHeight) return bounds;
    }
    return null;
  }

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(recipeTagsControllerProvider);
    final l10n = AppLocalizations.of(context)!;
    final tags = [...state.tags]
      ..sort((a, b) => a.name.toLowerCase().compareTo(b.name.toLowerCase()));

    final initialLoading =
        (state.status == RecipeTagsStatus.initial ||
            state.status == RecipeTagsStatus.loading) &&
        state.tags.isEmpty;
    final initialFailure =
        state.status == RecipeTagsStatus.failure && state.tags.isEmpty;
    final canCreate = !initialLoading && !initialFailure && !_creatingTag;

    return Scaffold(
      appBar: widget.showAppBar ? _buildAppBar(context) : null,
      body: SafeArea(
        child: LayoutBuilder(
          builder: (context, constraints) {
            final displayFeature = _verticalDisplayFeatureBounds(
              context,
              constraints,
            );
            if (displayFeature != null) {
              final leadingPaneWidth = displayFeature.left;
              final trailingPaneWidth =
                  constraints.maxWidth - displayFeature.right;
              if (leadingPaneWidth >= 280 && trailingPaneWidth >= 360) {
                return _buildHingedLayout(
                  tags: tags,
                  status: state.status,
                  displayFeature: displayFeature,
                  canCreate: canCreate,
                );
              }
            }

            if (constraints.maxWidth >= _expandedBreakpoint) {
              return _buildExpandedLayout(
                tags: tags,
                status: state.status,
                canCreate: canCreate,
              );
            }

            return _buildSinglePaneLayout(
              tags: tags,
              status: state.status,
              canCreate: canCreate,
              compact: constraints.maxWidth < _mediumBreakpoint,
              semanticsLabel: l10n.recipesTagsTitle,
            );
          },
        ),
      ),
    );
  }

  PreferredSizeWidget _buildAppBar(BuildContext context) {
    // Deeper page: the AppBar implies Back when it can pop; shellLeading
    // falls back to the drawer button on a cold deep link.
    return AppBar(
      leading: shellLeading(context),
      title: Text(AppLocalizations.of(context)!.recipesTagsTitle),
    );
  }

  Widget _buildSinglePaneLayout({
    required List<TagOut> tags,
    required RecipeTagsStatus status,
    required bool canCreate,
    required bool compact,
    required String semanticsLabel,
  }) {
    return Semantics(
      container: true,
      label: semanticsLabel,
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: _singlePaneMaxWidth),
          child: _buildTagScrollView(
            tags: tags,
            status: status,
            includeOverview: true,
            compactOverview: compact,
            canCreate: canCreate,
            padding: EdgeInsetsDirectional.fromSTEB(
              compact ? HoomiSpacing.md : HoomiSpacing.lg,
              HoomiSpacing.md,
              compact ? HoomiSpacing.md : HoomiSpacing.lg,
              HoomiSpacing.xl,
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildExpandedLayout({
    required List<TagOut> tags,
    required RecipeTagsStatus status,
    required bool canCreate,
  }) {
    return Center(
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: _expandedMaxWidth),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            SizedBox(
              width: _overviewPaneWidth,
              child: SingleChildScrollView(
                padding: const EdgeInsetsDirectional.fromSTEB(
                  HoomiSpacing.lg,
                  HoomiSpacing.xl,
                  HoomiSpacing.lg,
                  HoomiSpacing.xl,
                ),
                child: _OverviewPanel(
                  tagCount: tags.length,
                  creating: _creatingTag,
                  actionEnabled: canCreate,
                  stackedAction: true,
                  onCreate: () => unawaited(_showCreateTagEditor()),
                ),
              ),
            ),
            const VerticalDivider(width: 1),
            Expanded(
              child: _buildTagScrollView(
                tags: tags,
                status: status,
                includeOverview: false,
                compactOverview: false,
                canCreate: canCreate,
                padding: const EdgeInsetsDirectional.fromSTEB(
                  HoomiSpacing.xl,
                  HoomiSpacing.xl,
                  HoomiSpacing.lg,
                  HoomiSpacing.xl,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildHingedLayout({
    required List<TagOut> tags,
    required RecipeTagsStatus status,
    required Rect displayFeature,
    required bool canCreate,
  }) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        SizedBox(
          width: displayFeature.left,
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(HoomiSpacing.lg),
            child: _OverviewPanel(
              tagCount: tags.length,
              creating: _creatingTag,
              actionEnabled: canCreate,
              stackedAction: true,
              onCreate: () => unawaited(_showCreateTagEditor()),
            ),
          ),
        ),
        SizedBox(width: displayFeature.width),
        Expanded(
          child: _buildTagScrollView(
            tags: tags,
            status: status,
            includeOverview: false,
            compactOverview: false,
            canCreate: canCreate,
            padding: const EdgeInsets.all(HoomiSpacing.lg),
          ),
        ),
      ],
    );
  }

  Widget _buildTagScrollView({
    required List<TagOut> tags,
    required RecipeTagsStatus status,
    required bool includeOverview,
    required bool compactOverview,
    required bool canCreate,
    required EdgeInsetsGeometry padding,
  }) {
    final l10n = AppLocalizations.of(context)!;
    final initialLoading =
        (status == RecipeTagsStatus.initial ||
            status == RecipeTagsStatus.loading) &&
        tags.isEmpty;
    final initialFailure = status == RecipeTagsStatus.failure && tags.isEmpty;
    final empty = status == RecipeTagsStatus.empty || tags.isEmpty;

    return RefreshIndicator(
      onRefresh: _reload,
      child: CustomScrollView(
        physics: const AlwaysScrollableScrollPhysics(),
        slivers: [
          SliverPadding(
            padding: padding,
            sliver: SliverList(
              delegate: SliverChildListDelegate([
                if (includeOverview) ...[
                  _OverviewPanel(
                    tagCount: tags.length,
                    creating: _creatingTag,
                    actionEnabled: canCreate,
                    stackedAction: compactOverview,
                    onCreate: () => unawaited(_showCreateTagEditor()),
                  ),
                  const SizedBox(height: HoomiSpacing.xl),
                ],
                if (status == RecipeTagsStatus.loading && tags.isNotEmpty) ...[
                  const LinearProgressIndicator(minHeight: 3),
                  const SizedBox(height: HoomiSpacing.md),
                ],
                if (status == RecipeTagsStatus.failure && tags.isNotEmpty) ...[
                  HoomiInlineErrorBanner(
                    message: l10n.recipeTagsLoadError,
                    retryLabel: l10n.commonRetry,
                    onRetry: () => unawaited(_reload()),
                  ),
                  const SizedBox(height: HoomiSpacing.lg),
                ],
                if (!initialLoading && !initialFailure && !empty) ...[
                  Text(
                    l10n.recipeTagsListHeading,
                    style: Theme.of(context).textTheme.titleLarge?.copyWith(
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  if (!includeOverview) ...[
                    const SizedBox(height: HoomiSpacing.xs),
                    Text(
                      l10n.recipeTagsCount(tags.length),
                      style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                        color: Theme.of(
                          context,
                        ).extension<HoomiColors>()!.inkMuted,
                      ),
                    ),
                  ],
                  const SizedBox(height: HoomiSpacing.md),
                ],
              ]),
            ),
          ),
          if (initialLoading)
            SliverFillRemaining(
              hasScrollBody: false,
              child: LoadingView(
                message: l10n.recipeTagsLoading,
                semanticsLabel: l10n.recipeTagsLoading,
              ),
            )
          else if (initialFailure)
            SliverFillRemaining(
              hasScrollBody: false,
              child: ErrorView(
                message: l10n.recipeTagsLoadError,
                retryLabel: l10n.commonRetry,
                onRetry: _reload,
              ),
            )
          else if (empty)
            SliverFillRemaining(
              hasScrollBody: false,
              child: EmptyStateView(
                icon: Icons.label_outline,
                title: l10n.recipeTagsEmptyTitle,
                subtitle: l10n.recipeTagsEmptyBody,
                // The overview panel already offers "Add tag" above.
                action: includeOverview
                    ? null
                    : FilledButton.icon(
                        onPressed: canCreate
                            ? () => unawaited(_showCreateTagEditor())
                            : null,
                        icon: const Icon(Icons.add),
                        label: Text(l10n.recipeTagsAdd),
                      ),
              ),
            )
          else
            SliverPadding(
              padding: EdgeInsets.only(
                left: padding.resolve(Directionality.of(context)).left,
                right: padding.resolve(Directionality.of(context)).right,
                bottom: HoomiSpacing.xl,
              ),
              sliver: SliverList(
                delegate: SliverChildBuilderDelegate((context, index) {
                  if (index.isOdd) {
                    return const SizedBox(height: HoomiSpacing.xs);
                  }
                  final tag = tags[index ~/ 2];
                  return _TagTile(
                    key: ValueKey(tag.id),
                    tag: tag,
                    busy: _busyTagIds.contains(tag.id),
                    onRename: () => unawaited(_showRenameTagEditor(tag)),
                    onDelete: () => unawaited(_showDeleteTag(tag)),
                    onShowRecipes: tag.recipeCount > 0
                        ? () => _showRecipesWithTag(tag)
                        : null,
                  );
                }, childCount: tags.length * 2 - 1),
              ),
            ),
        ],
      ),
    );
  }
}

class _OverviewPanel extends StatelessWidget {
  const _OverviewPanel({
    required this.tagCount,
    required this.creating,
    required this.actionEnabled,
    required this.stackedAction,
    required this.onCreate,
  });

  final int tagCount;
  final bool creating;
  final bool actionEnabled;
  final bool stackedAction;
  final VoidCallback onCreate;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.extension<HoomiColors>()!;
    final l10n = AppLocalizations.of(context)!;
    final largeText = MediaQuery.textScalerOf(context).scale(1) > 1.3;
    final useStackedAction = stackedAction || largeText;

    final copy = Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          width: 56,
          height: 56,
          decoration: BoxDecoration(
            color: colors.accentSoft,
            shape: BoxShape.circle,
          ),
          child: Icon(Icons.label_outline, color: colors.accent, size: 28),
        ),
        const SizedBox(height: HoomiSpacing.lg),
        Semantics(
          header: true,
          child: Text(
            l10n.recipesTagsTitle,
            style: theme.textTheme.headlineMedium?.copyWith(
              color: colors.ink,
              fontWeight: FontWeight.w700,
            ),
          ),
        ),
        const SizedBox(height: HoomiSpacing.sm),
        Text(
          l10n.recipeTagsDescription,
          style: theme.textTheme.bodyLarge?.copyWith(color: colors.inkSoft),
        ),
        const SizedBox(height: HoomiSpacing.md),
        Text(
          l10n.recipeTagsCount(tagCount),
          style: theme.textTheme.labelLarge?.copyWith(
            color: colors.inkMuted,
            fontWeight: FontWeight.w600,
          ),
        ),
      ],
    );

    final action = FilledButton.icon(
      onPressed: actionEnabled ? onCreate : null,
      icon: creating
          ? const SizedBox(
              width: 18,
              height: 18,
              child: CircularProgressIndicator(strokeWidth: 2),
            )
          : const Icon(Icons.add),
      label: Text(l10n.recipeTagsAdd),
    );

    if (useStackedAction) {
      return Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          copy,
          const SizedBox(height: HoomiSpacing.lg),
          action,
        ],
      );
    }

    return Row(
      crossAxisAlignment: CrossAxisAlignment.end,
      children: [
        Expanded(child: copy),
        const SizedBox(width: HoomiSpacing.lg),
        action,
      ],
    );
  }
}

enum _TagAction { showRecipes, rename, delete }

class _TagTile extends StatelessWidget {
  const _TagTile({
    super.key,
    required this.tag,
    required this.busy,
    required this.onRename,
    required this.onDelete,
    this.onShowRecipes,
  });

  final TagOut tag;
  final bool busy;
  final VoidCallback onRename;
  final VoidCallback onDelete;

  /// Null when the tag is unused, which hides the action.
  final VoidCallback? onShowRecipes;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.extension<HoomiColors>()!;
    final l10n = AppLocalizations.of(context)!;

    return Material(
      color: colors.surfaceAlt,
      borderRadius: BorderRadius.circular(HoomiSpacing.radiusMd),
      clipBehavior: Clip.antiAlias,
      child: ListTile(
        enabled: !busy,
        onTap: busy ? null : onRename,
        contentPadding: const EdgeInsetsDirectional.fromSTEB(
          HoomiSpacing.md,
          HoomiSpacing.xs,
          HoomiSpacing.xs,
          HoomiSpacing.xs,
        ),
        leading: Container(
          width: 44,
          height: 44,
          decoration: BoxDecoration(
            color: colors.accentSoft,
            shape: BoxShape.circle,
          ),
          child: Icon(Icons.label_outline, color: colors.accent),
        ),
        title: Text(
          tag.name,
          maxLines: 2,
          overflow: TextOverflow.ellipsis,
          style: theme.textTheme.titleMedium?.copyWith(
            color: colors.ink,
            fontWeight: FontWeight.w600,
          ),
        ),
        subtitle: Text(
          l10n.recipeTagsRecipeCount(tag.recipeCount),
          style: theme.textTheme.bodySmall?.copyWith(color: colors.inkMuted),
        ),
        trailing: SizedBox(
          width: 48,
          height: 48,
          child: AnimatedSwitcher(
            duration: const Duration(milliseconds: 180),
            child: busy
                ? Semantics(
                    key: const ValueKey<String>('busy'),
                    label: l10n.recipeTagsUpdatingSemantics(tag.name),
                    child: const Center(
                      child: SizedBox(
                        width: 20,
                        height: 20,
                        child: CircularProgressIndicator(strokeWidth: 2),
                      ),
                    ),
                  )
                : PopupMenuButton<_TagAction>(
                    key: const ValueKey<String>('menu'),
                    tooltip: l10n.recipeTagsMoreActions(tag.name),
                    icon: const Icon(Icons.more_vert),
                    onSelected: (action) {
                      switch (action) {
                        case _TagAction.showRecipes:
                          onShowRecipes?.call();
                          break;
                        case _TagAction.rename:
                          onRename();
                          break;
                        case _TagAction.delete:
                          onDelete();
                          break;
                      }
                    },
                    itemBuilder: (context) => [
                      if (onShowRecipes != null)
                        PopupMenuItem<_TagAction>(
                          value: _TagAction.showRecipes,
                          child: Row(
                            children: [
                              const Icon(Icons.menu_book_outlined),
                              const SizedBox(width: HoomiSpacing.sm),
                              Expanded(child: Text(l10n.recipeTagsViewRecipes)),
                            ],
                          ),
                        ),
                      PopupMenuItem<_TagAction>(
                        value: _TagAction.rename,
                        child: Row(
                          children: [
                            const Icon(Icons.edit_outlined),
                            const SizedBox(width: HoomiSpacing.sm),
                            Expanded(child: Text(l10n.recipeTagsRename)),
                          ],
                        ),
                      ),
                      PopupMenuItem<_TagAction>(
                        value: _TagAction.delete,
                        child: Row(
                          children: [
                            Icon(Icons.delete_outline, color: colors.danger),
                            const SizedBox(width: HoomiSpacing.sm),
                            Expanded(
                              child: Text(
                                l10n.recipeTagsDelete,
                                style: TextStyle(color: colors.danger),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
          ),
        ),
      ),
    );
  }
}

class _TagNameEditor extends StatefulWidget {
  const _TagNameEditor({
    required this.title,
    required this.helper,
    required this.actionLabel,
    required this.failureMessage,
    required this.initialName,
    required this.takenNames,
    required this.showDragHandle,
    required this.onSubmit,
  });

  final String title;
  final String helper;
  final String actionLabel;

  /// Read after a failed submit, so it can name the server's reason.
  final String Function() failureMessage;
  final String initialName;

  /// Lower-cased names already used by other tags.
  final Set<String> takenNames;
  final bool showDragHandle;
  final Future<bool> Function(String name) onSubmit;

  @override
  State<_TagNameEditor> createState() => _TagNameEditorState();
}

class _TagNameEditorState extends State<_TagNameEditor> {
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  late final TextEditingController _nameController;
  late final FocusNode _nameFocusNode;
  bool _submitting = false;
  bool _showFailure = false;

  @override
  void initState() {
    super.initState();
    _nameController = TextEditingController(text: widget.initialName);
    _nameController.selection = TextSelection.collapsed(
      offset: _nameController.text.length,
    );
    _nameFocusNode = FocusNode();
  }

  @override
  void dispose() {
    _nameController.dispose();
    _nameFocusNode.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    if (_submitting || !(_formKey.currentState?.validate() ?? false)) return;

    setState(() {
      _submitting = true;
      _showFailure = false;
    });

    final succeeded = await widget.onSubmit(_nameController.text.trim());
    if (!mounted) return;

    if (succeeded) {
      Navigator.of(context).pop();
      return;
    }

    setState(() {
      _submitting = false;
      _showFailure = true;
    });
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.extension<HoomiColors>()!;
    final l10n = AppLocalizations.of(context)!;
    final viewInsets = MediaQuery.viewInsetsOf(context);

    return PopScope(
      canPop: !_submitting,
      child: AnimatedPadding(
        duration: const Duration(milliseconds: 180),
        curve: Curves.easeOutCubic,
        padding: EdgeInsetsDirectional.fromSTEB(
          HoomiSpacing.lg,
          widget.showDragHandle ? HoomiSpacing.sm : HoomiSpacing.lg,
          HoomiSpacing.lg,
          viewInsets.bottom + HoomiSpacing.lg,
        ),
        child: SingleChildScrollView(
          child: Form(
            key: _formKey,
            autovalidateMode: AutovalidateMode.onUserInteraction,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                if (widget.showDragHandle) ...[
                  Center(
                    child: Container(
                      width: 32,
                      height: 4,
                      decoration: BoxDecoration(
                        color: colors.hairlineSoft,
                        borderRadius: BorderRadius.circular(
                          HoomiSpacing.radiusFull,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: HoomiSpacing.md),
                ],
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(widget.title, style: theme.textTheme.titleLarge),
                          const SizedBox(height: HoomiSpacing.xs),
                          Text(
                            widget.helper,
                            style: theme.textTheme.bodyMedium?.copyWith(
                              color: colors.inkSoft,
                            ),
                          ),
                        ],
                      ),
                    ),
                    IconButton(
                      tooltip: l10n.commonCancel,
                      onPressed: _submitting
                          ? null
                          : () => Navigator.of(context).pop(),
                      icon: const Icon(Icons.close),
                    ),
                  ],
                ),
                const SizedBox(height: HoomiSpacing.lg),
                TextFormField(
                  controller: _nameController,
                  focusNode: _nameFocusNode,
                  autofocus: true,
                  enabled: !_submitting,
                  textCapitalization: TextCapitalization.words,
                  textInputAction: TextInputAction.done,
                  // Matches the backend column limit (pantry_tags.name).
                  maxLength: 100,
                  decoration: InputDecoration(
                    labelText: l10n.recipeTagsNameLabel,
                    hintText: l10n.recipeTagsNameHint,
                    filled: true,
                    fillColor: colors.surfaceAlt,
                  ),
                  validator: (value) {
                    final name = value?.trim() ?? '';
                    if (name.isEmpty) return l10n.recipeTagsNameRequired;
                    if (widget.takenNames.contains(name.toLowerCase())) {
                      return l10n.recipeTagsNameDuplicate;
                    }
                    return null;
                  },
                  onChanged: (_) {
                    if (_showFailure) setState(() => _showFailure = false);
                  },
                  onFieldSubmitted: (_) => _submit(),
                ),
                AnimatedSize(
                  duration: const Duration(milliseconds: 180),
                  curve: Curves.easeOutCubic,
                  child: _showFailure
                      ? Padding(
                          padding: const EdgeInsets.only(top: HoomiSpacing.sm),
                          child: Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Icon(
                                Icons.error_outline,
                                color: colors.danger,
                                size: 20,
                              ),
                              const SizedBox(width: HoomiSpacing.xs),
                              Expanded(
                                child: Text(
                                  widget.failureMessage(),
                                  style: theme.textTheme.bodySmall?.copyWith(
                                    color: colors.danger,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        )
                      : const SizedBox.shrink(),
                ),
                const SizedBox(height: HoomiSpacing.lg),
                Row(
                  children: [
                    Expanded(
                      child: OutlinedButton(
                        onPressed: _submitting
                            ? null
                            : () => Navigator.of(context).pop(),
                        child: Text(l10n.commonCancel),
                      ),
                    ),
                    const SizedBox(width: HoomiSpacing.md),
                    Expanded(
                      child: FilledButton(
                        onPressed: _submitting ? null : _submit,
                        child: _submitting
                            ? const SizedBox(
                                width: 20,
                                height: 20,
                                child: CircularProgressIndicator(
                                  strokeWidth: 2,
                                ),
                              )
                            : Text(widget.actionLabel),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
