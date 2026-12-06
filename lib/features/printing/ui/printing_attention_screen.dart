import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/theme/hoomi_glass.dart';
import '../../../core/widgets/empty_state_view.dart';
import '../../../core/widgets/error_view.dart';
import '../../../core/widgets/glass/glass.dart';
import '../../../core/widgets/loading_view.dart';
import '../../../l10n/app_localizations.dart';
import '../../_shared/module_definitions.dart';
import '../../shell/widgets/glass_top_bar.dart';
import '../data/printing_attention_controller.dart';
import '../data/printing_repository.dart';
import '../data/printing_spool_detail_controller.dart';
import '../data/printing_spools_controller.dart';
import '../models/printing_models.dart';
import 'widgets/printing_spool_picker_sheet.dart';

/// "Needs attention": usage the server could not charge to a spool, and
/// auto-charged prints it flagged for a second look. Each row has its actions;
/// every action refetches both lists and the spool numbers.
class PrintingAttentionScreen extends ConsumerStatefulWidget {
  const PrintingAttentionScreen({super.key});

  @override
  ConsumerState<PrintingAttentionScreen> createState() =>
      _PrintingAttentionScreenState();
}

class _PrintingAttentionScreenState
    extends ConsumerState<PrintingAttentionScreen> {
  /// Ids (pending entry or job) with an action in flight.
  final Set<String> _busy = <String>{};

  Future<void> _run(
    String id,
    Future<void> Function(PrintingRepository repo) action,
    String successMessage, {
    Iterable<String> touchedSpoolIds = const [],
  }) async {
    final l10n = AppLocalizations.of(context)!;
    setState(() => _busy.add(id));
    try {
      await action(ref.read(printingRepositoryProvider));
      if (!mounted) return;
      showHToast(context, successMessage);
      _refreshSpoolNumbers(touchedSpoolIds);
    } catch (_) {
      if (!mounted) return;
      showHToast(
        context,
        l10n.printingAttentionActionError,
        icon: Icons.error_outline_rounded,
      );
    } finally {
      // Success or not, show what the server holds now.
      ref.invalidate(printingAttentionProvider);
      if (mounted) setState(() => _busy.remove(id));
    }
  }

  /// Charging or moving usage changes spool weights: refresh the list in
  /// place (keeps its filters) and any open detail screen.
  void _refreshSpoolNumbers(Iterable<String> spoolIds) {
    if (ref.exists(printingSpoolsControllerProvider)) {
      unawaited(ref.read(printingSpoolsControllerProvider.notifier).load());
    }
    for (final id in spoolIds.where((s) => s.isNotEmpty)) {
      final detail = printingSpoolDetailControllerProvider(id);
      if (ref.exists(detail)) unawaited(ref.read(detail.notifier).refresh());
    }
  }

  Future<void> _assign(PendingUsage usage) async {
    final l10n = AppLocalizations.of(context)!;
    final choice = await showPrintingSpoolPickerSheet(context, ref);
    final spool = choice?.spool;
    if (spool == null || !mounted) return;
    await _run(
      usage.id,
      (repo) => repo.assignPendingUsage(usage.id, spool.id),
      l10n.printingAttentionAssigned,
      touchedSpoolIds: [spool.id],
    );
  }

  Future<void> _dismiss(PendingUsage usage) {
    final l10n = AppLocalizations.of(context)!;
    return _run(
      usage.id,
      (repo) => repo.dismissPendingUsage(usage.id),
      l10n.printingAttentionDismissed,
    );
  }

  Future<void> _confirm(PrintJobOut job) {
    final l10n = AppLocalizations.of(context)!;
    return _run(
      job.id,
      (repo) => repo.confirmJob(job.id),
      l10n.printingAttentionConfirmed,
    );
  }

  Future<void> _move(PrintJobOut job) async {
    final l10n = AppLocalizations.of(context)!;
    final choice = await showPrintingSpoolPickerSheet(
      context,
      ref,
      currentId: job.spoolId.isEmpty ? null : job.spoolId,
    );
    final spool = choice?.spool;
    if (spool == null || !mounted) return;
    await _run(
      job.id,
      (repo) => repo.reassignJob(job.id, spool.id),
      l10n.printingAttentionMoved,
      touchedSpoolIds: [spool.id, job.spoolId],
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final attention = ref.watch(printingAttentionProvider);

    Future<void> refresh() async {
      ref.invalidate(printingAttentionProvider);
      try {
        await ref.read(printingAttentionProvider.future);
      } catch (_) {
        // The error state below already tells the user.
      }
    }

    return Scaffold(
      backgroundColor: Colors.transparent,
      body: GlassScreen(
        top: shellTopBar(context),
        onRefresh: refresh,
        children: [
          BigTitle(
            title: l10n.printingAttentionTitle,
            module: HoomiModule.printing,
          ),
          ...attention.when(
            loading: () => [
              SizedBox(
                height: 320,
                child: LoadingView(message: l10n.printingAttentionLoading),
              ),
            ],
            error: (_, _) => [
              ErrorView(
                message: l10n.printingAttentionLoadError,
                retryLabel: l10n.retry,
                onRetry: refresh,
              ),
            ],
            data: (data) => data.isEmpty
                ? [
                    EmptyStateView(
                      icon: Icons.task_alt_rounded,
                      title: l10n.printingAttentionEmptyTitle,
                      subtitle: l10n.printingAttentionEmptyBody,
                    ),
                  ]
                : [
                    if (data.pending.isNotEmpty)
                      ..._pendingSection(context, l10n, data.pending),
                    if (data.review.isNotEmpty)
                      ..._reviewSection(context, l10n, data.review),
                  ],
          ),
        ],
      ),
    );
  }

  List<Widget> _pendingSection(
    BuildContext context,
    AppLocalizations l10n,
    List<PendingUsage> pending,
  ) {
    return [
      SecTitle(title: l10n.printingAttentionPendingHeading),
      _hint(context, l10n.printingAttentionPendingHint),
      for (final u in pending)
        _ItemCard(
          title: l10n.printingAttentionPendingLine(
            u.name.isEmpty ? l10n.printingJobUntitled : u.name,
            u.printerName,
            printingPendingUsageAmount(l10n, u),
          ),
          busy: _busy.contains(u.id),
          actions: [
            HButton(
              small: true,
              icon: Icons.inbox_outlined,
              label: l10n.printingAttentionAssign,
              onPressed: _busy.contains(u.id) ? null : () => _assign(u),
            ),
            HButton.glass(
              small: true,
              label: l10n.printingAttentionDismiss,
              onPressed: _busy.contains(u.id) ? null : () => _dismiss(u),
            ),
          ],
        ),
    ];
  }

  List<Widget> _reviewSection(
    BuildContext context,
    AppLocalizations l10n,
    List<PrintJobOut> review,
  ) {
    return [
      SecTitle(title: l10n.printingAttentionReviewHeading),
      _hint(context, l10n.printingAttentionReviewHint),
      for (final j in review)
        _ItemCard(
          title: l10n.printingAttentionReviewLine(
            j.name.isEmpty ? l10n.printingJobUntitled : j.name,
            _oneDecimal(j.weightUsed),
          ),
          // Free text from the server: display only.
          subtitle: j.reviewReason,
          busy: _busy.contains(j.id),
          actions: [
            HButton(
              small: true,
              icon: Icons.check_rounded,
              label: l10n.printingAttentionConfirm,
              onPressed: _busy.contains(j.id) ? null : () => _confirm(j),
            ),
            HButton.glass(
              small: true,
              icon: Icons.swap_horiz_rounded,
              label: l10n.printingAttentionMove,
              onPressed: _busy.contains(j.id) ? null : () => _move(j),
            ),
          ],
        ),
    ];
  }

  Widget _hint(BuildContext context, String text) => Padding(
    padding: const EdgeInsetsDirectional.fromSTEB(4, 0, 4, 10),
    child: Text(text, style: hText(context, 13, color: context.glass.inkMuted)),
  );
}

String _oneDecimal(double v) =>
    (v * 10).round() % 10 == 0 ? v.round().toString() : v.toStringAsFixed(1);

/// "n g" when the printer gave grams, else "n ml of resin", else "n mm of
/// filament". The server converts on assign; the client never does.
String printingPendingUsageAmount(AppLocalizations l10n, PendingUsage u) {
  if (u.weightG > 0) {
    return l10n.printingAttentionAmountG(_oneDecimal(u.weightG));
  }
  if (u.volumeMl > 0) {
    return l10n.printingAttentionAmountMl(_oneDecimal(u.volumeMl));
  }
  return l10n.printingAttentionAmountMm(u.lengthMm.round().toString());
}

class _ItemCard extends StatelessWidget {
  const _ItemCard({
    required this.title,
    required this.actions,
    required this.busy,
    this.subtitle,
  });

  final String title;
  final String? subtitle;
  final List<Widget> actions;
  final bool busy;

  @override
  Widget build(BuildContext context) {
    final g = context.glass;
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: GlassCard(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(title, style: hText(context, 15, weight: FontWeight.w700)),
            if (subtitle != null && subtitle!.isNotEmpty) ...[
              const SizedBox(height: 4),
              Text(subtitle!, style: hText(context, 13, color: g.inkMuted)),
            ],
            const SizedBox(height: 12),
            if (busy)
              const LinearProgressIndicator()
            else
              Wrap(spacing: 8, runSpacing: 8, children: actions),
          ],
        ),
      ),
    );
  }
}
