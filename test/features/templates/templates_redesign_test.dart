import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/core/api/app_exception.dart';
import 'package:hoomi_app/core/websocket/websocket_event.dart';
import 'package:hoomi_app/core/websocket/websocket_provider.dart';
import 'package:hoomi_app/core/widgets/confirm_delete_sheet.dart';
import 'package:hoomi_app/core/widgets/glass/glass.dart';
import 'package:hoomi_app/features/items/models/item_models.dart';
import 'package:hoomi_app/features/locations/data/locations_repository.dart';
import 'package:hoomi_app/features/locations/data/taxonomy_controller.dart';
import 'package:hoomi_app/features/locations/models/location_models.dart';
import 'package:hoomi_app/features/tags/data/tags_repository.dart';
import 'package:hoomi_app/features/templates/data/templates_providers.dart';
import 'package:hoomi_app/features/templates/data/templates_repository.dart';
import 'package:hoomi_app/features/templates/ui/template_detail_screen.dart';
import 'package:hoomi_app/features/templates/ui/templates_screen.dart';
import 'package:hoomi_app/features/templates/ui/widgets/template_create_item_sheet.dart';
import 'package:hoomi_app/features/templates/ui/widgets/template_form_sheet.dart';
import 'package:mocktail/mocktail.dart';

import '../../helpers/screen_matrix.dart';

class _MockTemplatesRepository extends Mock implements TemplatesRepository {}

class _MockLocationsRepository extends Mock implements LocationsRepository {}

class _MockTagsRepository extends Mock implements TagsRepository {}

class _FakeTaxonomyController extends TaxonomyController {
  _FakeTaxonomyController()
    : super(
        locationsRepository: _MockLocationsRepository(),
        tagsRepository: _MockTagsRepository(),
        cancelToken: CancelToken(),
      ) {
    state = state.copyWith(
      locationTree: const [LocationTreeNode(id: 'loc-1', name: 'Office')],
      locationsStatus: TaxonomyLoadStatus.loaded,
      tagsStatus: TaxonomyLoadStatus.loaded,
    );
  }

  @override
  Future<void> load() async {}

  @override
  Future<void> refresh() async {}
}

final _t0 = DateTime.utc(2026, 5, 1);

final _laptop = ItemTemplateOut(
  id: 'tpl-1',
  name: 'Laptop',
  description: 'Work laptops',
  createdAt: _t0,
  updatedAt: _t0,
  defaultName: 'Company laptop',
  defaultQuantity: 2,
  defaultManufacturer: 'Lenovo',
  defaultInsured: true,
  defaultLocation: const TemplateRef(id: 'loc-1', name: 'Office'),
  defaultTags: const [TemplateRef(id: 'tag-1', name: 'IT')],
  fields: const [TemplateField(id: 'f-1', name: 'Serial', textValue: 'SN-1')],
  usageCount: 7,
);

final _summary = ItemTemplateSummary(
  id: 'tpl-1',
  name: 'Laptop',
  description: 'Work laptops',
  createdAt: _t0,
  updatedAt: _t0,
  usageCount: 7,
);

List<Override> _overrides(TemplatesRepository repo) => [
  templatesRepositoryProvider.overrideWithValue(repo),
  templatePermissionsProvider.overrideWithValue((
    create: true,
    edit: true,
    delete: true,
  )),
  wsEventStreamProvider.overrideWith((ref) => const Stream<WsEvent>.empty()),
  taxonomyControllerProvider.overrideWith((ref) => _FakeTaxonomyController()),
];

