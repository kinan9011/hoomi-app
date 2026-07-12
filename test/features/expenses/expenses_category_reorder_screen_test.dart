import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/core/theme/hoomi_colors.dart';
import 'package:hoomi_app/features/expenses/data/category_reorder_controller.dart';
import 'package:hoomi_app/features/expenses/data/expenses_repository.dart';
import 'package:hoomi_app/features/expenses/models/expenses_models.dart';
import 'package:hoomi_app/features/expenses/ui/expenses_category_reorder_screen.dart';
import 'package:hoomi_app/l10n/app_localizations.dart';

CategoryOut _cat(String id, String name) => CategoryOut(
  id: id,
  name: name,
  parentId: null,
  color: '#9E9E9E',
  icon: 'category_outlined',
  transactionCount: 0,
  createdAt: null,
  updatedAt: null,
);

Widget _wrap(Widget child, List<Override> overrides) {
  return ProviderScope(
    overrides: overrides,
    child: MaterialApp(
      theme: ThemeData(extensions: [HoomiColors.light]),
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      supportedLocales: AppLocalizations.supportedLocales,
      locale: const Locale('en'),
      home: child,
    ),
  );
}

void main() {
  testWidgets('renders category rows + drag handles', (tester) async {
    final controller = _StubReorderController();
    controller.seedFrom(<CategoryOut>[
      _cat('c1', 'Food'),
      _cat('c2', 'Travel'),
    ]);
    await tester.pumpWidget(
      _wrap(
        const ExpensesCategoryReorderScreen(),
        [
          categoryReorderControllerProvider.overrideWith((ref) => controller),
        ],
      ),
    );
    await tester.pumpAndSettle();
    expect(find.text('Food'), findsOneWidget);
    expect(find.text('Travel'), findsOneWidget);
    expect(find.byIcon(Icons.drag_handle), findsNWidgets(2));
  });

  testWidgets('renders empty state when no categories', (tester) async {
    final controller = _StubReorderController();
    controller.seedFrom(<CategoryOut>[]);
    await tester.pumpWidget(
      _wrap(
        const ExpensesCategoryReorderScreen(),
        [
          categoryReorderControllerProvider.overrideWith((ref) => controller),
        ],
      ),
    );
    await tester.pumpAndSettle();
    expect(find.byIcon(Icons.label_outline), findsOneWidget);
  });
}

class _StubReorderController extends CategoryReorderController {
  _StubReorderController()
    : super(repository: _UnusedRepo(), cancelToken: CancelToken());

  void seedFrom(List<CategoryOut> cats) {
    state = state.copyWith(
      status: CategoryReorderStatus.loaded,
      categories: cats,
      clearError: true,
    );
  }
}

class _UnusedRepo extends ExpensesRepository {
  _UnusedRepo() : super(Dio());
}


