// The nested `/shared/wardrobe/:token` route (Wave 6) resolves without
// hitting any login redirect — mirrors the real `authRedirect`'s
// `/shared`-prefix bypass (auth_redirect.dart) without booting the full
// HoomiApp (websocket/currencies/etc. side effects make that harness flaky
// under `flutter_test` in this environment).

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:hoomi_app/core/routing/standalone_routes.dart';
import 'package:hoomi_app/features/wardrobe/data/wardrobe_public_share_repository.dart';
import 'package:hoomi_app/features/wardrobe/models/wardrobe_transfer_models.dart';
import 'package:hoomi_app/l10n/app_localizations.dart';

void main() {
  testWidgets(
    '/shared/wardrobe/:token resolves to the public viewer, never to login',
    (tester) async {
      final router = GoRouter(
        initialLocation: '/shared/wardrobe/tok-1',
        redirect: (context, state) {
          // Same shape as the real bypass in auth_redirect.dart:18.
          if (state.uri.path.startsWith('/shared')) return null;
          return '/login';
        },
        routes: [
          wardrobePublicShareRoute,
          GoRoute(
            path: '/login',
            builder: (context, state) => const Text('login-screen'),
          ),
        ],
      );
      addTearDown(router.dispose);

      await tester.pumpWidget(
        ProviderScope(
          overrides: [
            wardrobePublicShareViewProvider('tok-1').overrideWith(
              (ref) async => const WardrobePublicShareView(
                share: WardrobePublicShare(
                  id: 's1',
                  recipientLabel: 'Mom',
                  policy: WardrobeSharePolicy(),
                ),
                items: [],
              ),
            ),
          ],
          child: MaterialApp.router(
            localizationsDelegates: AppLocalizations.localizationsDelegates,
            supportedLocales: AppLocalizations.supportedLocales,
            routerConfig: router,
          ),
        ),
      );
      await tester.pumpAndSettle();

      expect(find.text('login-screen'), findsNothing);
      expect(find.text('Shared wardrobe'), findsOneWidget);
    },
  );
}
