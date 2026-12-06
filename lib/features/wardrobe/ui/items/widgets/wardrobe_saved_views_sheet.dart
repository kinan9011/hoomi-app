// Owner-manageable saved-view list (Wave 5): list/apply for everyone,
// pin/reorder/rename/delete/create for owners (`requireWardrobeOwner` on the
// backend write routes). Opened from the Wardrobe home app bar's tools menu.

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../../core/api/app_exception.dart';
import '../../../../../core/theme/hoomi_spacing.dart';
import '../../../../../core/widgets/empty_state_view.dart';
import '../../../../../core/widgets/loading_view.dart';
import '../../../../../core/widgets/glass/glass.dart';
import '../../../../../l10n/app_localizations.dart';
import '../../../controllers/wardrobe_items_controller.dart';
import '../../../data/wardrobe_capabilities_provider.dart';
import '../../../models/wardrobe_core_models.dart';

class WardrobeSavedViewsSheet extends ConsumerWidget {
  const WardrobeSavedViewsSheet({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final state = ref.watch(wardrobeItemsControllerProvider);
    final controller = ref.read(wardrobeItemsControllerProvider.notifier);
    final canManage = ref.watch(wardrobeCapabilitiesProvider).canManageItems;

    return DraggableScrollableSheet(
      initialChildSize: 0.6,
      minChildSize: 0.3,
      maxChildSize: 0.9,
      expand: false,
      builder: (context, scrollController) {
        return Padding(
          padding: const EdgeInsets.all(HoomiSpacing.md),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Row(
                children: [
                  Expanded(
                    child: Text(
                      l10n.wardrobeSavedViewsHeading,
                      style: Theme.of(context).textTheme.titleLarge,
                    ),
                  ),
                  IconButton(
                    tooltip: MaterialLocalizations.of(
                      context,
                    ).closeButtonTooltip,
                    icon: const Icon(Icons.close),
                    onPressed: () => Navigator.of(context).pop(),
                  ),
                ],
              ),
              if (!canManage)
                Padding(
                  padding: const EdgeInsets.only(bottom: HoomiSpacing.sm),
                  child: Text(
                    l10n.wardrobeReadOnlyNotice,
                    style: Theme.of(context).textTheme.bodySmall,
                  ),
                ),
              Expanded(
                child: state.savedViewsLoading && state.savedViews.isEmpty
                    ? const LoadingView()
                    : state.savedViews.isEmpty
                    ? EmptyStateView(
                        icon: Icons.bookmark_border_rounded,
                        title: l10n.wardrobeSavedViewEmptyBody,
                      )
                    : ReorderableListView.builder(
                        scrollController: scrollController,
                        itemCount: state.savedViews.length,
                        // Members cannot reorder — no drag handles for them.
                        buildDefaultDragHandles: canManage,
                        // ignore: deprecated_member_use, onReorderItem migration pending (newIndex semantics differ)
                        onReorder: canManage
                            ? (oldIndex, newIndex) async {
                                final ids = [
                                  for (final v in state.savedViews) v.id,
                                ];
                                if (newIndex > oldIndex) newIndex -= 1;
                                final id = ids.removeAt(oldIndex);
                                ids.insert(newIndex, id);
                                final messenger = ScaffoldMessenger.of(context);
                                final ok = await controller.reorderSavedViews(
                                  ids,
                                );
                                if (!ok) {
                                  messenger.showSnackBar(
                                    SnackBar(
                                      content: Text(
                                        l10n.wardrobeSavedViewUpdateError,
                                      ),
                                    ),
                                  );
                                }
                              }
                            : (_, _) {},
                        itemBuilder: (context, index) {
                          final view = state.savedViews[index];
                          return _SavedViewTile(
                            key: ValueKey(view.id),
                            view: view,
                            canManage: canManage,
                          );
                        },
                      ),
              ),
              if (canManage)
                HButton(
                  icon: Icons.add_rounded,
                  label: l10n.wardrobeSavedViewSaveCurrentAction,
                  full: true,
                  onPressed: () => _promptSaveCurrent(context, ref),
                ),
            ],
          ),
        );
      },
    );
  }

  Future<void> _promptSaveCurrent(BuildContext context, WidgetRef ref) async {
    final l10n = AppLocalizations.of(context)!;
    final controller = ref.read(wardrobeItemsControllerProvider.notifier);
    final name = await _promptName(
      context,
      title: l10n.wardrobeSavedViewSaveCurrentAction,
    );
    if (name == null || name.trim().isEmpty) return;
    final ok = await controller.createSavedView(name.trim());
    if (!context.mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          ok
              ? l10n.wardrobeSavedViewSaveSuccess
              : l10n.wardrobeSavedViewSaveError,
        ),
      ),
    );
  }
}

