// Widget tests for the import/export, rule builder, and tag preset dialogs
// (Task 5).
//
// Coverage:
//   - Import dialog renders and dispatches to the file_picker seam with the
//     picked JSON, then invokes `controller.importFromJson`.
//   - Import dialog surfaces the imported-count message on success and the
//     invalid-JSON message on parse failure.
//   - Export dialog invokes the share_plus seam with the payload produced by
//     `controller.exportToJson`.
//   - Rule builder renders existing rules, allows adding a new rule via the
//     pattern/category/priority form, and exposes a delete action per row.
//   - Tag preset dialog renders the five preset rows (Food, Transportation,
//     Health, Entertainment, Home) and dispatches `controller.createPreset`
//     against the matching tag group, skipping names that already exist.

import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/core/theme/hoomi_colors.dart';
import 'package:hoomi_app/features/expenses/data/expenses_repository.dart';
import 'package:hoomi_app/features/expenses/models/expenses_models.dart';
import 'package:hoomi_app/features/expenses/data/expenses_templates_page_controller.dart';
import 'package:hoomi_app/features/expenses/ui/widgets/expenses_template_tools_dialogs.dart';
import 'package:hoomi_app/l10n/app_localizations.dart';
import 'package:mocktail/mocktail.dart';

class _MockRepo extends Mock implements ExpensesRepository {}

const Size _kDialogViewport = Size(800, 1600);

TemplateOut _tpl({
  required String id,
  required String name,
  String templateType = 'scheduled',
  TransactionType type = TransactionType.expense,
}) {
  return TemplateOut(
    id: id,
    groupId: 'g1',
    templateType: templateType,
    name: name,
    transactionType: type,
    amount: '100',
    scheduleType: ScheduleType.monthly,
    scheduleInterval: 1,
    scheduleNextTime: '1700000000000',
    tagIds: const <String>[],
  );
}

CategoryOut _cat(String id, {String name = 'C'}) =>
    CategoryOut(id: id, name: name);

TagOut _tag(String id, {String name = 'T', String? groupId}) =>
    TagOut(id: id, name: name, tagGroupId: groupId);

TagGroupOut _group(String id, {String name = 'G'}) =>
    TagGroupOut(id: id, name: name);

ImportRuleOut _rule({
  String id = 'r1',
  String pattern = '*amazon*',
  String? categoryId,
  int priority = 10,
}) => ImportRuleOut(
  id: id,
  payeePattern: pattern,
  categoryId: categoryId,
  priority: priority,
);

TemplatesPageController _makeController({
  List<TemplateOut> templates = const <TemplateOut>[],
  List<AccountOut> accounts = const <AccountOut>[],
  List<CategoryOut> categories = const <CategoryOut>[],
  List<TagOut> tags = const <TagOut>[],
  List<TagGroupOut> tagGroups = const <TagGroupOut>[],
  List<ImportRuleOut> importRules = const <ImportRuleOut>[],
  _MockRepo? repo,
}) {
  final mock = repo ?? _MockRepo();
  if (repo != null) {
    when(
      () => mock.fetchTemplates(cancelToken: any(named: 'cancelToken')),
    ).thenAnswer((_) async => templates);
    when(
      () => mock.fetchAccounts(cancelToken: any(named: 'cancelToken')),
    ).thenAnswer((_) async => accounts);
    when(
      () => mock.fetchCategories(cancelToken: any(named: 'cancelToken')),
    ).thenAnswer((_) async => categories);
    when(
      () => mock.fetchTagGroups(cancelToken: any(named: 'cancelToken')),
    ).thenAnswer((_) async => tagGroups);
    when(
      () => mock.fetchTags(cancelToken: any(named: 'cancelToken')),
    ).thenAnswer((_) async => tags);
    when(
      () => mock.fetchImportRules(cancelToken: any(named: 'cancelToken')),
    ).thenAnswer((_) async => importRules);
  }
  final controller = TemplatesPageController(
    repository: mock,
    cancelToken: CancelToken(),
  );
  controller.state = TemplatesPageState(
    tab: TemplatesPageTab.normal,
    query: '',
    filter: TemplatesFilter.none,
    sort: TemplatesSort.name,
    sortDir: TemplatesSortDir.asc,
    primaryAccountId: null,
    templates: templates,
    accounts: accounts,
    categories: categories,
    tags: tags,
    tagGroups: tagGroups,
    importRules: importRules,
    loading: false,
    mutationInFlight: false,
    presetInFlight: false,
  );
  return controller;
}

