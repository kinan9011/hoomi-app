// `/wardrobe/ai` (Wave 7) — suggestions + photo-proposal inbox. Owner-only
// (`canManageAI`): members get 403 on the settings, suggestion list and
// audit (WR52), so they see an owner-only state. The screen renders an
// honest "not configured" state when
// the provider is not ready (no AI call is ever made before an owner has
// configured it), and every create goes through the consent sheet first.
//
// Backend enums (kind, status, source, field key) are always shown through
// localized labels (`wardrobe_ai_labels.dart`), never as raw tokens.

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';

import '../../../../core/routing/app_router.dart';
import '../../../../core/theme/hoomi_glass.dart';
import '../../../../core/widgets/empty_state_view.dart';
import '../../../../core/widgets/error_view.dart';
import '../../../../core/widgets/filter_controls.dart';
import '../../../../core/widgets/glass/glass.dart';
import '../../../../core/widgets/loading_view.dart';
import '../../../../l10n/app_localizations.dart';
import '../../../_shared/module_definitions.dart';
import '../../../shell/widgets/glass_top_bar.dart';
import '../../controllers/wardrobe_ai_inbox_controller.dart';
import '../../data/wardrobe_ai_availability_provider.dart';
import '../../data/wardrobe_capabilities_provider.dart';
import '../../models/wardrobe_ai_models.dart';
import '../items/wardrobe_item_format.dart';
import '../transfer/wardrobe_field_labels.dart';
import 'wardrobe_ai_consent_sheet.dart';
import 'wardrobe_ai_labels.dart';
import 'wardrobe_ai_report_sheet.dart';
import 'wardrobe_ai_status_chip.dart';

class WardrobeAiScreen extends ConsumerStatefulWidget {
  const WardrobeAiScreen({super.key});

  @override
  ConsumerState<WardrobeAiScreen> createState() => _WardrobeAiScreenState();
}

class _WardrobeAiScreenState extends ConsumerState<WardrobeAiScreen> {
  /// 0 = suggestions, 1 = photo proposals.
  int _tab = 0;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final capabilities = ref.watch(wardrobeCapabilitiesProvider);
    final title = BigTitle(
      title: l10n.wardrobeAiTitle,
      module: HoomiModule.wardrobe,
    );
    // WR52: AI settings, suggestions and the audit 403 for members.
    if (!capabilities.canManageAI) {
      return Scaffold(
        backgroundColor: Colors.transparent,
        body: GlassScreen(
          top: shellTopBar(context),
          children: [
            title,
            EmptyStateView(
              icon: Icons.lock_outline,
              title: l10n.wardrobeOwnerOnlyTitle,
            ),
          ],
        ),
      );
    }
    final availability = ref.watch(wardrobeAiAvailabilityProvider);
    final ready = availability.valueOrNull?.providerReady ?? false;
    final canCreate =
        ready && (availability.valueOrNull?.generativeEnabled ?? false);
    final notifier = ref.read(wardrobeAiInboxControllerProvider.notifier);

    final top = shellTopBar(
      context,
      actions: [
        HIconButton(
          icon: Icons.tune_rounded,
          label: l10n.wardrobeAiSettingsTitle,
          onPressed: () => context.push(Routes.wardrobeAiSettings_),
        ),
        HIconButton(
          icon: Icons.history_rounded,
          label: l10n.wardrobeAiAuditAction,
          onPressed: () => context.push(Routes.wardrobeAiAudit_),
        ),
      ],
    );

