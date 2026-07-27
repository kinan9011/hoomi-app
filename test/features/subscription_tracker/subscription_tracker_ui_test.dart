import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/core/theme/app_theme.dart';
import 'package:hoomi_app/core/theme/appearance_notifier.dart';
import 'package:hoomi_app/features/subscription_tracker/models/subscription_tracker_models.dart';
import 'package:hoomi_app/features/subscription_tracker/ui/widgets/billing_cycle_badge.dart';
import 'package:hoomi_app/features/subscription_tracker/ui/widgets/subscription_filter_sheet.dart';
import 'package:hoomi_app/features/subscription_tracker/ui/widgets/subscription_list_enums.dart';
import 'package:hoomi_app/features/subscription_tracker/ui/widgets/subscription_table_view.dart';
import 'package:hoomi_app/l10n/app_localizations.dart';

Widget _host(
  Widget child, {
  Locale locale = const Locale('en'),
  TextScaler textScaler = TextScaler.noScaling,
}) {
  return MaterialApp(
    locale: locale,
    theme: AppTheme.buildTheme(
      state: const AppearanceState(),
      brightness: Brightness.light,
    ),
    localizationsDelegates: AppLocalizations.localizationsDelegates,
    supportedLocales: AppLocalizations.supportedLocales,
    home: MediaQuery(
      data: MediaQueryData(size: const Size(320, 640), textScaler: textScaler),
      child: Scaffold(body: child),
    ),
  );
}

TrackedSubscriptionOut _subscription({
  String category = 'streaming',
  bool paused = false,
}) {
  return TrackedSubscriptionOut(
    id: 'subscription-1',
    name: 'Video service',
    category: category,
    amount: 12.5,
    currency: 'EUR',
    billingCycle: 'monthly',
    nextBilling: DateTime(2026, 8, 12),
    startedAt: DateTime(2025, 1, 1),
    isPaused: paused,
  );
}

void main() {
  testWidgets('filter sheet remains usable in Arabic at 200 percent text', (
    tester,
  ) async {
    tester.view
      ..physicalSize = const Size(320, 640)
      ..devicePixelRatio = 1;
    addTearDown(() {
      tester.view.resetPhysicalSize();
      tester.view.resetDevicePixelRatio();
    });

    await tester.pumpWidget(
      _host(
        SubscriptionFilterSheet(
          initialCategory: null,
          initialActive: null,
          initialPausedOnly: false,
          onApply: ({category, active, pausedOnly, from, to}) {},
        ),
        locale: const Locale('ar'),
        textScaler: const TextScaler.linear(2),
      ),
    );
    await tester.pumpAndSettle();

    expect(tester.takeException(), isNull);
    expect(find.byType(SingleChildScrollView), findsOneWidget);
    expect(find.text('تطبيق عوامل التصفية'), findsOneWidget);
  });

  testWidgets('table localizes category and status in German', (tester) async {
    await tester.pumpWidget(
      _host(
        SubscriptionTableView(
          subscriptions: [_subscription(paused: true)],
          visibleColumns: SubscriptionTableColumn.values.toSet(),
          onTap: (_) {},
        ),
        locale: const Locale('de'),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('Streaming'), findsOneWidget);
    expect(find.text('Pausiert'), findsOneWidget);
    expect(find.textContaining('EUR'), findsOneWidget);
  });

  testWidgets('billing badge exposes localized semantics', (tester) async {
    final semantics = tester.ensureSemantics();
    await tester.pumpWidget(
      _host(
        const BillingCycleBadge(billingCycle: 'monthly'),
        locale: const Locale('de'),
      ),
    );
    await tester.pumpAndSettle();

    expect(
      find.bySemanticsLabel('Abrechnungsintervall: Monatlich'),
      findsOneWidget,
    );
    semantics.dispose();
  });
}