void main() {
  late _MockTemplatesRepository repo;

  setUp(() {
    repo = _MockTemplatesRepository();
    when(
      () => repo.fetchTemplates(),
    ).thenAnswer((_) async => TemplatesPage(items: [_summary], total: 1));
    when(() => repo.fetchTemplate('tpl-1')).thenAnswer((_) async => _laptop);
  });

  Future<void> pumpList(WidgetTester tester) => pumpScreenAt(
    tester,
    screenBuilder: () => const TemplatesScreen(),
    overrides: _overrides(repo),
  );

  testWidgets('Use on template opens create-item sheet', (tester) async {
    await pumpList(tester);

    await tester.tap(find.widgetWithText(HButton, 'Use'));
    await tester.pumpAndSettle();

    expect(find.byType(TemplateCreateItemSheet), findsOneWidget);
    expect(find.text('Create item from template'), findsOneWidget);
    expect(
      find.widgetWithText(TextFormField, 'Company laptop'),
      findsOneWidget,
    );
  });

  group('templates keep-list', () {
    testWidgets('row shows the description, usage and the template hue', (
      tester,
    ) async {
      await pumpList(tester);

      expect(find.text('Search templates'), findsOneWidget);
      // The list model has no defaults; rows never fetch the full template.
      expect(find.text('Work laptops'), findsOneWidget);
      verifyNever(() => repo.fetchTemplate(any()));
      expect(find.text('7 items created'), findsOneWidget);
      expect(find.byType(HThumb), findsOneWidget);
      expect(tester.widget<HThumb>(find.byType(HThumb)).hue, 215);
    });

    testWidgets('search clears back to the full list', (tester) async {
      await pumpList(tester);

      await tester.enterText(find.byType(TextField), 'zzz');
      await tester.pump();
      expect(find.text('No templates match'), findsOneWidget);

      await tester.tap(find.byTooltip('Clear'));
      await tester.pump();
      expect(find.text('No templates match'), findsNothing);
      expect(find.text('Laptop'), findsOneWidget);
    });

    testWidgets('not-found detail goes back to the templates list', (
      tester,
    ) async {
      when(
        () => repo.fetchTemplate('gone'),
      ).thenThrow(const NotFoundException(message: 'gone'));
      final router = await pumpScreenAt(
        tester,
        screenBuilder: () => const TemplateDetailScreen(templateId: 'gone'),
        overrides: _overrides(repo),
      );

      await tester.tap(find.text('Back to templates'));
      await tester.pumpAndSettle();
      expect(
        router.routerDelegate.currentConfiguration.last.matchedLocation,
        '/templates',
      );
    });

    testWidgets('New template FAB opens the form sheet', (tester) async {
      await pumpList(tester);

      await tester.tap(find.widgetWithText(HFab, 'New template'));
      await tester.pumpAndSettle();
      expect(find.byType(TemplateFormSheet), findsOneWidget);
      expect(find.text('Create template'), findsOneWidget);
      expect(find.text('Save template'), findsOneWidget);
    });

    testWidgets('kebab keeps Edit, Duplicate and a glass Delete confirm', (
      tester,
    ) async {
      await pumpList(tester);

      await tester.tap(find.byTooltip('More actions for Laptop'));
      await tester.pumpAndSettle();
      expect(find.text('Edit template'), findsOneWidget);
      expect(find.text('Duplicate template'), findsOneWidget);
      await tester.tap(find.text('Delete template'));
      await tester.pumpAndSettle();

      expect(find.byType(ConfirmDeleteSheet), findsOneWidget);
      expect(find.byType(AlertDialog), findsNothing);
      expect(find.text('Delete template?'), findsOneWidget);
      await tester.tap(find.text('Keep template'));
      await tester.pumpAndSettle();
      verifyNever(() => repo.deleteTemplate(any()));
    });

    testWidgets('detail keeps edit, menu, defaults facts and Create item', (
      tester,
    ) async {
      await pumpScreenAt(
        tester,
        screenBuilder: () => const TemplateDetailScreen(templateId: 'tpl-1'),
        overrides: _overrides(repo),
        height: 2000,
      );

      expect(find.byTooltip('Edit template'), findsOneWidget);
      expect(find.byType(HFacts), findsWidgets);
      expect(find.text('Item defaults'), findsOneWidget);
      expect(find.widgetWithText(HButton, 'Create item'), findsOneWidget);

      await tester.tap(find.byTooltip('More actions for Laptop'));
      await tester.pumpAndSettle();
      expect(find.text('Duplicate template'), findsOneWidget);
      expect(find.text('Delete template'), findsOneWidget);
    });

    testWidgets('list renders across widths, RTL and large text', (
      tester,
    ) async {
      await pumpScreenMatrix(
        tester,
        screenBuilder: () => const TemplatesScreen(),
        overrides: _overrides(repo),
      );
    });
  });
}
