// `/wardrobe/looks/:id/edit` — meta-only edit form (name/occasion/season/
// weather/dress_code/notes/rating). Item membership is edited from the
// look detail screen, never here — the request this screen builds never
// includes an `items` field, so an omitted/null `items` leaves the
// existing item set untouched server-side (see looks.md).

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/theme/hoomi_spacing.dart';
import '../../../../core/widgets/error_view.dart';
import '../../../../core/widgets/loading_view.dart';
import '../../../../l10n/app_localizations.dart';
import '../../controllers/wardrobe_look_detail_controller.dart';
import '../../models/wardrobe_planning_models.dart';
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

  Future<void> _submit() async {
    final controller = _formController;
    if (controller == null || !controller.isValid) return;
    setState(() => _submitting = true);
    final ok = await ref
        .read(wardrobeLookDetailControllerProvider(widget.lookId).notifier)
        .updateMeta(
          WardrobeLookWriteRequest(
            name: controller.nameController.text.trim(),
            occasion: controller.occasion.value,
            season: controller.season.value,
            weather: controller.weather.value,
            dressCode: controller.dressCode.value,
            notes: controller.notesController.text.trim().isEmpty
                ? null
                : controller.notesController.text.trim(),
            rating: controller.rating.value == 0
                ? null
                : controller.rating.value,
          ),
        );
    if (!mounted) return;
    setState(() => _submitting = false);
    final l10n = AppLocalizations.of(context)!;
    if (ok) {
      context.pop();
    }
    ScaffoldMessenger.of(context)
      ..clearSnackBars()
      ..showSnackBar(
        SnackBar(
          content: Text(
            ok ? l10n.wardrobeLookSaveSuccess : l10n.wardrobeLookSaveError,
          ),
        ),
      );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final state = ref.watch(
      wardrobeLookDetailControllerProvider(widget.lookId),
    );

    if (state.status == WardrobeLookDetailStatus.loading &&
        state.meta == null) {
      return Scaffold(
        appBar: AppBar(title: Text(l10n.wardrobeLookEditTitle)),
        body: LoadingView(
          message: l10n.wardrobeLookEditTitle,
          semanticsLabel: l10n.wardrobeLookEditTitle,
        ),
      );
    }

    if (state.status == WardrobeLookDetailStatus.failure &&
        state.meta == null) {
      return Scaffold(
        appBar: AppBar(title: Text(l10n.wardrobeLookEditTitle)),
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

    final blocks = state.saveBlocks;

    return Scaffold(
      appBar: AppBar(title: Text(l10n.wardrobeLookEditTitle)),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(HoomiSpacing.md),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              if (blocks != null && blocks.isNotEmpty)
                Card(
                  color: Theme.of(context).colorScheme.errorContainer,
                  child: Padding(
                    padding: const EdgeInsets.all(HoomiSpacing.md),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          l10n.wardrobeLookBlockedTitle,
                          style: Theme.of(context).textTheme.titleSmall
                              ?.copyWith(fontWeight: FontWeight.w700),
                        ),
                        for (final block in blocks)
                          Padding(
                            padding: const EdgeInsets.only(top: 4),
                            child: Text(
                              block.explanation ?? block.subjectSummary ?? '',
                            ),
                          ),
                      ],
                    ),
                  ),
                ),
              if (blocks != null && blocks.isNotEmpty)
                const SizedBox(height: HoomiSpacing.md),
              WardrobeLookMetaForm(controller: _formController!),
              const SizedBox(height: HoomiSpacing.lg),
              FilledButton(
                onPressed: _submitting ? null : _submit,
                child: _submitting
                    ? const SizedBox(
                        width: 20,
                        height: 20,
                        child: CircularProgressIndicator(strokeWidth: 2),
                      )
                    : Text(l10n.save),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
