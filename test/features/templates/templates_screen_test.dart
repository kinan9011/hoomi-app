// ignore_for_file: avoid_print
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/core/theme/hoomi_colors.dart';
import 'package:hoomi_app/core/widgets/empty_state_view.dart';
import 'package:hoomi_app/core/widgets/loading_view.dart';
import 'package:hoomi_app/features/items/models/item_models.dart';
import 'package:hoomi_app/features/templates/data/templates_controller.dart';
import 'package:hoomi_app/features/templates/ui/templates_screen.dart';
import 'package:hoomi_app/l10n/app_localizations.dart';

/// Fake controller: state is set in the constructor; all mutations are no-ops.
class FakeTemplatesController extends StateNotifier<TemplatesState>
    implements TemplatesController {
  FakeTemplatesController(TemplatesState initialState) : super(initialState);

  @override
  Future<void> load() async {}

  @override
  Future<void> loadMore() async {}

  @override
  void refresh() {}

  @override
  Future<bool> createTemplate(TemplateCreateBody body) async => false;

  @override
  Future<bool> updateTemplate(String id, TemplateUpdateBody body) async =>
      false;

  @override
  Future<void> deleteTemplate(String id) async {}

  @override
  Future<void> duplicateTemplate(String id) async {}

  @override
  Future<ItemSummary?> createItemFromTemplate(
    String id,
    String? locationId,
  ) async => null;
}

/// Helper: wraps [child] with ProviderScope, MaterialApp, and localization.
Widget _buildTestApp(Widget child, {List<Override> overrides = const []}) {
  return ProviderScope(
    overrides: overrides,
    child: MaterialApp(
      theme: ThemeData.light().copyWith(extensions: [HoomiColors.light]),
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      supportedLocales: AppLocalizations.supportedLocales,
      home: child,
    ),
  );
}

List<Override> _overrideWith(TemplatesState state) {
  return [
    templatesControllerProvider.overrideWith(
      (ref) => FakeTemplatesController(state),
    ),
  ];
}

void main() {
  // -------------------------------------------------------------------------
  // Test 1: Empty state — EmptyStateView shown, FAB hidden
  // -------------------------------------------------------------------------
  testWidgets('shows EmptyStateView when templates list is empty', (
    tester,
  ) async {
    await tester.pumpWidget(
      _buildTestApp(
        const TemplatesScreen(),
        overrides: _overrideWith(
          const TemplatesState(
            status: TemplatesLoadStatus.loaded,
            templates: [],
            isSubmitting: false,
            isLoadingMore: false,
            currentPage: 1,
            hasMore: false,
          ),
        ),
      ),
    );
    await tester.pump();

    expect(find.byType(EmptyStateView), findsOneWidget);
    expect(find.byType(FloatingActionButton), findsNothing);
  });

  // -------------------------------------------------------------------------
  // Test 2: Loading state — LoadingView shown
  // -------------------------------------------------------------------------
  testWidgets('shows LoadingView when status is loading', (tester) async {
    await tester.pumpWidget(
      _buildTestApp(
        const TemplatesScreen(),
        overrides: _overrideWith(
          const TemplatesState(
            status: TemplatesLoadStatus.loading,
            templates: [],
            isSubmitting: false,
            isLoadingMore: false,
            currentPage: 1,
            hasMore: false,
          ),
        ),
      ),
    );
    await tester.pump();

    expect(find.byType(LoadingView), findsOneWidget);
  });

  // -------------------------------------------------------------------------
  // Test 3: Loaded state — GridView shown, TemplateCard present
  // -------------------------------------------------------------------------
  testWidgets('shows GridView with TemplateCard when templates are loaded', (
    tester,
  ) async {
    final template = ItemTemplateSummary(
      id: '1',
      name: 'Template A',
      createdAt: DateTime(2024),
      updatedAt: DateTime(2024),
    );

    await tester.pumpWidget(
      _buildTestApp(
        const TemplatesScreen(),
        overrides: _overrideWith(
          TemplatesState(
            status: TemplatesLoadStatus.loaded,
            templates: [template],
            isSubmitting: false,
            isLoadingMore: false,
            currentPage: 1,
            hasMore: false,
          ),
        ),
      ),
    );
    await tester.pump();

    expect(find.byType(GridView), findsOneWidget);
    expect(find.text('Template A'), findsOneWidget);
  });

  // -------------------------------------------------------------------------
  // Test 4: Delete confirmation dialog shown when Delete tapped in popup
  // -------------------------------------------------------------------------
  testWidgets('shows AlertDialog when delete tapped in popup menu', (
    tester,
  ) async {
    // Suppress overflow errors — the popup items overflow in small test viewports,
    // which doesn't affect the dialog assertion under test.
    final prevOnError = FlutterError.onError;
    FlutterError.onError = (details) {
      if (details.exceptionAsString().contains('overflowed')) return;
      prevOnError?.call(details);
    };
    addTearDown(() => FlutterError.onError = prevOnError);

    final template = ItemTemplateSummary(
      id: '1',
      name: 'Template A',
      createdAt: DateTime(2024),
      updatedAt: DateTime(2024),
    );

    await tester.pumpWidget(
      _buildTestApp(
        const TemplatesScreen(),
        overrides: _overrideWith(
          TemplatesState(
            status: TemplatesLoadStatus.loaded,
            templates: [template],
            isSubmitting: false,
            isLoadingMore: false,
            currentPage: 1,
            hasMore: false,
          ),
        ),
      ),
    );
    await tester.pump();

    // Tap the PopupMenuButton (more_vert icon)
    await tester.tap(find.byIcon(Icons.more_vert));
    await tester.pumpAndSettle();

    // Tap the Delete template menu item
    await tester.tap(find.text('Delete template').last);
    await tester.pumpAndSettle();

    expect(find.byType(AlertDialog), findsOneWidget);
    expect(find.text('Delete template?'), findsOneWidget);
  });
}