    return Scaffold(
      backgroundColor: Colors.transparent,
      floatingActionButton: canCreate
          ? HFab(
              icon: Icons.auto_awesome_rounded,
              label: l10n.wardrobeAiNewSuggestionTitle,
              onPressed: () =>
                  _openCreateSuggestion(context, availability.requireValue),
            )
          : null,
      body: GlassScreen(
        top: top,
        // Only once the provider is ready: refreshing an empty-state or
        // error body has nothing to reload.
        onRefresh: ready ? notifier.load : null,
        children: [
          title,
          ...availability.when(
            loading: () => [const SizedBox(height: 320, child: LoadingView())],
            error: (_, _) => [
              ErrorView(
                message: l10n.wardrobeAiUnavailable,
                onRetry: () => ref.invalidate(wardrobeAiAvailabilityProvider),
              ),
            ],
            data: (data) {
              if (!data.providerReady) {
                return [
                  EmptyStateView(
                    icon: Icons.smart_toy_outlined,
                    title: l10n.wardrobeAiNotConfiguredTitle,
                    subtitle: l10n.wardrobeAiNotConfiguredBody,
                    action: HButton(
                      label: l10n.wardrobeAiOpenSettings,
                      onPressed: () => context.push(Routes.wardrobeAiSettings_),
                    ),
                  ),
                ];
              }
              return [
                Align(
                  alignment: AlignmentDirectional.centerStart,
                  child: HoomiViewToggle<int>(
                    // Two labelled segments do not fit a phone at large
                    // text; the icons keep their labels for screen readers.
                    showLabels:
                        MediaQuery.sizeOf(context).width >= 420 &&
                        MediaQuery.textScalerOf(context).scale(1) < 1.3,
                    selected: _tab,
                    onChanged: (v) => setState(() => _tab = v),
                    options: [
                      HoomiViewOption(
                        value: 0,
                        icon: Icons.auto_awesome_rounded,
                        label: l10n.wardrobeAiTabSuggestions,
                      ),
                      HoomiViewOption(
                        value: 1,
                        icon: Icons.photo_camera_back_outlined,
                        label: l10n.wardrobeAiTabProposals,
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 16),
                ..._inbox(context),
              ];
            },
          ),
        ],
      ),
    );
  }

  List<Widget> _inbox(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final state = ref.watch(wardrobeAiInboxControllerProvider);
    final canManage = ref.watch(wardrobeCapabilitiesProvider).canManageAI;
    final notifier = ref.read(wardrobeAiInboxControllerProvider.notifier);

    if (state.loading && state.suggestions.isEmpty && state.proposals.isEmpty) {
      return [const SizedBox(height: 240, child: LoadingView())];
    }
    if (state.error != null &&
        state.suggestions.isEmpty &&
        state.proposals.isEmpty) {
      return [
        ErrorView(
          message: l10n.wardrobeAiInboxLoadError,
          onRetry: notifier.load,
        ),
      ];
    }

    Widget gap(Widget card) =>
        Padding(padding: const EdgeInsets.only(bottom: 12), child: card);

    if (_tab == 0) {
      if (state.suggestions.isEmpty) {
        return [
          EmptyStateView(
            icon: Icons.auto_awesome_outlined,
            title: l10n.wardrobeAiSuggestionsEmpty,
          ),
        ];
      }
      return [
        for (final suggestion in state.suggestions)
          gap(
            _SuggestionCard(
              suggestion: suggestion,
              canManage: canManage,
              busy: state.mutatingIds.contains(suggestion.id),
            ),
          ),
      ];
    }
    if (state.proposals.isEmpty) {
      return [
        EmptyStateView(
          icon: Icons.photo_camera_back_outlined,
          title: l10n.wardrobeAiProposalsEmpty,
        ),
      ];
    }
    return [
      for (final proposal in state.proposals)
        gap(
          _ProposalCard(
            proposal: proposal,
            canManage: canManage,
            busy: state.mutatingIds.contains(proposal.id),
          ),
        ),
    ];
  }

  Future<void> _openCreateSuggestion(
    BuildContext context,
    WardrobeAiAvailability availability,
  ) async {
    final l10n = AppLocalizations.of(context)!;
    final picked = await showGlassSheet<(String, String)>(
      context,
      title: l10n.wardrobeAiNewSuggestionTitle,
      builder: (_) => const _NewSuggestionSheet(),
    );
    if (picked == null || !context.mounted) return;

    final model = availability.settings?.model.trim() ?? '';
    final consented = await showWardrobeAiConsentSheet(
      context,
      providerLabel: model.isEmpty
          ? l10n.wardrobeAiConsentProviderFallback
          : model,
      dataPoints: [
        l10n.wardrobeAiConsentSuggestionItems,
        l10n.wardrobeAiConsentSuggestionMeasurementsWithheld,
      ],
    );
    if (!consented || !context.mounted) return;

    final failure = await ref
        .read(wardrobeAiInboxControllerProvider.notifier)
        .createSuggestion(
          kind: picked.$1,
          hint: picked.$2.isEmpty ? null : picked.$2,
        );
    if (!context.mounted) return;
    final message = switch (failure) {
      null => l10n.wardrobeAiSuggestionRequested,
      WardrobeAiCreateFailure.disabledByHost =>
        l10n.wardrobeAiSuggestionDisabledByHost,
      WardrobeAiCreateFailure.alreadyRequested =>
        l10n.wardrobeAiSuggestionAlreadyRequested,
      WardrobeAiCreateFailure.other => l10n.wardrobeAiSuggestionCreateError,
    };
    showHToast(
      context,
      message,
      icon: failure == null
          ? Icons.check_circle_rounded
          : Icons.error_outline_rounded,
    );
  }
}

/// Runs an accept/reject/undo and reports the outcome in a toast.
Future<void> _runAction(
  BuildContext context,
  Future<WardrobeAiActionResult> Function() action, {
  required String successMessage,
}) async {
  final l10n = AppLocalizations.of(context)!;
  // The card may be gone after the reload a conflict triggers; the root
  // navigator's context outlives it.
  final toastContext = Navigator.of(context, rootNavigator: true).context;
  final result = await action();
  if (!toastContext.mounted) return;
  final message = switch (result) {
    WardrobeAiActionResult.success => successMessage,
    WardrobeAiActionResult.conflict => l10n.wardrobeAiActionConflict,
    WardrobeAiActionResult.cannotApply =>
      l10n.wardrobeAiSuggestionApplyUnavailable,
    WardrobeAiActionResult.failed => l10n.wardrobeAiActionFailed,
  };
  showHToast(
    toastContext,
    message,
    icon: result == WardrobeAiActionResult.success
        ? Icons.check_circle_rounded
        : Icons.error_outline_rounded,
  );
}

String _formatDateTime(BuildContext context, DateTime value) {
  final locale = Localizations.localeOf(context).toString();
  return DateFormat.yMMMd(locale).add_jm().format(value.toLocal());
}

class _NewSuggestionSheet extends StatefulWidget {
  const _NewSuggestionSheet();

  @override
  State<_NewSuggestionSheet> createState() => _NewSuggestionSheetState();
}

class _NewSuggestionSheetState extends State<_NewSuggestionSheet> {
  String _kind = kWardrobeSuggestionKinds.first;
  final _hintCtrl = TextEditingController();

  @override
  void dispose() {
    _hintCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final g = context.glass;
    final label = hText(context, 14, weight: FontWeight.w700, color: g.inkSoft);
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Padding(
          padding: const EdgeInsetsDirectional.fromSTEB(4, 0, 4, 8),
          child: Text(l10n.wardrobeAiKindLabel, style: label),
        ),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: [
            for (final kind in kWardrobeSuggestionKinds)
              HChip(
                label: wardrobeAiSuggestionKindLabel(l10n, kind),
                selected: kind == _kind,
                onTap: () => setState(() => _kind = kind),
              ),
          ],
        ),
        const SizedBox(height: 18),
        TextField(
          controller: _hintCtrl,
          minLines: 1,
          maxLines: 3,
          maxLength: 500,
          textInputAction: TextInputAction.done,
          decoration: InputDecoration(labelText: l10n.wardrobeAiHintLabel),
        ),
        const SizedBox(height: 12),
        HButton(
          full: true,
          label: l10n.wardrobeAiContinueAction,
          onPressed: () =>
              Navigator.of(context).pop((_kind, _hintCtrl.text.trim())),
        ),
      ],
    );
  }
}

