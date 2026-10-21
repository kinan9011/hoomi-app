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
import '../../../../core/theme/hoomi_glass.dart';
import '../../../../core/theme/hoomi_spacing.dart';
import '../../../../core/widgets/confirm_delete_sheet.dart';
import '../../../../core/widgets/empty_state_view.dart';
import '../../../../core/widgets/error_view.dart';
import '../../../../core/widgets/glass/glass.dart';
import '../../../../core/widgets/loading_view.dart';
import '../../../../l10n/app_localizations.dart';
import '../../../_shared/module_definitions.dart';
import '../../../shell/widgets/glass_top_bar.dart';
import '../../controllers/wardrobe_looks_controller.dart';
import '../../data/wardrobe_capabilities_provider.dart';
import '../../models/wardrobe_planning_models.dart';
import '../items/widgets/wardrobe_item_card.dart';
import 'wardrobe_planning_labels.dart';
import 'wardrobe_rules_screen.dart';
import 'widgets/wardrobe_look_meta_form.dart';

class WardrobeLooksScreen extends ConsumerWidget {
  const WardrobeLooksScreen({super.key});

  Future<void> _openCreateSheet(BuildContext context, WidgetRef ref) async {
    final l10n = AppLocalizations.of(context)!;
    final request = await showGlassSheet<WardrobeLookWriteRequest>(
      context,
      title: l10n.wardrobeLookCreateAction,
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
    ScaffoldMessenger.of(context)
      ..clearSnackBars()
      ..showSnackBar(
        SnackBar(
          content: Text(
            newId != null
                ? l10n.wardrobeLookCloneSuccess
                : l10n.wardrobeLookCloneError,
          ),
          action: newId == null
              ? null
              : SnackBarAction(
                  label: l10n.wardrobePlanningOpenAction,
                  onPressed: () =>
                      context.push(Routes.wardrobeLookDetail_(id: newId)),
                ),
        ),
      );
  }

  static void _snack(BuildContext context, String message) =>
      showHToast(context, message);

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final state = ref.watch(wardrobeLooksControllerProvider);
    final controller = ref.read(wardrobeLooksControllerProvider.notifier);
    final capabilities = ref.watch(wardrobeCapabilitiesProvider);

    final canManage = capabilities.canManagePlanning;

    return Scaffold(
      backgroundColor: Colors.transparent,
      floatingActionButton:
          canManage && state.status == WardrobeLooksListStatus.loaded
          ? HFab(
              label: l10n.wardrobeLookCreateAction,
              onPressed: () => _openCreateSheet(context, ref),
            )
          : null,
      body: GlassScreen(
        top: shellTopBar(
          context,
          actions: [
            HIconButton(
              icon: Icons.rule_rounded,
              label: l10n.wardrobeRulesAction,
              onPressed: () => _openRules(context),
            ),
          ],
        ),
        onRefresh: controller.refresh,
        children: [
          BigTitle(
            title: l10n.wardrobeLooksAction,
            module: HoomiModule.wardrobe,
          ),
          ...switch (state.status) {
            WardrobeLooksListStatus.initial ||
            WardrobeLooksListStatus.loading => [
              SizedBox(
                height: 320,
                child: LoadingView(
                  message: l10n.wardrobeLooksAction,
                  semanticsLabel: l10n.wardrobeLooksAction,
                ),
              ),
            ],
            WardrobeLooksListStatus.failure => [
              ErrorView(
                message: l10n.wardrobeLooksLoadError,
                retryLabel: l10n.retry,
                onRetry: controller.retry,
              ),
            ],
            WardrobeLooksListStatus.empty => [
              EmptyStateView(
                icon: Icons.style_outlined,
                title: l10n.wardrobeLooksEmptyTitle,
                subtitle:
                    '${l10n.wardrobeLooksEmptyBody}\n\n'
                    '${l10n.wardrobeLookRulesHint}',
                actionLabel: canManage ? l10n.wardrobeLookCreateAction : null,
                actionIcon: Icons.add_rounded,
                onAction: canManage
                    ? () => _openCreateSheet(context, ref)
                    : null,
              ),
            ],
            WardrobeLooksListStatus.loaded => [
              // The Rules entry used to hide in the bar: surface it here too.
              GlassCard(
                padding: const EdgeInsets.symmetric(
                  horizontal: 12,
                  vertical: 4,
                ),
                child: HRow(
                  leading: _RowIcon(icon: Icons.rule_rounded),
                  title: Text(l10n.wardrobeRulesAction),
                  subtitle: Text(l10n.wardrobeLookRulesHint),
                  trailing: Icon(
                    Icons.chevron_right_rounded,
                    color: context.glass.inkMuted,
                  ),
                  onTap: () => _openRules(context),
                ),
              ),
              const SizedBox(height: HoomiSpacing.md),
              for (final look in state.looks) ...[
                _LookCard(
                  look: look,
                  canManage: canManage,
                  isBusy:
                      state.pendingDeleteIds.contains(look.id) ||
                      state.pendingCloneIds.contains(look.id),
                  onTap: () =>
                      context.push(Routes.wardrobeLookDetail_(id: look.id)),
                  onDelete: () => _confirmDelete(context, ref, look),
                  onClone: () => _clone(context, ref, look),
                ),
                const SizedBox(height: HoomiSpacing.sm),
              ],
              // Keeps the last card clear of the FAB.
              if (canManage) const SizedBox(height: 72),
            ],
          },
        ],
      ),
    );
  }

