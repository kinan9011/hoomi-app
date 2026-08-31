// Wardrobe outfit-rules screen (Phase 4, task 5) — CRUD for the rules that
// gate look saves. Reached from the Looks list app bar via
// `Navigator.push` rather than a manifest route: rules are not given a
// top-level destination since they only make sense in relation to Looks,
// which keeps the route tree lean per the Phase 4 IA guidance.

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/theme/hoomi_colors.dart';
import '../../../../core/theme/hoomi_spacing.dart';
import '../../../../core/widgets/confirm_delete_sheet.dart';
import '../../../../core/widgets/empty_state_view.dart';
import '../../../../core/widgets/error_view.dart';
import '../../../../core/widgets/hoomi_card.dart';
import '../../../../core/widgets/loading_view.dart';
import '../../../../l10n/app_localizations.dart';
import '../../controllers/wardrobe_rules_controller.dart';
import '../../data/wardrobe_capabilities_provider.dart';
import '../../models/wardrobe_planning_models.dart';
import '../items/wardrobe_item_format.dart';

const List<String> _kRuleKinds = [
  'excludes',
  'requires',
  'clashes_with',
  'restricted_to',
];
const List<String> _kSubjectKinds = [
  'item',
  'category',
  'subcategory',
  'colour',
  'season',
  'formality',
  'care_class',
];
const List<String> _kTargetKinds = [
  'item',
  'category',
  'colour',
  'season',
  'formality',
  'care_class',
  'any',
];
const List<String> _kSeverities = ['warning', 'block'];

class WardrobeRulesScreen extends ConsumerWidget {
  const WardrobeRulesScreen({super.key});

  Future<void> _openCreate(BuildContext context, WidgetRef ref) async {
    final l10n = AppLocalizations.of(context)!;
    final request = await showDialog<WardrobeRuleWriteRequest>(
      context: context,
      builder: (_) => _RuleFormDialog(l10n: l10n),
    );
    if (request == null || !context.mounted) return;
    final ok = await ref
        .read(wardrobeRulesControllerProvider.notifier)
        .createRule(request);
    if (!context.mounted) return;
    _snack(
      context,
      ok ? l10n.wardrobeRuleSaveSuccess : l10n.wardrobeRuleSaveError,
    );
  }

  Future<void> _openEdit(
    BuildContext context,
    WidgetRef ref,
    WardrobeRule rule,
  ) async {
    final l10n = AppLocalizations.of(context)!;
    final request = await showDialog<WardrobeRuleWriteRequest>(
      context: context,
      builder: (_) => _RuleFormDialog(l10n: l10n, existing: rule),
    );
    if (request == null || !context.mounted) return;
    final ok = await ref
        .read(wardrobeRulesControllerProvider.notifier)
        .updateRule(rule.id, request);
    if (!context.mounted) return;
    _snack(
      context,
      ok ? l10n.wardrobeRuleSaveSuccess : l10n.wardrobeRuleSaveError,
    );
  }

  Future<void> _confirmDelete(
    BuildContext context,
    WidgetRef ref,
    WardrobeRule rule,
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
        title: l10n.wardrobeRuleDeleteTitle,
        description: l10n.wardrobeRuleDeleteBody,
        destructiveLabel: l10n.delete,
        keepLabel: l10n.cancel,
        onConfirm: () async {
          final ok = await ref
              .read(wardrobeRulesControllerProvider.notifier)
              .deleteRule(rule.id);
          if (!context.mounted) return;
          _snack(
            context,
            ok ? l10n.wardrobeRuleDeleteSuccess : l10n.wardrobeRuleDeleteError,
          );
        },
      ),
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
    final state = ref.watch(wardrobeRulesControllerProvider);
    final controller = ref.read(wardrobeRulesControllerProvider.notifier);
    final capabilities = ref.watch(wardrobeCapabilitiesProvider);
    final theme = Theme.of(context);
    final colors = theme.extension<HoomiColors>()!;

