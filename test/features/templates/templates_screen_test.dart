import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/core/api/app_exception.dart';
import 'package:hoomi_app/core/websocket/websocket_event.dart';
import 'package:hoomi_app/core/websocket/websocket_provider.dart';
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
import 'package:mocktail/mocktail.dart';

import '../../helpers/screen_matrix.dart';
import '../../helpers/glass_scroll.dart';

class _MockTemplatesRepository extends Mock implements TemplatesRepository {}

class _MockLocationsRepository extends Mock implements LocationsRepository {}

class _MockTagsRepository extends Mock implements TagsRepository {}

/// Taxonomy with one location, no network.
class _FakeTaxonomyController extends TaxonomyController {
  _FakeTaxonomyController()
    : super(
        locationsRepository: _MockLocationsRepository(),
        tagsRepository: _MockTagsRepository(),
        cancelToken: CancelToken(),
      ) {
    state = state.copyWith(
      locationTree: const [LocationTreeNode(id: 'loc-2', name: 'Garage')],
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

ItemTemplateSummary _summary(
  String id,
  String name, {
  String? desc,
  int usageCount = 0,
}) => ItemTemplateSummary(
  id: id,
  name: name,
  description: desc,
  createdAt: _t0,
  updatedAt: _t0,
  usageCount: usageCount,
);

final _laptop = ItemTemplateOut(
  id: 'tpl-1',
  name: 'Laptop',
  description: 'Work laptops',
  notes: 'Check the charger',
  createdAt: _t0,
  updatedAt: _t0,
  defaultName: 'Company laptop',
  defaultQuantity: 2,
  defaultManufacturer: 'Lenovo',
  defaultInsured: true,
  defaultLocation: const TemplateRef(id: 'loc-1', name: 'Office'),
  defaultTags: const [TemplateRef(id: 'tag-1', name: 'IT')],
  includeWarrantyFields: true,
  fields: const [TemplateField(id: 'f-1', name: 'Serial', textValue: 'SN-1')],
  usageCount: 7,
);

const _allPerms = (create: true, edit: true, delete: true);
const _noPerms = (create: false, edit: false, delete: false);

List<Override> _overrides(
  TemplatesRepository repo, {
  TemplatePermissions perms = _allPerms,
}) => [
  templatesRepositoryProvider.overrideWithValue(repo),
  templatePermissionsProvider.overrideWithValue(perms),
  wsEventStreamProvider.overrideWith((ref) => const Stream<WsEvent>.empty()),
  taxonomyControllerProvider.overrideWith((ref) => _FakeTaxonomyController()),
];

/// Drops keyboard focus (a focused field keeps scrolling itself back into
/// view), scrolls [finder] into view and taps it.
Future<void> _tapInSheet(WidgetTester tester, Finder finder) async {
  FocusManager.instance.primaryFocus?.unfocus();
  await tester.pumpAndSettle();
  await tester.ensureCentered(finder);
  await tester.pumpAndSettle();
  await tester.tap(finder);
}

TemplatesPage _page(List<ItemTemplateSummary> items) =>
    TemplatesPage(items: items, total: items.length);

void main() {
  setUpAll(() {
    registerFallbackValue(const TemplateCreateBody(name: 'fallback'));
  });

  late _MockTemplatesRepository repo;

  setUp(() {
    repo = _MockTemplatesRepository();
  });

  group('TemplatesScreen', () {
    testWidgets('lists templates and filters them by search', (tester) async {
      when(() => repo.fetchTemplates()).thenAnswer(
        (_) async => _page([
          _summary('1', 'Laptop', desc: 'Work laptops', usageCount: 3),
          _summary('2', 'Power drill'),
        ]),
      );
      await pumpScreenAt(
        tester,
        screenBuilder: () => const TemplatesScreen(),
        overrides: _overrides(repo),
      );

      expect(find.text('Laptop'), findsOneWidget);
      expect(find.text('Work laptops'), findsOneWidget);
      expect(find.text('Power drill'), findsOneWidget);
      // TPL7 usage count on each card.
      expect(find.text('3 items created'), findsOneWidget);
      expect(find.text('No items created yet'), findsOneWidget);
      expect(find.text('New template'), findsOneWidget); // FAB

      await tester.enterText(find.byType(TextField), 'drill');
      await tester.pump();
      expect(find.text('Laptop'), findsNothing);
      expect(find.text('Power drill'), findsOneWidget);

      await tester.enterText(find.byType(TextField), 'zzz');
      await tester.pump();
      expect(find.text('No templates match'), findsOneWidget);
    });

    testWidgets('empty state offers create only with permission', (
      tester,
    ) async {
      when(() => repo.fetchTemplates()).thenAnswer((_) async => _page([]));
      await pumpScreenAt(
        tester,
        screenBuilder: () => const TemplatesScreen(),
        overrides: _overrides(repo),
      );
      expect(find.text('No templates'), findsOneWidget);
      expect(find.text('Create template'), findsOneWidget);

      await pumpScreenAt(
        tester,
        screenBuilder: () => const TemplatesScreen(),
        overrides: _overrides(repo, perms: _noPerms),
      );
      expect(find.text('No templates'), findsOneWidget);
      expect(find.text('Create template'), findsNothing);
    });

    testWidgets('read-only users get no action menu or FAB', (tester) async {
      when(
        () => repo.fetchTemplates(),
      ).thenAnswer((_) async => _page([_summary('1', 'Laptop')]));
      await pumpScreenAt(
        tester,
        screenBuilder: () => const TemplatesScreen(),
        overrides: _overrides(repo, perms: _noPerms),
      );
      expect(find.text('Laptop'), findsOneWidget);
      expect(find.byIcon(Icons.more_vert), findsNothing);
      expect(find.byType(HFab), findsNothing);
    });

    testWidgets('load failure shows retry that refetches', (tester) async {
      var calls = 0;
      when(() => repo.fetchTemplates()).thenAnswer((_) async {
        calls++;
        if (calls == 1) throw const NetworkException(message: 'offline');
        return _page([_summary('1', 'Laptop')]);
      });
      await pumpScreenAt(
        tester,
        screenBuilder: () => const TemplatesScreen(),
        overrides: _overrides(repo),
      );
      expect(
        find.text('Could not load templates. Pull down to retry.'),
        findsOneWidget,
      );

      await tester.tap(find.text('Retry'));
      await tester.pumpAndSettle();
      expect(find.text('Laptop'), findsOneWidget);
    });

    testWidgets('create validates the name and sends the defaults', (
      tester,
    ) async {
      var list = <ItemTemplateSummary>[_summary('1', 'Laptop')];
      when(() => repo.fetchTemplates()).thenAnswer((_) async => _page(list));
      when(() => repo.createTemplate(any())).thenAnswer((inv) async {
        final body = inv.positionalArguments.first as TemplateCreateBody;
        list = [...list, _summary('2', body.name)];
        return _laptop.copyWith(id: '2', name: body.name);
      });
      await pumpScreenAt(
        tester,
        screenBuilder: () => const TemplatesScreen(),
        overrides: _overrides(repo),
      );

      await tester.tap(find.byType(HFab));
      await tester.pumpAndSettle();
      await _tapInSheet(tester, find.text('Save template'));
      await tester.pumpAndSettle();
      expect(find.text('Template name is required.'), findsOneWidget);
      verifyNever(() => repo.createTemplate(any()));

      await tester.enterText(
        find.widgetWithText(TextFormField, 'Template name'),
        'Drill',
      );
      await tester.enterText(
        find.widgetWithText(TextFormField, 'Quantity'),
        '3',
      );
      await _tapInSheet(tester, find.text('Save template'));
      await tester.pumpAndSettle();

      final body =
          verify(() => repo.createTemplate(captureAny())).captured.single
              as TemplateCreateBody;
      expect(body.name, 'Drill');
      expect(body.defaultQuantity, 3);
      expect(find.text('Template created'), findsOneWidget);
      expect(find.text('Drill'), findsOneWidget); // list refetched
    });

    testWidgets('duplicate from the card menu names the copy', (tester) async {
      when(
        () => repo.fetchTemplates(),
      ).thenAnswer((_) async => _page([_summary('1', 'Laptop')]));
      when(
        () => repo.duplicateTemplate('1', name: any(named: 'name')),
      ).thenAnswer((_) async => _laptop);
      await pumpScreenAt(
        tester,
        screenBuilder: () => const TemplatesScreen(),
        overrides: _overrides(repo),
      );

      await tester.tap(find.byIcon(Icons.more_vert));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Duplicate template'));
      await tester.pumpAndSettle();

      verify(
        () => repo.duplicateTemplate('1', name: 'Laptop (copy)'),
      ).called(1);
      expect(find.text('Template duplicated'), findsOneWidget);
    });
  });

  group('TemplateDetailScreen', () {
    Future<void> pumpDetail(
      WidgetTester tester, {
      TemplatePermissions perms = _allPerms,
    }) => pumpScreenAt(
      tester,
      screenBuilder: () => const TemplateDetailScreen(templateId: 'tpl-1'),
      overrides: _overrides(repo, perms: perms),
    );

    testWidgets('shows defaults, tags and custom fields', (tester) async {
      when(() => repo.fetchTemplate('tpl-1')).thenAnswer((_) async => _laptop);
      await pumpScreenAt(
        tester,
        screenBuilder: () => const TemplateDetailScreen(templateId: 'tpl-1'),
        overrides: _overrides(repo),
        height: 2000,
      );

      expect(find.text('Work laptops'), findsOneWidget);
      expect(find.text('Company laptop'), findsOneWidget);
      expect(find.text('Office'), findsOneWidget);
      expect(find.text('IT'), findsOneWidget);
      expect(find.text('Lenovo'), findsOneWidget);
      expect(find.text('Serial'), findsOneWidget);
      expect(find.text('SN-1'), findsOneWidget);
      expect(find.text('Check the charger'), findsOneWidget);
      expect(find.text('Create item'), findsOneWidget);
      expect(find.text('Items created'), findsOneWidget);
      expect(find.text('7'), findsOneWidget);
    });

    testWidgets('detail renders across width/RTL/text-scale matrix', (
      tester,
    ) async {
      when(() => repo.fetchTemplate('tpl-1')).thenAnswer((_) async => _laptop);
      await pumpScreenMatrix(
        tester,
        screenBuilder: () => const TemplateDetailScreen(templateId: 'tpl-1'),
        overrides: _overrides(repo),
      );
    });

    testWidgets('form and create-item sheets lay out in RTL at 2x text', (
      tester,
    ) async {
      when(() => repo.fetchTemplate('tpl-1')).thenAnswer((_) async => _laptop);
      await pumpScreenAt(
        tester,
        screenBuilder: () => const TemplateDetailScreen(templateId: 'tpl-1'),
        overrides: _overrides(repo),
        width: 320,
        locale: kMatrixLocaleArScaled,
      );
      // Locale-independent: the hero's Create item button.
      final createItem = find.widgetWithIcon(HButton, Icons.add_box_outlined);
      await tester.ensureCentered(createItem);
      await tester.pumpAndSettle();
      await tester.tap(createItem);
      await tester.pumpAndSettle();
      expect(tester.takeException(), isNull);
      expect(find.byType(TextFormField), findsWidgets);
      Navigator.of(tester.element(find.byType(TextFormField).first)).pop();
      await tester.pumpAndSettle();

      await tester.tap(find.byIcon(Icons.edit_outlined));
      await tester.pumpAndSettle();
      expect(tester.takeException(), isNull);
      expect(find.byType(SwitchListTile), findsNWidgets(2));
    });

    testWidgets('404 shows not-found state', (tester) async {
      when(
        () => repo.fetchTemplate('tpl-1'),
      ).thenThrow(const NotFoundException(message: 'gone'));
      await pumpDetail(tester);
      expect(find.text('Template not found'), findsOneWidget);
      expect(find.text('Back to templates'), findsOneWidget);
    });

    testWidgets('edit keeps location, tags and field ids in the PUT body', (
      tester,
    ) async {
      when(() => repo.fetchTemplate('tpl-1')).thenAnswer((_) async => _laptop);
      when(() => repo.fetchTemplates()).thenAnswer((_) async => _page([]));
      when(
        () => repo.updateTemplate('tpl-1', any()),
      ).thenAnswer((_) async => _laptop);
      await pumpDetail(tester);

      await tester.tap(find.byTooltip('Edit template'));
      await tester.pumpAndSettle();
      await tester.enterText(
        find.widgetWithText(TextFormField, 'Template name'),
        'Laptop v2',
      );
      await _tapInSheet(tester, find.text('Save template'));
      await tester.pumpAndSettle();

      final body =
          verify(
                () => repo.updateTemplate('tpl-1', captureAny()),
              ).captured.single
              as TemplateCreateBody;
      expect(body.name, 'Laptop v2');
      expect(body.defaultLocationId, 'loc-1');
      expect(body.defaultTagIds, ['tag-1']);
      expect(body.defaultName, 'Company laptop');
      expect(body.defaultInsured, isTrue);
      expect(body.includeWarrantyFields, isTrue);
      expect(body.fields.single.id, 'f-1');
      expect(find.text('Template updated'), findsOneWidget);
    });

    testWidgets('create item sends name, location, tags and quantity', (
      tester,
    ) async {
      when(() => repo.fetchTemplate('tpl-1')).thenAnswer((_) async => _laptop);
      when(
        () => repo.createItemFromTemplate(
          'tpl-1',
          name: any(named: 'name'),
          locationId: any(named: 'locationId'),
          description: any(named: 'description'),
          tagIds: any(named: 'tagIds'),
          quantity: any(named: 'quantity'),
        ),
      ).thenAnswer(
        (_) async => ItemSummary(
          id: 'item-9',
          assetId: '000-009',
          name: 'Company laptop',
          quantity: 2,
          createdAt: _t0,
          updatedAt: _t0,
        ),
      );
      final router = await pumpScreenAt(
        tester,
        screenBuilder: () => const TemplateDetailScreen(templateId: 'tpl-1'),
        overrides: _overrides(repo),
      );

      await tester.tap(find.text('Create item'));
      await tester.pumpAndSettle();
      expect(
        find.widgetWithText(TextFormField, 'Company laptop'),
        findsOneWidget,
      );
      await _tapInSheet(tester, find.text('Create item').last);
      await tester.pumpAndSettle();

      verify(
        () => repo.createItemFromTemplate(
          'tpl-1',
          name: 'Company laptop',
          locationId: 'loc-1',
          description: '',
          tagIds: ['tag-1'],
          quantity: 2,
        ),
      ).called(1);
      expect(
        router.routerDelegate.currentConfiguration.last.matchedLocation,
        '/items/item-9',
      );
    });

    testWidgets('create item requires a location', (tester) async {
      when(
        () => repo.fetchTemplate('tpl-1'),
      ).thenAnswer((_) async => _laptop.copyWith(defaultLocation: null));
      await pumpDetail(tester);

      await tester.tap(find.text('Create item'));
      await tester.pumpAndSettle();
      await _tapInSheet(tester, find.text('Create item').last);
      await tester.pumpAndSettle();

      expect(find.text('Choose where the item goes.'), findsOneWidget);
      verifyNever(
        () => repo.createItemFromTemplate(
          any(),
          name: any(named: 'name'),
          locationId: any(named: 'locationId'),
          description: any(named: 'description'),
          tagIds: any(named: 'tagIds'),
          quantity: any(named: 'quantity'),
        ),
      );
    });

    testWidgets('delete asks first, then deletes and leaves', (tester) async {
      when(() => repo.fetchTemplate('tpl-1')).thenAnswer((_) async => _laptop);
      when(() => repo.fetchTemplates()).thenAnswer((_) async => _page([]));
      when(() => repo.deleteTemplate('tpl-1')).thenAnswer((_) async {});
      final router = await pumpScreenAt(
        tester,
        screenBuilder: () => const TemplateDetailScreen(templateId: 'tpl-1'),
        overrides: _overrides(repo),
      );

      await tester.tap(find.byTooltip('More actions for Laptop'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Delete template').last);
      await tester.pumpAndSettle();
      expect(find.text('Delete template?'), findsOneWidget);

      await tester.tap(find.text('Keep template'));
      await tester.pumpAndSettle();
      verifyNever(() => repo.deleteTemplate(any()));

      await tester.tap(find.byTooltip('More actions for Laptop'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Delete template').last);
      await tester.pumpAndSettle();
      await tester.tap(find.text('Delete template').last);
      await tester.pumpAndSettle();

      verify(() => repo.deleteTemplate('tpl-1')).called(1);
      // Opened directly (nothing to pop), so it goes to the list route.
      expect(
        router.routerDelegate.currentConfiguration.last.matchedLocation,
        '/templates',
      );
    });

    testWidgets('read-only users see no edit, menu or create item', (
      tester,
    ) async {
      when(() => repo.fetchTemplate('tpl-1')).thenAnswer((_) async => _laptop);
      await pumpDetail(tester, perms: _noPerms);
      expect(find.byTooltip('Edit template'), findsNothing);
      expect(find.byTooltip('More actions for Laptop'), findsNothing);
      expect(find.text('Create item'), findsNothing);
    });
  });
}
