// `/wardrobe/looks` — looks list, create, delete, clone (Phase 4, task 4).
// Rules are reached from here via an app bar action rather than a
// standalone top-level route — see wardrobe_rules_screen.dart and the
// Phase 4 IA note in the module's implementation report. Sets are
// deliberately absent from this screen and from the entire module: the
// backend Sets capability is a non-functional stub end-to-end (see
// docs/wardrobe/CONTRACT.md), so no Sets UI, route, or entry point exists
// anywhere in this module.

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/routing/app_router.dart';
import '../../../../core/theme/hoomi_colors.dart';
import '../../../../core/theme/hoomi_spacing.dart';
import '../../../../core/widgets/confirm_delete_sheet.dart';
import '../../../../core/widgets/empty_state_view.dart';
import '../../../../core/widgets/error_view.dart';
import '../../../../core/widgets/hoomi_card.dart';
import '../../../../core/widgets/loading_view.dart';
import '../../../../l10n/app_localizations.dart';
import '../../controllers/wardrobe_looks_controller.dart';
import '../../data/wardrobe_capabilities_provider.dart';
import '../../models/wardrobe_planning_models.dart';
import '../items/wardrobe_item_format.dart';
import 'wardrobe_rules_screen.dart';
import 'widgets/wardrobe_look_meta_form.dart';

class WardrobeLooksScreen extends ConsumerWidget {
  const WardrobeLooksScreen({super.key});

  Future<void> _openCreateSheet(BuildContext context, WidgetRef ref) async {
    final l10n = AppLocalizations.of(context)!;
    final request = await showModalBottomSheet<WardrobeLookWriteRequest>(
      context: context,
      isScrollControlled: true,
      useSafeArea: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(
          top: Radius.circular(HoomiSpacing.radiusXl),
        ),
      ),
      builder: (_) => const _CreateLookSheet(),
    );
    if (request == null || !context.mounted) return;
    final ok = await ref
        .read(wardrobeLooksControllerProvider.notifier)
        .createLook(request);
    if (!context.mounted) return;
    if (ok) {
      final createdId = ref
          .read(wardrobeLooksControllerProvider)
          .lastCreatedLookId;
      ref.read(wardrobeLooksControllerProvider.notifier).clearCreateFeedback();
      if (createdId != null && context.mounted) {
        context.push(Routes.wardrobeLookDetail_(id: createdId));
        return;
      }
    }
    _snack(
      context,
      ok ? l10n.wardrobeLookCreateSuccess : l10n.wardrobeLookCreateError,
    );
  }

  Future<void> _confirmDelete(
    BuildContext context,
    WidgetRef ref,
    WardrobeLookSummary look,
  ) async {
    final l10n = AppLocalizations.of(context)!;
    await showModalBottomSheet<void>(
      context: context,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(
          top: Radius.circular(HoomiSpacing.radiusXl),
        ),
      ),
      builder: (_) => ConfirmDeleteSheet(
        icon: Icons.delete_outline,
        title: l10n.wardrobeLookDeleteTitle,
        description: l10n.wardrobeLookDeleteBody,
        destructiveLabel: l10n.delete,
        keepLabel: l10n.cancel,
        onConfirm: () async {
          final ok = await ref
              .read(wardrobeLooksControllerProvider.notifier)
              .deleteLook(look.id);
          if (!context.mounted) return;
          _snack(
            context,
            ok ? l10n.wardrobeLookDeleteSuccess : l10n.wardrobeLookDeleteError,
          );
        },
      ),
    );
  }

  Future<void> _clone(
    BuildContext context,
    WidgetRef ref,
    WardrobeLookSummary look,
  ) async {
    final l10n = AppLocalizations.of(context)!;
    final newId = await ref
        .read(wardrobeLooksControllerProvider.notifier)
        .cloneLook(look.id);
    if (!context.mounted) return;
    _snack(
      context,
      newId != null
          ? l10n.wardrobeLookCloneSuccess
          : l10n.wardrobeLookCloneError,
    );
  }

  static void _snack(BuildContext context, String message) {
    ScaffoldMessenger.of(context)
      ..clearSnackBars()
      ..showSnackBar(SnackBar(content: Text(message)));
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final state = ref.watch(wardrobeLooksControllerProvider);
    final controller = ref.read(wardrobeLooksControllerProvider.notifier);
    final capabilities = ref.watch(wardrobeCapabilitiesProvider);

    return Scaffold(
      appBar: AppBar(
        title: Text(l10n.wardrobeLooksAction),
        actions: [
          IconButton(
            tooltip: l10n.wardrobeRulesAction,
            icon: const Icon(Icons.rule_outlined),
            onPressed: () => Navigator.of(context).push(
              MaterialPageRoute(builder: (_) => const WardrobeRulesScreen()),
            ),
          ),
        ],
      ),
      floatingActionButton: capabilities.canManagePlanning
          ? FloatingActionButton(
              tooltip: l10n.wardrobeLookCreateAction,
              onPressed: () => _openCreateSheet(context, ref),
              child: const Icon(Icons.add),
            )
          : null,
      body: RefreshIndicator(
        onRefresh: controller.refresh,
        child: switch (state.status) {
          WardrobeLooksListStatus.initial ||
          WardrobeLooksListStatus.loading => LoadingView(
            message: l10n.wardrobeLooksAction,
            semanticsLabel: l10n.wardrobeLooksAction,
          ),
          WardrobeLooksListStatus.failure => ErrorView(
            message: l10n.wardrobeLooksLoadError,
            retryLabel: l10n.retry,
            onRetry: controller.retry,
          ),
          WardrobeLooksListStatus.empty => EmptyStateView(
            icon: Icons.style_outlined,
            title: l10n.wardrobeLooksEmptyTitle,
            subtitle: l10n.wardrobeLooksEmptyBody,
          ),
          WardrobeLooksListStatus.loaded => ListView.separated(
            physics: const AlwaysScrollableScrollPhysics(),
            padding: const EdgeInsets.all(HoomiSpacing.md),
            itemCount: state.looks.length,
            separatorBuilder: (_, _) => const SizedBox(height: HoomiSpacing.sm),
            itemBuilder: (context, index) {
              final look = state.looks[index];
              final isBusyDelete = state.pendingDeleteIds.contains(look.id);
              final isBusyClone = state.pendingCloneIds.contains(look.id);
              return _LookCard(
                look: look,
                canManage: capabilities.canManagePlanning,
                isBusy: isBusyDelete || isBusyClone,
                onTap: () =>
                    context.push(Routes.wardrobeLookDetail_(id: look.id)),
                onDelete: () => _confirmDelete(context, ref, look),
                onClone: () => _clone(context, ref, look),
              );
            },
          ),
        },
      ),
    );
  }
}

