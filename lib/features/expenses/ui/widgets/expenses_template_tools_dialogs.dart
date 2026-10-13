// File-based import/export, rule builder, and tag preset dialogs for the
// Templates feature (Task 5).
//
// Each dialog is a standalone widget with a static `show` helper that returns
// a `Future`. The dialogs consume the existing `TemplatesPageController` via
// `Consumer`/`ConsumerStatefulWidget`, so they pick up lookup data (rules,
// tags, tag groups, categories) and reuse the same mutation methods the form
// sheet uses (`addRule`, `deleteRule`, `createPreset`, `importFromJson`,
// `exportToJson`).
//
// The two platform-plugin seams (`pickJsonFile`, `shareJsonFile`) are typed as
// top-level function aliases and wired to `defaultPickJsonFile` /
// `defaultShareJsonFile` by default. Widget tests override them with stubs so
// the import / export dialogs can be exercised without the file_picker and
// share_plus platform channels.

import 'dart:convert';
import 'dart:io';

import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';
import 'package:share_plus/share_plus.dart';

import '../../../../core/logging/logs.dart';
import '../../../../core/theme/hoomi_colors.dart';
import '../../../../core/theme/hoomi_spacing.dart';
import '../../../../l10n/app_localizations.dart';
import '../../models/expenses_models.dart';
import '../../data/expenses_templates_page_controller.dart';

// ─── Platform seams (overridable in tests) ──────────────────────────────────

/// Returns the JSON file's text content, or `null` if the user cancelled.
typedef PickJsonFile = Future<String?> Function();

/// Writes [content] to a temp file named [filename] and shares it.
typedef ShareJsonFile = Future<void> Function(String filename, String content);

Future<String?> defaultPickJsonFile() async {
  final result = await FilePicker.platform.pickFiles(
    type: FileType.custom,
    allowedExtensions: ['json'],
    // Bytes are needed where no file path exists (web); JSON exports are
    // small, so reading them into memory is fine everywhere.
    withData: true,
  );
  if (result == null || result.files.isEmpty) return null;
  final file = result.files.single;
  if (file.bytes != null) return utf8.decode(file.bytes!, allowMalformed: true);
  if (file.path != null) return File(file.path!).readAsString();
  return null;
}

Future<void> defaultShareJsonFile(String filename, String content) async {
  final dir = await getTemporaryDirectory();
  final tempFile = File(p.join(dir.path, filename));
  await tempFile.writeAsString(content, flush: true);
  await Share.shareXFiles([XFile(tempFile.path)]);
}

// ─── Import dialog ───────────────────────────────────────────────────────────

/// Modal dialog that uses file_picker to import a JSON file via the controller.
///
/// Returns the [TemplatesImportResult] on success, `null` on cancellation /
/// failure (the error is exposed via the controller's `mutationError` for the
/// screen-level snackbar pattern).
class TemplateImportDialog extends ConsumerStatefulWidget {
  const TemplateImportDialog({
    super.key,
    this.pickJsonFile = defaultPickJsonFile,
  });

  final PickJsonFile pickJsonFile;

  static Future<TemplatesImportResult?> show(
    BuildContext context, {
    PickJsonFile? pickJsonFile,
  }) {
    return showDialog<TemplatesImportResult>(
      context: context,
      builder: (_) => TemplateImportDialog(
        pickJsonFile: pickJsonFile ?? defaultPickJsonFile,
      ),
    );
  }

  @override
  ConsumerState<TemplateImportDialog> createState() =>
      _TemplateImportDialogState();
}

class _TemplateImportDialogState extends ConsumerState<TemplateImportDialog> {
  bool _busy = false;
  String? _status;

