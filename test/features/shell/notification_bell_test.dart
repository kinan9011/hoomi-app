import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:hoomi_app/core/routing/app_router.dart';
import 'package:hoomi_app/features/notifications/controllers/notifications_controller.dart';
import 'package:hoomi_app/features/notifications/data/notifications_repository.dart';
import 'package:hoomi_app/features/shell/widgets/notification_bell.dart';
import 'package:hoomi_app/l10n/app_localizations.dart';
import 'package:mocktail/mocktail.dart';

import '../../core/widgets/glass/glass_test_app.dart';

class _Repo extends Mock implements NotificationsRepository {}

Widget _page(String name) =>
    Scaffold(body: Column(children: [Text(name), const NotificationBell()]));

void main() {
  testWidgets('bell pushes the inbox once and not again from the inbox', (
    tester,
  ) async {
    final router = GoRouter(
      initialLocation: '/',
      routes: [
        GoRoute(path: '/', builder: (_, _) => _page('home')),
        GoRoute(path: Routes.notifications_, builder: (_, _) => _page('inbox')),
      ],
    );
    addTearDown(router.dispose);
    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          notificationsControllerProvider.overrideWith(
            (ref) => NotificationsController(
              repository: _Repo(),
              cancelToken: CancelToken(),
            ),
          ),
        ],
        child: MaterialApp.router(
          theme: glassTheme(),
          routerConfig: router,
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
        ),
      ),
    );

    await tester.tap(find.byTooltip('Notifications'));
    await tester.pumpAndSettle();
    expect(find.text('inbox'), findsOneWidget);
    expect(router.canPop(), isTrue);

    await tester.tap(find.byTooltip('Notifications'));
    await tester.pumpAndSettle();
    // Still one inbox above home: a single pop goes back home.
    router.pop();
    await tester.pumpAndSettle();
    expect(find.text('home'), findsOneWidget);
    expect(router.canPop(), isFalse);
  });
}
