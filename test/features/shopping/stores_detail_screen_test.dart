import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/core/api/app_exception.dart';
import 'package:hoomi_app/core/theme/hoomi_colors.dart';
import 'package:hoomi_app/features/shell/widgets/glass_top_bar.dart';
import 'package:hoomi_app/features/shopping/data/shopping_repository.dart';
import 'package:hoomi_app/features/shopping/models/shopping_models.dart';
import 'package:hoomi_app/features/shopping/ui/shopping_store_detail_screen.dart';
import 'package:hoomi_app/l10n/app_localizations.dart';
import 'package:mocktail/mocktail.dart';

class _MockRepo extends Mock implements ShoppingRepository {}

const _store = StoreOut(
  id: 's1',
  name: 'Costco',
  aisles: [StoreAisle(id: 'a1', name: 'Produce', position: 0)],
);

Widget _wrap(_MockRepo repo) {
  return ProviderScope(
    overrides: [shoppingRepositoryProvider.overrideWithValue(repo)],
    child: MaterialApp(
      theme: ThemeData.light().copyWith(extensions: [HoomiColors.light]),
      localizationsDelegates: const [
        AppLocalizations.delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
      ],
      supportedLocales: AppLocalizations.supportedLocales,
      home: const ShoppingStoreDetailScreen(storeId: 's1', showAppBar: true),
    ),
  );
}

void main() {
  late _MockRepo repo;

  setUpAll(() => registerFallbackValue(const StoreUpdate(name: 'x')));

  setUp(() {
    repo = _MockRepo();
    when(
      () => repo.fetchStores(cancelToken: any(named: 'cancelToken')),
    ).thenAnswer((_) async => const []);
  });

  testWidgets('a deleted store shows "not found", not a load error', (
    tester,
  ) async {
    when(
      () => repo.fetchStore('s1', cancelToken: any(named: 'cancelToken')),
    ).thenThrow(const NotFoundException(message: 'gone'));

    await tester.pumpWidget(_wrap(repo));
    await tester.pumpAndSettle();

    expect(find.text('Store not found.'), findsOneWidget);
    expect(find.text('Go back'), findsOneWidget);
    expect(find.byType(GlassTopBar), findsOneWidget);
  });

  testWidgets('a network failure offers retry and recovers', (tester) async {
    var calls = 0;
    when(
      () => repo.fetchStore('s1', cancelToken: any(named: 'cancelToken')),
    ).thenAnswer((_) async {
      calls++;
      if (calls == 1) throw const NetworkException(message: 'offline');
      return _store;
    });

    await tester.pumpWidget(_wrap(repo));
    await tester.pumpAndSettle();

    expect(
      find.text('Could not load stores. Check your connection and try again.'),
      findsOneWidget,
    );

    await tester.tap(find.text('Retry'));
    await tester.pumpAndSettle();

    expect(find.text('Costco'), findsOneWidget);
    expect(find.text('Produce'), findsOneWidget);
  });

  testWidgets('add aisle appends a uniquely identified aisle', (tester) async {
    when(
      () => repo.fetchStore('s1', cancelToken: any(named: 'cancelToken')),
    ).thenAnswer((_) async => _store);
    StoreUpdate? sent;
    when(
      () =>
          repo.updateStore('s1', any(), cancelToken: any(named: 'cancelToken')),
    ).thenAnswer((inv) async {
      sent = inv.positionalArguments[1] as StoreUpdate;
      return _store.copyWith(aisles: sent!.aisles);
    });

    await tester.pumpWidget(_wrap(repo));
    await tester.pumpAndSettle();

    await tester.tap(find.byTooltip('Add aisle'));
    await tester.pumpAndSettle();
    await tester.enterText(find.byType(TextField), 'Bakery');
    await tester.tap(find.widgetWithText(FilledButton, 'Add'));
    await tester.pumpAndSettle();

    expect(sent!.aisles.map((a) => a.name), ['Produce', 'Bakery']);
    expect(sent!.aisles.map((a) => a.position), [0, 1]);
    expect(sent!.aisles.last.id, isNot(anyOf(isNull, isEmpty, 'a1')));
    expect(find.text('Bakery'), findsOneWidget);
  });
}