  Future<void> _onPick() async {
    setState(() {
      _busy = true;
      _status = null;
    });
    final l10n = AppLocalizations.of(context)!;
    String? json;
    try {
      json = await widget.pickJsonFile();
    } catch (e) {
      printLog('[TemplateImportDialog] pick failed: $e');
      if (!mounted) return;
      setState(() {
        _busy = false;
        _status = l10n.expensesImportFileReadError;
      });
      return;
    }
    if (!mounted) return;
    if (json == null) {
      setState(() {
        _busy = false;
        _status = l10n.templatesToolsNoFileSelected;
      });
      return;
    }
    final result = await ref
        .read(templatesPageControllerProvider.notifier)
        .importFromJson(json);
    if (!mounted) return;
    setState(() {
      _busy = false;
      _status = result.error != null
          ? l10n.templatesImportInvalidJson
          : l10n.templatesImportSuccess(result.imported, result.failed);
    });
    if (result.error == null) {
      Navigator.of(context).pop(result);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final colors = Theme.of(context).extension<HoomiColors>()!;
    return AlertDialog(
      key: const Key('templateTools.importDialog'),
      title: Text(l10n.templatesToolsImportTitle),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          FilledButton.icon(
            key: const Key('templateTools.importPick'),
            onPressed: _busy ? null : _onPick,
            icon: _busy
                ? const SizedBox(
                    width: 16,
                    height: 16,
                    child: CircularProgressIndicator(strokeWidth: 2),
                  )
                : const Icon(Icons.file_upload_outlined),
            label: Text(l10n.templatesToolsPickFile),
          ),
          if (_status != null) ...[
            const SizedBox(height: HoomiSpacing.sm),
            Text(
              _status!,
              style: TextStyle(color: colors.inkMuted, fontSize: 13),
            ),
          ],
        ],
      ),
      actions: [
        TextButton(
          key: const Key('templateTools.importClose'),
          onPressed: () => Navigator.of(context).pop(),
          child: Text(l10n.templatesToolsClose),
        ),
      ],
    );
  }
}

// ─── Export dialog ───────────────────────────────────────────────────────────

/// Modal dialog that exports the current templates to a JSON file and opens
/// the system share sheet via share_plus.
class TemplateExportDialog extends ConsumerStatefulWidget {
  const TemplateExportDialog({
    super.key,
    this.shareJsonFile = defaultShareJsonFile,
  });

  final ShareJsonFile shareJsonFile;

  static Future<bool?> show(
    BuildContext context, {
    ShareJsonFile? shareJsonFile,
  }) {
    return showDialog<bool>(
      context: context,
      builder: (_) => TemplateExportDialog(
        shareJsonFile: shareJsonFile ?? defaultShareJsonFile,
      ),
    );
  }

  @override
  ConsumerState<TemplateExportDialog> createState() =>
      _TemplateExportDialogState();
}

class _TemplateExportDialogState extends ConsumerState<TemplateExportDialog> {
  bool _busy = false;

  Future<void> _onShare() async {
    setState(() => _busy = true);
    final l10n = AppLocalizations.of(context)!;
    final messenger = ScaffoldMessenger.of(context);
    final notifier = ref.read(templatesPageControllerProvider.notifier);
    final payload = notifier.exportToJson();
    try {
      await widget.shareJsonFile(
        'hoomi-templates-${DateTime.now().millisecondsSinceEpoch}.json',
        payload,
      );
      if (!mounted) return;
      Navigator.of(context).pop(true);
      messenger.showSnackBar(
        SnackBar(content: Text(l10n.templatesToolsExportShared)),
      );
    } catch (e) {
      printLog('[TemplateExportDialog] share failed: $e');
      if (!mounted) return;
      setState(() => _busy = false);
      messenger.showSnackBar(SnackBar(content: Text(l10n.commonActionFailed)));
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final state = ref.watch(templatesPageControllerProvider);
    return AlertDialog(
      key: const Key('templateTools.exportDialog'),
      title: Text(l10n.templatesToolsExportTitle),
      content: Text(l10n.templatesExportSnackbar(state.templates.length)),
      actions: [
        TextButton(
          key: const Key('templateTools.exportCancel'),
          onPressed: _busy ? null : () => Navigator.of(context).pop(false),
          child: Text(l10n.templatesToolsClose),
        ),
        FilledButton(
          key: const Key('templateTools.exportShare'),
          onPressed: _busy ? null : _onShare,
          child: Text(l10n.templatesExportAction),
        ),
      ],
    );
  }
}

// ─── Rule builder ────────────────────────────────────────────────────────────

/// Modal bottom sheet showing the existing import rules and an inline
/// add/delete form.
class TemplateRuleBuilder extends ConsumerWidget {
  const TemplateRuleBuilder({super.key});

