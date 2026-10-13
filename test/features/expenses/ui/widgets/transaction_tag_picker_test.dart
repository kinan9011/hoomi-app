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

  testWidgets('selected tags stay visible and "+N more" expands the rest', (
    tester,
  ) async {
    final tags = List.generate(5, (i) => TagOut(id: 't$i', name: 'Tag$i'));
    await tester.pumpWidget(
      wrap(
        TransactionTagPicker(
          tags: tags,
          tagGroups: const [],
          selectedIds: const ['t4'],
          mode: TagFilterMode.anyOf,
          maxVisibleChips: 2,
          onTagsChanged: (_) {},
          onModeChanged: (_) {},
        ),
      ),
    );
    await tester.pump();
    // Selected tag t4 is shown first even though it is last in the list.
    expect(find.text('Tag4'), findsOneWidget);
    expect(find.text('Tag0'), findsOneWidget);
    expect(find.text('Tag1'), findsNothing);
    expect(find.text('+3 more'), findsOneWidget);

    await tester.tap(find.text('+3 more'));
    await tester.pump();
    for (var i = 0; i < 5; i++) {
      expect(find.text('Tag$i'), findsOneWidget);
    }
    expect(find.textContaining('more'), findsNothing);
  });

  testWidgets('tapping chip toggles selection', (tester) async {
    final tags = [TagOut(id: 't1', name: 'Tag1')];
    List<String>? changed;
    await tester.pumpWidget(
      wrap(
        TransactionTagPicker(
          tags: tags,
          tagGroups: const [],
          selectedIds: const [],
          mode: TagFilterMode.anyOf,
          onTagsChanged: (ids) => changed = ids,
          onModeChanged: (_) {},
        ),
      ),
    );
    await tester.pump();
    await tester.tap(find.text('Tag1'));
    expect(changed, ['t1']);
  });

  testWidgets('mode dropdown only appears once a tag is selected', (
    tester,
  ) async {
    final tags = [TagOut(id: 't1', name: 'Tag1')];
    await tester.pumpWidget(
      wrap(
        TransactionTagPicker(
          tags: tags,
          tagGroups: const [],
          selectedIds: const [],
          mode: TagFilterMode.anyOf,
          onTagsChanged: (_) {},
          onModeChanged: (_) {},
        ),
      ),
    );
    await tester.pump();
    expect(find.byType(DropdownButton<TagFilterMode>), findsNothing);

    TagFilterMode? newMode;
    await tester.pumpWidget(
      wrap(
        TransactionTagPicker(
          tags: tags,
          tagGroups: const [],
          selectedIds: const ['t1'],
          mode: TagFilterMode.anyOf,
          onTagsChanged: (_) {},
          onModeChanged: (m) => newMode = m,
        ),
      ),
    );
    await tester.pump();
    expect(find.byType(DropdownButton<TagFilterMode>), findsOneWidget);
    await tester.tap(find.byType(DropdownButton<TagFilterMode>));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Match all tags').last);
    await tester.pumpAndSettle();
    expect(newMode, TagFilterMode.allOf);
  });
}
