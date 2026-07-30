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
    await tester.pumpWidget(wrap(TransactionTagPicker(
      tags: tags,
      tagGroups: const [],
      selectedIds: const ['t0', 't1', 't2'],
      mode: TagFilterMode.anyOf,
      maxVisibleChips: 2,
      onTagsChanged: (_) {},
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
    expect(
      tester
          .widget<DropdownButton<TagFilterMode>>(
              find.byType(DropdownButton<TagFilterMode>))
          .onChanged,
      isNull,
    );
    expect(newMode, isNull);
  });
}