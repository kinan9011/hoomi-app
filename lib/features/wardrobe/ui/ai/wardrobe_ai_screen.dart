// `/wardrobe/ai` (Wave 7) — suggestions + photo-proposal inbox. Any member
// can read (ai.md); accept/reject/undo/create are owner-only, gated by
// `canManageAI`. The whole surface is hidden behind
// `wardrobeAiAvailabilityProvider.providerReady` at the call site that
// links here (tools menu) — this screen itself still renders an honest
// "not configured" state if reached directly (e.g. a stale bookmark),
// rather than crashing or showing an empty list with no explanation.

import 'dart:convert';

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
import 'wardrobe_ai_consent_sheet.dart';

const _suggestionKinds = [
  'outfit_idea',
  'gap_analysis',
  'resale_copy',
  'packing_list',
  'capsule_wardrobe',
];

class WardrobeAiScreen extends ConsumerWidget {
  const WardrobeAiScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final availability = ref.watch(wardrobeAiAvailabilityProvider);
    final capabilities = ref.watch(wardrobeCapabilitiesProvider);
    final ready = availability.valueOrNull?.providerReady ?? false;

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
        floatingActionButton: availability.maybeWhen(
          data: (data) =>
              capabilities.canManageAI && data.providerReady && data.generativeEnabled
              ? FloatingActionButton(
                  onPressed: () => _openCreateSuggestion(context, ref, data),
                  child: const Icon(Icons.auto_awesome),
                )
              : null,
          orElse: () => null,
        ),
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
      builder: (_) => _NewSuggestionSheet(l10n: l10n),
    );
    if (picked == null || !context.mounted) return;

    final consented = await showWardrobeAiConsentSheet(
      context,
      providerLabel: availability.settings?.model ?? '',
      dataPoints: [
        l10n.wardrobeAiConsentSuggestionItems,
        l10n.wardrobeAiConsentSuggestionMeasurementsWithheld,
      ],
    );
    if (!consented || !context.mounted) return;

    final ok = await ref
        .read(wardrobeAiInboxControllerProvider.notifier)
        .createSuggestion(kind: picked.$1, hint: picked.$2.isEmpty ? null : picked.$2);
    if (!context.mounted) return;
    final error = ref.read(wardrobeAiInboxControllerProvider).createError;
    ref.read(wardrobeAiInboxControllerProvider.notifier).clearCreateFeedback();
    final message = ok
        ? l10n.wardrobeAiSuggestionRequested
        : _createErrorMessage(error, l10n);
    ScaffoldMessenger.of(
      context,
    ).showSnackBar(SnackBar(content: Text(message)));
  }

  String _createErrorMessage(Object? error, AppLocalizations l10n) {
    final code = _statusCode(error);
    if (code == 409) return l10n.wardrobeAiSuggestionDisabledByHost;
    if (code == 422) return l10n.wardrobeAiSuggestionAlreadyRequested;
    return l10n.wardrobeAiSuggestionCreateError;
  }
}

int? _statusCode(Object? error) {
  // Repository maps status codes to AppException subtypes; distinguish by
  // the exception's runtime type name to avoid importing every subtype
  // just for a switch that would otherwise duplicate ApiErrorMapper.
  final typeName = error?.runtimeType.toString();
  if (typeName == 'ConflictException') return 409;
  if (typeName == 'ValidationException') return 422;
  return null;
}

class _NewSuggestionSheet extends StatefulWidget {
  const _NewSuggestionSheet({required this.l10n});
  final AppLocalizations l10n;

  @override
  State<_NewSuggestionSheet> createState() => _NewSuggestionSheetState();
}

class _NewSuggestionSheetState extends State<_NewSuggestionSheet> {
  String _kind = _suggestionKinds.first;
  final _hintCtrl = TextEditingController();

  @override
  void dispose() {
    _hintCtrl.dispose();
    super.dispose();
  }

  String _kindLabel(String kind) => switch (kind) {
    'outfit_idea' => widget.l10n.wardrobeAiKindOutfitIdea,
    'gap_analysis' => widget.l10n.wardrobeAiKindGapAnalysis,
    'resale_copy' => widget.l10n.wardrobeAiKindResaleCopy,
    'packing_list' => widget.l10n.wardrobeAiKindPackingList,
    'capsule_wardrobe' => widget.l10n.wardrobeAiKindCapsuleWardrobe,
    _ => kind,
  };

  @override
  Widget build(BuildContext context) {
    final l10n = widget.l10n;
    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.all(HoomiSpacing.md),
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
              items: [
                for (final kind in _suggestionKinds)
                  DropdownMenuItem(value: kind, child: Text(_kindLabel(kind))),
              ],
              onChanged: (v) => setState(() => _kind = v ?? _kind),
              decoration: InputDecoration(label: Text(l10n.wardrobeAiKindLabel)),
            ),
            const SizedBox(height: HoomiSpacing.sm),
            TextField(
              controller: _hintCtrl,
              decoration: InputDecoration(
                labelText: l10n.wardrobeAiHintLabel,
              ),
            ),
            const SizedBox(height: HoomiSpacing.md),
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

class _WardrobeAiInboxBody extends ConsumerStatefulWidget {
  const _WardrobeAiInboxBody();

