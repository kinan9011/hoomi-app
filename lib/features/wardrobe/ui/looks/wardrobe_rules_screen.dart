// Wardrobe outfit-rules screen (Phase 4, task 5) — CRUD for the rules that
// gate look saves. Reached from the Looks list app bar via
// `Navigator.push` rather than a manifest route: rules are not given a
// top-level destination since they only make sense in relation to Looks,
// which keeps the route tree lean per the Phase 4 IA guidance.
//
// The form only offers the subject/target combinations the backend rule
// evaluator actually checks (looksvc/rules.go `ruleMatches`):
//   excludes      item   + item
//   requires      item   + item | category | any
//   clashes_with  colour + colour
//   restricted_to item | category + any (target_value = comma-separated
//                 look occasions the subject may be worn for)
// The server rejects other combinations (WR26); existing rules of any shape
// stay editable. Item values are UUIDs, so they are picked from the
// wardrobe, never typed.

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
import '../../controllers/wardrobe_picker_providers.dart';
import '../../controllers/wardrobe_rules_controller.dart';
import '../../data/wardrobe_capabilities_provider.dart';
import '../../models/wardrobe_core_models.dart';
import '../../models/wardrobe_planning_models.dart';
import '../widgets/wardrobe_picker_sheet.dart';
import 'wardrobe_planning_labels.dart';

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

/// Rule kinds offered for a NEW rule, with the dimensions the evaluator
/// supports for each (see the file doc comment).
const Map<String, (List<String>, List<String>)> _kKindDimensions = {
  'excludes': (['item'], ['item']),
  'requires': (['item'], ['item', 'category', 'any']),
  'clashes_with': (['colour'], ['colour']),
  'restricted_to': (['item', 'category'], ['any']),
};

/// `restricted_to` stores its allowed occasions in `target_value`.
bool _isOccasionList(String kind, String targetKind) =>
    kind == 'restricted_to' && targetKind == 'any';

List<String> _splitOccasions(String value) => [
  for (final part in value.split(','))
    if (part.trim().isNotEmpty && part.trim() != 'any') part.trim(),
];

class WardrobeRulesScreen extends ConsumerWidget {
  const WardrobeRulesScreen({super.key});

  Future<void> _openForm(
    BuildContext context,
    WidgetRef ref, {
    WardrobeRule? existing,
  }) async {
    final l10n = AppLocalizations.of(context)!;
    final request = await showModalBottomSheet<WardrobeRuleWriteRequest>(
      context: context,
      isScrollControlled: true,
      useSafeArea: true,
      showDragHandle: true,
      builder: (_) => _RuleFormSheet(existing: existing),
    );
    if (request == null || !context.mounted) return;
    final controller = ref.read(wardrobeRulesControllerProvider.notifier);
    final ok = existing == null
        ? await controller.createRule(request)
        : await controller.updateRule(existing.id, request);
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
    final messenger = ScaffoldMessenger.of(context);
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
          messenger
            ..clearSnackBars()
            ..showSnackBar(
              SnackBar(
                content: Text(
                  ok
                      ? l10n.wardrobeRuleDeleteSuccess
                      : l10n.wardrobeRuleDeleteError,
                ),
              ),
            );
        },
      ),
    );
  }

  Future<void> _toggle(
    BuildContext context,
    WidgetRef ref,
    WardrobeRule rule,
    bool enabled,
  ) async {
    final l10n = AppLocalizations.of(context)!;
    final ok = await ref
        .read(wardrobeRulesControllerProvider.notifier)
        .setEnabled(rule, enabled);
    if (!ok && context.mounted) _snack(context, l10n.wardrobeRuleSaveError);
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
    final canManage = ref.watch(wardrobeCapabilitiesProvider).canManagePlanning;
    final itemsById = ref.watch(wardrobeItemsByIdProvider);

    return Scaffold(
      appBar: AppBar(title: Text(l10n.wardrobeRulesAction)),
      floatingActionButton:
          canManage && state.status == WardrobeRulesListStatus.loaded
          ? FloatingActionButton.extended(
              onPressed: () => _openForm(context, ref),
              icon: const Icon(Icons.add),
              label: Text(l10n.wardrobeRuleCreateAction),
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
          WardrobeRulesListStatus.empty => LayoutBuilder(
            builder: (context, constraints) => SingleChildScrollView(
              physics: const AlwaysScrollableScrollPhysics(),
              child: ConstrainedBox(
                constraints: BoxConstraints(minHeight: constraints.maxHeight),
                child: Center(
                  child: EmptyStateView(
                    icon: Icons.rule_outlined,
                    title: l10n.wardrobeRulesEmptyTitle,
                    subtitle: l10n.wardrobeRulesEmptyBody,
                    action: canManage
                        ? FilledButton.icon(
                            onPressed: () => _openForm(context, ref),
                            icon: const Icon(Icons.add),
                            label: Text(l10n.wardrobeRuleCreateAction),
                          )
                        : null,
                  ),
                ),
              ),
            ),
          ),
          WardrobeRulesListStatus.loaded => Align(
            alignment: AlignmentDirectional.topCenter,
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 720),
              child: ListView.separated(
                physics: const AlwaysScrollableScrollPhysics(),
                padding: const EdgeInsetsDirectional.fromSTEB(
                  HoomiSpacing.md,
                  HoomiSpacing.md,
                  HoomiSpacing.md,
                  HoomiSpacing.md + 72,
                ),
                itemCount: state.rules.length,
                separatorBuilder: (_, _) =>
                    const SizedBox(height: HoomiSpacing.sm),
                itemBuilder: (context, index) {
                  final rule = state.rules[index];
                  return _RuleCard(
                    rule: rule,
                    itemsById: itemsById,
                    canManage: canManage,
                    isBusy: state.pendingDeleteIds.contains(rule.id),
                    onEdit: () => _openForm(context, ref, existing: rule),
                    onDelete: () => _confirmDelete(context, ref, rule),
                    onToggle: (value) => _toggle(context, ref, rule, value),
                  );
                },
              ),
            ),
          ),
        },
      ),
    );
  }
}