Future<String?> _promptName(
  BuildContext context, {
  required String title,
  String initial = '',
}) {
  final l10n = AppLocalizations.of(context)!;
  final textController = TextEditingController(text: initial);
  return showDialog<String>(
    context: context,
    builder: (context) => AlertDialog(
      title: Text(title),
      content: TextField(
        controller: textController,
        autofocus: true,
        decoration: InputDecoration(labelText: l10n.wardrobeSavedViewNameLabel),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(context).pop(),
          child: Text(MaterialLocalizations.of(context).cancelButtonLabel),
        ),
        FilledButton(
          onPressed: () {
            if (textController.text.trim().isEmpty) return;
            Navigator.of(context).pop(textController.text.trim());
          },
          child: Text(MaterialLocalizations.of(context).saveButtonLabel),
        ),
      ],
    ),
  );
}

class _SavedViewTile extends ConsumerWidget {
  const _SavedViewTile({
    super.key,
    required this.view,
    required this.canManage,
  });

  final WardrobeSavedView view;
  final bool canManage;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final controller = ref.read(wardrobeItemsControllerProvider.notifier);
    final applied = ref.watch(
      wardrobeItemsControllerProvider.select((s) => s.appliedSavedViewId),
    );
    final isActive = applied == view.id;

    return ListTile(
      leading: canManage
          ? IconButton(
              tooltip: view.pinned
                  ? l10n.wardrobeSavedViewUnpinTooltip
                  : l10n.wardrobeSavedViewPinTooltip,
              icon: Icon(
                view.pinned ? Icons.push_pin : Icons.push_pin_outlined,
              ),
              onPressed: () async {
                final messenger = ScaffoldMessenger.of(context);
                final ok = await controller.pinSavedView(view.id, !view.pinned);
                if (!ok) {
                  final limit =
                      ref.read(wardrobeItemsControllerProvider).savedViewError
                          is ConflictException;
                  messenger.showSnackBar(
                    SnackBar(
                      content: Text(
                        limit
                            ? l10n.wardrobeSavedViewPinLimitError
                            : l10n.wardrobeSavedViewPinError,
                      ),
                    ),
                  );
                }
              },
            )
          : Icon(view.pinned ? Icons.push_pin : Icons.push_pin_outlined),
      title: Text(view.name, maxLines: 2, overflow: TextOverflow.ellipsis),
      subtitle: view.isBuiltin
          ? Text(l10n.wardrobeSavedViewBuiltinBadge)
          : null,
      selected: isActive,
      onTap: () {
        Navigator.of(context).pop();
        if (isActive) {
          controller.clearAppliedSavedView();
        } else {
          controller.applySavedView(view.id);
        }
      },
      trailing: canManage && !view.isBuiltin
          ? PopupMenuButton<_SavedViewAction>(
              onSelected: (action) => _handle(context, ref, action),
              itemBuilder: (context) => [
                PopupMenuItem(
                  value: _SavedViewAction.rename,
                  child: Text(l10n.wardrobeSavedViewRenameTitle),
                ),
                PopupMenuItem(
                  value: _SavedViewAction.delete,
                  child: Text(l10n.wardrobeSavedViewDeleteTitle),
                ),
              ],
            )
          : null,
    );
  }

  Future<void> _handle(
    BuildContext context,
    WidgetRef ref,
    _SavedViewAction action,
  ) async {
    final l10n = AppLocalizations.of(context)!;
    final controller = ref.read(wardrobeItemsControllerProvider.notifier);
    switch (action) {
      case _SavedViewAction.rename:
        final name = await _promptName(
          context,
          title: l10n.wardrobeSavedViewRenameTitle,
          initial: view.name,
        );
        if (name == null || name.trim().isEmpty || !context.mounted) return;
        final messenger = ScaffoldMessenger.of(context);
        final ok = await controller.updateSavedView(view.id, name: name.trim());
        if (!ok) {
          messenger.showSnackBar(
            SnackBar(content: Text(l10n.wardrobeSavedViewUpdateError)),
          );
        }
      case _SavedViewAction.delete:
        final confirmed = await showDialog<bool>(
          context: context,
          builder: (context) => AlertDialog(
            title: Text(l10n.wardrobeSavedViewDeleteTitle),
            content: Text(l10n.wardrobeSavedViewDeleteBody),
            actions: [
              TextButton(
                onPressed: () => Navigator.of(context).pop(false),
                child: Text(
                  MaterialLocalizations.of(context).cancelButtonLabel,
                ),
              ),
              FilledButton(
                style: FilledButton.styleFrom(
                  backgroundColor: Theme.of(context).colorScheme.error,
                  foregroundColor: Theme.of(context).colorScheme.onError,
                ),
                onPressed: () => Navigator.of(context).pop(true),
                child: Text(l10n.delete),
              ),
            ],
          ),
        );
        if (confirmed != true) return;
        final ok = await controller.deleteSavedView(view.id);
        if (!context.mounted) return;
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(
              ok
                  ? l10n.wardrobeSavedViewDeleteSuccess
                  : l10n.wardrobeSavedViewDeleteError,
            ),
          ),
        );
    }
  }
}

enum _SavedViewAction { rename, delete }
