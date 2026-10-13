import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/core/theme/hoomi_colors.dart';
import 'package:hoomi_app/features/shopping/data/shopping_repository.dart';
import 'package:hoomi_app/features/shopping/models/shopping_models.dart';
import 'package:hoomi_app/features/shopping/ui/widgets/shopping_store_form_sheet.dart';
import 'package:hoomi_app/l10n/app_localizations.dart';
import 'package:mocktail/mocktail.dart';

class _MockRepo extends Mock implements ShoppingRepository {}

/// Hosts the form the way the stores screens do: a transparent modal sheet.
Future<void> _openSheet(WidgetTester tester, {StoreOut? store}) async {
  tester.view.physicalSize = const Size(390, 844);
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.reset);

  await tester.pumpWidget(
    ProviderScope(
      overrides: [shoppingRepositoryProvider.overrideWithValue(_MockRepo())],
      child: MaterialApp(
        theme: ThemeData.light().copyWith(extensions: [HoomiColors.light]),
        localizationsDelegates: const [
          AppLocalizations.delegate,
          GlobalMaterialLocalizations.delegate,
          GlobalWidgetsLocalizations.delegate,
          GlobalCupertinoLocalizations.delegate,
        ],
        supportedLocales: AppLocalizations.supportedLocales,
        home: Builder(
          builder: (context) => Scaffold(
            body: Center(
              child: TextButton(
                onPressed: () => showModalBottomSheet<void>(
                  context: context,
                  isScrollControlled: true,
                  useSafeArea: false,
                  backgroundColor: Colors.transparent,
                  builder: (_) => store == null
                      ? const ShoppingStoreFormSheet.create()
                      : ShoppingStoreFormSheet.edit(store: store),
                ),
                child: const Text('open'),
              ),
            ),
          ),
        ),
      ),
    ),
  );
  await tester.tap(find.text('open'));
  await tester.pumpAndSettle();
}

final _sheet = find.byType(ShoppingStoreFormSheet);
final _dialog = find.text('Discard changes?');

void main() {
  testWidgets('an untouched form closes without asking', (tester) async {
    await _openSheet(tester);

    await tester.tap(find.byTooltip('Dismiss'));
    await tester.pumpAndSettle();
    expect(_dialog, findsNothing);
    expect(_sheet, findsNothing);

    await _openSheet(tester);
    await tester.binding.handlePopRoute();
    await tester.pumpAndSettle();
    expect(_dialog, findsNothing);
    expect(_sheet, findsNothing);
  });

  testWidgets('an edited form asks before discarding', (tester) async {
    await _openSheet(tester);
    await tester.enterText(
      find.widgetWithText(TextFormField, 'Store name'),
      'Aldi',
    );
    await tester.pump();

    // System back: Keep editing leaves the form as it was.
    await tester.binding.handlePopRoute();
    await tester.pumpAndSettle();
    expect(_dialog, findsOneWidget);
    await tester.tap(find.text('Keep editing'));
    await tester.pumpAndSettle();
    expect(_dialog, findsNothing);
    expect(_sheet, findsOneWidget);
    expect(find.text('Aldi'), findsOneWidget);

    // Dragging the sheet down asks instead of closing it.
    await tester.fling(find.text('New Store'), const Offset(0, 400), 1500);
    await tester.pumpAndSettle();
    expect(_dialog, findsOneWidget);
    await tester.tap(find.text('Keep editing'));
    await tester.pumpAndSettle();
    expect(_sheet, findsOneWidget);

    // Close button: Discard closes the sheet.
    await tester.tap(find.byTooltip('Dismiss'));
    await tester.pumpAndSettle();
    expect(_dialog, findsOneWidget);
    await tester.tap(find.text('Discard'));
    await tester.pumpAndSettle();
    expect(_dialog, findsNothing);
    expect(_sheet, findsNothing);
  });

  testWidgets('adding an aisle counts as a change; undoing it does not', (
    tester,
  ) async {
    await _openSheet(
      tester,
      store: const StoreOut(id: 's1', name: 'Aldi'),
    );
    await tester.tap(find.widgetWithText(TextButton, 'Add'));
    await tester.pump();

    await tester.binding.handlePopRoute();
    await tester.pumpAndSettle();
    expect(_dialog, findsOneWidget);
    await tester.tap(find.text('Keep editing'));
    await tester.pumpAndSettle();

    await tester.tap(find.byTooltip('Delete'));
    await tester.pump();
    await tester.binding.handlePopRoute();
    await tester.pumpAndSettle();
    expect(_dialog, findsNothing);
    expect(_sheet, findsNothing);
  });
}