/// Human-readable value of one side of a rule: an item name for `item`
/// (the wire value is a UUID), nothing for `any`, else the raw value.
String _ruleValueLabel(
  AppLocalizations l10n,
  String kind,
  String value,
  Map<String, WardrobeItem> itemsById,
) {
  return switch (kind) {
    'item' => itemsById[value]?.name ?? l10n.wardrobePlanningUnknownItem,
    'any' => l10n.wardrobeRuleDimensionAny,
    _ => '${wardrobeRuleDimensionLabel(l10n, kind)} “$value”',
  };
}

class _RuleCard extends StatelessWidget {
  const _RuleCard({
    required this.rule,
    required this.itemsById,
    required this.canManage,
    required this.isBusy,
    required this.onEdit,
    required this.onDelete,
    required this.onToggle,
  });

  final WardrobeRule rule;
  final Map<String, WardrobeItem> itemsById;
  final bool canManage;
  final bool isBusy;
  final VoidCallback onEdit;
  final VoidCallback onDelete;
  final ValueChanged<bool> onToggle;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final theme = Theme.of(context);
    final colors = theme.extension<HoomiColors>()!;
    final isBlock = rule.severity == 'block';
    final summary = l10n.wardrobeRuleSummary(
      wardrobeRuleKindTitle(l10n, rule.kind),
      _ruleValueLabel(l10n, rule.subjectKind, rule.subjectValue, itemsById),
      _isOccasionList(rule.kind, rule.targetKind)
          ? _splitOccasions(
              rule.targetValue,
            ).map((o) => wardrobeOccasionLabel(l10n, o)).join(', ')
          : _ruleValueLabel(l10n, rule.targetKind, rule.targetValue, itemsById),
    );
    final muted = !rule.enabled;

