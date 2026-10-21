// Narrow-width / large-text / RTL regression tests for the item detail
// screen and its tabs ("one letter per line" bug), plus behaviour of the
// lending, maintenance and activity widgets.
import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/core/api/app_exception.dart';
import 'package:hoomi_app/core/theme/hoomi_colors.dart';
import 'package:hoomi_app/core/widgets/glass/glass.dart';
import 'package:hoomi_app/features/items/data/item_detail_controller.dart';
import 'package:hoomi_app/features/items/data/item_tab_permissions.dart';
import 'package:hoomi_app/features/items/data/items_repository.dart';
import 'package:hoomi_app/features/items/data/lending_tab_controller.dart';
import 'package:hoomi_app/features/items/data/maintenance_tab_controller.dart';
import 'package:hoomi_app/features/items/models/item_models.dart';
import 'package:hoomi_app/features/items/ui/item_detail_screen.dart';
import 'package:hoomi_app/features/items/ui/widgets/activity_event_tile.dart';
import 'package:hoomi_app/features/items/ui/widgets/condition_entry_tile.dart';
import 'package:hoomi_app/features/items/ui/widgets/duplicate_item_dialog.dart';
import 'package:hoomi_app/features/items/ui/widgets/item_detail_sections.dart';
import 'package:hoomi_app/features/items/ui/widgets/item_photo_gallery.dart';
import 'package:hoomi_app/features/items/ui/widgets/lend_item_sheet.dart';
import 'package:hoomi_app/features/items/ui/widgets/lending_record_tile.dart';
import 'package:hoomi_app/features/items/ui/widgets/maintenance_entry_tile.dart';
import 'package:hoomi_app/features/items/ui/widgets/maintenance_form_sheet.dart';
import 'package:hoomi_app/features/items/ui/widgets/tabs/lending_tab_view.dart';
import 'package:hoomi_app/features/items/ui/widgets/tabs/maintenance_tab_view.dart';
import 'package:hoomi_app/features/shell/widgets/glass_top_bar.dart';
import 'package:hoomi_app/features/locations/data/locations_repository.dart';
import 'package:hoomi_app/features/locations/data/taxonomy_controller.dart';
import 'package:hoomi_app/features/tags/data/tags_repository.dart';
import 'package:hoomi_app/l10n/app_localizations.dart';
import 'package:mocktail/mocktail.dart';

class _MockItemsRepository extends Mock implements ItemsRepository {}

class _StubDetailController extends ItemDetailController {
  _StubDetailController(ItemDetailState initial, {ItemsRepository? repository})
    : super(
        itemId: initial.itemId,
        repository: repository ?? _MockItemsRepository(),
        cancelToken: CancelToken(),
      ) {
    state = initial;
  }

  @override
  Future<void> load() async {}

  @override
  Future<void> refresh() async {}

  @override
  Future<void> retry() async {}
}

/// Empty, never-loading taxonomy: the detail screen watches it for the room
/// hue (Wave 07) and the real one would hit the network.
class _StubTaxonomy extends TaxonomyController {
  _StubTaxonomy()
    : super(
        locationsRepository: LocationsRepository(Dio()),
        tagsRepository: TagsRepository(Dio()),
        cancelToken: CancelToken(),
      );

  @override
  Future<void> load() async {}

  @override
  Future<void> refresh() async {}
}

const _narrow = Size(320, 640);

final _longName =
    'Werkstattbeleuchtungsverlängerungskabel mit Schutzkontaktstecker';

ItemDetail _detail({List<ItemAttachment> attachments = const []}) => ItemDetail(
  id: 'item-1',
  assetId: '000-123',
  name: _longName,
  quantity: 3,
  createdAt: DateTime.utc(2026, 5, 1),
  updatedAt: DateTime.utc(2026, 5, 2),
  location: const ItemLocationSummary(id: 'loc-1', name: 'Garage'),
  tags: const [ItemTagSummary(id: 't1', name: 'Elektrik')],
  attachments: attachments,
);

ItemAttachment _photo(String id, {bool primary = false}) => ItemAttachment(
  id: id,
  createdAt: DateTime.utc(2026),
  updatedAt: DateTime.utc(2026),
  type: 'photo',
  primary: primary,
  path: '$id.jpg',
  title: '$id.jpg',
);

