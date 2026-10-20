import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/routing/app_router.dart';
import '../../../core/theme/hoomi_colors.dart';
import '../../../core/theme/hoomi_glass.dart';
import '../../../core/theme/hoomi_spacing.dart';
import '../../../core/widgets/confirm_delete_sheet.dart';
import '../../../core/widgets/empty_state_view.dart';
import '../../../core/widgets/error_view.dart';
import '../../../core/widgets/glass/glass.dart';
import '../../../core/widgets/inline_error_banner.dart';
import '../../../core/widgets/loading_view.dart';
import '../../../l10n/app_localizations.dart';
import '../../_shared/module_definitions.dart';
import '../../shell/widgets/glass_top_bar.dart';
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
    // False while a save is in flight, so a failure is always seen.
    final dismissible = ValueNotifier<bool>(true);
    try {
      await showGlassSheet<void>(
        context,
        title: title,
        dismissible: dismissible,
        builder: (_) => _TagNameEditor(
          dismissible: dismissible,
          helper: helper,
          actionLabel: actionLabel,
          failureMessage: failureMessage,
          initialName: initialName,
          takenNames: takenNames,
          onSubmit: onSubmit,
        ),
      );
    } finally {
      // Late listeners (the closing sheet) may still remove themselves;
      // ChangeNotifier allows that after dispose.
      dismissible.dispose();
    }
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

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(recipeTagsControllerProvider);
    final l10n = AppLocalizations.of(context)!;
    final tags = [...state.tags]
      ..sort((a, b) => a.name.toLowerCase().compareTo(b.name.toLowerCase()));

    final initialLoading =
        (state.status == RecipeTagsStatus.initial ||
            state.status == RecipeTagsStatus.loading) &&
        tags.isEmpty;
    final initialFailure =
        state.status == RecipeTagsStatus.failure && tags.isEmpty;
    final empty = state.status == RecipeTagsStatus.empty || tags.isEmpty;
    final canCreate = !initialLoading && !initialFailure && !_creatingTag;
    final g = context.glass;

    return Scaffold(
      backgroundColor: Colors.transparent,
      floatingActionButton: canCreate
          ? HFab(
              label: l10n.recipeTagsAdd,
              onPressed: () => unawaited(_showCreateTagEditor()),
            )
          : null,
      body: GlassScreen(
        top: widget.showAppBar ? shellTopBar(context) : null,
        onRefresh: _reload,
        children: [
          BigTitle(
            title: l10n.recipesTagsTitle,
            subtitle: l10n.recipeTagsCount(tags.length),
            module: HoomiModule.recipes,
          ),
          Padding(
            padding: const EdgeInsetsDirectional.fromSTEB(4, 0, 4, 14),
            child: Text(
              l10n.recipeTagsDescription,
              style: hText(context, 14.5, color: g.inkSoft),
            ),
          ),
          if (state.status == RecipeTagsStatus.loading && tags.isNotEmpty) ...[
            const LinearProgressIndicator(minHeight: 3),
            const SizedBox(height: HoomiSpacing.md),
          ],
          if (state.status == RecipeTagsStatus.failure && tags.isNotEmpty) ...[
            HoomiInlineErrorBanner(
              message: l10n.recipeTagsLoadError,
              retryLabel: l10n.commonRetry,
              onRetry: () => unawaited(_reload()),
            ),
            const SizedBox(height: HoomiSpacing.lg),
          ],
          if (initialLoading)
            SizedBox(
              height: 320,
              child: LoadingView(
                message: l10n.recipeTagsLoading,
                semanticsLabel: l10n.recipeTagsLoading,
              ),
            )
          else if (initialFailure)
            ErrorView(
              message: l10n.recipeTagsLoadError,
              retryLabel: l10n.commonRetry,
              onRetry: _reload,
            )
          else if (empty)
            EmptyStateView(
              icon: Icons.label_outline,
              title: l10n.recipeTagsEmptyTitle,
              subtitle: l10n.recipeTagsEmptyBody,
              actionLabel: l10n.recipeTagsAdd,
              actionIcon: Icons.add_rounded,
              onAction: canCreate
                  ? () => unawaited(_showCreateTagEditor())
                  : null,
            )
          else ...[
            SecTitle(title: l10n.recipeTagsListHeading),
            GlassList(
              children: [
                for (final tag in tags)
                  _TagTile(
                    key: ValueKey(tag.id),
                    tag: tag,
                    busy: _busyTagIds.contains(tag.id),
                    onRename: () => unawaited(_showRenameTagEditor(tag)),
                    onDelete: () => unawaited(_showDeleteTag(tag)),
                    onShowRecipes: tag.recipeCount > 0
                        ? () => _showRecipesWithTag(tag)
                        : null,
                  ),
              ],
            ),
          ],
          // Keeps the last row clear of the FAB.
          const SizedBox(height: 72),
        ],
      ),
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
    final g = context.glass;
    final l10n = AppLocalizations.of(context)!;

    return HRow(
      onTap: busy ? null : onRename,
      leading: Container(
        width: 40,
        height: 40,
        decoration: BoxDecoration(
          color: g.accentSoft,
          borderRadius: BorderRadius.circular(12),
        ),
        child: Icon(Icons.label_outline_rounded, color: g.accentText, size: 22),
      ),
      title: Text(tag.name, maxLines: 2, overflow: TextOverflow.ellipsis),
      subtitle: Text(l10n.recipeTagsRecipeCount(tag.recipeCount)),
      trailing: SizedBox(
        width: 48,
        height: 48,
        child: busy
            ? Semantics(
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
                tooltip: l10n.recipeTagsMoreActions(tag.name),
                icon: Icon(Icons.more_vert, color: g.inkSoft),
                onSelected: (action) {
                  switch (action) {
                    case _TagAction.showRecipes:
                      onShowRecipes?.call();
                    case _TagAction.rename:
                      onRename();
                    case _TagAction.delete:
                      onDelete();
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
                        Icon(Icons.delete_outline, color: g.danger.fg),
                        const SizedBox(width: HoomiSpacing.sm),
                        Expanded(
                          child: Text(
                            l10n.recipeTagsDelete,
                            style: TextStyle(color: g.danger.fg),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
      ),
    );
  }
}

/// Body of the create / rename sheet (the sheet frame supplies the title and
/// the close button).
class _TagNameEditor extends StatefulWidget {
  const _TagNameEditor({
    required this.dismissible,
    required this.helper,
    required this.actionLabel,
    required this.failureMessage,
    required this.initialName,
    required this.takenNames,
    required this.onSubmit,
  });

  final ValueNotifier<bool> dismissible;
  final String helper;
  final String actionLabel;

  /// Read after a failed submit, so it can name the server's reason.
  final String Function() failureMessage;
  final String initialName;

  /// Lower-cased names already used by other tags.
  final Set<String> takenNames;
  final Future<bool> Function(String name) onSubmit;

  @override
  State<_TagNameEditor> createState() => _TagNameEditorState();
}

class _TagNameEditorState extends State<_TagNameEditor> {
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  late final TextEditingController _nameController;
  bool _submitting = false;
  bool _showFailure = false;

  @override
  void initState() {
    super.initState();
    _nameController = TextEditingController(text: widget.initialName);
    _nameController.selection = TextSelection.collapsed(
      offset: _nameController.text.length,
    );
  }

  @override
  void dispose() {
    _nameController.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    if (_submitting || !(_formKey.currentState?.validate() ?? false)) return;

    widget.dismissible.value = false;
    setState(() {
      _submitting = true;
      _showFailure = false;
    });

    final succeeded = await widget.onSubmit(_nameController.text.trim());
    if (!mounted) return;

    if (succeeded) {
      widget.dismissible.value = true;
      Navigator.of(context).pop();
      return;
    }

    widget.dismissible.value = true;
    setState(() {
      _submitting = false;
      _showFailure = true;
    });
  }

  @override
  Widget build(BuildContext context) {
    final g = context.glass;
    final l10n = AppLocalizations.of(context)!;

    return Form(
      key: _formKey,
      autovalidateMode: AutovalidateMode.onUserInteraction,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(widget.helper, style: hText(context, 14.5, color: g.inkSoft)),
          const SizedBox(height: HoomiSpacing.md),
          TextFormField(
            controller: _nameController,
            autofocus: true,
            enabled: !_submitting,
            textCapitalization: TextCapitalization.words,
            textInputAction: TextInputAction.done,
            // Matches the backend column limit (pantry_tags.name).
            maxLength: 100,
            decoration: InputDecoration(
              labelText: l10n.recipeTagsNameLabel,
              hintText: l10n.recipeTagsNameHint,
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
          if (_showFailure)
            Semantics(
              liveRegion: true,
              child: Padding(
                padding: const EdgeInsets.only(top: HoomiSpacing.sm),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Icon(Icons.error_rounded, color: g.danger.fg, size: 20),
                    const SizedBox(width: HoomiSpacing.xs),
                    Expanded(
                      child: Text(
                        widget.failureMessage(),
                        style: hText(context, 14, color: g.danger.fg),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          const SizedBox(height: HoomiSpacing.lg),
          Row(
            children: [
              Expanded(
                child: HButton.glass(
                  label: l10n.commonCancel,
                  onPressed: _submitting
                      ? null
                      : () => Navigator.of(context).pop(),
                ),
              ),
              const SizedBox(width: HoomiSpacing.md),
              Expanded(
                child: HButton(
                  label: widget.actionLabel,
                  loading: _submitting,
                  onPressed: _submit,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
