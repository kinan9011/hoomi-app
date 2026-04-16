import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/src/features/authentication/domain/auth_state.dart';
import 'package:hoomi_app/src/features/authentication/presentation/auth_controller.dart';
import 'package:hoomi_app/src/features/settings/data/settings_repository.dart';
import 'package:hoomi_app/src/routing/app_router.dart';
import 'package:hoomi_app/src/routing/adaptive_shell.dart';
import 'package:mocktail/mocktail.dart';

class MockAuthController extends Notifier<AuthState> with Mock implements AuthController {}
class MockSettingsRepository extends Mock implements SettingsRepository {}

void main() {
  late MockAuthController mockAuthController;
  late MockSettingsRepository mockSettingsRepository;

  setUp(() {
    mockAuthController = MockAuthController();
    mockSettingsRepository = MockSettingsRepository();
  });

  Widget createTestWidget(ProviderContainer container) {
    return UncontrolledProviderScope(
      container: container,
      child: Consumer(
        builder: (context, ref, child) {
          final router = ref.watch(goRouterProvider);
          return MaterialApp.router(
            routerConfig: router,
          );
        },
      ),
    );
  }

  group('AdaptiveShell Responsiveness', () {
    testWidgets('shows NavigationBar on compact screens (< 600)', (tester) async {
      tester.view.physicalSize = const Size(500, 800);
      tester.view.devicePixelRatio = 1.0;

      when(() => mockAuthController.build()).thenReturn(AuthState.authenticated('token'));
      
      final container = ProviderContainer(
        overrides: [
          authControllerProvider.overrideWith(() => mockAuthController),
          settingsRepositoryProvider.overrideWithValue(mockSettingsRepository),
        ],
      );

      await tester.pumpWidget(createTestWidget(container));
      await tester.pumpAndSettle();

      expect(find.byType(NavigationBar), findsOneWidget);
      expect(find.byType(NavigationRail), findsNothing);
      expect(find.byType(NavigationDrawer), findsNothing);

      addTearDown(tester.view.resetPhysicalSize);
    });

    testWidgets('shows NavigationRail on medium screens (600 - 900)', (tester) async {
      tester.view.physicalSize = const Size(700, 800);
      tester.view.devicePixelRatio = 1.0;

      when(() => mockAuthController.build()).thenReturn(AuthState.authenticated('token'));
      
      final container = ProviderContainer(
        overrides: [
          authControllerProvider.overrideWith(() => mockAuthController),
          settingsRepositoryProvider.overrideWithValue(mockSettingsRepository),
        ],
      );

      await tester.pumpWidget(createTestWidget(container));
      await tester.pumpAndSettle();

      expect(find.byType(NavigationBar), findsNothing);
      expect(find.byType(NavigationRail), findsOneWidget);
      expect(find.byType(NavigationDrawer), findsNothing);

      addTearDown(tester.view.resetPhysicalSize);
    });

    testWidgets('shows NavigationDrawer on expanded screens (> 900)', (tester) async {
      tester.view.physicalSize = const Size(1000, 800);
      tester.view.devicePixelRatio = 1.0;

      when(() => mockAuthController.build()).thenReturn(AuthState.authenticated('token'));
      
      final container = ProviderContainer(
        overrides: [
          authControllerProvider.overrideWith(() => mockAuthController),
          settingsRepositoryProvider.overrideWithValue(mockSettingsRepository),
        ],
      );

      await tester.pumpWidget(createTestWidget(container));
      await tester.pumpAndSettle();

      expect(find.byType(NavigationBar), findsNothing);
      expect(find.byType(NavigationRail), findsNothing);
      expect(find.byType(NavigationDrawer), findsOneWidget);

      addTearDown(tester.view.resetPhysicalSize);
    });
  });
}
