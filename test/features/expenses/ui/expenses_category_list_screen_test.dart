import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/core/theme/hoomi_colors.dart';
import 'package:hoomi_app/core/widgets/glass/glass_buttons.dart';
import 'package:hoomi_app/features/expenses/data/expenses_repository.dart';
import 'package:hoomi_app/features/expenses/models/expenses_models.dart';
import 'package:hoomi_app/features/expenses/ui/expenses_category_list_screen.dart';
import 'package:hoomi_app/l10n/app_localizations.dart';
import 'package:shared_preferences/shared_preferences.dart';

class _Repo implements ExpensesRepository {
  _Repo(this._firstAttemptShouldFail);

  bool _firstAttemptShouldFail;
  int fetchCategoriesCalls = 0;

  @override
  Future<List<CategoryOut>> fetchCategories({CancelToken? cancelToken}) async {
    fetchCategoriesCalls += 1;
    if (_firstAttemptShouldFail) {
      _firstAttemptShouldFail = false;
      throw Exception('boom');
    }
    return const [CategoryOut(id: 'c1', name: 'Food')];
  }

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

Widget _harness(ExpensesRepository repo) {
  return MaterialApp(
    theme: ThemeData(extensions: [HoomiColors.light]),
    localizationsDelegates: AppLocalizations.localizationsDelegates,
    supportedLocales: AppLocalizations.supportedLocales,
    locale: const Locale('en'),
    home: ProviderScope(
      overrides: [expensesRepositoryProvider.overrideWithValue(repo)],
      child: const ExpensesCategoryListScreen(),
    ),
  );
}

void main() {
  // Regression: the screen showed "Could not load categories. Try again."
  // and never recovered because (a) the provider was not autoDispose so the
  // error state survived across navigation, and (b) the retry button was
  // hidden (retryLabel was null). Both fixed; this test pins both.
  testWidgets('error view renders retry button that recovers on tap', (
    tester,
  ) async {
    SharedPreferences.setMockInitialValues({});
    final repo = _Repo(true);

    tester.view.physicalSize = const Size(800, 2400);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    await tester.pumpWidget(_harness(repo));
    await tester.pumpAndSettle();

    expect(find.text('Could not load categories. Try again.'), findsOneWidget);
    final retryButton = find.widgetWithText(HButton, 'Retry');
    expect(
      retryButton,
      findsOneWidget,
      reason: 'retry button must render when onRetry + retryLabel are set',
    );

    await tester.tap(retryButton);
    await tester.pumpAndSettle();

    expect(repo.fetchCategoriesCalls, 2);
    expect(find.text('Food'), findsOneWidget);
    expect(find.text('Could not load categories. Try again.'), findsNothing);
  });

  // Regression: error state must not persist across remounts (autoDispose).
  testWidgets('remount refetches categories from the backend', (tester) async {
    SharedPreferences.setMockInitialValues({});
    final repo = _Repo(true);

    tester.view.physicalSize = const Size(800, 2400);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    await tester.pumpWidget(_harness(repo));
    await tester.pumpAndSettle();
    expect(
      find.text('Could not load categories. Try again.'),
      findsOneWidget,
      reason: 'first entry surfaces the load error',
    );

    await tester.pumpWidget(const SizedBox.shrink());
    await tester.pumpAndSettle();

    repo._firstAttemptShouldFail = false;
    await tester.pumpWidget(_harness(repo));
    await tester.pumpAndSettle();
    expect(find.text('Food'), findsOneWidget);
    expect(
      find.text('Could not load categories. Try again.'),
      findsNothing,
      reason: 'remount must rebuild the controller and refetch',
    );
  });
}