Widget _wrap({
  required TemplatesPageController controller,
  required Widget child,
}) {
  final container = ProviderContainer(
    overrides: [
      templatesPageControllerProvider.overrideWith((ref) => controller),
    ],
  );
  // Mirrors production: the templates screen keeps the (autoDispose)
  // controller alive while its dialogs are open — including after a dialog
  // pops, which in these tests is the home route itself.
  container.listen(templatesPageControllerProvider, (_, _) {});
  addTearDown(container.dispose);
  return UncontrolledProviderScope(
    container: container,
    child: MaterialApp(
      theme: ThemeData.light().copyWith(extensions: [HoomiColors.light]),
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      supportedLocales: AppLocalizations.supportedLocales,
      home: Scaffold(body: child),
    ),
  );
}

Future<void> _pumpDialog(
  WidgetTester tester, {
  required TemplatesPageController controller,
  required Widget child,
}) async {
  tester.view.physicalSize = _kDialogViewport;
  tester.view.devicePixelRatio = 1.0;
  addTearDown(tester.view.resetPhysicalSize);
  addTearDown(tester.view.resetDevicePixelRatio);
  await tester.pumpWidget(_wrap(controller: controller, child: child));
  await tester.pumpAndSettle();
}

void main() {
  setUpAll(() {
    registerFallbackValue(
      const TemplateCreate(
        name: '',
        scheduleType: ScheduleType.daily,
        scheduleInterval: 1,
        scheduleNextTime: '0',
      ),
    );
    registerFallbackValue(const TemplateUpdate());
    registerFallbackValue(const AssignTagsRequest());
    registerFallbackValue(
      const ImportRuleCreate(payeePattern: '', priority: 0),
    );
    registerFallbackValue(const TagCreate(name: ''));
  });

  // ---------------------------------------------------------------------------
  // Import dialog
  // ---------------------------------------------------------------------------

  group('TemplateImportDialog', () {
    testWidgets('renders title and pick-file button', (tester) async {
      final controller = _makeController();
      await _pumpDialog(
        tester,
        controller: controller,
        child: const TemplateImportDialog(),
      );
      expect(find.text('Import templates'), findsOneWidget);
      expect(find.byKey(const Key('templateTools.importPick')), findsOneWidget);
    });

    testWidgets(
      'pick-file invokes pickJsonFile and dispatches valid JSON to controller',
      (tester) async {
        const json =
            '[{"name":"A","transactionType":"expense","amount":"5",'
            '"scheduleType":"daily","scheduleInterval":1,'
            '"scheduleNextTime":"1700000000000"}]';
        final repo = _MockRepo();
        TemplateCreate? captured;
        when(
          () => repo.createTemplate(
            any(),
            cancelToken: any(named: 'cancelToken'),
          ),
        ).thenAnswer((inv) async {
          captured = inv.positionalArguments[0] as TemplateCreate;
          return _tpl(id: 'new', name: captured!.name);
        });
        when(
          () => repo.fetchTemplates(cancelToken: any(named: 'cancelToken')),
        ).thenAnswer((_) async => <TemplateOut>[]);

        final controller = _makeController(repo: repo);
        await _pumpDialog(
          tester,
          controller: controller,
          child: TemplateImportDialog(pickJsonFile: () async => json),
        );

        await tester.tap(find.byKey(const Key('templateTools.importPick')));
        await tester.pumpAndSettle();

        expect(captured, isNotNull);
        expect(captured!.name, 'A');
        expect(controller.state.importResult?.imported, 1);
        expect(controller.state.importResult?.failed, 0);
      },
    );

    testWidgets(
      'invalid JSON surfaces the invalid-JSON message and increments failed',
      (tester) async {
        final repo = _MockRepo();
        when(
          () => repo.createTemplate(
            any(),
            cancelToken: any(named: 'cancelToken'),
          ),
        ).thenAnswer((_) async => _tpl(id: 'new', name: 'placeholder'));
        when(
          () => repo.fetchTemplates(cancelToken: any(named: 'cancelToken')),
        ).thenAnswer((_) async => <TemplateOut>[]);

        final controller = _makeController(repo: repo);
        await _pumpDialog(
          tester,
          controller: controller,
          child: TemplateImportDialog(pickJsonFile: () async => 'not json'),
        );

        await tester.tap(find.byKey(const Key('templateTools.importPick')));
        await tester.pumpAndSettle();

        expect(find.text('Invalid JSON file.'), findsOneWidget);
        expect(controller.state.importResult?.failed, greaterThanOrEqualTo(1));
        expect(controller.state.importResult?.imported, 0);
      },
    );

    testWidgets('user-cancelled pick leaves the dialog open with a message', (
      tester,
    ) async {
      final controller = _makeController();
      await _pumpDialog(
        tester,
        controller: controller,
        child: TemplateImportDialog(pickJsonFile: () async => null),
      );
      await tester.tap(find.byKey(const Key('templateTools.importPick')));
      await tester.pumpAndSettle();
      expect(find.text('No file selected.'), findsOneWidget);
      // Dialog remains mounted.
      expect(find.text('Import templates'), findsOneWidget);
    });
  });

  // ---------------------------------------------------------------------------
  // Export dialog
  // ---------------------------------------------------------------------------

  group('TemplateExportDialog', () {
    testWidgets('share invokes shareJsonFile with export payload', (
      tester,
    ) async {
      final controller = _makeController(
        templates: [_tpl(id: '1', name: 'Alpha')],
      );

      String? capturedName;
      String? capturedContent;
      await _pumpDialog(
        tester,
        controller: controller,
        child: TemplateExportDialog(
          shareJsonFile: (filename, content) async {
            capturedName = filename;
            capturedContent = content;
          },
        ),
      );

      await tester.tap(find.byKey(const Key('templateTools.exportShare')));
      await tester.pumpAndSettle();

      expect(capturedName, isNotNull);
      expect(capturedName, startsWith('hoomi-templates-'));
      expect(capturedName, endsWith('.json'));
      expect(capturedContent, isNotNull);
      expect(capturedContent!, contains('"name":"Alpha"'));
    });
  });

  // ---------------------------------------------------------------------------
  // Rule builder
  // ---------------------------------------------------------------------------

  group('TemplateRuleBuilder', () {
    testWidgets('renders title, form fields, and existing rules', (
      tester,
    ) async {
      final controller = _makeController(
        categories: [_cat('c1', name: 'Food')],
        importRules: [_rule(id: 'r1', pattern: '*amazon*')],
      );
      await _pumpDialog(
        tester,
        controller: controller,
        child: const TemplateRuleBuilder(),
      );

      expect(find.text('Import rules'), findsOneWidget);
      expect(
        find.byKey(const Key('templateTools.rulePattern')),
        findsOneWidget,
      );
      expect(
        find.byKey(const Key('templateTools.ruleCategory')),
        findsOneWidget,
      );
      expect(
        find.byKey(const Key('templateTools.rulePriority')),
        findsOneWidget,
      );
      expect(find.byKey(const Key('templateTools.ruleAdd')), findsOneWidget);
      expect(find.byKey(const Key('templateTools.ruleRow.r1')), findsOneWidget);
    });

    testWidgets('empty state when no rules exist', (tester) async {
      final controller = _makeController();
      await _pumpDialog(
        tester,
        controller: controller,
        child: const TemplateRuleBuilder(),
      );
      expect(find.text('No rules yet.'), findsOneWidget);
    });

    testWidgets('add form posts ImportRuleCreate via controller.addRule', (
      tester,
    ) async {
      final repo = _MockRepo();
      ImportRuleCreate? captured;
      when(
        () => repo.createImportRule(
          any(),
          cancelToken: any(named: 'cancelToken'),
        ),
      ).thenAnswer((inv) async {
        captured = inv.positionalArguments[0] as ImportRuleCreate;
        return const ImportRuleCreated(id: 'r99');
      });
      when(
        () => repo.fetchImportRules(cancelToken: any(named: 'cancelToken')),
      ).thenAnswer(
        (_) async => <ImportRuleOut>[
          _rule(id: 'r1'),
          _rule(id: 'r99', pattern: '*x*'),
        ],
      );

      final controller = _makeController(repo: repo);
      await _pumpDialog(
        tester,
        controller: controller,
        child: const TemplateRuleBuilder(),
      );

      await tester.enterText(
        find.byKey(const Key('templateTools.rulePattern')),
        '*netflix*',
      );
      await tester.enterText(
        find.byKey(const Key('templateTools.rulePriority')),
        '7',
      );
      await tester.pump();
      await tester.tap(find.byKey(const Key('templateTools.ruleAdd')));
      await tester.pumpAndSettle();

      expect(captured, isNotNull);
      expect(captured!.payeePattern, '*netflix*');
      expect(captured!.priority, 7);
      expect(captured!.categoryId, isNull);
    });

    testWidgets('empty pattern shows validation message and does not submit', (
      tester,
    ) async {
      final repo = _MockRepo();
      var createCalls = 0;
      when(
        () => repo.createImportRule(
          any(),
          cancelToken: any(named: 'cancelToken'),
        ),
      ).thenAnswer((_) async {
        createCalls++;
        return const ImportRuleCreated(id: 'r99');
      });
      when(
        () => repo.fetchImportRules(cancelToken: any(named: 'cancelToken')),
      ).thenAnswer((_) async => const <ImportRuleOut>[]);

      final controller = _makeController(repo: repo);
      await _pumpDialog(
        tester,
        controller: controller,
        child: const TemplateRuleBuilder(),
      );

      await tester.tap(find.byKey(const Key('templateTools.ruleAdd')));
      await tester.pump();

      expect(createCalls, 0);
      expect(find.text('Payee pattern is required.'), findsOneWidget);
    });

    testWidgets('delete action invokes controller.deleteRule', (tester) async {
      final repo = _MockRepo();
      var deleteCalls = 0;
      String? deletedId;
      when(
        () => repo.deleteImportRule(
          any(),
          cancelToken: any(named: 'cancelToken'),
        ),
      ).thenAnswer((inv) async {
        deleteCalls++;
        deletedId = inv.positionalArguments[0] as String;
      });
      when(
        () => repo.fetchImportRules(cancelToken: any(named: 'cancelToken')),
      ).thenAnswer((_) async => const <ImportRuleOut>[]);

      final controller = _makeController(
        repo: repo,
        importRules: [_rule(id: 'r1', pattern: '*amazon*')],
      );
      await _pumpDialog(
        tester,
        controller: controller,
        child: const TemplateRuleBuilder(),
      );

      await tester.tap(find.byKey(const Key('templateTools.ruleDelete.r1')));
      await tester.pumpAndSettle();

      expect(deleteCalls, 1);
      expect(deletedId, 'r1');
    });
  });

  // ---------------------------------------------------------------------------
  // Tag preset dialog
  // ---------------------------------------------------------------------------

  group('TemplateTagPreset', () {
    testWidgets('renders the five preset rows', (tester) async {
      final controller = _makeController(
        tagGroups: [
          _group('g1', name: 'Food'),
          _group('g2', name: 'Transportation'),
          _group('g3', name: 'Health'),
          _group('g4', name: 'Entertainment'),
          _group('g5', name: 'Home'),
        ],
      );
      await _pumpDialog(
        tester,
        controller: controller,
        child: const TemplateTagPreset(),
      );

      expect(find.text('Tag presets'), findsOneWidget);
      expect(find.text('Food'), findsOneWidget);
      expect(find.text('Transportation'), findsOneWidget);
      expect(find.text('Health'), findsOneWidget);
      expect(find.text('Entertainment'), findsOneWidget);
      expect(find.text('Home'), findsOneWidget);
      expect(
        find.byKey(const Key('templateTools.presetCreate.food')),
        findsOneWidget,
      );
      expect(
        find.byKey(const Key('templateTools.presetCreate.transportation')),
        findsOneWidget,
      );
    });

    testWidgets(
      'create invokes controller.createPreset against the selected group',
      (tester) async {
        final repo = _MockRepo();
        when(
          () => repo.fetchTags(
            tagGroupId: any(named: 'tagGroupId'),
            cancelToken: any(named: 'cancelToken'),
          ),
        ).thenAnswer((_) async => const <TagOut>[]);
        when(
          () => repo.createTag(any(), cancelToken: any(named: 'cancelToken')),
        ).thenAnswer((inv) async {
          final body = inv.positionalArguments[0] as TagCreate;
          return _tag('new', name: body.name, groupId: body.tagGroupId);
        });

        final controller = _makeController(
          repo: repo,
          tagGroups: [_group('g-food', name: 'Food')],
        );
        await _pumpDialog(
          tester,
          controller: controller,
          child: const TemplateTagPreset(),
        );

        await _openGroupDropdown(tester);
        await _pickGroupOption(tester, 'g-food', 'Food');
        await tester.tap(
          find.byKey(const Key('templateTools.presetCreate.food')),
        );
        await tester.pumpAndSettle();

        // Five tags were created for the Food preset.
        final tags = controller.state.tags;
        expect(tags.length, 5);
        expect(
          tags.map((t) => t.name),
          containsAll(<String>[
            'Groceries',
            'Restaurants',
            'Coffee',
            'Snacks',
            'Delivery',
          ]),
        );
      },
    );

    testWidgets(
      'create skips tag names that already exist in the selected group',
      (tester) async {
        final repo = _MockRepo();
        var createCalls = 0;
        when(
          () => repo.fetchTags(
            tagGroupId: any(named: 'tagGroupId'),
            cancelToken: any(named: 'cancelToken'),
          ),
        ).thenAnswer((_) async => [_tag('existing', name: 'Groceries')]);
        when(
          () => repo.createTag(any(), cancelToken: any(named: 'cancelToken')),
        ).thenAnswer((inv) async {
          createCalls++;
          final body = inv.positionalArguments[0] as TagCreate;
          return _tag('new', name: body.name, groupId: body.tagGroupId);
        });

        final controller = _makeController(
          repo: repo,
          tagGroups: [_group('g-food', name: 'Food')],
        );
        await _pumpDialog(
          tester,
          controller: controller,
          child: const TemplateTagPreset(),
        );

        await _openGroupDropdown(tester);
        await _pickGroupOption(tester, 'g-food', 'Food');
        await tester.tap(
          find.byKey(const Key('templateTools.presetCreate.food')),
        );
        await tester.pumpAndSettle();

        // Only four of the five preset tags are new.
        expect(createCalls, 4);
      },
    );

    testWidgets(
      'create uses the explicitly selected group ID even when another '
      'group name matches the localized preset label',
      (tester) async {
        final repo = _MockRepo();
        String? fetchedGroupId;
        String? createdGroupId;
        when(
          () => repo.fetchTags(
            tagGroupId: any(named: 'tagGroupId'),
            cancelToken: any(named: 'cancelToken'),
          ),
        ).thenAnswer((inv) async {
          fetchedGroupId = inv.namedArguments[#tagGroupId] as String?;
          return const <TagOut>[];
        });
        when(
          () => repo.createTag(any(), cancelToken: any(named: 'cancelToken')),
        ).thenAnswer((inv) async {
          final body = inv.positionalArguments[0] as TagCreate;
          createdGroupId = body.tagGroupId;
          return _tag('new', name: body.name, groupId: body.tagGroupId);
        });

        // Two groups: one whose name matches the localized "Food" preset
        // label, and one whose name does not. The test picks the
        // non-matching group to prove the dialog does not infer the
        // target group from a localized-name lookup.
        final controller = _makeController(
          repo: repo,
          tagGroups: [
            _group('g-food', name: 'Food'),
            _group('g-spending', name: 'My Spending'),
          ],
        );
        await _pumpDialog(
          tester,
          controller: controller,
          child: const TemplateTagPreset(),
        );

        await _openGroupDropdown(tester);
        await _pickGroupOption(tester, 'g-spending', 'My Spending');
        await tester.tap(
          find.byKey(const Key('templateTools.presetCreate.food')),
        );
        await tester.pumpAndSettle();

        // The explicitly-selected group ID — not the localized-name-
        // matching group — drove both fetch and create.
        expect(fetchedGroupId, 'g-spending');
        expect(createdGroupId, 'g-spending');
        expect(controller.state.tags.length, 5);
        expect(
          controller.state.tags.every((t) => t.tagGroupId == 'g-spending'),
          isTrue,
        );
      },
    );
  });
}

/// Open the `TemplateTagPreset` group dropdown. The trigger widget lives
/// inside the dialog's main tree; tapping it mounts the menu in an
/// overlay.
Future<void> _openGroupDropdown(WidgetTester tester) async {
  await tester.tap(find.byKey(const Key('templateTools.presetGroup')));
  await tester.pumpAndSettle();
}

/// Pick a dropdown option by its visible label rendered in the overlay.
///
/// `DropdownButtonFormField` keeps its menu items in three places at once
/// once the menu is open: the preset-row Text (in the dialog body), the
/// offstage `DropdownMenuItem` (still mounted inside the dialog, wrapped
/// in `Offstage`), and a popup-menu Text inside a `PopupRoute` overlay.
/// Only the popup-menu copy can receive pointer events; tapping the
/// offstage `DropdownMenuItem` via `find.byKey` or `find.widgetWithText`
/// logs an offstage hit-test warning. The popup-menu Text is added last
/// in tree order, so `find.text(label).last` selects exactly that copy
/// and produces a real, visible hit-test target.
Future<void> _pickGroupOption(
  WidgetTester tester,
  String groupId,
  String label,
) async {
  // Sanity check: the option's underlying DropdownMenuItem is present in
  // the tree (helpful failure if _openGroupDropdown did not run first).
  expect(
    find.byKey(Key('templateTools.presetGroupOption.$groupId')),
    findsOneWidget,
    reason:
        'Dropdown option "$label" (id=$groupId) is not in the tree — '
        'did _openGroupDropdown run first?',
  );
  // Tap the last Text matching the label — this is the popup-menu copy
  // (added last in tree order when the menu opened).
  final matches = find.text(label);
  expect(
    matches,
    findsWidgets,
    reason: 'No "$label" text found — dropdown may not be open.',
  );
  await tester.tap(matches.last);
  await tester.pumpAndSettle();
}