  static Future<void> show(BuildContext context) {
    return showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(
          top: Radius.circular(HoomiSpacing.radiusLg),
        ),
      ),
      builder: (_) => const TemplateRuleBuilder(),
    );
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final state = ref.watch(templatesPageControllerProvider);
    final notifier = ref.read(templatesPageControllerProvider.notifier);
    final bottomInset = MediaQuery.viewInsetsOf(context).bottom;
    return Padding(
      padding: EdgeInsets.only(bottom: bottomInset),
      child: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(HoomiSpacing.md),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Text(
                l10n.templatesToolsRuleBuilderTitle,
                style: Theme.of(context).textTheme.titleLarge,
              ),
              const SizedBox(height: HoomiSpacing.sm),
              _RuleForm(
                onSubmit:
                    ({
                      required String pattern,
                      String? categoryId,
                      required int priority,
                    }) {
                      notifier.addRule(
                        pattern: pattern,
                        categoryId: categoryId,
                        priority: priority,
                      );
                    },
                categories: state.categories,
              ),
              const SizedBox(height: HoomiSpacing.md),
              Flexible(
                child: state.importRules.isEmpty
                    ? Padding(
                        padding: const EdgeInsets.symmetric(
                          vertical: HoomiSpacing.md,
                        ),
                        child: Text(
                          l10n.templatesToolsRuleEmpty,
                          style: TextStyle(
                            color: Theme.of(
                              context,
                            ).extension<HoomiColors>()!.inkMuted,
                          ),
                        ),
                      )
                    : ListView.separated(
                        shrinkWrap: true,
                        itemCount: state.importRules.length,
                        separatorBuilder: (_, _) =>
                            const SizedBox(height: HoomiSpacing.xs),
                        itemBuilder: (_, i) {
                          final r = state.importRules[i];
                          return _RuleRow(
                            rule: r,
                            categoryName: state.categories
                                .where((c) => c.id == r.categoryId)
                                .map((c) => c.name)
                                .firstOrNull,
                            onDelete: () => notifier.deleteRule(r.id),
                          );
                        },
                      ),
              ),
              const SizedBox(height: HoomiSpacing.sm),
              Align(
                alignment: AlignmentDirectional.centerEnd,
                child: TextButton(
                  key: const Key('templateTools.ruleBuilderClose'),
                  onPressed: () => Navigator.of(context).pop(),
                  child: Text(l10n.templatesToolsClose),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _RuleForm extends StatefulWidget {
  const _RuleForm({required this.onSubmit, required this.categories});

  final void Function({
    required String pattern,
    String? categoryId,
    required int priority,
  })
  onSubmit;
  final List<CategoryOut> categories;

  @override
  State<_RuleForm> createState() => _RuleFormState();
}

class _RuleFormState extends State<_RuleForm> {
  final _pattern = TextEditingController();
  String? _categoryId;
  final _priority = TextEditingController(text: '10');
  String? _error;

  @override
  void dispose() {
    _pattern.dispose();
    _priority.dispose();
    super.dispose();
  }

  void _submit() {
    final pattern = _pattern.text.trim();
    if (pattern.isEmpty) {
      setState(() {
        _error = AppLocalizations.of(
          context,
        )!.templatesToolsRulePatternRequired;
      });
      return;
    }
    final priority = int.tryParse(_priority.text.trim()) ?? 0;
    widget.onSubmit(
      pattern: pattern,
      categoryId: _categoryId,
      priority: priority,
    );
    _pattern.clear();
    setState(() {
      _error = null;
      _categoryId = null;
      _priority.text = '10';
    });
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final colors = Theme.of(context).extension<HoomiColors>()!;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      mainAxisSize: MainAxisSize.min,
      children: [
        TextField(
          key: const Key('templateTools.rulePattern'),
          controller: _pattern,
          decoration: InputDecoration(
            labelText: l10n.templatesToolsRulePatternLabel,
            hintText: l10n.expensesImportRulePatternHintContains,
            border: const OutlineInputBorder(),
          ),
        ),
        if (_error != null) ...[
          const SizedBox(height: HoomiSpacing.xs),
          Text(_error!, style: TextStyle(color: colors.danger, fontSize: 12)),
        ],
        const SizedBox(height: HoomiSpacing.sm),
        DropdownButtonFormField<String?>(
          key: const Key('templateTools.ruleCategory'),
          initialValue: _categoryId,
          decoration: InputDecoration(
            labelText: l10n.templatesToolsRuleCategoryLabel,
            border: const OutlineInputBorder(),
          ),
          items: [
            const DropdownMenuItem<String?>(value: null, child: Text('—')),
            ...widget.categories.map(
              (c) =>
                  DropdownMenuItem<String?>(value: c.id, child: Text(c.name)),
            ),
          ],
          onChanged: (v) => setState(() => _categoryId = v),
        ),
        const SizedBox(height: HoomiSpacing.sm),
        TextField(
          key: const Key('templateTools.rulePriority'),
          controller: _priority,
          keyboardType: TextInputType.number,
          inputFormatters: [FilteringTextInputFormatter.digitsOnly],
          decoration: InputDecoration(
            labelText: l10n.templatesToolsRulePriorityLabel,
            helperText: l10n.expensesImportRulePriorityHelper,
            border: const OutlineInputBorder(),
          ),
        ),
        const SizedBox(height: HoomiSpacing.sm),
        Align(
          alignment: AlignmentDirectional.centerEnd,
          child: FilledButton.icon(
            key: const Key('templateTools.ruleAdd'),
            onPressed: _submit,
            icon: const Icon(Icons.add),
            label: Text(l10n.templatesToolsRuleAdd),
          ),
        ),
      ],
    );
  }
}

class _RuleRow extends StatelessWidget {
  const _RuleRow({
    required this.rule,
    required this.onDelete,
    this.categoryName,
  });

  final ImportRuleOut rule;
  final VoidCallback onDelete;
  final String? categoryName;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).extension<HoomiColors>()!;
    return Container(
      key: Key('templateTools.ruleRow.${rule.id}'),
      decoration: BoxDecoration(
        color: colors.surfaceAlt,
        borderRadius: BorderRadius.circular(HoomiSpacing.radiusMd),
      ),
      padding: const EdgeInsets.symmetric(
        horizontal: HoomiSpacing.sm,
        vertical: HoomiSpacing.xs,
      ),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  rule.payeePattern,
                  style: TextStyle(
                    color: colors.ink,
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                Text(
                  AppLocalizations.of(context)!.expensesImportRuleDetails(
                    categoryName ?? '—',
                    rule.priority,
                  ),
                  style: TextStyle(color: colors.inkMuted, fontSize: 12),
                ),
              ],
            ),
          ),
          IconButton(
            key: Key('templateTools.ruleDelete.${rule.id}'),
            tooltip: AppLocalizations.of(context)!.templatesToolsRuleDelete,
            icon: Icon(Icons.delete_outline, color: colors.danger),
            onPressed: onDelete,
          ),
        ],
      ),
    );
  }
}