Future<void> _pump(
  WidgetTester tester,
  Widget child, {
  Locale locale = const Locale('en'),
  double textScale = 1.0,
  Size size = _narrow,
  List<Override> overrides = const [],
  bool wrapInScaffold = true,
}) async {
  tester.view.physicalSize = size;
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.resetPhysicalSize);
  addTearDown(tester.view.resetDevicePixelRatio);
  await tester.pumpWidget(
    ProviderScope(
      overrides: [
        itemSubItemsProvider.overrideWith(
          (ref, itemId) async => const <ItemSummary>[],
        ),
        ...overrides,
      ],
      child: MaterialApp(
        locale: locale,
        theme: ThemeData.light().copyWith(extensions: [HoomiColors.light]),
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        builder: (context, child) => MediaQuery(
          data: MediaQuery.of(
            context,
          ).copyWith(textScaler: TextScaler.linear(textScale)),
          child: child!,
        ),
        home: wrapInScaffold
            ? Scaffold(body: SingleChildScrollView(child: child))
            : child,
      ),
    ),
  );
  await tester.pump();
}

/// A text squeezed to one glyph per line is a few dp wide and very tall.
void _expectNotSqueezed(WidgetTester tester, Finder text, {double min = 120}) {
  final size = tester.getSize(text.first);
  expect(
    size.width,
    greaterThan(min),
    reason: 'text squeezed to ${size.width}dp wide, ${size.height}dp tall',
  );
}

const _variants = [
  (Locale('de'), 2.0),
  (Locale('ar'), 2.0),
  (Locale('en'), 1.0),
];

