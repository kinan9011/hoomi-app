import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/core/theme/hoomi_colors.dart';
import 'package:hoomi_app/features/printing/data/printing_analytics_controller.dart';
import 'package:hoomi_app/features/printing/data/printing_repository.dart';
import 'package:hoomi_app/features/printing/data/printing_spools_controller.dart';
import 'package:hoomi_app/features/printing/ui/printing_dashboard_screen.dart';
import 'package:hoomi_app/l10n/app_localizations.dart';

/// A PrintingRepository backed by an unconfigured Dio (never actually called).
final _stubRepo = PrintingRepository(Dio());

/// Fake spools controller: starts with empty state, never calls repository.
class _FakeSpoolsController extends PrintingSpoolsController {
  _FakeSpoolsController()
      : super(repository: _stubRepo, cancelToken: CancelToken());

  @override
  Future<void> load() async {
    // Set empty state directly — no network calls.
    state = state.copyWith(status: PrintingSpoolsStatus.empty);
  }

  @override
  Future<void> refresh() async {}
}

/// Fake analytics controller: starts in initial state, never calls repository.
class _FakeAnalyticsController extends PrintingAnalyticsController {
  _FakeAnalyticsController()
      : super(repository: _stubRepo, cancelToken: CancelToken());

  @override
  Future<void> load() async {
    // Stay in initial state — no network calls.
  }

  @override
  Future<void> refresh() => load();
}

void main() {
  testWidgets(
    'PrintingDashboardScreen renders without exception (empty state)',
    (tester) async {
      await tester.pumpWidget(
        ProviderScope(
          overrides: [
            printingSpoolsControllerProvider.overrideWith(
              (ref) => _FakeSpoolsController(),
            ),
            printingAnalyticsControllerProvider.overrideWith(
              (ref) => _FakeAnalyticsController(),
            ),
          ],
          child: MaterialApp(
            theme: ThemeData.light().copyWith(
              extensions: [HoomiColors.light],
            ),
            localizationsDelegates: AppLocalizations.localizationsDelegates,
            supportedLocales: AppLocalizations.supportedLocales,
            home: const PrintingDashboardScreen(),
          ),
        ),
      );

      // Allow all async providers and animations to settle.
      await tester.pumpAndSettle();

      // Smoke test: no exception thrown, widget is present.
      // EmptyStateView is rendered because allSpools is empty.
      expect(find.byType(PrintingDashboardScreen), findsOneWidget);
    },
  );
}
