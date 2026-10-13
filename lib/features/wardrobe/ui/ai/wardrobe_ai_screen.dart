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
import '../../../../core/theme/hoomi_spacing.dart';
import '../../../../core/widgets/empty_state_view.dart';
import '../../../../core/widgets/error_view.dart';
import '../../../../core/widgets/loading_view.dart';
import '../../../../l10n/app_localizations.dart';
import '../../controllers/wardrobe_ai_inbox_controller.dart';
import '../../data/wardrobe_ai_availability_provider.dart';
import '../../data/wardrobe_capabilities_provider.dart';
import '../../models/wardrobe_ai_models.dart';
import '../items/wardrobe_item_format.dart';
import '../transfer/wardrobe_field_labels.dart';
import 'wardrobe_ai_consent_sheet.dart';
import 'wardrobe_ai_labels.dart';
import 'wardrobe_ai_status_chip.dart';

class WardrobeAiScreen extends ConsumerWidget {
  const WardrobeAiScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final capabilities = ref.watch(wardrobeCapabilitiesProvider);
    // WR52: AI settings, suggestions and the audit 403 for members.
    if (!capabilities.canManageAI) {
      return Scaffold(
        appBar: AppBar(title: Text(l10n.wardrobeAiTitle)),
        body: EmptyStateView(
          icon: Icons.lock_outline,
          title: l10n.wardrobeOwnerOnlyTitle,
        ),
      );
    }
    final availability = ref.watch(wardrobeAiAvailabilityProvider);
    final ready = availability.valueOrNull?.providerReady ?? false;
    final canCreate =
        capabilities.canManageAI &&
        ready &&
        (availability.valueOrNull?.generativeEnabled ?? false);

    return DefaultTabController(
      length: 2,
      child: Scaffold(
        appBar: AppBar(
          title: Text(l10n.wardrobeAiTitle),
          // Only shown once the provider is actually ready — a TabBar over
          // an empty-state or error body has nothing to switch between.
          bottom: ready
              ? TabBar(
                  tabs: [
                    Tab(text: l10n.wardrobeAiTabSuggestions),
                    Tab(text: l10n.wardrobeAiTabProposals),
                  ],
                )
              : null,
          actions: [
            if (capabilities.canManageAI)
              IconButton(
                tooltip: l10n.wardrobeAiSettingsTitle,
                icon: const Icon(Icons.tune),
                onPressed: () => context.push(Routes.wardrobeAiSettings_),
              ),
            IconButton(
              tooltip: l10n.wardrobeAiAuditAction,
              icon: const Icon(Icons.history),
              onPressed: () => context.push(Routes.wardrobeAiAudit_),
            ),
          ],
        ),
        body: availability.when(
          loading: () => const LoadingView(),
          error: (_, _) => ErrorView(
            message: l10n.wardrobeAiUnavailable,
            onRetry: () => ref.invalidate(wardrobeAiAvailabilityProvider),
          ),
          data: (data) {
            if (!data.providerReady) {
              return EmptyStateView(
                icon: Icons.smart_toy_outlined,
                title: l10n.wardrobeAiNotConfiguredTitle,
                subtitle: l10n.wardrobeAiNotConfiguredBody,
                action: capabilities.canManageAI
                    ? FilledButton(
                        onPressed: () =>
                            context.push(Routes.wardrobeAiSettings_),
                        child: Text(l10n.wardrobeAiOpenSettings),
                      )
                    : null,
              );
            }
            return const _WardrobeAiInboxBody();
          },
        ),
        floatingActionButton: canCreate
            ? FloatingActionButton(
                tooltip: l10n.wardrobeAiNewSuggestionTitle,
                onPressed: () => _openCreateSuggestion(
                  context,
                  ref,
                  availability.requireValue,
                ),
                child: const Icon(Icons.auto_awesome),
              )
            : null,
      ),
    );
  }

  Future<void> _openCreateSuggestion(
    BuildContext context,
    WidgetRef ref,
    WardrobeAiAvailability availability,
  ) async {
    final l10n = AppLocalizations.of(context)!;
    final picked = await showModalBottomSheet<(String, String)>(
      context: context,
      isScrollControlled: true,
      showDragHandle: true,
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
    ScaffoldMessenger.of(
      context,
    ).showSnackBar(SnackBar(content: Text(message)));
  }
}