// ─── Tag preset ──────────────────────────────────────────────────────────────

/// Suggested tag presets for common spending categories. Each preset
/// represents a set of tag names that should live inside a `TagGroupOut`; the
/// user picks the target group from a dropdown (no name lookup), and
/// pressing "Create" asks the controller to create the missing tag names
/// inside the selected group.
class TemplateTagPreset extends ConsumerStatefulWidget {
  const TemplateTagPreset({super.key});

  /// Predefined mapping of preset key → (tag-group name, tag names).
  static const Map<String, TagPresetSpec> presets = <String, TagPresetSpec>{
    'food': TagPresetSpec(
      nameLookup: TagPresetCategory.food,
      tags: <String>[
        'Groceries',
        'Restaurants',
        'Coffee',
        'Snacks',
        'Delivery',
      ],
    ),
    'transportation': TagPresetSpec(
      nameLookup: TagPresetCategory.transportation,
      tags: <String>[
        'Fuel',
        'Public transit',
        'Taxi',
        'Parking',
        'Maintenance',
      ],
    ),
    'health': TagPresetSpec(
      nameLookup: TagPresetCategory.health,
      tags: <String>['Pharmacy', 'Doctor', 'Dentist', 'Gym', 'Insurance'],
    ),
    'entertainment': TagPresetSpec(
      nameLookup: TagPresetCategory.entertainment,
      tags: <String>['Movies', 'Concerts', 'Streaming', 'Games', 'Books'],
    ),
    'home': TagPresetSpec(
      nameLookup: TagPresetCategory.home,
      tags: <String>['Rent', 'Utilities', 'Internet', 'Cleaning', 'Repairs'],
    ),
  };

  static Future<void> show(BuildContext context) {
    return showModalBottomSheet<void>(
      context: context,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(
          top: Radius.circular(HoomiSpacing.radiusLg),
        ),
      ),
      builder: (_) => const TemplateTagPreset(),
    );
  }

  @override
  ConsumerState<TemplateTagPreset> createState() => _TemplateTagPresetState();
}

class _TemplateTagPresetState extends ConsumerState<TemplateTagPreset> {
  String? _selectedGroupId;