class _LookCard extends StatelessWidget {
  const _LookCard({
    required this.look,
    required this.canManage,
    required this.isBusy,
    required this.onTap,
    required this.onDelete,
    required this.onClone,
  });

  final WardrobeLookSummary look;
  final bool canManage;
  final bool isBusy;
  final VoidCallback onTap;
  final VoidCallback onDelete;
  final VoidCallback onClone;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final theme = Theme.of(context);
    final colors = theme.extension<HoomiColors>()!;

    return HoomiCard(
      onTap: isBusy ? null : onTap,
      child: Row(
        children: [
          Icon(Icons.style_outlined, color: colors.accent),
          const SizedBox(width: HoomiSpacing.md),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  look.name?.isNotEmpty == true
                      ? look.name!
                      : l10n.wardrobeLookUnnamed,
                  style: theme.textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.w700,
                  ),
                ),
                if (look.occasion != null || look.season != null)
                  Text(
                    [
                      if (look.occasion != null)
                        formatWardrobeEnumValue(look.occasion!),
                      if (look.season != null)
                        formatWardrobeEnumValue(look.season!),
                    ].join('  •  '),
                    style: theme.textTheme.bodySmall?.copyWith(
                      color: colors.inkSoft,
                    ),
                  ),
              ],
            ),
          ),
          if (isBusy)
            const SizedBox(
              width: 20,
              height: 20,
              child: CircularProgressIndicator(strokeWidth: 2),
            )
          else if (canManage)
            PopupMenuButton<String>(
              onSelected: (value) {
                if (value == 'clone') onClone();
                if (value == 'delete') onDelete();
              },
              itemBuilder: (context) => [
                PopupMenuItem(
                  value: 'clone',
                  child: Text(l10n.wardrobeLookCloneAction),
                ),
                PopupMenuItem(
                  value: 'delete',
                  child: Text(l10n.wardrobeLookDeleteAction),
                ),
              ],
            ),
        ],
      ),
    );
  }
}

class _CreateLookSheet extends StatefulWidget {
  const _CreateLookSheet();

  @override
  State<_CreateLookSheet> createState() => _CreateLookSheetState();
}

class _CreateLookSheetState extends State<_CreateLookSheet> {
  late final WardrobeLookMetaFormController _controller;

  @override
  void initState() {
    super.initState();
    _controller = WardrobeLookMetaFormController();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return Padding(
      padding: EdgeInsets.only(
        left: HoomiSpacing.lg,
        right: HoomiSpacing.lg,
        top: HoomiSpacing.lg,
        bottom: MediaQuery.of(context).viewInsets.bottom + HoomiSpacing.lg,
      ),
      child: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(
              l10n.wardrobeLookCreateAction,
              style: Theme.of(
                context,
              ).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.w800),
            ),
            const SizedBox(height: HoomiSpacing.md),
            WardrobeLookMetaForm(controller: _controller),
            const SizedBox(height: HoomiSpacing.md),
            ValueListenableBuilder<TextEditingValue>(
              valueListenable: _controller.nameController,
              builder: (context, value, _) => FilledButton(
                onPressed: value.text.trim().isEmpty
                    ? null
                    : () => Navigator.of(context).pop(
                        WardrobeLookWriteRequest(
                          name: value.text.trim(),
                          occasion: _controller.occasion.value,
                          season: _controller.season.value,
                          weather: _controller.weather.value,
                          dressCode: _controller.dressCode.value,
                          notes: _controller.notesController.text.trim().isEmpty
                              ? null
                              : _controller.notesController.text.trim(),
                          rating: _controller.rating.value == 0
                              ? null
                              : _controller.rating.value,
                        ),
                      ),
                child: Text(l10n.save),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