  void _openRules(BuildContext context) => Navigator.of(
    context,
  ).push(MaterialPageRoute<void>(builder: (_) => const WardrobeRulesScreen()));
}

/// 40 px module-tinted square (Hub pattern `HRow` leading).
class _RowIcon extends StatelessWidget {
  const _RowIcon({required this.icon});

  final IconData icon;

  @override
  Widget build(BuildContext context) {
    final tone = context.glass.modTone(HoomiModule.wardrobe.hue);
    return Container(
      width: 40,
      height: 40,
      decoration: BoxDecoration(
        color: tone.bg,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Icon(icon, size: 22, color: tone.fg),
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
    final g = context.glass;

    final name = look.name?.isNotEmpty == true
        ? look.name!
        : l10n.wardrobeLookUnnamed;
    final meta = [
      if (look.occasion != null) wardrobeOccasionLabel(l10n, look.occasion!),
      if (look.season != null) wardrobeSeasonLabel(l10n, look.season!),
      if (look.dressCode != null && look.dressCode != 'none')
        wardrobeDressCodeLabel(l10n, look.dressCode!),
    ];

    return GlassCard(
      onTap: isBusy ? null : onTap,
      padding: const EdgeInsetsDirectional.fromSTEB(12, 8, 4, 8),
      child: Row(
        children: [
          WardrobeCoverImage(
            coverUrl: look.coverUrl,
            width: 44,
            height: 44,
            thumbWidth: 150,
            fallback: ModIcon.module(HoomiModule.wardrobe, size: 44),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  name,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: hText(context, 16, weight: FontWeight.w800),
                ),
                if (meta.isNotEmpty)
                  Text(
                    meta.join(' · '),
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: hText(context, 13.5, color: g.inkSoft),
                  ),
              ],
            ),
          ),
          if (isBusy)
            const SizedBox.square(
              dimension: 48,
              child: Center(
                child: SizedBox.square(
                  dimension: 20,
                  child: CircularProgressIndicator(strokeWidth: 2),
                ),
              ),
            )
          else if (canManage)
            PopupMenuButton<String>(
              tooltip: l10n.wardrobePlanningActionsFor(name),
              icon: Icon(Icons.more_horiz_rounded, color: g.inkMuted),
              onSelected: (value) {
                if (value == 'clone') onClone();
                if (value == 'delete') onDelete();
              },
              itemBuilder: (context) => [
                PopupMenuItem(
                  value: 'clone',
                  child: ListTile(
                    contentPadding: EdgeInsets.zero,
                    leading: const Icon(Icons.copy_rounded),
                    title: Text(l10n.wardrobeLookCloneAction),
                  ),
                ),
                PopupMenuItem(
                  value: 'delete',
                  child: ListTile(
                    contentPadding: EdgeInsets.zero,
                    leading: Icon(
                      Icons.delete_outline_rounded,
                      color: g.danger.fg,
                    ),
                    title: Text(l10n.wardrobeLookDeleteAction),
                  ),
                ),
              ],
            )
          else
            Padding(
              padding: const EdgeInsetsDirectional.only(end: 8),
              child: Icon(Icons.chevron_right_rounded, color: g.inkMuted),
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
    // The glass sheet frame already provides the title, scrolling and
    // keyboard padding.
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        WardrobeLookMetaForm(controller: _controller, autofocusName: true),
        const SizedBox(height: HoomiSpacing.md),
        ValueListenableBuilder<TextEditingValue>(
          valueListenable: _controller.nameController,
          builder: (context, value, _) => HButton(
            key: const ValueKey('wardrobeLookCreateSave'),
            full: true,
            icon: Icons.check_rounded,
            label: l10n.save,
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
          ),
        ),
      ],
    );
  }
}
