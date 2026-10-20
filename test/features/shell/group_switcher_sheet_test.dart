import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/core/theme/hoomi_colors.dart';
import 'package:hoomi_app/core/widgets/glass/glass.dart';
import 'package:hoomi_app/features/settings/controllers/active_group_notifier.dart';
import 'package:hoomi_app/features/settings/data/settings_repository.dart';
import 'package:hoomi_app/features/settings/models/settings_models.dart';
import 'package:hoomi_app/features/shell/widgets/group_switcher_sheet.dart';
import 'package:hoomi_app/l10n/app_localizations.dart';
import 'package:logger/logger.dart';
import 'package:mocktail/mocktail.dart';

import '../../helpers/mock_settings_repository.dart';

GroupInfo _group(String id) =>
    GroupInfo(id: id, name: 'Home $id', currency: 'EUR');

Future<ProviderContainer> _pump(
  WidgetTester tester,
  SettingsRepository repo, {
  String? activeId,
}) async {
  final container = ProviderContainer(
    overrides: [settingsRepositoryProvider.overrideWithValue(repo)],
  );
  addTearDown(container.dispose);
  container.read(activeGroupIdProvider.notifier).state = activeId;
  await tester.pumpWidget(
    UncontrolledProviderScope(
      container: container,
      child: MaterialApp(
        theme: ThemeData.light().copyWith(extensions: [HoomiColors.light]),
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        home: Scaffold(
          body: Builder(
            builder: (context) => TextButton(
              onPressed: () => showGroupSwitcher(context),
              child: const Text('open'),
            ),
          ),
        ),
      ),
    ),
  );
  await tester.tap(find.text('open'));
  await tester.pumpAndSettle();
  return container;
}

void main() {
  late MockSettingsRepository repo;

  setUp(() => repo = MockSettingsRepository());

  testWidgets('load failure offers a retry that refetches', (tester) async {
    final original = Logger.level;
    Logger.level = Level.off;
    addTearDown(() => Logger.level = original);
    when(() => repo.fetchAllGroups()).thenThrow(Exception('offline'));

    await _pump(tester, repo);
    expect(find.byKey(const Key('groupSwitcher.retry')), findsOneWidget);

    when(() => repo.fetchAllGroups()).thenAnswer((_) async => [_group('a')]);
    await tester.tap(find.byKey(const Key('groupSwitcher.retry')));
    await tester.pumpAndSettle();

    expect(find.text('Home a'), findsOneWidget);
    verify(() => repo.fetchAllGroups()).called(2);
  });

  testWidgets('switcher marks active collection with check', (tester) async {
    when(
      () => repo.fetchAllGroups(),
    ).thenAnswer((_) async => [_group('a'), _group('b')]);

    await _pump(tester, repo, activeId: 'a');

    // Glass sheet: the frame draws the title; rows are HRows.
    expect(find.text('Switch Collection'), findsOneWidget);
    expect(find.byType(HRow), findsNWidgets(4)); // 2 homes + create + join
    final check = find.byIcon(Icons.check_rounded);
    expect(check, findsOneWidget);
    final activeRow = find.ancestor(
      of: find.text('Home a'),
      matching: find.byType(HRow),
    );
    expect(find.descendant(of: activeRow, matching: check), findsOneWidget);
    expect(
      find.descendant(
        of: find.ancestor(of: find.text('Home b'), matching: find.byType(HRow)),
        matching: check,
      ),
      findsNothing,
    );
    expect(
      tester.getSemantics(find.text('Home a')),
      isSemantics(isSelected: true),
    );
    expect(
      tester.getSemantics(find.text('Home b')),
      isSemantics(isSelected: false),
    );
  });

  testWidgets('tapping the active collection closes without a switch', (
    tester,
  ) async {
    when(
      () => repo.fetchAllGroups(),
    ).thenAnswer((_) async => [_group('a'), _group('b')]);

    final container = await _pump(tester, repo, activeId: 'a');
    await tester.tap(find.text('Home a'));
    await tester.pumpAndSettle();

    expect(find.byType(GroupSwitcherSheet), findsNothing);
    expect(find.byType(SnackBar), findsNothing);
    expect(container.read(activeGroupIdProvider), 'a');
  });

  testWidgets('tapping another collection switches and confirms', (
    tester,
  ) async {
    when(
      () => repo.fetchAllGroups(),
    ).thenAnswer((_) async => [_group('a'), _group('b')]);

    final container = await _pump(tester, repo, activeId: 'a');
    await tester.tap(find.text('Home b'));
    await tester.pumpAndSettle();

    expect(container.read(activeGroupIdProvider), 'b');
    expect(find.byType(GroupSwitcherSheet), findsNothing);
    // Confirmed with the glass toast (check icon + message).
    expect(find.text('Switched to Home b'), findsOneWidget);
    expect(find.byIcon(Icons.check_circle_rounded), findsOneWidget);
  });

  testWidgets('many collections scroll instead of overflowing; create and '
      'join stay reachable', (tester) async {
    tester.view.physicalSize = const Size(360, 640);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    when(
      () => repo.fetchAllGroups(),
    ).thenAnswer((_) async => [for (var i = 0; i < 30; i++) _group('$i')]);

    await _pump(tester, repo, activeId: '0');

    expect(tester.takeException(), isNull);
    expect(find.byKey(const Key('groupSwitcher.create')), findsOneWidget);
    expect(find.byKey(const Key('groupSwitcher.join')), findsOneWidget);
  });
}