/// Reject/accept (or undo) buttons under a card. [Wrap] puts the buttons on
/// their own lines on narrow screens / large text instead of squeezing their
/// labels.
class _DecisionBar extends StatelessWidget {
  const _DecisionBar({
    required this.busy,
    this.onReject,
    this.onAccept,
    this.onUndo,
  });

  final bool busy;
  final VoidCallback? onReject;
  final VoidCallback? onAccept;
  final VoidCallback? onUndo;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    if (busy) {
      return const Align(
        alignment: AlignmentDirectional.centerEnd,
        child: Padding(
          padding: EdgeInsets.all(8),
          child: SizedBox.square(
            dimension: 24,
            child: CircularProgressIndicator(strokeWidth: 2),
          ),
        ),
      );
    }
    return Wrap(
      alignment: WrapAlignment.end,
      spacing: 8,
      runSpacing: 8,
      children: [
        if (onUndo != null)
          HButton.ghost(
            icon: Icons.undo_rounded,
            label: l10n.wardrobeAiUndo,
            onPressed: onUndo,
          ),
        if (onReject != null)
          HButton.glass(
            icon: Icons.close_rounded,
            label: l10n.wardrobeAiReject,
            onPressed: onReject,
          ),
        if (onAccept != null)
          HButton(
            icon: Icons.check_rounded,
            label: l10n.wardrobeAiAccept,
            onPressed: onAccept,
          ),
      ],
    );
  }
}

