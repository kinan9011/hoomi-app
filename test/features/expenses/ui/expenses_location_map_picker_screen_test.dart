import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/core/theme/hoomi_colors.dart';
import 'package:hoomi_app/features/expenses/data/expenses_repository.dart';
import 'package:hoomi_app/features/expenses/data/transactions_map_controller.dart';
import 'package:hoomi_app/features/expenses/models/expenses_models.dart';
import 'package:hoomi_app/features/expenses/ui/widgets/expenses_location_map_picker_screen.dart';
import 'package:hoomi_app/l10n/app_localizations.dart';
import 'package:mocktail/mocktail.dart';

class _MockRepo extends Mock implements ExpensesRepository {}

ThemeData _testTheme() {
  return ThemeData(
    extensions: <ThemeExtension<dynamic>>[
      HoomiColors(
        bg: Colors.white,
        bgRaised: Colors.white,
        surface: Colors.white,
        surfaceAlt: Colors.grey.shade100,
        ink: Colors.black,
        inkSoft: Colors.grey.shade700,
        inkMuted: Colors.grey.shade500,
        hairline: Colors.grey.shade300,
        hairlineSoft: Colors.grey.shade200,
        accent: Colors.blue,
        accentSoft: Colors.blue.shade50,
        accentInk: Colors.white,
        accentDeep: Colors.blue.shade700,
        success: Colors.green,
        warning: Colors.orange,
        danger: Colors.red,
        info: Colors.blue,
      ),
    ],
  );
}

void main() {
  late _MockRepo repo;

  setUpAll(() {
    registerFallbackValue(<String, dynamic>{});
    registerFallbackValue(CancelToken());
  });

  setUp(() {
    repo = _MockRepo();
    when(() => repo.fetchTransactionsMap(
          query: any(named: 'query'),
          cancelToken: any(named: 'cancelToken'),
        )).thenAnswer((_) async => <TransactionMapPoint>[]);
    when(() => repo.fetchMapTile(
          any(),
          any(),
          any(),
          any(),
          cancelToken: any(named: 'cancelToken'),
        )).thenAnswer((_) async => <int>[]);
  });

  testWidgets('Confirm button disabled until a point is tapped', (tester) async {
    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          expensesRepositoryProvider.overrideWithValue(repo),
          transactionsMapControllerProvider(
            '',
          ).overrideWith((ref) {
            return TransactionsMapController(
              repository: repo,
              query: const <String, dynamic>{},
              cancelToken: CancelToken(),
            );
          }),
        ],
        child: MaterialApp(
          theme: _testTheme(),
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          home: const ExpensesLocationMapPickerScreen(
            initialLat: 52.52,
            initialLng: 13.405,
          ),
        ),
      ),
    );
    final confirmFinder = find.widgetWithIcon(FilledButton, Icons.check);
    expect(confirmFinder, findsOneWidget);
    final btn = tester.widget<FilledButton>(confirmFinder);
    expect(btn.onPressed, isNull);
  });
}