    return Scaffold(
      appBar: AppBar(title: Text(l10n.wardrobeRulesAction)),
      floatingActionButton: capabilities.canManagePlanning
          ? FloatingActionButton(
              tooltip: l10n.wardrobeRuleCreateAction,
              onPressed: () => _openCreate(context, ref),
              child: const Icon(Icons.add),
            )
          : null,
      body: RefreshIndicator(
        onRefresh: controller.refresh,
        child: switch (state.status) {
          WardrobeRulesListStatus.initial ||
          WardrobeRulesListStatus.loading => LoadingView(
            message: l10n.wardrobeRulesAction,
            semanticsLabel: l10n.wardrobeRulesAction,
          ),
          WardrobeRulesListStatus.failure => ErrorView(
            message: l10n.wardrobeRulesLoadError,
            retryLabel: l10n.retry,
            onRetry: controller.retry,
          ),
          WardrobeRulesListStatus.empty => EmptyStateView(
            icon: Icons.rule_outlined,
            title: l10n.wardrobeRulesEmptyTitle,
            subtitle: l10n.wardrobeRulesEmptyBody,
          ),
          WardrobeRulesListStatus.loaded => ListView.separated(
            physics: const AlwaysScrollableScrollPhysics(),
            padding: const EdgeInsets.all(HoomiSpacing.md),
            itemCount: state.rules.length,
            separatorBuilder: (_, _) => const SizedBox(height: HoomiSpacing.sm),
            itemBuilder: (context, index) {
              final rule = state.rules[index];
              final isBusy = state.pendingDeleteIds.contains(rule.id);
              return HoomiCard(
                onTap: capabilities.canManagePlanning
                    ? () => _openEdit(context, ref, rule)
                    : null,
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Icon(
                      rule.severity == 'block'
                          ? Icons.block_outlined
                          : Icons.info_outline,
                      color: rule.severity == 'block'
                          ? colors.danger
                          : colors.warning,
                    ),
                    const SizedBox(width: HoomiSpacing.md),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            l10n.wardrobeRuleSummary(
                              formatWardrobeEnumValue(rule.kind),
                              rule.subjectValue,
                              rule.targetValue,
                            ),
                            style: theme.textTheme.bodyMedium?.copyWith(
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                          Text(
                            rule.reason,
                            style: theme.textTheme.bodySmall?.copyWith(
                              color: colors.inkSoft,
                            ),
                          ),
                          if (!rule.enabled)
                            Text(
                              l10n.wardrobeRuleDisabledBadge,
                              style: theme.textTheme.bodySmall?.copyWith(
                                color: colors.inkSoft,
                                fontStyle: FontStyle.italic,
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
                    else if (capabilities.canManagePlanning)
                      IconButton(
                        icon: const Icon(Icons.delete_outline),
                        tooltip: l10n.wardrobeRuleDeleteAction,
                        onPressed: () => _confirmDelete(context, ref, rule),
                      ),
                  ],
                ),
              );
            },
          ),
        },
      ),
    );
  }
}

class _RuleFormDialog extends StatefulWidget {
  const _RuleFormDialog({required this.l10n, this.existing});

  final AppLocalizations l10n;
  final WardrobeRule? existing;

  @override
  State<_RuleFormDialog> createState() => _RuleFormDialogState();
}

class _RuleFormDialogState extends State<_RuleFormDialog> {
  late String _kind;
  late String _subjectKind;
  late String _targetKind;
  late String _severity;
  late bool _enabled;
  late final TextEditingController _subjectValueController;
  late final TextEditingController _targetValueController;
  late final TextEditingController _reasonController;

  @override
  void initState() {
    super.initState();
    final existing = widget.existing;
    _kind = existing?.kind ?? _kRuleKinds.first;
    _subjectKind = existing?.subjectKind ?? _kSubjectKinds.first;
    _targetKind = existing?.targetKind ?? _kTargetKinds.first;
    _severity = existing?.severity ?? _kSeverities.first;
    _enabled = existing?.enabled ?? true;
    _subjectValueController = TextEditingController(
      text: existing?.subjectValue ?? '',
    );
    _targetValueController = TextEditingController(
      text: existing?.targetValue ?? '',
    );
    _reasonController = TextEditingController(text: existing?.reason ?? '');
  }