/// Runs an accept/reject/undo and reports the outcome in a snackbar.
Future<void> _runAction(
  BuildContext context,
  Future<WardrobeAiActionResult> Function() action, {
  required String successMessage,
}) async {
  final l10n = AppLocalizations.of(context)!;
  final messenger = ScaffoldMessenger.of(context);
  final result = await action();
  final message = switch (result) {
    WardrobeAiActionResult.success => successMessage,
    WardrobeAiActionResult.conflict => l10n.wardrobeAiActionConflict,
    WardrobeAiActionResult.cannotApply =>
      l10n.wardrobeAiSuggestionApplyUnavailable,
    WardrobeAiActionResult.failed => l10n.wardrobeAiActionFailed,
  };
  messenger.showSnackBar(SnackBar(content: Text(message)));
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
    return SafeArea(
      child: SingleChildScrollView(
        padding: EdgeInsetsDirectional.fromSTEB(
          HoomiSpacing.md,
          0,
          HoomiSpacing.md,
          MediaQuery.viewInsetsOf(context).bottom + HoomiSpacing.md,
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(
              l10n.wardrobeAiNewSuggestionTitle,
              style: Theme.of(context).textTheme.titleMedium,
            ),
            const SizedBox(height: HoomiSpacing.md),
            DropdownButtonFormField<String>(
              initialValue: _kind,
              isExpanded: true,
              items: [
                for (final kind in kWardrobeSuggestionKinds)
                  DropdownMenuItem(
                    value: kind,
                    child: Text(
                      wardrobeAiSuggestionKindLabel(l10n, kind),
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
              ],
              onChanged: (v) => setState(() => _kind = v ?? _kind),
              decoration: InputDecoration(labelText: l10n.wardrobeAiKindLabel),
            ),
            const SizedBox(height: HoomiSpacing.sm),
            TextField(
              controller: _hintCtrl,
              minLines: 1,
              maxLines: 3,
              maxLength: 500,
              textInputAction: TextInputAction.done,
              decoration: InputDecoration(labelText: l10n.wardrobeAiHintLabel),
            ),
            const SizedBox(height: HoomiSpacing.sm),
            FilledButton(
              onPressed: () =>
                  Navigator.of(context).pop((_kind, _hintCtrl.text.trim())),
              child: Text(l10n.wardrobeAiContinueAction),
            ),
          ],
        ),
      ),
    );
  }
}

class _WardrobeAiInboxBody extends ConsumerWidget {
  const _WardrobeAiInboxBody();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final state = ref.watch(wardrobeAiInboxControllerProvider);
    final canManage = ref.watch(wardrobeCapabilitiesProvider).canManageAI;
    final notifier = ref.read(wardrobeAiInboxControllerProvider.notifier);

    if (state.loading && state.suggestions.isEmpty && state.proposals.isEmpty) {
      return const LoadingView();
    }
    if (state.error != null &&
        state.suggestions.isEmpty &&
        state.proposals.isEmpty) {
      return ErrorView(
        message: l10n.wardrobeAiInboxLoadError,
        onRetry: notifier.load,
      );
    }

    Widget list({
      required int count,
      required IconData emptyIcon,
      required String emptyTitle,
      required Widget Function(BuildContext, int) builder,
    }) {
      return RefreshIndicator(
        onRefresh: notifier.load,
        child: LayoutBuilder(
          builder: (context, constraints) {
            if (count == 0) {
              // Scrollable so pull-to-refresh still works when empty.
              return ListView(
                physics: const AlwaysScrollableScrollPhysics(),
                children: [
                  SizedBox(
                    height: constraints.maxHeight,
                    child: EmptyStateView(icon: emptyIcon, title: emptyTitle),
                  ),
                ],
              );
            }
            return ListView.separated(
              physics: const AlwaysScrollableScrollPhysics(),
              padding: wardrobeAiListPadding(constraints.maxWidth),
              itemCount: count,
              separatorBuilder: (_, _) =>
                  const SizedBox(height: HoomiSpacing.sm),
              itemBuilder: builder,
            );
          },
        ),
      );
    }