void main() {
  setUpAll(() {
    registerFallbackValue(CancelToken());
    registerFallbackValue(const LendingReturnBody());
    registerFallbackValue(const ItemDuplicateRequest());
    registerFallbackValue(
      const MaintenanceEntryUpdate(name: 'fallback', cost: 0),
    );
    registerFallbackValue(
      const MaintenanceEntryCreate(name: 'fallback', cost: 0),
    );
    registerFallbackValue(const LendingRecordCreate(borrowerName: 'x'));
  });

  group('320dp / textScale 2 / de + ar: no squeezed text, no overflow', () {
    for (final (locale, scale) in _variants) {
      final tag = '${locale.languageCode} x$scale';

      testWidgets('LendingRecordTile [$tag]', (tester) async {
        await _pump(
          tester,
          LendingRecordTile(
            record: LendingRecord(
              id: 'l1',
              itemId: 'item-1',
              borrowerName: 'Maximilian Mustermann',
              lentDate: DateTime.utc(2026, 1, 1),
              expectedReturnDate: DateTime.utc(2026, 1, 10),
              notes: 'Bitte vorsichtig behandeln',
            ),
            onMarkReturned: () {},
            onDelete: () {},
          ),
          locale: locale,
          textScale: scale,
        );
        expect(tester.takeException(), isNull);
        _expectNotSqueezed(tester, find.text('Maximilian Mustermann'));
      });

      testWidgets('MaintenanceEntryTile [$tag]', (tester) async {
        await _pump(
          tester,
          MaintenanceEntryTile(
            entry: MaintenanceEntrySummary(
              id: 'm1',
              itemId: 'item-1',
              name: 'Filter wechseln und reinigen',
              scheduledDate: DateTime.utc(2026, 1, 1),
              cost: 12.5,
              recurringIntervalDays: 90,
            ),
            onEdit: () {},
            onDelete: () {},
            onMarkComplete: () {},
          ),
          locale: locale,
          textScale: scale,
        );
        expect(tester.takeException(), isNull);
        _expectNotSqueezed(tester, find.text('Filter wechseln und reinigen'));
      });

      testWidgets('ActivityEventTile [$tag]', (tester) async {
        await _pump(
          tester,
          ActivityEventTile(
            entry: ActivityLogEntry(
              id: 'a1',
              itemId: 'item-1',
              eventType: 'move',
              fieldName: 'location',
              oldValue: 'Garage',
              newValue: 'Keller',
              createdAt: DateTime.utc(2026, 3, 1, 10),
            ),
          ),
          locale: locale,
          textScale: scale,
        );
        expect(tester.takeException(), isNull);
        _expectNotSqueezed(tester, find.textContaining('Keller'));
      });

      testWidgets('ConditionEntryTile [$tag]', (tester) async {
        await _pump(
          tester,
          ConditionEntryTile(
            entry: ConditionEntry(
              id: 'c1',
              condition: 'fair',
              notes: 'Kratzer auf der Oberseite',
              userName: 'Kinan',
              createdAt: DateTime.utc(2026, 3, 1),
            ),
          ),
          locale: locale,
          textScale: scale,
        );
        expect(tester.takeException(), isNull);
        _expectNotSqueezed(tester, find.text('Kratzer auf der Oberseite'));
      });

      testWidgets('ItemDetailSections header [$tag]', (tester) async {
        final detail = _detail();
        await _pump(
          tester,
          ItemDetailSections(item: detail, path: const [], showAll: true),
          locale: locale,
          textScale: scale,
          overrides: [
            itemDetailControllerProvider('item-1').overrideWith(
              (ref) => _StubDetailController(
                ItemDetailState.initial(
                  'item-1',
                ).copyWith(status: ItemDetailStatus.loaded, detail: detail),
              ),
            ),
          ],
        );
        expect(tester.takeException(), isNull);
        // Wave 07: the name and location breadcrumb moved to the page hero
        // (checked in "ItemDetailScreen loaded"); the info rows stay here.
        _expectNotSqueezed(tester, find.text('000-123'), min: 60);
        expect(find.byKey(const Key('itemDetailQuantity')), findsOneWidget);
      });

      testWidgets('ItemDetailScreen loaded [$tag]', (tester) async {
        final detail = _detail();
        // Wave 07: the History section loads on open (it was a lazy tab).
        final repo = _MockItemsRepository();
        when(
          () => repo.fetchActivity(
            any(),
            page: any(named: 'page'),
            pageSize: any(named: 'pageSize'),
            eventType: any(named: 'eventType'),
            cancelToken: any(named: 'cancelToken'),
          ),
        ).thenAnswer((_) async => const ActivityLogPage());
        when(
          () => repo.fetchConditionEntries(
            any(),
            cancelToken: any(named: 'cancelToken'),
          ),
        ).thenAnswer((_) async => const []);
        await _pump(
          tester,
          const ItemDetailScreen(itemId: 'item-1'),
          locale: locale,
          textScale: scale,
          wrapInScaffold: false,
          overrides: [
            itemsRepositoryProvider.overrideWithValue(repo),
            taxonomyControllerProvider.overrideWith((ref) => _StubTaxonomy()),
            itemDetailControllerProvider('item-1').overrideWith(
              (ref) => _StubDetailController(
                ItemDetailState.initial(
                  'item-1',
                ).copyWith(status: ItemDetailStatus.loaded, detail: detail),
              ),
            ),
          ],
        );
        await tester.pump();
        expect(tester.takeException(), isNull);
        // Wave 07: one scrolling page (hero + sections) instead of tabs.
        expect(find.byType(DetailLayout), findsOneWidget);
        _expectNotSqueezed(tester, find.text(_longName).last);
        // No path from the server → breadcrumb falls back to the location.
        expect(find.text('Garage'), findsOneWidget);
      });
    }
  });

  group('tab views at 320dp / de / x2', () {
    testWidgets('LendingTabView list, no FAB while lent', (tester) async {
      final repo = _MockItemsRepository();
      when(
        () => repo.fetchLendingRecords(
          any(),
          cancelToken: any(named: 'cancelToken'),
        ),
      ).thenAnswer(
        (_) async => [
          LendingRecord(
            id: 'l1',
            itemId: 'item-1',
            borrowerName: 'Maximilian Mustermann',
            lentDate: DateTime.utc(2026, 1, 1),
            expectedReturnDate: DateTime.utc(2026, 1, 3),
          ),
          LendingRecord(
            id: 'l2',
            itemId: 'item-1',
            borrowerName: 'Erika Musterfrau',
            lentDate: DateTime.utc(2025, 1, 1),
            returnedDate: DateTime.utc(2025, 2, 1),
          ),
        ],
      );
      await _pump(
        tester,
        // Wave 07: a page section now (scrolls with the page).
        const LendingTabView(itemId: 'item-1'),
        locale: const Locale('de'),
        textScale: 2,
        overrides: [
          itemsRepositoryProvider.overrideWithValue(repo),
          itemTabPermissionsProvider.overrideWith(
            (ref, _) => (view: true, create: true, edit: true, delete: true),
          ),
        ],
      );
      await tester.pump();
      expect(tester.takeException(), isNull);
      _expectNotSqueezed(tester, find.text('Maximilian Mustermann'));
      // Active loan is listed before the returned one.
      expect(
        tester.getTopLeft(find.text('Maximilian Mustermann')).dy,
        lessThan(tester.getTopLeft(find.text('Erika Musterfrau')).dy),
      );
      // One open loan at a time (409 `already_lent`, IT10): no lend FAB
      // while the active loan is listed.
      expect(find.byTooltip('Gegenstand verleihen'), findsNothing);
      expect(find.text('Gegenstand verleihen'), findsNothing);
    });

    testWidgets('MaintenanceTabView list', (tester) async {
      final repo = _MockItemsRepository();
      when(
        () => repo.fetchItemMaintenance(
          any(),
          cancelToken: any(named: 'cancelToken'),
        ),
      ).thenAnswer(
        (_) async => [
          MaintenanceEntrySummary(
            id: 'm1',
            itemId: 'item-1',
            name: 'Jährliche Sicherheitsüberprüfung',
            scheduledDate: DateTime.utc(2026, 1, 1),
            cost: 99.9,
          ),
        ],
      );
      await _pump(
        tester,
        // Wave 07: a page section now (scrolls with the page).
        const MaintenanceTabView(itemId: 'item-1'),
        locale: const Locale('ar'),
        textScale: 2,
        overrides: [
          itemsRepositoryProvider.overrideWithValue(repo),
          itemTabPermissionsProvider.overrideWith(
            (ref, _) => (view: true, create: true, edit: true, delete: true),
          ),
        ],
      );
      await tester.pump();
      expect(tester.takeException(), isNull);
      _expectNotSqueezed(tester, find.text('Jährliche Sicherheitsüberprüfung'));
    });
  });

  group('ItemDetailScreen non-loaded states keep an AppBar', () {
    for (final status in [
      ItemDetailStatus.initial,
      ItemDetailStatus.loading,
      ItemDetailStatus.failure,
      ItemDetailStatus.notFound,
    ]) {
      testWidgets('$status', (tester) async {
        await _pump(
          tester,
          const ItemDetailScreen(itemId: 'item-1'),
          wrapInScaffold: false,
          overrides: [
            itemDetailControllerProvider('item-1').overrideWith(
              (ref) => _StubDetailController(
                ItemDetailState.initial('item-1').copyWith(status: status),
              ),
            ),
          ],
        );
        // Wave 07: the glass top bar (with Back) replaced the AppBar.
        expect(find.byType(GlassTopBar), findsOneWidget);
        expect(find.byTooltip('Back'), findsOneWidget);
        if (status == ItemDetailStatus.failure) {
          expect(find.text('Reload Item Details'), findsOneWidget);
        }
      });
    }
  });

  group('lending', () {
    test('isLendingOverdue compares calendar dates', () {
      final now = DateTime(2026, 3, 10, 9);
      LendingRecord rec(DateTime? due, {DateTime? returned}) => LendingRecord(
        id: 'l',
        itemId: 'i',
        borrowerName: 'b',
        expectedReturnDate: due,
        returnedDate: returned,
      );
      expect(isLendingOverdue(rec(DateTime.utc(2026, 3, 9)), now: now), isTrue);
      expect(
        isLendingOverdue(rec(DateTime.utc(2026, 3, 10)), now: now),
        isFalse,
        reason: 'due today is not overdue yet',
      );
      expect(isLendingOverdue(rec(null), now: now), isFalse);
      expect(
        isLendingOverdue(
          rec(DateTime.utc(2026, 3, 1), returned: DateTime.utc(2026, 3, 2)),
          now: now,
        ),
        isFalse,
      );
    });

    testWidgets('overdue loan shows the Overdue pill', (tester) async {
      await _pump(
        tester,
        LendingRecordTile(
          record: LendingRecord(
            id: 'l1',
            itemId: 'item-1',
            borrowerName: 'Bob',
            lentDate: DateTime.utc(2020, 1, 1),
            expectedReturnDate: DateTime.utc(2020, 1, 2),
          ),
          onMarkReturned: () {},
          onDelete: () {},
        ),
      );
      expect(find.text('Overdue'), findsOneWidget);
      expect(find.text('Expected: '), findsNothing);
    });

    testWidgets('lend sheet requires a borrower and defaults lend date', (
      tester,
    ) async {
      final repo = _MockItemsRepository();
      LendingRecordCreate? sent;
      when(
        () => repo.createLendingRecord(
          any(),
          any(),
          cancelToken: any(named: 'cancelToken'),
        ),
      ).thenAnswer((inv) async {
        sent = inv.positionalArguments[1] as LendingRecordCreate;
        return const LendingRecord(
          id: 'n',
          itemId: 'item-1',
          borrowerName: 'x',
        );
      });
      when(
        () => repo.fetchLendingRecords(
          any(),
          cancelToken: any(named: 'cancelToken'),
        ),
      ).thenAnswer((_) async => const []);

      await _pump(
        tester,
        const LendItemSheet(itemId: 'item-1'),
        overrides: [itemsRepositoryProvider.overrideWithValue(repo)],
      );
      await tester.tap(find.text('Save Lending'));
      await tester.pump();
      expect(find.text('Enter a borrower name before saving.'), findsOneWidget);
      verifyNever(
        () => repo.createLendingRecord(
          any(),
          any(),
          cancelToken: any(named: 'cancelToken'),
        ),
      );

      await tester.enterText(find.byType(TextField).first, '  Alice ');
      await tester.tap(find.text('Save Lending'));
      await tester.pumpAndSettle();
      final today = DateTime.now();
      expect(sent?.borrowerName, 'Alice');
      expect(sent?.lentDate, DateTime(today.year, today.month, today.day));
      expect(sent?.expectedReturnDate, isNull);
    });

    testWidgets('lend sheet keeps itself open and shows a save error', (
      tester,
    ) async {
      final repo = _MockItemsRepository();
      when(
        () => repo.createLendingRecord(
          any(),
          any(),
          cancelToken: any(named: 'cancelToken'),
        ),
      ).thenThrow(Exception('422'));
      await _pump(
        tester,
        const LendItemSheet(itemId: 'item-1'),
        overrides: [itemsRepositoryProvider.overrideWithValue(repo)],
      );
      await tester.enterText(find.byType(TextField).first, 'Alice');
      await tester.tap(find.text('Save Lending'));
      await tester.pumpAndSettle();
      expect(
        find.textContaining('could not save this lending'),
        findsOneWidget,
      );
      expect(find.byType(LendItemSheet), findsOneWidget);
    });

    testWidgets('lend sheet explains a 409 already_lent (IT10)', (
      tester,
    ) async {
      final repo = _MockItemsRepository();
      when(
        () => repo.createLendingRecord(
          any(),
          any(),
          cancelToken: any(named: 'cancelToken'),
        ),
      ).thenThrow(
        const ConflictException(message: 'lent', code: 'already_lent'),
      );
      await _pump(
        tester,
        const LendItemSheet(itemId: 'item-1'),
        overrides: [itemsRepositoryProvider.overrideWithValue(repo)],
      );
      await tester.enterText(find.byType(TextField).first, 'Alice');
      await tester.tap(find.text('Save Lending'));
      await tester.pumpAndSettle();
      expect(
        find.text('This item is already lent out. Mark it as returned first.'),
        findsOneWidget,
      );
      expect(find.byType(LendItemSheet), findsOneWidget);
    });

    test('markReturned/deleteRecord report failure and restore', () async {
      final repo = _MockItemsRepository();
      final record = LendingRecord(
        id: 'l1',
        itemId: 'item-1',
        borrowerName: 'Alice',
        lentDate: DateTime.utc(2026),
      );
      when(
        () => repo.fetchLendingRecords(
          any(),
          cancelToken: any(named: 'cancelToken'),
        ),
      ).thenAnswer((_) async => [record]);
      when(
        () => repo.markLendingReturned(
          any(),
          any(),
          cancelToken: any(named: 'cancelToken'),
        ),
      ).thenThrow(Exception('boom'));
      when(
        () => repo.deleteLendingRecord(
          any(),
          cancelToken: any(named: 'cancelToken'),
        ),
      ).thenThrow(Exception('boom'));
      final controller = LendingTabController(
        itemId: 'item-1',
        repository: repo,
        cancelToken: CancelToken(),
      );
      await controller.load();
      expect(await controller.markReturned('l1'), isFalse);
      expect(controller.state.records.single.isReturned, isFalse);
      expect(await controller.deleteRecord('l1'), isFalse);
      expect(controller.state.records.single.id, 'l1');
    });
  });

  group('maintenance', () {
    test('parseMaintenanceCost accepts both decimal conventions', () {
      expect(parseMaintenanceCost(''), 0);
      expect(parseMaintenanceCost('12.50'), 12.5);
      expect(parseMaintenanceCost('12,50'), 12.5);
      expect(parseMaintenanceCost('1.234,50'), 1234.5);
      expect(parseMaintenanceCost('1,234.50'), 1234.5);
      expect(parseMaintenanceCost('1 234,5'), 1234.5);
      expect(parseMaintenanceCost('abc'), isNull);
      expect(parseMaintenanceCost('-3'), isNull);
    });

    test('sortMaintenanceEntries: pending by date, then completed', () {
      MaintenanceEntrySummary e(String id, {DateTime? s, DateTime? c}) =>
          MaintenanceEntrySummary(
            id: id,
            itemId: 'i',
            name: id,
            scheduledDate: s,
            completedDate: c,
          );
      final sorted = sortMaintenanceEntries([
        e('done-old', c: DateTime.utc(2025)),
        e('later', s: DateTime.utc(2026, 5)),
        e('done-new', c: DateTime.utc(2026)),
        e('soon', s: DateTime.utc(2026, 1)),
      ]);
      expect(sorted.map((x) => x.id), [
        'soon',
        'later',
        'done-new',
        'done-old',
      ]);
    });

    testWidgets('form validates date + cost and preserves hidden fields', (
      tester,
    ) async {
      final repo = _MockItemsRepository();
      MaintenanceEntryUpdate? sent;
      when(
        () => repo.updateMaintenanceEntry(
          any(),
          any(),
          cancelToken: any(named: 'cancelToken'),
        ),
      ).thenAnswer((inv) async {
        sent = inv.positionalArguments[1] as MaintenanceEntryUpdate;
        return const MaintenanceEntrySummary(id: 'm1', itemId: 'i', name: 'x');
      });
      when(
        () => repo.fetchItemMaintenance(
          any(),
          cancelToken: any(named: 'cancelToken'),
        ),
      ).thenAnswer((_) async => const []);

      final existing = MaintenanceEntrySummary(
        id: 'm1',
        itemId: 'item-1',
        name: 'Oil change',
        completedDate: DateTime.utc(2025, 12, 24),
        cost: 40,
        recurringIntervalDays: 180,
      );
      await _pump(
        tester,
        MaintenanceFormSheet(itemId: 'item-1', existing: existing),
        locale: const Locale('de'),
        overrides: [itemsRepositoryProvider.overrideWithValue(repo)],
      );

      // German decimal comma.
      await tester.enterText(find.byType(TextField).at(1), '12,50');
      // Un-complete with no scheduled date → the server would 422.
      await tester.tap(find.byType(HToggle));
      await tester.pump();
      await tester.tap(find.byIcon(Icons.save_outlined));
      await tester.pump();
      expect(
        find.text(
          'Wähle ein geplantes Datum oder markiere den Eintrag als '
          'erledigt.',
        ),
        findsOneWidget,
      );
      expect(sent, isNull);

      // Re-complete: the original completion date comes back.
      await tester.tap(find.byType(HToggle));
      await tester.pump();
      await tester.tap(find.byIcon(Icons.save_outlined));
      await tester.pumpAndSettle();
      expect(sent, isNotNull);
      expect(sent!.cost, 12.5);
      expect(sent!.completedDate, DateTime.utc(2025, 12, 24));
      expect(sent!.recurringIntervalDays, 180);
    });

    testWidgets('tapping the Completed label toggles it, like the toggle', (
      tester,
    ) async {
      await _pump(
        tester,
        const MaintenanceFormSheet(itemId: 'item-1'),
        overrides: [
          itemsRepositoryProvider.overrideWithValue(_MockItemsRepository()),
        ],
      );
      final completedDate = find.byKey(const Key('maintenanceCompletedDate'));
      expect(completedDate, findsNothing);

      await tester.tap(find.text('Mark as Completed'));
      await tester.pump();
      expect(completedDate, findsOneWidget);
      expect(tester.widget<HToggle>(find.byType(HToggle)).value, isTrue);

      await tester.tap(find.text('Mark as Completed'));
      await tester.pump();
      expect(completedDate, findsNothing);
    });

    test('markComplete keeps recurringIntervalDays', () async {
      final repo = _MockItemsRepository();
      MaintenanceEntryUpdate? sent;
      when(
        () => repo.updateMaintenanceEntry(
          any(),
          any(),
          cancelToken: any(named: 'cancelToken'),
        ),
      ).thenAnswer((inv) async {
        sent = inv.positionalArguments[1] as MaintenanceEntryUpdate;
        return const MaintenanceEntrySummary(id: 'm1', itemId: 'i', name: 'x');
      });
      when(
        () => repo.fetchItemMaintenance(
          any(),
          cancelToken: any(named: 'cancelToken'),
        ),
      ).thenAnswer((_) async => const []);
      final controller = MaintenanceTabController(
        itemId: 'item-1',
        repository: repo,
        cancelToken: CancelToken(),
      );
      final ok = await controller.markComplete(
        const MaintenanceEntrySummary(
          id: 'm1',
          itemId: 'item-1',
          name: 'Filter',
          recurringIntervalDays: 30,
        ),
      );
      expect(ok, isTrue);
      expect(sent!.recurringIntervalDays, 30);
      expect(sent!.completedDate, isNotNull);
    });
  });

  group('activity', () {
    testWidgets('maps backend snake_case event types to localized text', (
      tester,
    ) async {
      await _pump(
        tester,
        Column(
          children: [
            for (final (type, field, oldV, newV) in [
              ('created', null, null, null),
              ('field_change', 'serial_number', 'A1', 'B2'),
              ('condition_change', 'condition', 'good', 'poor'),
              ('lend', null, null, null),
              ('return', null, null, null),
            ])
              ActivityEventTile(
                entry: ActivityLogEntry(
                  id: type,
                  itemId: 'i',
                  eventType: type,
                  fieldName: field,
                  oldValue: oldV,
                  newValue: newV,
                ),
              ),
          ],
        ),
      );
      expect(find.text('Item created'), findsOneWidget);
      expect(find.text('Serial Number: A1 → B2'), findsOneWidget);
      expect(find.text('Condition changed from Good to Poor'), findsOneWidget);
      expect(find.text('Item lent out'), findsOneWidget);
      expect(find.text('Item returned'), findsOneWidget);
      // Raw enum values must never leak into the UI.
      expect(find.text('field_change'), findsNothing);
    });
  });

  group('photo gallery', () {
    testWidgets('writers get add + set-primary; counter instead of dots', (
      tester,
    ) async {
      var added = 0;
      String? primary;
      await _pump(
        tester,
        ItemPhotoGallery(
          itemId: 'item-1',
          photos: [_photo('p1'), _photo('p2', primary: true), _photo('p3')],
          onAddPhoto: () => added++,
          onSetPrimary: (id) => primary = id,
        ),
      );
      expect(find.text('1 / 3'), findsOneWidget);
      // Primary photo is shown first: its star is a filled, inert badge.
      expect(find.byIcon(Icons.star), findsOneWidget);
      await tester.tap(find.byTooltip('Add Item Photo'));
      expect(added, 1);

      await tester.drag(find.byType(PageView), const Offset(-400, 0));
      // Network thumbnails keep animating a placeholder; don't settle.
      await tester.pump(const Duration(milliseconds: 500));
      await tester.pump(const Duration(milliseconds: 500));
      expect(find.text('2 / 3'), findsOneWidget);
      await tester.tap(find.byTooltip('Set as primary photo'));
      expect(primary, 'p1');
    });

    testWidgets('read-only users see no add button', (tester) async {
      await _pump(tester, const ItemPhotoGallery(itemId: 'item-1', photos: []));
      expect(find.text('No item photos yet'), findsOneWidget);
      expect(find.text('Add Item Photo'), findsNothing);
    });
  });

  group('duplicate dialog', () {
    testWidgets('sends only options the backend honours; shows failure', (
      tester,
    ) async {
      final repo = _MockItemsRepository();
      ItemDuplicateRequest? sent;
      when(
        () => repo.duplicateItem(
          any(),
          any(),
          cancelToken: any(named: 'cancelToken'),
        ),
      ).thenAnswer((inv) async {
        sent = inv.positionalArguments[1] as ItemDuplicateRequest;
        throw Exception('500');
      });
      final detail = _detail();
      await _pump(
        tester,
        const DuplicateItemDialog(itemId: 'item-1'),
        overrides: [
          itemDetailControllerProvider('item-1').overrideWith(
            (ref) => _StubDetailController(
              ItemDetailState.initial(
                'item-1',
              ).copyWith(status: ItemDetailStatus.loaded, detail: detail),
              repository: repo,
            ),
          ),
        ],
      );
      expect(find.text('Copy sub-items'), findsNothing);
      expect(find.text('Name suffix'), findsNothing);
      await tester.tap(find.byKey(const Key('copyAttachments')));
      await tester.tap(find.byKey(const Key('resetQuantity')));
      await tester.ensureVisible(find.byKey(const Key('confirmButton')));
      await tester.tap(find.byKey(const Key('confirmButton')));
      await tester.pumpAndSettle();
      expect(sent?.copyAttachments, isFalse);
      // IT9: the server honours a quantity override.
      expect(sent?.quantity, 1);
      expect(sent?.toJson().containsKey('copyChildren'), isFalse);
      expect(find.byKey(const Key('duplicateError')), findsOneWidget);
      expect(find.byType(DuplicateItemDialog), findsOneWidget);
    });

    testWidgets('success hands the new item to onSuccess', (tester) async {
      final repo = _MockItemsRepository();
      final copy = _detail().copyWith(id: 'item-2', name: 'Copy');
      when(
        () => repo.duplicateItem(
          any(),
          any(),
          cancelToken: any(named: 'cancelToken'),
        ),
      ).thenAnswer((_) async => copy);
      ItemDetail? got;
      await _pump(
        tester,
        Builder(
          builder: (context) => TextButton(
            onPressed: () => showDialog<void>(
              context: context,
              builder: (_) => DuplicateItemDialog(
                itemId: 'item-1',
                onSuccess: (item) => got = item,
              ),
            ),
            child: const Text('open'),
          ),
        ),
        overrides: [
          itemDetailControllerProvider('item-1').overrideWith(
            (ref) => _StubDetailController(
              ItemDetailState.initial('item-1'),
              repository: repo,
            ),
          ),
        ],
      );
      await tester.tap(find.text('open'));
      await tester.pumpAndSettle();
      await tester.tap(find.byKey(const Key('confirmButton')));
      await tester.pumpAndSettle();
      expect(got?.id, 'item-2');
      expect(find.byType(DuplicateItemDialog), findsNothing);
    });
  });

  group('detail controller', () {
    test('restoreItem calls the trash restore endpoint', () async {
      final repo = _MockItemsRepository();
      when(
        () => repo.restoreTrashItem(
          any(),
          cancelToken: any(named: 'cancelToken'),
        ),
      ).thenAnswer((_) async {});
      final controller = ItemDetailController(
        itemId: 'item-1',
        repository: repo,
        cancelToken: CancelToken(),
      );
      controller.dispose();
      // Undo usually fires after the screen (and controller) are gone.
      expect(await controller.restoreItem(), isTrue);
      verify(() => repo.restoreTrashItem('item-1')).called(1);
    });

    test('dispose during load does not throw', () async {
      final repo = _MockItemsRepository();
      when(
        () => repo.fetchItem(any(), cancelToken: any(named: 'cancelToken')),
      ).thenAnswer((_) async {
        await Future<void>.delayed(const Duration(milliseconds: 5));
        throw Exception('network');
      });
      final controller = ItemDetailController(
        itemId: 'item-1',
        repository: repo,
        cancelToken: CancelToken(),
      );
      final pending = controller.load();
      controller.dispose();
      await expectLater(pending, completes);
    });
  });
}