  @override
  void dispose() {
    _subjectValueController.dispose();
    _targetValueController.dispose();
    _reasonController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = widget.l10n;
    return AlertDialog(
      title: Text(
        widget.existing == null
            ? l10n.wardrobeRuleCreateAction
            : l10n.wardrobeRuleEditAction,
      ),
      content: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            DropdownButtonFormField<String>(
              initialValue: _kind,
              decoration: InputDecoration(
                labelText: l10n.wardrobeRuleKindLabel,
              ),
              items: [
                for (final kind in _kRuleKinds)
                  DropdownMenuItem(
                    value: kind,
                    child: Text(formatWardrobeEnumValue(kind)),
                  ),
              ],
              onChanged: (v) => setState(() => _kind = v ?? _kind),
            ),
            const SizedBox(height: HoomiSpacing.sm),
            DropdownButtonFormField<String>(
              initialValue: _subjectKind,
              decoration: InputDecoration(
                labelText: l10n.wardrobeRuleSubjectKindLabel,
              ),
              items: [
                for (final kind in _kSubjectKinds)
                  DropdownMenuItem(
                    value: kind,
                    child: Text(formatWardrobeEnumValue(kind)),
                  ),
              ],
              onChanged: (v) =>
                  setState(() => _subjectKind = v ?? _subjectKind),
            ),
            const SizedBox(height: HoomiSpacing.sm),
            TextField(
              controller: _subjectValueController,
              onChanged: (_) => setState(() {}),
              decoration: InputDecoration(
                labelText: l10n.wardrobeRuleSubjectValueLabel,
              ),
            ),
            const SizedBox(height: HoomiSpacing.sm),
            DropdownButtonFormField<String>(
              initialValue: _targetKind,
              decoration: InputDecoration(
                labelText: l10n.wardrobeRuleTargetKindLabel,
              ),
              items: [
                for (final kind in _kTargetKinds)
                  DropdownMenuItem(
                    value: kind,
                    child: Text(formatWardrobeEnumValue(kind)),
                  ),
              ],
              onChanged: (v) => setState(() => _targetKind = v ?? _targetKind),
            ),
            const SizedBox(height: HoomiSpacing.sm),
            TextField(
              controller: _targetValueController,
              onChanged: (_) => setState(() {}),
              decoration: InputDecoration(
                labelText: l10n.wardrobeRuleTargetValueLabel,
              ),
            ),
            const SizedBox(height: HoomiSpacing.sm),
            DropdownButtonFormField<String>(
              initialValue: _severity,
              decoration: InputDecoration(
                labelText: l10n.wardrobeRuleSeverityLabel,
              ),
              items: [
                for (final severity in _kSeverities)
                  DropdownMenuItem(
                    value: severity,
                    child: Text(formatWardrobeEnumValue(severity)),
                  ),
              ],
              onChanged: (v) => setState(() => _severity = v ?? _severity),
            ),
            const SizedBox(height: HoomiSpacing.sm),
            TextField(
              controller: _reasonController,
              minLines: 1,
              maxLines: 3,
              onChanged: (_) => setState(() {}),
              decoration: InputDecoration(
                labelText: l10n.wardrobeRuleReasonLabel,
              ),
            ),
            SwitchListTile(
              contentPadding: EdgeInsets.zero,
              value: _enabled,
              onChanged: (v) => setState(() => _enabled = v),
              title: Text(l10n.wardrobeRuleEnabledLabel),
            ),
          ],
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(context).pop(),
          child: Text(l10n.cancel),
        ),
        FilledButton(
          onPressed:
              _subjectValueController.text.trim().isEmpty ||
                  _targetValueController.text.trim().isEmpty ||
                  _reasonController.text.trim().isEmpty
              ? null
              : () => Navigator.of(context).pop(
                  WardrobeRuleWriteRequest(
                    kind: _kind,
                    subjectKind: _subjectKind,
                    subjectValue: _subjectValueController.text.trim(),
                    targetKind: _targetKind,
                    targetValue: _targetValueController.text.trim(),
                    severity: _severity,
                    reason: _reasonController.text.trim(),
                    enabled: _enabled,
                  ),
                ),
          child: Text(l10n.save),
        ),
      ],
    );
  }
}
