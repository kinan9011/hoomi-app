// Widget tests for the Looks list, look detail, Rules, Lending and the
// calendar day sheet: localized labels, item-name resolution, empty and
// not-found states, the rule form's item pickers, the lending due date
// (next_reminder_at + reminder_days), the return flow, and a 320 px /
// Arabic RTL / 2x text matrix that fails on any RenderFlex overflow.

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:hoomi_app/core/api/app_exception.dart';
import 'package:hoomi_app/core/theme/hoomi_colors.dart';
import 'package:hoomi_app/core/widgets/glass/glass.dart' show HButton, HToggle;
import 'package:hoomi_app/features/wardrobe/controllers/wardrobe_looks_controller.dart';
import 'package:hoomi_app/features/wardrobe/controllers/wardrobe_picker_providers.dart';
import 'package:hoomi_app/features/wardrobe/data/wardrobe_capabilities_provider.dart';
import 'package:hoomi_app/features/wardrobe/data/wardrobe_lifecycle_repository.dart';
import 'package:hoomi_app/features/wardrobe/data/wardrobe_planning_repository.dart';
import 'package:hoomi_app/features/wardrobe/models/wardrobe_core_models.dart';
import 'package:hoomi_app/features/wardrobe/models/wardrobe_lifecycle_models.dart';
import 'package:hoomi_app/features/wardrobe/models/wardrobe_planning_models.dart';
import 'package:hoomi_app/features/wardrobe/ui/calendar/wardrobe_calendar_screen.dart';
import 'package:hoomi_app/features/wardrobe/ui/calendar/widgets/wardrobe_calendar_day_sheet.dart';
import 'package:hoomi_app/features/wardrobe/ui/lifecycle/wardrobe_lending_screen.dart';
import 'package:hoomi_app/features/wardrobe/ui/looks/wardrobe_look_detail_screen.dart';
import 'package:hoomi_app/features/wardrobe/ui/looks/wardrobe_look_form_screen.dart';
import 'package:hoomi_app/features/wardrobe/ui/looks/wardrobe_looks_screen.dart';
import 'package:hoomi_app/features/wardrobe/ui/looks/wardrobe_rules_screen.dart';
import 'package:hoomi_app/l10n/app_localizations.dart';
import 'package:intl/intl.dart';
import 'package:mocktail/mocktail.dart';

class _MockPlanning extends Mock implements WardrobePlanningRepository {}

class _MockLifecycle extends Mock implements WardrobeLifecycleRepository {}

const _owner = WardrobeCapabilities(
  canRead: true,
  canManageItems: true,
  canManageLifecycle: true,
  canManagePlanning: true,
  canManageSharing: true,
  canManageAI: true,
);

const _blazer = WardrobeItem(
  id: 'item-1',
  groupId: 'g',
  name: 'Navy wool blazer with a very long descriptive name for wrapping',
  attributes: WardrobeItemAttributes(wardrobeType: 'clothing'),
);
const _sneakers = WardrobeItem(
  id: 'item-2',
  groupId: 'g',
  name: 'White sneakers',
  attributes: WardrobeItemAttributes(wardrobeType: 'shoes'),
);

const _longName =
    'A very long look name for a summer wedding in the countryside';

Future<AppLocalizations> _l10n(Locale locale) =>
    AppLocalizations.delegate.load(locale);

