import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_quill/flutter_quill.dart'
    show FlutterQuillLocalizations;
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:hoomi_app/core/pantry/pantry_enums.dart';
import 'package:hoomi_app/core/theme/app_theme.dart';
import 'package:hoomi_app/core/theme/appearance_notifier.dart';
import 'package:hoomi_app/features/_shared/providers.dart';
import 'package:hoomi_app/features/notifications/data/notifications_repository.dart';
import 'package:hoomi_app/features/payments/data/payment_repository.dart';
import 'package:hoomi_app/features/payments/data/subscription_status_notifier.dart';
import 'package:hoomi_app/features/recipes/data/recipe_detail_controller.dart';
import 'package:hoomi_app/features/recipes/data/recipes_repository.dart';
import 'package:hoomi_app/features/recipes/models/recipe_models.dart';
import 'package:hoomi_app/features/recipes/ui/recipe_detail_screen.dart';
import 'package:hoomi_app/l10n/app_localizations.dart';
import 'package:mocktail/mocktail.dart';

/// Shared fixtures for the recipe detail screen and its sheets.

class MockRecipesRepository extends Mock implements RecipesRepository {}

class _NoNetworkNotificationsRepository extends Fake
    implements NotificationsRepository {}

class _NoNetworkPaymentRepository extends Fake implements PaymentRepository {}

/// Pantry, shopping and recipes usable (the detail's readiness banner shows).
const kRecipeUsableModules = {'food', 'supplies', 'shopping', 'recipes'};

const kReadiness = RecipeReadiness(
  status: RecipeReadinessStatus.partial,
  coveragePercent: 50,
  missingCount: 1,
  requiredCount: 2,
  availableCount: 1,
  unlinkedCount: 0,
);

RecipeIngredientOut ingredient({
  required String id,
  required String name,
  num quantity = 1,
  String unit = 'kg',
  String status = 'missing',
  bool optional = false,
  FoodItemSummary? foodItem,
}) => RecipeIngredientOut(
  id: id,
  name: name,
  quantity: quantity,
  unit: unit,
  optional: optional,
  foodItem: foodItem,
  availabilityStatus: status,
  availableQuantity: foodItem?.quantity ?? 0,
  requiredQuantity: quantity,
  linkType: foodItem == null ? 'unlinked' : 'food',
);

RecipeStepOut step({
  required String id,
  required int position,
  String title = '',
  String body = 'Do something',
  int durationMinutes = 0,
}) => RecipeStepOut(
  id: id,
  title: title,
  body: body,
  position: position,
  durationMinutes: durationMinutes,
  imagePath: '',
);

RecipeOut recipe({
  String id = 'r1',
  String name = 'Pancakes',
  int servings = 2,
  List<RecipeIngredientOut>? ingredients,
  List<RecipeStepOut>? steps,
  String? notes,
  String? sourceUrl,
}) => RecipeOut(
  id: id,
  name: name,
  description: 'Fluffy weekend pancakes.',
  servings: servings,
  prepTime: 10,
  cookTime: 15,
  instructions: '',
  imagePath: '',
  sourceType: sourceUrl == null ? 'manual' : 'url',
  sourceUrl: sourceUrl,
  notes: notes,
  ingredientCount: ingredients?.length ?? 2,
  readiness: kReadiness,
  totalStepTime: 0,
  isFavorite: false,
  ingredients:
      ingredients ??
      [
        ingredient(
          id: 'i1',
          name: 'Flour',
          quantity: 2,
          unit: 'kg',
          status: 'available',
          foodItem: const FoodItemSummary(
            id: 'f1',
            name: 'Wheat flour',
            quantity: 5,
            unit: 'kg',
          ),
        ),
        ingredient(id: 'i2', name: 'Milk', quantity: 0.5, unit: 'liters'),
      ],
  steps:
      steps ??
      [
        step(id: 's1', position: 1, body: 'Mix everything'),
        step(id: 's2', position: 2, body: 'Fry', durationMinutes: 5),
      ],
);

ThemeData testTheme() =>
    AppTheme.buildTheme(state: AppearanceState(), brightness: Brightness.light);

/// Overrides the detail controller so it uses [repo] (and loads on first
/// read, like the real provider).
Override detailOverride(MockRecipesRepository repo) =>
    recipeDetailControllerProvider.overrideWith((ref, recipeId) {
      return RecipeDetailController(
        recipeId: recipeId,
        repository: repo,
        cancelToken: CancelToken(),
      )..load();
    });

void registerRecipeFallbacks() {
  registerFallbackValue(const RecipeUpdate(name: '', description: ''));
  registerFallbackValue(
    const AddToListRequest(
      shoppingListId: '',
      servings: 1,
      mode: 'selected',
      ingredientSelections: [],
    ),
  );
  registerFallbackValue(MealSlot.dinner);
}

/// Pumps the detail screen behind a real [GoRouter]: `/list` is a stub list
/// page with an "open" button that pushes `/recipes/r1`. With [deepLink]
/// the router starts on the detail page itself (nothing to pop back to).
Future<GoRouter> pumpDetail(
  WidgetTester tester, {
  required MockRecipesRepository repo,
  List<Override> extraOverrides = const [],
  double width = 400,
  double height = 900,
  bool deepLink = false,
  Locale locale = const Locale('en'),
  double textScale = 1,
  Set<String> usableModules = kRecipeUsableModules,
}) async {
  tester.view.physicalSize = Size(width, height);
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.resetPhysicalSize);
  addTearDown(tester.view.resetDevicePixelRatio);

  final router = GoRouter(
    initialLocation: deepLink ? '/recipes/r1' : '/list',
    routes: [
      GoRoute(
        path: '/list',
        builder: (context, _) => Scaffold(
          body: Center(
            child: TextButton(
              onPressed: () => context.push('/recipes/r1'),
              child: const Text('open'),
            ),
          ),
        ),
      ),
      GoRoute(
        path: '/recipes',
        builder: (_, _) => const Scaffold(body: Text('recipes-root')),
      ),
      GoRoute(
        path: '/recipes/:id',
        builder: (_, state) => RecipeDetailScreen(
          recipeId: state.pathParameters['id']!,
          showAppBar: true,
        ),
      ),
      GoRoute(path: '/:rest(.*)', builder: (_, _) => const SizedBox.shrink()),
    ],
  );

  await tester.pumpWidget(
    ProviderScope(
      overrides: [
        // The >= 900 px glass top bar carries the bell and Quick add; keep
        // them off the network.
        notificationsRepositoryProvider.overrideWithValue(
          _NoNetworkNotificationsRepository(),
        ),
        subscriptionStatusNotifierProvider.overrideWith(
          (ref) =>
              SubscriptionStatusNotifier(_NoNetworkPaymentRepository())..load(),
        ),
        usableModulesProvider.overrideWithValue(usableModules),
        detailOverride(repo),
        ...extraOverrides,
      ],
      child: MaterialApp.router(
        theme: testTheme(),
        locale: locale,
        localizationsDelegates: const [
          ...AppLocalizations.localizationsDelegates,
          FlutterQuillLocalizations.delegate,
        ],
        supportedLocales: AppLocalizations.supportedLocales,
        routerConfig: router,
        builder: (context, child) => MediaQuery(
          data: MediaQuery.of(
            context,
          ).copyWith(textScaler: TextScaler.linear(textScale)),
          child: child!,
        ),
      ),
    ),
  );
  if (!deepLink) {
    await tester.pumpAndSettle();
    await tester.tap(find.text('open'));
  }
  await tester.pumpAndSettle();
  return router;
}
