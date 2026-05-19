import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

import 'package:hoomi_app/core/api/auth_token_store.dart';
import 'package:hoomi_app/features/auth/auth_controller.dart';
import 'package:hoomi_app/features/auth/data/auth_repository.dart';
import 'package:hoomi_app/features/auth/models/auth_models.dart';
import 'package:hoomi_app/features/shell/widgets/quick_create_fab.dart';
import 'package:hoomi_app/l10n/app_localizations.dart';

class _MockAuthRepository extends Mock implements AuthRepository {}

class _MockAuthTokenStore extends Mock implements AuthTokenStore {}

class _StubAuthController extends AuthController {
  _StubAuthController({
    required super.read,
    required AuthState initialState,
  }) : super(
         repository: _MockAuthRepository(),
         tokenStore: _MockAuthTokenStore(),
       ) {
    state = initialState;
  }

  @override
  Future<void> checkSession() async {}
}

Widget _buildTestWidget({required List<Override> overrides}) {
  return ProviderScope(
    overrides: overrides,
    child: MaterialApp(
      localizationsDelegates: const [
        AppLocalizations.delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
      ],
      supportedLocales: AppLocalizations.supportedLocales,
      home: const Scaffold(
        floatingActionButton: QuickCreateFab(),
      ),
    ),
  );
}

void main() {
  group('QuickCreateFab', () {
    testWidgets('QC-01: FAB visible when user has items:write permission', (
      tester,
    ) async {
      final container = ProviderContainer();
      addTearDown(container.dispose);

      final controller = _StubAuthController(
        read: container.read,
        initialState: const AuthState(
          status: AuthStatus.authenticated,
          user: AuthUser(
            id: 'u1',
            name: 'Test',
            email: 't@t.com',
            isSuperuser: false,
            isBlocked: false,
            isOwner: false,
            permissions: ['items:write'],
          ),
        ),
      );

      await tester.pumpWidget(
        _buildTestWidget(
          overrides: [
            authControllerProvider.overrideWith((ref) => controller),
          ],
        ),
      );
      await tester.pumpAndSettle();

      expect(find.byType(FloatingActionButton), findsOneWidget);
      expect(find.byIcon(Icons.add), findsOneWidget);
    });

    testWidgets('QC-02: FAB hidden when user has no create permissions', (
      tester,
    ) async {
      final container = ProviderContainer();
      addTearDown(container.dispose);

      final controller = _StubAuthController(
        read: container.read,
        initialState: const AuthState(
          status: AuthStatus.authenticated,
          user: AuthUser(
            id: 'u1',
            name: 'Test',
            email: 't@t.com',
            isSuperuser: false,
            isBlocked: false,
            isOwner: false,
            permissions: ['items:read'],
          ),
        ),
      );

      await tester.pumpWidget(
        _buildTestWidget(
          overrides: [
            authControllerProvider.overrideWith((ref) => controller),
          ],
        ),
      );
      await tester.pumpAndSettle();

      expect(find.byType(FloatingActionButton), findsNothing);
    });

    testWidgets('QC-03: FAB hidden when user is null (unauthenticated)', (
      tester,
    ) async {
      final container = ProviderContainer();
      addTearDown(container.dispose);

      final controller = _StubAuthController(
        read: container.read,
        initialState: const AuthState(
          status: AuthStatus.unauthenticated,
        ),
      );

      await tester.pumpWidget(
        _buildTestWidget(
          overrides: [
            authControllerProvider.overrideWith((ref) => controller),
          ],
        ),
      );
      await tester.pumpAndSettle();

      expect(find.byType(FloatingActionButton), findsNothing);
    });
  });
}
