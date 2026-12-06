// `/wardrobe/looks/:id/edit` — meta-only edit form (name/occasion/season/
// weather/dress_code/notes/rating). Item membership is edited from the
// look detail screen; a meta save omits `items`, so the server keeps them.

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/routing/app_router.dart';
import '../../../../core/theme/hoomi_spacing.dart';
import '../../../../core/widgets/empty_state_view.dart';
import '../../../../core/widgets/error_view.dart';
import '../../../../core/widgets/glass/glass.dart';
import '../../../../core/widgets/loading_view.dart';
import '../../../../l10n/app_localizations.dart';
import '../../../shell/widgets/glass_top_bar.dart';
import '../../controllers/wardrobe_calendar_controller.dart';
import '../../controllers/wardrobe_look_detail_controller.dart';
import '../../controllers/wardrobe_looks_controller.dart';
import '../../models/wardrobe_planning_models.dart';
import 'widgets/wardrobe_look_findings.dart';
import 'widgets/wardrobe_look_meta_form.dart';

class WardrobeLookFormScreen extends ConsumerStatefulWidget {
  const WardrobeLookFormScreen({super.key, required this.lookId});

  final String lookId;

  @override
  ConsumerState<WardrobeLookFormScreen> createState() =>
      _WardrobeLookFormScreenState();
}

class _WardrobeLookFormScreenState
    extends ConsumerState<WardrobeLookFormScreen> {
  WardrobeLookMetaFormController? _formController;
  bool _submitting = false;

  @override
  void dispose() {
    _formController?.dispose();
    super.dispose();
  }

  Future<void> _submit({bool forceSave = false}) async {
    final controller = _formController;
    if (controller == null || !controller.isValid) return;
    setState(() => _submitting = true);
    final detail = ref.read(
      wardrobeLookDetailControllerProvider(widget.lookId).notifier,
    );
    final ok = await detail.updateMeta(
      WardrobeLookWriteRequest(
        name: controller.nameController.text.trim(),
        occasion: controller.occasion.value,
        season: controller.season.value,
        weather: controller.weather.value,
        dressCode: controller.dressCode.value,
        notes: controller.notesController.text.trim().isEmpty
            ? null
            : controller.notesController.text.trim(),
        rating: controller.rating.value == 0 ? null : controller.rating.value,
      ),
      forceSave: forceSave,
    );
    if (!mounted) return;
    setState(() => _submitting = false);
    final l10n = AppLocalizations.of(context)!;
    final state = ref.read(wardrobeLookDetailControllerProvider(widget.lookId));
    final blocks = state.saveBlocks;
    if (!ok && blocks != null && blocks.isNotEmpty) {
      final force = await showWardrobeLookBlockedDialog(context, blocks);
      if (force && mounted) await _submit(forceSave: true);
      return;
    }
    if (ok) {
      // Names show in the looks list and in calendar plans.
      ref.invalidate(wardrobeLooksControllerProvider);
      ref.invalidate(wardrobeCalendarControllerProvider);
      context.pop();
    }
    final warnings = wardrobeLookWarningsMessage(l10n, state.lastWarnings);
    showHToast(
      context,
      ok
          ? (warnings ?? l10n.wardrobeLookSaveSuccess)
          : l10n.wardrobeLookSaveError,
      icon: ok ? Icons.check_circle_rounded : Icons.error_outline_rounded,
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final state = ref.watch(
      wardrobeLookDetailControllerProvider(widget.lookId),
    );

    if (state.status == WardrobeLookDetailStatus.notFound) {
      return Scaffold(
        backgroundColor: Colors.transparent,
        appBar: GlassFormTopBar(title: l10n.wardrobeLookEditTitle),
        body: EmptyStateView(
          icon: Icons.style_outlined,
          title: l10n.wardrobeLookNotFoundTitle,
          actionLabel: l10n.wardrobeLookBackToLooksAction,
          onAction: () => context.go(Routes.wardrobeLooks_),
        ),
      );
    }

    if (state.meta == null &&
        (state.status == WardrobeLookDetailStatus.loading ||
            state.status == WardrobeLookDetailStatus.initial)) {
      return Scaffold(
        backgroundColor: Colors.transparent,
        appBar: GlassFormTopBar(title: l10n.wardrobeLookEditTitle),
        body: LoadingView(
          message: l10n.wardrobeLookEditTitle,
          semanticsLabel: l10n.wardrobeLookEditTitle,
        ),
      );
    }

    if (state.status == WardrobeLookDetailStatus.failure &&
        state.meta == null) {
      return Scaffold(
        backgroundColor: Colors.transparent,
        appBar: GlassFormTopBar(title: l10n.wardrobeLookEditTitle),
        body: ErrorView(
          message: l10n.wardrobeLookDetailLoadError,
          retryLabel: l10n.retry,
          onRetry: () => ref
              .read(
                wardrobeLookDetailControllerProvider(widget.lookId).notifier,
              )
              .retry(),
        ),
      );
    }

    _formController ??= WardrobeLookMetaFormController(
      name: state.meta?.name,
      occasion: state.meta?.occasion,
      season: state.meta?.season,
      weather: state.meta?.weather,
      dressCode: state.meta?.dressCode,
      notes: state.meta?.notes,
      rating: state.meta?.rating,
    );

    return Scaffold(
      backgroundColor: Colors.transparent,
      appBar: GlassFormTopBar(
        title: l10n.wardrobeLookEditTitle,
        showSave: true,
        onSave: _submitting ? null : _submit,
        saveLabel: l10n.save,
      ),
      body: SafeArea(
        child: Align(
          alignment: AlignmentDirectional.topCenter,
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 640),
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(HoomiSpacing.md),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  GlassCard(
                    child: WardrobeLookMetaForm(controller: _formController!),
                  ),
                  const SizedBox(height: HoomiSpacing.lg),
                  HButton(
                    key: const ValueKey('wardrobeLookFormSave'),
                    full: true,
                    icon: Icons.check_rounded,
                    label: l10n.save,
                    loading: _submitting,
                    onPressed: _submitting ? null : _submit,
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