  @override
  ConsumerState<_WardrobeAiInboxBody> createState() =>
      _WardrobeAiInboxBodyState();
}

class _WardrobeAiInboxBodyState extends ConsumerState<_WardrobeAiInboxBody> {
  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final state = ref.watch(wardrobeAiInboxControllerProvider);
    final canManage = ref.watch(wardrobeCapabilitiesProvider).canManageAI;

    if (state.loading && state.suggestions.isEmpty && state.proposals.isEmpty) {
      return const LoadingView();
    }
    if (state.error != null &&
        state.suggestions.isEmpty &&
        state.proposals.isEmpty) {
      return ErrorView(
        message: l10n.wardrobeAiInboxLoadError,
        onRetry: () =>
            ref.read(wardrobeAiInboxControllerProvider.notifier).load(),
      );
    }

    return TabBarView(
      children: [
        RefreshIndicator(
          onRefresh: () =>
              ref.read(wardrobeAiInboxControllerProvider.notifier).load(),
          child: state.suggestions.isEmpty
              ? EmptyStateView(
                  icon: Icons.auto_awesome_outlined,
                  title: l10n.wardrobeAiSuggestionsEmpty,
                )
              : ListView.builder(
                  physics: const AlwaysScrollableScrollPhysics(),
                  itemCount: state.suggestions.length,
                  itemBuilder: (context, index) => _SuggestionTile(
                    suggestion: state.suggestions[index],
                    canManage: canManage,
                    busy: state.mutatingIds.contains(state.suggestions[index].id),
                  ),
                ),
        ),
        RefreshIndicator(
          onRefresh: () =>
              ref.read(wardrobeAiInboxControllerProvider.notifier).load(),
          child: state.proposals.isEmpty
              ? EmptyStateView(
                  icon: Icons.photo_camera_back_outlined,
                  title: l10n.wardrobeAiProposalsEmpty,
                )
              : ListView.builder(
                  physics: const AlwaysScrollableScrollPhysics(),
                  itemCount: state.proposals.length,
                  itemBuilder: (context, index) => _ProposalTile(
                    proposal: state.proposals[index],
                    canManage: canManage,
                    busy: state.mutatingIds.contains(state.proposals[index].id),
                  ),
                ),
        ),
      ],
    );
  }
}

class _SuggestionTile extends ConsumerWidget {
  const _SuggestionTile({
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
    final pending = suggestion.status == 'pending';
    return ListTile(
      title: Text(suggestion.kind),
      subtitle: Text(
        suggestion.reasoning.isEmpty ? suggestion.status : suggestion.reasoning,
        maxLines: 2,
        overflow: TextOverflow.ellipsis,
      ),
      trailing: pending && canManage
          ? busy
              ? const SizedBox(
                  width: 20,
                  height: 20,
                  child: CircularProgressIndicator(strokeWidth: 2),
                )
              : Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    IconButton(
                      tooltip: l10n.wardrobeAiReject,
                      icon: const Icon(Icons.close),
                      onPressed: () => ref
                          .read(wardrobeAiInboxControllerProvider.notifier)
                          .rejectSuggestion(suggestion.id),
                    ),
                    IconButton(
                      tooltip: l10n.wardrobeAiAccept,
                      icon: const Icon(Icons.check),
                      onPressed: () => ref
                          .read(wardrobeAiInboxControllerProvider.notifier)
                          .acceptSuggestion(suggestion.id),
                    ),
                  ],
                )
          : Chip(label: Text(suggestion.status)),
      onTap: () => _openDetail(context),
    );
  }

  void _openDetail(BuildContext context) {
    const encoder = JsonEncoder.withIndent('  ');
    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      builder: (_) => SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(HoomiSpacing.md),
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  suggestion.kind,
                  style: Theme.of(context).textTheme.titleMedium,
                ),
                const SizedBox(height: HoomiSpacing.sm),
                Text(suggestion.reasoning),
                const SizedBox(height: HoomiSpacing.sm),
                SelectableText(encoder.convert(suggestion.payload)),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _ProposalTile extends ConsumerWidget {
  const _ProposalTile({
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
    final locale = Localizations.localeOf(context).toString();
    final confidence = NumberFormat.percentPattern(
      locale,
    ).format(proposal.confidence);
    return ListTile(
      title: Text('${proposal.fieldKey}: ${proposal.value}'),
      subtitle: Text('$confidence · ${proposal.status}'),
      trailing: busy
          ? const SizedBox(
              width: 20,
              height: 20,
              child: CircularProgressIndicator(strokeWidth: 2),
            )
          : !canManage
              ? null
              : proposal.status == 'pending'
                  ? Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        IconButton(
                          tooltip: l10n.wardrobeAiReject,
                          icon: const Icon(Icons.close),
                          onPressed: () => ref
                              .read(wardrobeAiInboxControllerProvider.notifier)
                              .rejectProposal(proposal.id),
                        ),
                        IconButton(
                          tooltip: l10n.wardrobeAiAccept,
                          icon: const Icon(Icons.check),
                          onPressed: () => ref
                              .read(wardrobeAiInboxControllerProvider.notifier)
                              .acceptProposal(proposal.id),
                        ),
                      ],
                    )
                  : proposal.status == 'rejected'
                      ? TextButton(
                          onPressed: () => ref
                              .read(wardrobeAiInboxControllerProvider.notifier)
                              .undoProposal(proposal.id),
                          child: Text(l10n.wardrobeAiUndo),
                        )
                      : null,
    );
  }
}