    return TabBarView(
      children: [
        list(
          count: state.suggestions.length,
          emptyIcon: Icons.auto_awesome_outlined,
          emptyTitle: l10n.wardrobeAiSuggestionsEmpty,
          builder: (context, index) {
            final suggestion = state.suggestions[index];
            return _SuggestionCard(
              suggestion: suggestion,
              canManage: canManage,
              busy: state.mutatingIds.contains(suggestion.id),
            );
          },
        ),
        list(
          count: state.proposals.length,
          emptyIcon: Icons.photo_camera_back_outlined,
          emptyTitle: l10n.wardrobeAiProposalsEmpty,
          builder: (context, index) {
            final proposal = state.proposals[index];
            return _ProposalCard(
              proposal: proposal,
              canManage: canManage,
              busy: state.mutatingIds.contains(proposal.id),
            );
          },
        ),
      ],
    );
  }
}

/// Reject/accept (or undo) buttons under a card. [OverflowBar] wraps the
/// buttons onto their own lines on narrow screens / large text instead of
/// squeezing their labels.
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
          padding: EdgeInsets.all(HoomiSpacing.sm),
          child: SizedBox.square(
            dimension: 24,
            child: CircularProgressIndicator(strokeWidth: 2),
          ),
        ),
      );
    }
    return OverflowBar(
      alignment: MainAxisAlignment.end,
      spacing: HoomiSpacing.sm,
      overflowAlignment: OverflowBarAlignment.end,
      children: [
        if (onUndo != null)
          TextButton.icon(
            onPressed: onUndo,
            icon: const Icon(Icons.undo),
            label: Text(l10n.wardrobeAiUndo),
          ),
        if (onReject != null)
          OutlinedButton.icon(
            onPressed: onReject,
            icon: const Icon(Icons.close),
            label: Text(l10n.wardrobeAiReject),
          ),
        if (onAccept != null)
          FilledButton.icon(
            onPressed: onAccept,
            icon: const Icon(Icons.check),
            label: Text(l10n.wardrobeAiAccept),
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
    final theme = Theme.of(context);
    final pending = suggestion.status == 'pending';
    final waiting =
        suggestion.reasoning.isEmpty ||
        suggestion.reasoning == kWardrobeAiPendingRunnerReasoning;
    final notifier = ref.read(wardrobeAiInboxControllerProvider.notifier);

    return Card(
      margin: EdgeInsets.zero,
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: () => _openDetail(context, ref),
        child: Padding(
          padding: const EdgeInsets.all(HoomiSpacing.md),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(
                    child: Text(
                      wardrobeAiSuggestionKindLabel(l10n, suggestion.kind),
                      style: theme.textTheme.titleMedium,
                    ),
                  ),
                  const SizedBox(width: HoomiSpacing.sm),
                  Flexible(
                    child: WardrobeAiStatusChip(status: suggestion.status),
                  ),
                ],
              ),
              const SizedBox(height: HoomiSpacing.xs),
              Text(
                waiting
                    ? l10n.wardrobeAiSuggestionWaiting
                    : suggestion.reasoning,
                maxLines: 3,
                overflow: TextOverflow.ellipsis,
                style: theme.textTheme.bodyMedium?.copyWith(
                  color: waiting ? theme.colorScheme.onSurfaceVariant : null,
                  fontStyle: waiting ? FontStyle.italic : null,
                ),
              ),
              const SizedBox(height: HoomiSpacing.xs),
              Text(
                l10n.wardrobeAiCreatedOn(
                  _formatDateTime(context, suggestion.createdAt),
                ),
                style: theme.textTheme.bodySmall?.copyWith(
                  color: theme.colorScheme.onSurfaceVariant,
                ),
              ),
              if (pending && canManage) ...[
                const SizedBox(height: HoomiSpacing.sm),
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
        ),
      ),
    );
  }

  void _openDetail(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final locale = Localizations.localeOf(context).toString();
    final waiting =
        suggestion.reasoning.isEmpty ||
        suggestion.reasoning == kWardrobeAiPendingRunnerReasoning;
    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      showDragHandle: true,
      builder: (sheetContext) {
        final theme = Theme.of(sheetContext);
        return SafeArea(
          child: SingleChildScrollView(
            padding: const EdgeInsetsDirectional.fromSTEB(
              HoomiSpacing.md,
              0,
              HoomiSpacing.md,
              HoomiSpacing.md,
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              mainAxisSize: MainAxisSize.min,
              children: [
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(
                      child: Text(
                        wardrobeAiSuggestionKindLabel(l10n, suggestion.kind),
                        style: theme.textTheme.titleLarge,
                      ),
                    ),
                    const SizedBox(width: HoomiSpacing.sm),
                    Flexible(
                      child: WardrobeAiStatusChip(status: suggestion.status),
                    ),
                  ],
                ),
                const SizedBox(height: HoomiSpacing.sm),
                Text(
                  waiting
                      ? l10n.wardrobeAiSuggestionWaiting
                      : suggestion.reasoning,
                ),
                const SizedBox(height: HoomiSpacing.md),
                Text(
                  l10n.wardrobeAiSuggestionDetailsTitle,
                  style: theme.textTheme.titleSmall,
                ),
                const SizedBox(height: HoomiSpacing.xs),
                if (suggestion.payload.isEmpty)
                  Text(
                    l10n.wardrobeAiSuggestionDetailsEmpty,
                    style: theme.textTheme.bodyMedium?.copyWith(
                      color: theme.colorScheme.onSurfaceVariant,
                    ),
                  )
                else
                  for (final entry in suggestion.payload.entries)
                    Padding(
                      padding: const EdgeInsets.only(bottom: HoomiSpacing.sm),
                      child: MergeSemantics(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              formatWardrobeEnumValue(entry.key),
                              style: theme.textTheme.labelLarge,
                            ),
                            SelectableText(
                              formatWardrobeAiValue(entry.value, '', locale),
                            ),
                          ],
                        ),
                      ),
                    ),
              ],
            ),
          ),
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
    final theme = Theme.of(context);
    final locale = Localizations.localeOf(context).toString();
    final confidence = NumberFormat.percentPattern(
      locale,
    ).format(proposal.confidence);
    final notifier = ref.read(wardrobeAiInboxControllerProvider.notifier);
    final rationale = proposal.rationale?.trim() ?? '';

    return Card(
      margin: EdgeInsets.zero,
      child: Padding(
        padding: const EdgeInsets.all(HoomiSpacing.md),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  child: Text(
                    wardrobeFieldKeyLabel(l10n, proposal.fieldKey),
                    style: theme.textTheme.labelLarge?.copyWith(
                      color: theme.colorScheme.onSurfaceVariant,
                    ),
                  ),
                ),
                const SizedBox(width: HoomiSpacing.sm),
                Flexible(child: WardrobeAiStatusChip(status: proposal.status)),
              ],
            ),
            const SizedBox(height: HoomiSpacing.xs),
            Text(
              formatWardrobeAiValue(proposal.value, proposal.fieldKey, locale),
              style: theme.textTheme.titleMedium,
            ),
            const SizedBox(height: HoomiSpacing.xs),
            Text(
              '${wardrobeAiProposalSourceLabel(l10n, proposal.source)} · '
              '${l10n.wardrobeAiProposalConfidence(confidence)}',
              style: theme.textTheme.bodySmall?.copyWith(
                color: theme.colorScheme.onSurfaceVariant,
              ),
            ),
            if (rationale.isNotEmpty) ...[
              const SizedBox(height: HoomiSpacing.xs),
              Text(rationale, style: theme.textTheme.bodyMedium),
            ],
            if (canManage &&
                (proposal.status == 'pending' ||
                    proposal.status == 'rejected')) ...[
              const SizedBox(height: HoomiSpacing.sm),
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
      ),
    );
  }
}