void main() {
  setUpAll(() {
    registerFallbackValue(
      const WardrobeLendReturnRequest(lendingDetailId: 'x', hostRecordId: 'y'),
    );
    registerFallbackValue(
      WardrobePlanCreateRequest(lookId: 'x', plannedOn: DateTime(2026)),
    );
    registerFallbackValue(const WardrobeLookWriteRequest(name: 'x'));
  });

  late _MockPlanning planning;
  late _MockLifecycle lifecycle;

  setUp(() {
    planning = _MockPlanning();
    lifecycle = _MockLifecycle();
  });

  Future<void> pump(
    WidgetTester tester,
    Widget child, {
    Locale locale = const Locale('en'),
    Size size = const Size(800, 1400),
    double textScale = 1,
    List<WardrobeLookSummary> looks = const [],
  }) async {
    tester.view.physicalSize = size;
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);
    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          wardrobePlanningRepositoryProvider.overrideWithValue(planning),
          wardrobeLifecycleRepositoryProvider.overrideWithValue(lifecycle),
          wardrobeCapabilitiesProvider.overrideWithValue(_owner),
          wardrobePickableItemsProvider.overrideWith(
            (ref) async => [_blazer, _sneakers],
          ),
          wardrobePickableLooksProvider.overrideWith((ref) async => looks),
        ],
        child: MaterialApp(
          locale: locale,
          theme: ThemeData.light().copyWith(extensions: [HoomiColors.light]),
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          builder: (context, app) => MediaQuery(
            data: MediaQuery.of(
              context,
            ).copyWith(textScaler: TextScaler.linear(textScale)),
            child: app!,
          ),
          home: child,
        ),
      ),
    );
    await tester.pumpAndSettle();
  }

  // ─── Looks list ───────────────────────────────────────────────────────────

  group('WardrobeLooksScreen', () {
    void stubLooks(List<Map<String, dynamic>> rows) {
      when(
        () => planning.fetchLooks(cancelToken: any(named: 'cancelToken')),
      ).thenAnswer((_) async => WardrobeLookListResponse(looks: rows));
    }

    testWidgets('shows localized occasion and season labels (German)', (
      tester,
    ) async {
      stubLooks([
        {
          'id': 'look-1',
          'name': 'Gala',
          'occasion': 'formal',
          'season': 'winter',
          'dress_code': 'black_tie',
        },
      ]);
      await pump(
        tester,
        const WardrobeLooksScreen(),
        locale: const Locale('de'),
      );

      expect(find.textContaining('Formell'), findsOneWidget);
      expect(find.textContaining('Black Tie'), findsOneWidget);
      expect(find.textContaining('formal'), findsNothing);
    });

    testWidgets('empty state offers creating the first look', (tester) async {
      stubLooks(const []);
      await pump(tester, const WardrobeLooksScreen());
      final l10n = await _l10n(const Locale('en'));

      expect(find.text(l10n.wardrobeLooksEmptyTitle), findsOneWidget);
      expect(find.text(l10n.wardrobeLookCreateAction), findsOneWidget);
    });

    testWidgets('320 px, Arabic RTL, 2x text: no overflow', (tester) async {
      stubLooks([
        {'id': 'look-1', 'name': _longName, 'occasion': 'wedding'},
      ]);
      await pump(
        tester,
        const WardrobeLooksScreen(),
        locale: const Locale('ar'),
        size: const Size(320, 800),
        textScale: 2,
      );
      expect(tester.takeException(), isNull);
      expect(find.textContaining('A very long look'), findsOneWidget);
    });
  });

  // ─── Look detail ──────────────────────────────────────────────────────────

  group('WardrobeLookDetailScreen', () {
    void stubLook() {
      when(
        () => planning.fetchLook(
          'look-1',
          cancelToken: any(named: 'cancelToken'),
        ),
      ).thenAnswer(
        (_) async => WardrobeLookDetail.fromJson({
          'look': {'id': 'look-1', 'name': _longName, 'occasion': 'party'},
          'items': [
            {
              'item_id': 'item-1',
              'role': 'outerwear',
              'slot': '',
              'position': 0,
              'required': true,
            },
            {
              'item_id': 'item-gone',
              'role': 'accessory',
              'slot': '',
              'position': 1,
              'required': false,
            },
          ],
        }),
      );
    }

    testWidgets('names items from the wardrobe, localizes roles, marks '
        'optional pieces', (tester) async {
      stubLook();
      await pump(tester, const WardrobeLookDetailScreen(lookId: 'look-1'));
      final l10n = await _l10n(const Locale('en'));

      expect(find.textContaining('Navy wool blazer'), findsOneWidget);
      expect(find.text(l10n.wardrobePlanningUnknownItem), findsOneWidget);
      expect(find.text(l10n.wardrobeLookRoleOuterwear), findsOneWidget);
      expect(
        find.text(
          '${l10n.wardrobeLookRoleAccessory} · '
          '${l10n.wardrobeLookItemOptionalBadge}',
        ),
        findsOneWidget,
      );
      expect(find.text(l10n.wardrobeLookOccasionParty), findsOneWidget);
    });

    testWidgets('a deleted look shows a not-found state with a way back', (
      tester,
    ) async {
      when(
        () => planning.fetchLook(
          'look-1',
          cancelToken: any(named: 'cancelToken'),
        ),
      ).thenThrow(const NotFoundException(message: 'look not found'));
      await pump(tester, const WardrobeLookDetailScreen(lookId: 'look-1'));
      final l10n = await _l10n(const Locale('en'));

      expect(find.text(l10n.wardrobeLookNotFoundTitle), findsOneWidget);
      expect(find.text(l10n.wardrobeLookBackToLooksAction), findsOneWidget);
      // The glass top bar (with Back) replaced the Material AppBar.
      expect(find.byTooltip(l10n.commonBack), findsOneWidget);
    });

    testWidgets('320 px, Arabic RTL, 2x text: no overflow', (tester) async {
      stubLook();
      await pump(
        tester,
        const WardrobeLookDetailScreen(lookId: 'look-1'),
        locale: const Locale('ar'),
        size: const Size(320, 900),
        textScale: 2,
      );
      expect(tester.takeException(), isNull);
    });
  });

  // ─── Look edit form ───────────────────────────────────────────────────────

  group('WardrobeLookFormScreen', () {
    testWidgets('a rule-blocked save offers "Save anyway" and resends with '
        'force_save, items left out', (tester) async {
      when(
        () => planning.fetchLook(
          'look-1',
          cancelToken: any(named: 'cancelToken'),
        ),
      ).thenAnswer(
        (_) async => WardrobeLookDetail.fromJson({
          'look': {'id': 'look-1', 'name': 'Gala', 'rating': 4},
          'items': [
            {
              'item_id': 'item-1',
              'role': 'outerwear',
              'slot': '',
              'position': 0,
              'required': true,
            },
          ],
        }),
      );
      final sent = <WardrobeLookWriteRequest>[];
      when(
        () => planning.updateLook(
          'look-1',
          any(),
          cancelToken: any(named: 'cancelToken'),
        ),
      ).thenAnswer((invocation) async {
        final request =
            invocation.positionalArguments[1] as WardrobeLookWriteRequest;
        sent.add(request);
        if (request.forceSave != true) {
          throw const WardrobeLookBlockedException(
            blocks: [
              WardrobeRuleFinding(
                severity: 'block',
                explanation: 'Never with sneakers',
              ),
            ],
            message: 'blocked',
          );
        }
        return WardrobeLookSaveResult.fromJson(const {
          'look': {'id': 'look-1', 'name': 'Gala night'},
          'items': [
            {
              'item_id': 'item-1',
              'role': 'outerwear',
              'slot': '',
              'position': 0,
              'required': true,
            },
          ],
          'warnings': <Object>[],
          'blocks': <Object>[],
        });
      });

      final router = GoRouter(
        routes: [
          GoRoute(
            path: '/',
            builder: (context, state) => Scaffold(
              body: TextButton(
                onPressed: () => context.push('/edit'),
                child: const Text('open'),
              ),
            ),
          ),
          GoRoute(
            path: '/edit',
            builder: (context, state) =>
                const WardrobeLookFormScreen(lookId: 'look-1'),
          ),
        ],
      );
      addTearDown(router.dispose);
      await tester.pumpWidget(
        ProviderScope(
          overrides: [
            wardrobePlanningRepositoryProvider.overrideWithValue(planning),
            wardrobeCapabilitiesProvider.overrideWithValue(_owner),
          ],
          child: MaterialApp.router(
            routerConfig: router,
            theme: ThemeData.light().copyWith(extensions: [HoomiColors.light]),
            localizationsDelegates: AppLocalizations.localizationsDelegates,
            supportedLocales: AppLocalizations.supportedLocales,
          ),
        ),
      );
      await tester.tap(find.text('open'));
      await tester.pumpAndSettle();
      final l10n = await _l10n(const Locale('en'));

      await tester.enterText(find.byType(TextField).first, 'Gala night');
      final save = find.byKey(const ValueKey('wardrobeLookFormSave'));
      await tester.ensureVisible(save);
      await tester.pumpAndSettle();
      await tester.tap(save);
      await tester.pumpAndSettle();

      expect(find.text(l10n.wardrobeLookBlockedTitle), findsOneWidget);
      expect(find.text('Never with sneakers'), findsOneWidget);
      await tester.tap(find.text(l10n.wardrobeLookSaveAnywayAction));
      await tester.pumpAndSettle();

      expect(sent, hasLength(2));
      expect(sent.last.forceSave, isTrue);
      expect(sent.last.name, 'Gala night');
      expect(sent.last.rating, 4);
      // Meta-only save: items are left out and the server keeps them (WR23).
      expect(sent.last.items, isNull);
      // Saved: the form closed and confirmed.
      expect(find.byType(WardrobeLookFormScreen), findsNothing);
      expect(find.text(l10n.wardrobeLookSaveSuccess), findsOneWidget);
    });
  });

  // ─── Rules ────────────────────────────────────────────────────────────────

  group('WardrobeRulesScreen', () {
    void stubRules() {
      when(
        () => planning.fetchRules(cancelToken: any(named: 'cancelToken')),
      ).thenAnswer(
        (_) async => WardrobeRulesListResponse.fromJson({
          'rules': [
            {
              'id': 'rule-1',
              'group_id': 'g',
              'kind': 'excludes',
              'subject_kind': 'item',
              'subject_value': 'item-1',
              'target_kind': 'item',
              'target_value': 'item-2',
              'severity': 'block',
              'reason': 'Too formal for sneakers',
              // no "enabled": a disabled rule (ent omitempty)
            },
          ],
        }),
      );
    }

    testWidgets('rule cards show item names and the disabled state', (
      tester,
    ) async {
      stubRules();
      await pump(tester, const WardrobeRulesScreen());
      final l10n = await _l10n(const Locale('en'));

      expect(find.textContaining('White sneakers'), findsOneWidget);
      expect(
        find.textContaining(l10n.wardrobeRuleKindExcludes),
        findsOneWidget,
      );
      expect(find.text(l10n.wardrobeRuleDisabledBadge), findsOneWidget);
      expect(find.textContaining('item-2'), findsNothing);
      final toggle = tester.widget<HToggle>(find.byType(HToggle));
      expect(toggle.value, isFalse);
    });

    testWidgets('the new-rule form picks items instead of typing UUIDs', (
      tester,
    ) async {
      stubRules();
      await pump(tester, const WardrobeRulesScreen());
      final l10n = await _l10n(const Locale('en'));

      await tester.tap(find.text(l10n.wardrobeRuleCreateAction));
      await tester.pumpAndSettle();

      expect(find.text(l10n.wardrobeRuleKindExcludes), findsWidgets);
      expect(find.text(l10n.wardrobeRuleKindHelpExcludes), findsOneWidget);
      // Subject and target are both item pickers.
      expect(find.text(l10n.wardrobeRuleChooseItemAction), findsNWidgets(2));
      // Only the reason is free text.
      expect(find.byType(TextField), findsOneWidget);
      // Save stays disabled until both items and a reason are set.
      final save = tester.widget<HButton>(
        find.byKey(const ValueKey('wardrobeRuleFormSave')),
      );
      expect(save.onPressed, isNull);
    });

    testWidgets('320 px, Arabic RTL, 2x text: no overflow', (tester) async {
      stubRules();
      await pump(
        tester,
        const WardrobeRulesScreen(),
        locale: const Locale('ar'),
        size: const Size(320, 900),
        textScale: 2,
      );
      expect(tester.takeException(), isNull);
    });
  });

  // ─── Lending ──────────────────────────────────────────────────────────────

  group('WardrobeLendingScreen', () {
    final now = DateTime.now();

    WardrobeLendingDetail lending({required DateTime reminder}) =>
        WardrobeLendingDetail(
          id: 'l1',
          createdAt: DateTime.utc(2026),
          updatedAt: DateTime.utc(2026),
          groupId: 'g',
          itemId: 'item-1',
          hostLendingRecordId: 'h1',
          conditionBefore: 'excellent',
          conditionNotes: 'For the wedding',
          reminderDays: 3,
          nextReminderAt: reminder.toUtc(),
        );

    WardrobeBorrowingRecord borrowing({required DateTime due}) =>
        WardrobeBorrowingRecord(
          id: 'b1',
          createdAt: DateTime.utc(2026),
          updatedAt: DateTime.utc(2026),
          groupId: 'g',
          lenderName: 'Alex Rivera',
          lenderContact: 'alex@example.com',
          borrowedAt: DateTime.utc(2026),
          dueBackAt: due.toUtc(),
          description: 'Black leather jacket, size M',
        );

    void stubLists({
      required List<WardrobeLendingDetail> lendings,
      required List<WardrobeBorrowingRecord> borrowed,
    }) {
      when(
        () => lifecycle.fetchActiveLendings(
          cancelToken: any(named: 'cancelToken'),
        ),
      ).thenAnswer(
        (_) async => WardrobeActiveLendingsResponse(lendings: lendings),
      );
      when(
        () => lifecycle.fetchActiveBorrowing(
          cancelToken: any(named: 'cancelToken'),
        ),
      ).thenAnswer(
        (_) async => WardrobeActiveBorrowingResponse(borrowed: borrowed),
      );
    }

    testWidgets('due date is next_reminder_at + reminder_days, not the '
        'reminder date; a borrowing due today is not overdue', (tester) async {
      // Reminder fires tomorrow, so the item is due in 4 days.
      final reminder = DateTime(now.year, now.month, now.day + 1, 12);
      stubLists(
        lendings: [lending(reminder: reminder)],
        borrowed: [
          borrowing(due: DateTime(now.year, now.month, now.day, 23, 59)),
        ],
      );
      await pump(tester, const WardrobeLendingScreen());
      final l10n = await _l10n(const Locale('en'));
      String fmt(DateTime d) => DateFormat.yMMMd('en').format(d);

      final due = DateTime(now.year, now.month, now.day + 4, 12);
      expect(find.text(l10n.wardrobeLendingDueOn(fmt(due))), findsOneWidget);
      expect(find.text(l10n.wardrobeLendingDueOn(fmt(reminder))), findsNothing);
      expect(find.textContaining('Navy wool blazer'), findsOneWidget);
      expect(
        find.text(
          l10n.wardrobeLendingConditionBeforeValue(
            l10n.wardrobeDetailConditionExcellent,
          ),
        ),
        findsOneWidget,
      );
      expect(find.text(l10n.wardrobeLendingDueToday), findsOneWidget);
      expect(find.text('alex@example.com'), findsOneWidget);
    });

    testWidgets('an item due yesterday is overdue', (tester) async {
      stubLists(
        lendings: const [],
        borrowed: [
          borrowing(due: DateTime(now.year, now.month, now.day - 1, 23, 59)),
        ],
      );
      await pump(tester, const WardrobeLendingScreen());
      expect(find.textContaining('Overdue since'), findsOneWidget);
    });

    testWidgets('returning a lent item asks for the condition and does not '
        'resend the lend note (WR28)', (tester) async {
      final reminder = DateTime(now.year, now.month, now.day + 1, 12);
      stubLists(
        lendings: [lending(reminder: reminder)],
        borrowed: const [],
      );
      when(
        () => lifecycle.returnLent(
          any(),
          any(),
          cancelToken: any(named: 'cancelToken'),
        ),
      ).thenAnswer((_) async => lending(reminder: reminder));
      await pump(tester, const WardrobeLendingScreen());
      final l10n = await _l10n(const Locale('en'));

      await tester.tap(find.text(l10n.wardrobeLendReturnAction));
      await tester.pumpAndSettle();
      expect(find.text(l10n.wardrobeLendingReturnTitle), findsOneWidget);

      await tester.tap(find.text(l10n.wardrobeLendingConditionNotRecorded));
      await tester.pumpAndSettle();
      await tester.tap(find.text(l10n.wardrobeDetailConditionGood).last);
      await tester.pumpAndSettle();
      // The sheet's submit (the card behind has the same label).
      await tester.tap(
        find.widgetWithText(HButton, l10n.wardrobeLendReturnAction).last,
      );
      await tester.pumpAndSettle();

      final sent =
          verify(
                () => lifecycle.returnLent(
                  'item-1',
                  captureAny(),
                  cancelToken: any(named: 'cancelToken'),
                ),
              ).captured.single
              as WardrobeLendReturnRequest;
      expect(sent.conditionAfter, 'good');
      expect(sent.notes, isNull);
      expect(find.text(l10n.wardrobeLendReturnSuccess), findsOneWidget);
    });

    testWidgets('320 px, Arabic RTL, 2x text: no overflow', (tester) async {
      final reminder = DateTime(now.year, now.month, now.day - 5);
      stubLists(
        lendings: [lending(reminder: reminder)],
        borrowed: [borrowing(due: DateTime(now.year, now.month, now.day + 9))],
      );
      await pump(
        tester,
        const WardrobeLendingScreen(),
        locale: const Locale('ar'),
        size: const Size(320, 1000),
        textScale: 2,
      );
      expect(tester.takeException(), isNull);
    });
  });

  // ─── Calendar day sheet ───────────────────────────────────────────────────

  group('WardrobeCalendarDaySheet', () {
    final date = DateTime.now().add(const Duration(days: 40));
    final monthKey = wardrobeMonthKey(date);
    final dayKey =
        '${date.year.toString().padLeft(4, '0')}-'
        '${date.month.toString().padLeft(2, '0')}-'
        '${date.day.toString().padLeft(2, '0')}';

    void stubMonth({required bool withPlan}) {
      when(
        () => planning.fetchMonth(
          month: monthKey,
          cancelToken: any(named: 'cancelToken'),
        ),
      ).thenAnswer(
        (_) async => WardrobeCalendarMonthResponse.fromJson({
          'month': monthKey,
          'coverage': const <String, dynamic>{},
          'days': [
            {
              'date': dayKey,
              'plans': [
                if (withPlan)
                  {
                    'id': 'plan-1',
                    'look_id': 'look-1',
                    'look_name': 'Gala',
                    'note': '',
                    'created_at': '2026-01-01T00:00:00Z',
                  },
              ],
              'actuals': const <Object>[],
              'plan_states': [
                if (withPlan) {'plan_id': 'plan-1', 'state': ''},
              ],
            },
          ],
        }),
      );
    }

    Widget sheet() => Scaffold(
      body: WardrobeCalendarDaySheet(date: date, monthKey: monthKey),
    );

    testWidgets('a future plan is "Upcoming", never "Not logged"', (
      tester,
    ) async {
      stubMonth(withPlan: true);
      await pump(tester, sheet());
      final l10n = await _l10n(const Locale('en'));

      expect(find.text('Gala'), findsOneWidget);
      expect(find.text(l10n.wardrobeCalendarPlanStatePlanned), findsOneWidget);
      expect(find.text(l10n.wardrobeCalendarPlanStateNotLogged), findsNothing);
    });

    testWidgets('without any look, adding a plan points to the Looks screen', (
      tester,
    ) async {
      stubMonth(withPlan: false);
      await pump(tester, sheet());
      final l10n = await _l10n(const Locale('en'));

      await tester.tap(find.text(l10n.wardrobeCalendarAddPlanAction));
      await tester.pumpAndSettle();

      expect(find.text(l10n.wardrobeCalendarNoLooksTitle), findsOneWidget);
      expect(find.text(l10n.wardrobeCalendarGoToLooksAction), findsOneWidget);
    });

    testWidgets('a created plan appears in the open sheet right away', (
      tester,
    ) async {
      var created = false;
      when(
        () => planning.fetchMonth(
          month: monthKey,
          cancelToken: any(named: 'cancelToken'),
        ),
      ).thenAnswer((_) async {
        return WardrobeCalendarMonthResponse.fromJson({
          'month': monthKey,
          'coverage': const <String, dynamic>{},
          'days': [
            {
              'date': dayKey,
              'plans': [
                if (created)
                  {
                    'id': 'plan-1',
                    'look_id': 'look-1',
                    'look_name': 'Gala',
                    'note': 'Dinner',
                    'created_at': '2026-01-01T00:00:00Z',
                  },
              ],
              'actuals': const <Object>[],
              'plan_states': const <Object>[],
            },
          ],
        });
      });
      when(
        () =>
            planning.createPlan(any(), cancelToken: any(named: 'cancelToken')),
      ).thenAnswer((invocation) async {
        created = true;
        return WardrobePlanEntry(
          id: 'plan-1',
          lookId: 'look-1',
          createdAt: DateTime.utc(2026),
        );
      });
      await pump(
        tester,
        sheet(),
        looks: const [WardrobeLookSummary(id: 'look-1', name: 'Gala')],
      );
      final l10n = await _l10n(const Locale('en'));
      expect(find.text(l10n.wardrobeCalendarNoPlans), findsOneWidget);

      await tester.tap(find.text(l10n.wardrobeCalendarAddPlanAction));
      await tester.pumpAndSettle();
      // The only look is preselected.
      await tester.enterText(find.byType(TextField), 'Dinner');
      await tester.tap(find.widgetWithText(FilledButton, l10n.save));
      await tester.pumpAndSettle();

      final sent =
          verify(
                () => planning.createPlan(
                  captureAny(),
                  cancelToken: any(named: 'cancelToken'),
                ),
              ).captured.single
              as WardrobePlanCreateRequest;
      expect(sent.toJson()['planned_on'], dayKey);
      expect(sent.note, 'Dinner');
      expect(find.text('Gala'), findsOneWidget);
      expect(find.text('Dinner'), findsOneWidget);
      expect(find.text(l10n.wardrobeCalendarNoPlans), findsNothing);
    });
  });
}
