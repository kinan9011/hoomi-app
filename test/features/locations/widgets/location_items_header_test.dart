import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/core/theme/hoomi_colors.dart';
import 'package:hoomi_app/features/items/data/items_controller.dart';
import 'package:hoomi_app/features/locations/ui/widgets/location_items_header.dart';
import 'package:hoomi_app/l10n/app_localizations.dart';

void main() {
  Widget wrap(Widget child, {double width = 1200}) => MaterialApp(
    theme: ThemeData.light().copyWith(extensions: [HoomiColors.light]),
    localizationsDelegates: AppLocalizations.localizationsDelegates,
    supportedLocales: AppLocalizations.supportedLocales,
    home: Scaffold(
      body: MediaQuery(
        data: MediaQueryData(size: Size(width, 800)),
        child: child,
      ),
    ),
  );

  testWidgets('shows counter and grid/table toggle on expanded width', (
    tester,
  ) async {
    var mode = ItemsViewMode.grid;
    await tester.pumpWidget(
      wrap(
        LocationItemsHeader(
          shownCount: 7,
          total: 42,
          viewMode: mode,
          onViewModeChanged: (m) => mode = m,
        ),
      ),
    );
    await tester.pumpAndSettle();
    expect(find.byIcon(Icons.grid_view), findsOneWidget);
    expect(find.byIcon(Icons.table_rows), findsOneWidget);
  });

  testWidgets('hides grid/table toggle on compact width', (tester) async {
    await tester.pumpWidget(
      wrap(
        LocationItemsHeader(
          shownCount: 7,
          total: 42,
          viewMode: ItemsViewMode.grid,
          onViewModeChanged: (_) {},
        ),
        width: 400,
      ),
    );
    await tester.pumpAndSettle();
    expect(find.byIcon(Icons.grid_view), findsNothing);
  });
}