    return HoomiCard(
      onTap: canManage && !isBusy ? onEdit : null,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Padding(
                padding: const EdgeInsetsDirectional.only(top: 2),
                child: Icon(
                  isBlock ? Icons.block_outlined : Icons.info_outline,
                  color: muted
                      ? colors.inkSoft
                      : (isBlock ? colors.danger : colors.warning),
                ),
              ),
              const SizedBox(width: HoomiSpacing.md),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      summary,
                      style: theme.textTheme.bodyMedium?.copyWith(
                        fontWeight: FontWeight.w700,
                        color: muted ? colors.inkSoft : null,
                      ),
                    ),
                    if (rule.reason.isNotEmpty)
                      Text(
                        rule.reason,
                        style: theme.textTheme.bodySmall?.copyWith(
                          color: colors.inkSoft,
                        ),
                      ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: HoomiSpacing.xs),
          // Status + actions on their own line so long summaries keep the
          // full card width at 320 px / large text.
          Wrap(
            crossAxisAlignment: WrapCrossAlignment.center,
            alignment: WrapAlignment.spaceBetween,
            spacing: HoomiSpacing.sm,
            children: [
              Chip(
                visualDensity: VisualDensity.compact,
                label: Text(
                  muted
                      ? l10n.wardrobeRuleDisabledBadge
                      : wardrobeRuleSeverityLabel(l10n, rule.severity),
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
                Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Semantics(
                      label: l10n.wardrobeRuleEnableToggle(rule.reason),
                      child: Switch(value: rule.enabled, onChanged: onToggle),
                    ),
                    IconButton(
                      icon: const Icon(Icons.delete_outline),
                      tooltip: l10n.wardrobeRuleDeleteAction,
                      onPressed: onDelete,
                    ),
                  ],
                ),
            ],
          ),
        ],
      ),
    );
  }
}

class _RuleFormSheet extends ConsumerStatefulWidget {
  const _RuleFormSheet({this.existing});

  final WardrobeRule? existing;

  @override
  ConsumerState<_RuleFormSheet> createState() => _RuleFormSheetState();
}

class _RuleFormSheetState extends ConsumerState<_RuleFormSheet> {
  late String _kind;
  late String _subjectKind;
  late String _targetKind;
  late String _severity;
  late bool _enabled;
  String? _subjectItemId;
  String? _targetItemId;
  final Set<String> _occasions = {};
  late final TextEditingController _subjectValueController;
  late final TextEditingController _targetValueController;
  late final TextEditingController _reasonController;

  WardrobeRule? get _existing => widget.existing;