class _SuggestionCard extends ConsumerWidget {
  const _SuggestionCard({
    required this.suggestion,
    required this.canManage,
    required this.busy,
  });

  final WardrobeSuggestion suggestion;
  final bool canManage;
  final bool busy;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final g = context.glass;
    final pending = suggestion.status == 'pending';
    final waiting =
        suggestion.reasoning.isEmpty ||
        suggestion.reasoning == kWardrobeAiPendingRunnerReasoning;
    final notifier = ref.read(wardrobeAiInboxControllerProvider.notifier);

    return GlassCard(
      onTap: () => _openDetail(context),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: Text(
                  wardrobeAiSuggestionKindLabel(l10n, suggestion.kind),
                  style: hText(context, 16, weight: FontWeight.w800),
                ),
              ),
              const SizedBox(width: 8),
              Flexible(child: WardrobeAiStatusChip(status: suggestion.status)),
            ],
          ),
          const SizedBox(height: 6),
          Text(
            waiting ? l10n.wardrobeAiSuggestionWaiting : suggestion.reasoning,
            maxLines: 3,
            overflow: TextOverflow.ellipsis,
            style: hText(
              context,
              15,
              color: waiting ? g.inkMuted : g.ink,
            ).copyWith(fontStyle: waiting ? FontStyle.italic : null),
          ),
          const SizedBox(height: 6),
          Row(
            children: [
              Expanded(
                child: Text(
                  l10n.wardrobeAiCreatedOn(
                    _formatDateTime(context, suggestion.createdAt),
                  ),
                  style: hText(context, 13, color: g.inkMuted),
                ),
              ),
              // Nothing to report until the model has produced text.
              if (!waiting)
                HIconButton(
                  icon: Icons.flag_outlined,
                  label: l10n.wardrobeAiReportAction,
                  size: 36,
                  onPressed: () => showWardrobeAiReportSheet(
                    context,
                    kind: 'suggestion',
                    id: suggestion.id,
                    excerpt: suggestion.reasoning,
                  ),
                ),
            ],
          ),
          if (pending && canManage) ...[
            const SizedBox(height: 12),
            _DecisionBar(
              busy: busy,
              onReject: () => _runAction(
                context,
                () => notifier.rejectSuggestion(suggestion.id),
                successMessage: l10n.wardrobeAiSuggestionRejectedToast,
              ),
              onAccept: () => _runAction(
                context,
                () => notifier.acceptSuggestion(suggestion.id),
                successMessage: l10n.wardrobeAiSuggestionAcceptedToast,
              ),
            ),
          ],
        ],
      ),
    );
  }

  void _openDetail(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final locale = Localizations.localeOf(context).toString();
    final waiting =
        suggestion.reasoning.isEmpty ||
        suggestion.reasoning == kWardrobeAiPendingRunnerReasoning;
    showGlassSheet<void>(
      context,
      title: wardrobeAiSuggestionKindLabel(l10n, suggestion.kind),
      builder: (sheetContext) {
        final g = sheetContext.glass;
        return Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          mainAxisSize: MainAxisSize.min,
          children: [
            Align(
              alignment: AlignmentDirectional.centerStart,
              child: WardrobeAiStatusChip(status: suggestion.status),
            ),
            const SizedBox(height: 12),
            Text(
              waiting ? l10n.wardrobeAiSuggestionWaiting : suggestion.reasoning,
              style: hText(sheetContext, 15),
            ),
            SecTitle(title: l10n.wardrobeAiSuggestionDetailsTitle),
            if (suggestion.payload.isEmpty)
              Text(
                l10n.wardrobeAiSuggestionDetailsEmpty,
                style: hText(sheetContext, 15, color: g.inkMuted),
              )
            else
              for (final entry in suggestion.payload.entries)
                Padding(
                  padding: const EdgeInsets.only(bottom: 12),
                  child: MergeSemantics(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          formatWardrobeEnumValue(entry.key),
                          style: hText(
                            sheetContext,
                            13,
                            weight: FontWeight.w700,
                            color: g.inkSoft,
                          ),
                        ),
                        SelectableText(
                          formatWardrobeAiValue(entry.value, '', locale),
                          style: hText(sheetContext, 15),
                        ),
                      ],
                    ),
                  ),
                ),
          ],
        );
      },
    );
  }
}

