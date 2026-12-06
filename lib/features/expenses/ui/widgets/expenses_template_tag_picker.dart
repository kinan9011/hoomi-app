// Grouped tag picker for the template form.
//
// Reads `TagGroupOut` + `TagOut` collections from the page state and renders
// one collapsible section per group. Tapping a chip toggles selection on the
// parent `TemplateForm` via [onChanged]. Selections are de-duplicated across
// groups (a tag cannot be selected twice even if the backend returns it in
// multiple groups).

import 'package:flutter/material.dart';

import '../../../../core/theme/hoomi_glass.dart';
import '../../../../core/theme/hoomi_spacing.dart';
import '../../../../core/widgets/glass/glass.dart';
import '../../../../l10n/app_localizations.dart';
import '../../models/expenses_models.dart';
import '../../data/expenses_templates_page_controller.dart';

class TemplateTagPicker extends StatelessWidget {
  const TemplateTagPicker({
    super.key,
    required this.form,
    required this.tags,
    required this.tagGroups,
    required this.onChanged,
  });

  final TemplateForm form;
  final List<TagOut> tags;
  final List<TagGroupOut> tagGroups;
  final ValueChanged<TemplateForm> onChanged;

  void _toggle(String tagId) {
    final selected = List<String>.from(form.tagIds);
    if (selected.contains(tagId)) {
      selected.remove(tagId);
    } else {
      selected.add(tagId);
    }
    onChanged(form.copyWith(tagIds: selected));
  }

  Map<String?, List<TagOut>> _groupById() {
    final result = <String?, List<TagOut>>{};
    for (final t in tags) {
      result.putIfAbsent(t.tagGroupId, () => <TagOut>[]).add(t);
    }
    return result;
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final g = context.glass;
    final grouped = _groupById();
    final orderedGroups = <MapEntry<String?, List<TagOut>>>[
      for (final g in tagGroups)
        MapEntry<String?, List<TagOut>>(
          g.id,
          grouped[g.id] ?? const <TagOut>[],
        ),
      // Ungrouped tags (no groupId or unknown group) are rendered last.
      if ((grouped[null] ?? const <TagOut>[]).isNotEmpty)
        MapEntry<String?, List<TagOut>>(null, grouped[null]!),
    ];
    final hasAny = orderedGroups.any((entry) => entry.value.isNotEmpty);

    if (!hasAny) {
      return Padding(
        padding: const EdgeInsets.symmetric(vertical: HoomiSpacing.sm),
        child: Text(
          l10n.templatesCardTagsEmpty,
          style: hText(context, 13, color: g.inkMuted),
        ),
      );
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        for (final entry in orderedGroups)
          if (entry.value.isNotEmpty)
            _GroupSection(
              groupId: entry.key,
              groupName: entry.key == null
                  ? l10n.templatesTagsUngrouped
                  : tagGroups
                        .firstWhere(
                          (g) => g.id == entry.key,
                          orElse: () =>
                              TagGroupOut(id: entry.key!, name: entry.key!),
                        )
                        .name,
              tags: entry.value,
              selectedIds: form.tagIds,
              onToggle: _toggle,
            ),
      ],
    );
  }
}

class _GroupSection extends StatelessWidget {
  const _GroupSection({
    required this.groupId,
    required this.groupName,
    required this.tags,
    required this.selectedIds,
    required this.onToggle,
  });

  final String? groupId;
  final String groupName;
  final List<TagOut> tags;
  final List<String> selectedIds;
  final ValueChanged<String> onToggle;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final g = context.glass;
    final selectedCount = tags.where((t) => selectedIds.contains(t.id)).length;
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: HoomiSpacing.sm),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          Row(
            children: [
              Expanded(
                child: Text(
                  groupName,
                  style: hText(context, 14, weight: FontWeight.w700),
                ),
              ),
              if (selectedCount > 0)
                Text(
                  l10n.templatesTagsSelectedCount(selectedCount),
                  style: hText(context, 12.5, color: g.inkMuted),
                ),
            ],
          ),
          const SizedBox(height: HoomiSpacing.sm),
          Wrap(
            spacing: HoomiSpacing.sm,
            runSpacing: HoomiSpacing.sm,
            children: [
              for (final t in tags)
                HChip(
                  label: t.name,
                  icon: selectedIds.contains(t.id) ? Icons.check_rounded : null,
                  selected: selectedIds.contains(t.id),
                  onTap: () => onToggle(t.id),
                ),
            ],
          ),
        ],
      ),
    );
  }
}