  @override
  void initState() {
    super.initState();
    final existing = _existing;
    _kind = existing?.kind ?? _kKindDimensions.keys.first;
    _subjectKind = existing?.subjectKind ?? _subjectOptions.first;
    _targetKind = existing?.targetKind ?? _targetOptions.first;
    _severity = existing?.severity ?? _kSeverities.first;
    _enabled = existing?.enabled ?? true;
    final subjectValue = existing?.subjectValue ?? '';
    final targetValue = existing?.targetValue ?? '';
    if (_subjectKind == 'item' && subjectValue.isNotEmpty) {
      _subjectItemId = subjectValue;
    }
    if (_targetKind == 'item' && targetValue.isNotEmpty) {
      _targetItemId = targetValue;
    }
    if (_isOccasionList(_kind, _targetKind)) {
      _occasions.addAll(_splitOccasions(targetValue));
    }
    _subjectValueController = TextEditingController(
      text: _subjectKind == 'item' ? '' : subjectValue,
    );
    _targetValueController = TextEditingController(
      text: _targetKind == 'item' || _targetKind == 'any' ? '' : targetValue,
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

  /// Kinds shown in the dropdown: the evaluated ones, plus the existing
  /// rule's own kind (e.g. a stored `restricted_to`).
  List<String> get _kindOptions => [
    ..._kKindDimensions.keys,
    if (_existing != null && !_kKindDimensions.containsKey(_existing!.kind))
      _existing!.kind,
  ];

  List<String> get _subjectOptions {
    final supported = _kKindDimensions[_kind]?.$1 ?? _kSubjectKinds;
    final current = _existing?.kind == _kind ? _existing?.subjectKind : null;
    return [
      ...supported,
      if (current != null && !supported.contains(current)) current,
    ];
  }

  List<String> get _targetOptions {
    final supported = _kKindDimensions[_kind]?.$2 ?? _kTargetKinds;
    final current = _existing?.kind == _kind ? _existing?.targetKind : null;
    return [
      ...supported,
      if (current != null && !supported.contains(current)) current,
    ];
  }

  void _setKind(String kind) {
    setState(() {
      _kind = kind;
      if (!_subjectOptions.contains(_subjectKind)) {
        _subjectKind = _subjectOptions.first;
      }
      if (!_targetOptions.contains(_targetKind)) {
        _targetKind = _targetOptions.first;
      }
    });
  }

  String? get _subjectValue => _subjectKind == 'item'
      ? _subjectItemId
      : _nonEmpty(_subjectValueController.text);

  /// `target_value` is required server-side even for `any`, which has no
  /// meaningful value: `any` is sent — except for `restricted_to`, where it
  /// carries the allowed occasions.
  String? get _targetValue {
    if (_isOccasionList(_kind, _targetKind)) {
      final picked = [
        for (final o in kWardrobeLookOccasions)
          if (_occasions.contains(o)) o,
      ];
      return picked.isEmpty ? null : picked.join(',');
    }
    return switch (_targetKind) {
      'item' => _targetItemId,
      'any' => 'any',
      _ => _nonEmpty(_targetValueController.text),
    };
  }

  static String? _nonEmpty(String raw) {
    final trimmed = raw.trim();
    return trimmed.isEmpty ? null : trimmed;
  }

  bool get _canSubmit =>
      _subjectValue != null &&
      _targetValue != null &&
      _reasonController.text.trim().isNotEmpty;

  Future<void> _pickItem({required bool subject}) async {
    final l10n = AppLocalizations.of(context)!;
    final other = subject ? _targetItemId : _subjectItemId;
    final picked = await showWardrobeItemPicker(
      context,
      title: l10n.wardrobeLookItemPickerTitle,
      excludeIds: {?other},
    );
    if (picked == null || picked.isEmpty || !mounted) return;
    setState(() {
      if (subject) {
        _subjectItemId = picked.first;
      } else {
        _targetItemId = picked.first;
      }
    });
  }

  Widget _valueField({
    required AppLocalizations l10n,
    required bool subject,
    required String kind,
  }) {
    if (!subject && _isOccasionList(_kind, kind)) {
      return Padding(
        padding: const EdgeInsetsDirectional.only(top: HoomiSpacing.sm),
        child: InputDecorator(
          decoration: InputDecoration(
            labelText: l10n.wardrobeRuleOccasionsLabel,
            border: InputBorder.none,
            filled: false,
          ),
          child: Wrap(
            spacing: HoomiSpacing.xs,
            runSpacing: HoomiSpacing.xs,
            children: [
              for (final occasion in kWardrobeLookOccasions)
                if (occasion != 'any')
                  FilterChip(
                    label: Text(wardrobeOccasionLabel(l10n, occasion)),
                    selected: _occasions.contains(occasion),
                    onSelected: (selected) => setState(() {
                      if (selected) {
                        _occasions.add(occasion);
                      } else {
                        _occasions.remove(occasion);
                      }
                    }),
                  ),
            ],
          ),
        ),
      );
    }
    if (kind == 'any') return const SizedBox.shrink();
    final label = subject
        ? l10n.wardrobeRuleSubjectValueLabel
        : l10n.wardrobeRuleTargetValueLabel;
    if (kind == 'item') {
      final itemId = subject ? _subjectItemId : _targetItemId;
      final itemsById = ref.watch(wardrobeItemsByIdProvider);
      final name = itemId == null
          ? null
          : (itemsById[itemId]?.name ?? l10n.wardrobePlanningUnknownItem);
      return Padding(
        padding: const EdgeInsetsDirectional.only(top: HoomiSpacing.sm),
        child: InkWell(
          onTap: () => _pickItem(subject: subject),
          borderRadius: BorderRadius.circular(HoomiSpacing.radiusMd),
          child: InputDecorator(
            decoration: InputDecoration(
              labelText: label,
              suffixIcon: const Icon(Icons.checkroom_outlined),
            ),
            child: Text(
              name ?? l10n.wardrobeRuleChooseItemAction,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
            ),
          ),
        ),
      );
    }
    return Padding(
      padding: const EdgeInsetsDirectional.only(top: HoomiSpacing.sm),
      child: TextField(
        controller: subject ? _subjectValueController : _targetValueController,
        onChanged: (_) => setState(() {}),
        decoration: InputDecoration(
          labelText: label,
          hintText: switch (kind) {
            'colour' => l10n.wardrobeRuleColourHint,
            'category' || 'subcategory' => l10n.wardrobeRuleCategoryHint,
            _ => null,
          },
        ),
      ),
    );
  }

  Widget _dropdown({
    required String label,
    required String value,
    required List<String> options,
    required String Function(String) labelOf,
    required ValueChanged<String> onChanged,
  }) {
    return DropdownButtonFormField<String>(
      key: ValueKey('$label:$value:${options.join(',')}'),
      initialValue: value,
      isExpanded: true,
      decoration: InputDecoration(labelText: label),
      items: [
        for (final option in options)
          DropdownMenuItem(
            value: option,
            child: Text(labelOf(option), overflow: TextOverflow.ellipsis),
          ),
      ],
      onChanged: options.length < 2
          ? null
          : (v) {
              if (v != null) onChanged(v);
            },
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final help = wardrobeRuleKindHelp(l10n, _kind);
    return Padding(
      padding: EdgeInsetsDirectional.only(
        start: HoomiSpacing.lg,
        end: HoomiSpacing.lg,
        bottom: MediaQuery.of(context).viewInsets.bottom + HoomiSpacing.lg,
      ),
      child: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Semantics(
              header: true,
              child: Text(
                _existing == null
                    ? l10n.wardrobeRuleCreateAction
                    : l10n.wardrobeRuleEditAction,
                style: Theme.of(
                  context,
                ).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.w800),
              ),
            ),
            const SizedBox(height: HoomiSpacing.md),
            _dropdown(
              label: l10n.wardrobeRuleKindLabel,
              value: _kind,
              options: _kindOptions,
              labelOf: (v) => wardrobeRuleKindTitle(l10n, v),
              onChanged: _setKind,
            ),
            if (help != null)
              Padding(
                padding: const EdgeInsetsDirectional.only(top: HoomiSpacing.xs),
                child: Text(help, style: Theme.of(context).textTheme.bodySmall),
              ),
            const SizedBox(height: HoomiSpacing.md),
            _dropdown(
              label: l10n.wardrobeRuleSubjectKindLabel,
              value: _subjectKind,
              options: _subjectOptions,
              labelOf: (v) => wardrobeRuleDimensionLabel(l10n, v),
              onChanged: (v) => setState(() => _subjectKind = v),
            ),
            _valueField(l10n: l10n, subject: true, kind: _subjectKind),
            const SizedBox(height: HoomiSpacing.md),
            _dropdown(
              label: l10n.wardrobeRuleTargetKindLabel,
              value: _targetKind,
              options: _targetOptions,
              labelOf: (v) => wardrobeRuleDimensionLabel(l10n, v),
              onChanged: (v) => setState(() => _targetKind = v),
            ),
            _valueField(l10n: l10n, subject: false, kind: _targetKind),
            const SizedBox(height: HoomiSpacing.md),
            _dropdown(
              label: l10n.wardrobeRuleSeverityLabel,
              value: _kSeverities.contains(_severity)
                  ? _severity
                  : _kSeverities.first,
              options: _kSeverities,
              labelOf: (v) => wardrobeRuleSeverityLabel(l10n, v),
              onChanged: (v) => setState(() => _severity = v),
            ),
            const SizedBox(height: HoomiSpacing.sm),
            TextField(
              controller: _reasonController,
              minLines: 1,
              maxLines: 3,
              textCapitalization: TextCapitalization.sentences,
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
            const SizedBox(height: HoomiSpacing.sm),
            FilledButton(
              onPressed: _canSubmit
                  ? () => Navigator.of(context).pop(
                      WardrobeRuleWriteRequest(
                        kind: _kind,
                        subjectKind: _subjectKind,
                        subjectValue: _subjectValue!,
                        targetKind: _targetKind,
                        targetValue: _targetValue!,
                        severity: _severity,
                        reason: _reasonController.text.trim(),
                        enabled: _enabled,
                      ),
                    )
                  : null,
              child: Text(l10n.save),
            ),
          ],
        ),
      ),
    );
  }
}