class _ProposalCard extends ConsumerWidget {
  const _ProposalCard({
    required this.proposal,
    required this.canManage,
    required this.busy,
  });

  final WardrobePerceptionProposal proposal;
  final bool canManage;
  final bool busy;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final g = context.glass;
    final locale = Localizations.localeOf(context).toString();
    final confidence = NumberFormat.percentPattern(
      locale,
    ).format(proposal.confidence);
    final notifier = ref.read(wardrobeAiInboxControllerProvider.notifier);
    final rationale = proposal.rationale?.trim() ?? '';

    return GlassCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: Text(
                  wardrobeFieldKeyLabel(l10n, proposal.fieldKey),
                  style: hText(
                    context,
                    14,
                    weight: FontWeight.w700,
                    color: g.inkSoft,
                  ),
                ),
              ),
              const SizedBox(width: 8),
              Flexible(child: WardrobeAiStatusChip(status: proposal.status)),
            ],
          ),
          const SizedBox(height: 6),
          Text(
            formatWardrobeAiValue(proposal.value, proposal.fieldKey, locale),
            style: hText(context, 17, weight: FontWeight.w800),
          ),
          const SizedBox(height: 4),
          Text(
            '${wardrobeAiProposalSourceLabel(l10n, proposal.source)} · '
            '${l10n.wardrobeAiProposalConfidence(confidence)}',
            style: hText(context, 13, color: g.inkMuted),
          ),
          if (rationale.isNotEmpty) ...[
            const SizedBox(height: 6),
            Text(rationale, style: hText(context, 15)),
          ],
          Align(
            alignment: AlignmentDirectional.centerEnd,
            child: HIconButton(
              icon: Icons.flag_outlined,
              label: l10n.wardrobeAiReportAction,
              size: 36,
              onPressed: () => showWardrobeAiReportSheet(
                context,
                kind: 'proposal',
                id: proposal.id,
                excerpt:
                    '${proposal.fieldKey}: '
                    '${formatWardrobeAiValue(proposal.value, proposal.fieldKey, locale)}'
                    '${rationale.isEmpty ? '' : '\n$rationale'}',
              ),
            ),
          ),
          if (canManage &&
              (proposal.status == 'pending' ||
                  proposal.status == 'rejected')) ...[
            const SizedBox(height: 12),
            _DecisionBar(
              busy: busy,
              onReject: proposal.status == 'pending'
                  ? () => _runAction(
                      context,
                      () => notifier.rejectProposal(proposal.id),
                      successMessage: l10n.wardrobeAiProposalRejectedToast,
                    )
                  : null,
              onAccept: proposal.status == 'pending'
                  ? () => _runAction(
                      context,
                      () => notifier.acceptProposal(proposal.id),
                      successMessage: l10n.wardrobeAiProposalAcceptedToast,
                    )
                  : null,
              onUndo: proposal.status == 'rejected'
                  ? () => _runAction(
                      context,
                      () => notifier.undoProposal(proposal.id),
                      successMessage: l10n.wardrobeAiProposalRestoredToast,
                    )
                  : null,
            ),
          ],
        ],
      ),
    );
  }
}