  String _presetLabel(BuildContext context, TagPresetSpec preset) {
    final l10n = AppLocalizations.of(context)!;
    switch (preset.nameLookup) {
      case TagPresetCategory.food:
        return l10n.templatesToolsPresetFood;
      case TagPresetCategory.transportation:
        return l10n.templatesToolsPresetTransportation;
      case TagPresetCategory.health:
        return l10n.templatesToolsPresetHealth;
      case TagPresetCategory.entertainment:
        return l10n.templatesToolsPresetEntertainment;
      case TagPresetCategory.home:
        return l10n.templatesToolsPresetHome;
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final colors = Theme.of(context).extension<HoomiColors>()!;
    final state = ref.watch(templatesPageControllerProvider);
    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.all(HoomiSpacing.md),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(
              l10n.templatesToolsPresetTitle,
              style: Theme.of(context).textTheme.titleLarge,
            ),
            const SizedBox(height: HoomiSpacing.xs),
            Text(
              l10n.templatesToolsPresetSubtitle,
              style: TextStyle(color: colors.inkMuted, fontSize: 13),
            ),
            const SizedBox(height: HoomiSpacing.md),
            DropdownButtonFormField<String>(
              key: const Key('templateTools.presetGroup'),
              initialValue: _selectedGroupId,
              isExpanded: true,
              decoration: InputDecoration(
                border: const OutlineInputBorder(),
                contentPadding: const EdgeInsets.symmetric(
                  horizontal: HoomiSpacing.sm,
                  vertical: HoomiSpacing.sm,
                ),
                labelText: l10n.templatesToolsPresetGroupLabel,
              ),
              items: [
                for (final g in state.tagGroups)
                  DropdownMenuItem<String>(
                    key: Key('templateTools.presetGroupOption.${g.id}'),
                    value: g.id,
                    child: Text(g.name),
                  ),
              ],
              onChanged: (v) => setState(() => _selectedGroupId = v),
            ),
            const SizedBox(height: HoomiSpacing.md),
            for (final entry in TemplateTagPreset.presets.entries)
              _PresetRow(
                presetKey: entry.key,
                label: _presetLabel(context, entry.value),
                preset: entry.value,
                inFlight: state.presetInFlight,
                onCreate: () => _onCreate(context, entry.value),
              ),
            const SizedBox(height: HoomiSpacing.sm),
            Align(
              alignment: AlignmentDirectional.centerEnd,
              child: TextButton(
                key: const Key('templateTools.presetClose'),
                onPressed: () => Navigator.of(context).pop(),
                child: Text(l10n.templatesToolsClose),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Future<void> _onCreate(BuildContext context, TagPresetSpec preset) async {
    final l10n = AppLocalizations.of(context)!;
    final messenger = ScaffoldMessenger.of(context);
    final groupId = _selectedGroupId;
    if (groupId == null) {
      messenger.showSnackBar(
        SnackBar(content: Text(l10n.templatesToolsPresetGroupRequired)),
      );
      return;
    }
    final created = await ref
        .read(templatesPageControllerProvider.notifier)
        .createPreset(groupId: groupId, names: preset.tags);
    if (!context.mounted) return;
    if (created == 0) {
      messenger.showSnackBar(
        SnackBar(content: Text(l10n.templatesToolsPresetAlreadyExists)),
      );
    } else {
      messenger.showSnackBar(
        SnackBar(content: Text(l10n.templatesToolsPresetCreated(created))),
      );
    }
  }
}

class _PresetRow extends StatelessWidget {
  const _PresetRow({
    required this.presetKey,
    required this.label,
    required this.preset,
    required this.inFlight,
    required this.onCreate,
  });

  final String presetKey;
  final String label;
  final TagPresetSpec preset;
  final bool inFlight;
  final VoidCallback onCreate;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).extension<HoomiColors>()!;
    final l10n = AppLocalizations.of(context)!;
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: HoomiSpacing.xs),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  label,
                  style: TextStyle(
                    color: colors.ink,
                    fontSize: 15,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                Text(
                  preset.tags.join(' · '),
                  style: TextStyle(color: colors.inkMuted, fontSize: 12),
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),
              ],
            ),
          ),
          const SizedBox(width: HoomiSpacing.sm),
          FilledButton.tonalIcon(
            key: Key('templateTools.presetCreate.$presetKey'),
            onPressed: inFlight ? null : onCreate,
            icon: const Icon(Icons.add),
            label: Text(l10n.templatesToolsPresetCreate),
          ),
        ],
      ),
    );
  }
}

class TagPresetSpec {
  const TagPresetSpec({required this.nameLookup, required this.tags});

  final TagPresetCategory nameLookup;
  final List<String> tags;
}

enum TagPresetCategory { food, transportation, health, entertainment, home }
