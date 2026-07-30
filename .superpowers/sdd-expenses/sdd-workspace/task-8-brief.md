## Task 8: Build TransactionTagPicker widget

**Files:**
- Create: `lib/features/expenses/ui/widgets/transaction_tag_picker.dart`
- Test: `test/features/expenses/ui/widgets/transaction_tag_picker_test.dart`

**Interfaces:**
- Produces: `TransactionTagPicker({required List<TagOut> tags, required List<TagGroupOut> tagGroups, required List<String> selectedIds, required TagFilterMode mode, required ValueChanged<List<String>> onTagsChanged, required ValueChanged<TagFilterMode> onModeChanged, int maxVisibleChips, bool disabled})`.

- [ ] **Step 1: Write failing test**

```dart
// test/features/expenses/ui/widgets/transaction_tag_picker_test.dart
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/features/expenses/models/expenses_models.dart';
import 'package:hoomi_app/features/expenses/models/transaction_query.dart';
import 'package:hoomi_app/features/expenses/ui/widgets/transaction_tag_picker.dart';
import 'package:hoomi_app/l10n/app_localizations.dart';

void main() {
  Widget wrap(Widget child) => MaterialApp(
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        locale: const Locale('en'),
        home: Scaffold(body: child),
      );

  testWidgets('renders tags as chips with overflow counter', (tester) async {
    final tags = List.generate(
      5,
      (i) => TagOut(id: 't$i', name: 'Tag$i'),
    );
    var changed = <String>[];
    await tester.pumpWidget(wrap(TransactionTagPicker(
      tags: tags,
      tagGroups: const [],
      selectedIds: const ['t0', 't1', 't2'],
      mode: TagFilterMode.anyOf,
      maxVisibleChips: 2,
      onTagsChanged: (ids) => changed = ids,
      onModeChanged: (_) {},
    )));
    await tester.pump();
    expect(find.text('Tag0'), findsOneWidget);
    expect(find.text('+1 more'), findsOneWidget);
  });

  testWidgets('tapping chip toggles selection', (tester) async {
    final tags = [TagOut(id: 't1', name: 'Tag1')];
    List<String>? changed;
    await tester.pumpWidget(wrap(TransactionTagPicker(
      tags: tags,
      tagGroups: const [],
      selectedIds: const [],
      mode: TagFilterMode.anyOf,
      onTagsChanged: (ids) => changed = ids,
      onModeChanged: (_) {},
    )));
    await tester.pump();
    await tester.tap(find.text('Tag1'));
    expect(changed, ['t1']);
  });

  testWidgets('mode dropdown disabled when no tags selected', (tester) async {
    final tags = [TagOut(id: 't1', name: 'Tag1')];
    TagFilterMode? newMode;
    await tester.pumpWidget(wrap(TransactionTagPicker(
      tags: tags,
      tagGroups: const [],
      selectedIds: const [],
      mode: TagFilterMode.anyOf,
      onTagsChanged: (_) {},
      onModeChanged: (m) => newMode = m,
    )));
    await tester.pump();
    // Dropdown widget exists but is disabled.
    expect(find.byType(DropdownButton<TagFilterMode>), findsOneWidget);
    expect(tester.widget<DropdownButton<TagFilterMode>>(
            find.byType(DropdownButton<TagFilterMode>()))
        .onChanged,
        isNull);
    expect(newMode, isNull);
  });
}
```

- [ ] **Step 2: Run test to verify it fails**

Run: `cd /home/kinan/Other/Develope/hoomi_app && flutter test test/features/expenses/ui/widgets/transaction_tag_picker_test.dart`
Expected: FAIL — file does not exist.

- [ ] **Step 3: Implement widget**

```dart
// lib/features/expenses/ui/widgets/transaction_tag_picker.dart
import 'package:flutter/material.dart';

import '../../models/expenses_models.dart';
import '../../models/transaction_query.dart';

class TransactionTagPicker extends StatelessWidget {
  const TransactionTagPicker({
    super.key,
    required this.tags,
    required this.tagGroups,
    required this.selectedIds,
    required this.mode,
    required this.onTagsChanged,
    required this.onModeChanged,
    this.maxVisibleChips = 3,
    this.disabled = false,
  });

  final List<TagOut> tags;
  final List<TagGroupOut> tagGroups;
  final List<String> selectedIds;
  final TagFilterMode mode;
  final ValueChanged<List<String>> onTagsChanged;
  final ValueChanged<TagFilterMode> onModeChanged;
  final int maxVisibleChips;
  final bool disabled;

  void _toggle(String id) {
    final next = List<String>.from(selectedIds);
    if (next.remove(id)) {
      onTagsChanged(next);
    } else {
      onTagsChanged([...next, id]);
    }
  }

  String _modeLabel(TagFilterMode m) => switch (m) {
        TagFilterMode.anyOf => 'Match any tag',
        TagFilterMode.allOf => 'Match all tags',
        TagFilterMode.excludeAny => 'Exclude matching tags',
        TagFilterMode.excludeAll => 'Exclude all selected tags',
      };

  @override
  Widget build(BuildContext context) {
    final visible = tags.take(maxVisibleChips).toList();
    final overflow = tags.length - visible.length;
    return Wrap(
      spacing: 6,
      runSpacing: 6,
      crossAxisAlignment: WrapCrossAlignment.center,
      children: [
        ...visible.map((t) => FilterChip(
              label: Text(t.name),
              selected: selectedIds.contains(t.id),
              onSelected: disabled ? null : (_) => _toggle(t.id),
            )),
        if (overflow > 0)
          Chip(label: Text('+$overflow more')),
        SizedBox(
          width: 200,
          child: DropdownButton<TagFilterMode>(
            value: mode,
            isExpanded: true,
            onChanged: selectedIds.isEmpty || disabled
                ? null
                : (m) {
                    if (m != null) onModeChanged(m);
                  },
            items: TagFilterMode.values
                .map((m) => DropdownMenuItem(
                      value: m,
                      child: Text(_modeLabel(m), overflow: TextOverflow.ellipsis),
                    ))
                .toList(),
          ),
        ),
      ],
    );
  }
}
```

- [ ] **Step 4: Run test to verify it passes**

Run: `cd /home/kinan/Other/Develope/hoomi_app && flutter test test/features/expenses/ui/widgets/transaction_tag_picker_test.dart`
Expected: PASS.

- [ ] **Step 5: Commit**

```bash
git add lib/features/expenses/ui/widgets/transaction_tag_picker.dart test/features/expenses/ui/widgets/transaction_tag_picker_test.dart
git commit -m "feat(expenses): transaction tag picker widget"
```

---

