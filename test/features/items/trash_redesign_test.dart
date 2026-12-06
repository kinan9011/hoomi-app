import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/core/api/auth_token_store.dart';
import 'package:hoomi_app/core/widgets/confirm_delete_sheet.dart';
import 'package:hoomi_app/core/widgets/glass/glass.dart';
import 'package:hoomi_app/features/auth/auth_controller.dart';
import 'package:hoomi_app/features/auth/models/auth_models.dart';
import 'package:hoomi_app/features/items/data/items_repository.dart';
import 'package:hoomi_app/features/items/models/item_models.dart';
import 'package:hoomi_app/features/items/ui/trash_bin_screen.dart';
import 'package:hoomi_app/features/settings/controllers/trash_controller.dart';
import 'package:hoomi_app/features/settings/data/settings_repository.dart';
import 'package:hoomi_app/features/settings/models/settings_models.dart';
import 'package:hoomi_app/features/settings/ui/trash_screen.dart';
import 'package:mocktail/mocktail.dart';

import '../../helpers/screen_matrix.dart';

class _MockItemsRepository extends Mock implements ItemsRepository {}

class _MockSettingsRepository extends Mock implements SettingsRepository {}

class _TestAuthController extends AuthController {
  _TestAuthController({required super.read})
    : super(tokenStore: AuthTokenStore(const FlutterSecureStorage())) {
    state = const AuthState(
      status: AuthStatus.authenticated,
      user: AuthUser(
        id: 'me',
        name: 'Mara',
        email: 'mara@example.com',
        isSuperuser: false,
        isBlocked: false,
        defaultGroupId: 'g1',
        isOwner: false,
        permissions: ['items:delete'],
      ),
    );
  }

  @override
  Future<void> checkSession() async {}
}

ItemTrashOut _trashed(String id, String name, Duration left) => ItemTrashOut(
  id: id,
  name: name,
  expiresAt: DateTime.now().add(left + const Duration(hours: 1)),
  location: const ItemLocationSummary(id: 'loc-1', name: 'Garage'),
);

void main() {
  group('items trash bin', () {
    late _MockItemsRepository repo;

    setUp(() {
      repo = _MockItemsRepository();
      when(
        () => repo.fetchTrashItems(cancelToken: any(named: 'cancelToken')),
      ).thenAnswer(
        (_) async => TrashItemsResult(
          items: [
            _trashed('t1', 'Drill', const Duration(days: 12)),
            _trashed('t2', 'Lamp', const Duration(days: 1)),
          ],
        ),
      );
    });

    Future<void> pumpBin(WidgetTester tester) => pumpScreenAt(
      tester,
      screenBuilder: () => const TrashBinScreen(),
      overrides: [itemsRepositoryProvider.overrideWithValue(repo)],
    );

    testWidgets('trash restore shows toast', (tester) async {
      when(
        () =>
            repo.restoreTrashItem('t1', cancelToken: any(named: 'cancelToken')),
      ).thenAnswer((_) async {});
      await pumpBin(tester);

      await tester.tap(find.widgetWithText(HButton, 'Restore').first);
      await tester.pumpAndSettle();

      verify(
        () =>
            repo.restoreTrashItem('t1', cancelToken: any(named: 'cancelToken')),
      ).called(1);
      expect(find.text('Item restored.'), findsOneWidget);
      expect(find.byType(SnackBar), findsNothing);
      expect(find.text('Drill'), findsNothing);
    });

    testWidgets('empty trash confirms', (tester) async {
      when(
        () => repo.purgeTrash(cancelToken: any(named: 'cancelToken')),
      ).thenAnswer((_) async => 2);
      await pumpBin(tester);

      await tester.tap(find.widgetWithText(HButton, 'Empty trash'));
      await tester.pumpAndSettle();
      expect(find.byType(ConfirmDeleteSheet), findsOneWidget);
      expect(find.text('Empty trash?'), findsOneWidget);
      verifyNever(
        () => repo.purgeTrash(cancelToken: any(named: 'cancelToken')),
      );

      await tester.tap(find.widgetWithText(HButton, 'Delete Forever'));
      await tester.pumpAndSettle();
      verify(
        () => repo.purgeTrash(cancelToken: any(named: 'cancelToken')),
      ).called(1);
      expect(find.text('Trash is empty.'), findsWidgets);
    });

    testWidgets('rows keep Restore, Delete forever and a countdown pill', (
      tester,
    ) async {
      when(
        () => repo.permanentlyDeleteTrashItem(
          't2',
          cancelToken: any(named: 'cancelToken'),
        ),
      ).thenAnswer((_) async {});
      await pumpBin(tester);

      expect(find.widgetWithText(HButton, 'Restore'), findsNWidgets(2));
      expect(find.byTooltip('Delete forever'), findsNWidgets(2));
      final pills = tester.widgetList<HPill>(find.byType(HPill)).toList();
      expect(pills.map((p) => p.label), ['12 days left', '1 day left']);
      expect(pills.map((p) => p.tone), [HTone.info, HTone.warn]);
      // 8 px between Restore and Delete forever.
      final restore = tester.getRect(
        find.widgetWithText(HButton, 'Restore').first,
      );
      final purge = tester.getRect(find.byTooltip('Delete forever').first);
      expect(purge.left - restore.right, 8);

      await tester.tap(find.byTooltip('Delete forever').last);
      await tester.pumpAndSettle();
      expect(find.byType(ConfirmDeleteSheet), findsOneWidget);
      await tester.tap(find.widgetWithText(HButton, 'Delete Forever'));
      await tester.pumpAndSettle();
      verify(
        () => repo.permanentlyDeleteTrashItem(
          't2',
          cancelToken: any(named: 'cancelToken'),
        ),
      ).called(1);
      expect(find.text('Item permanently deleted.'), findsOneWidget);
    });

    testWidgets('renders across widths, RTL and large text', (tester) async {
      await pumpScreenMatrix(
        tester,
        screenBuilder: () => const TrashBinScreen(),
        overrides: [itemsRepositoryProvider.overrideWithValue(repo)],
      );
    });
  });

  group('settings trash', () {
    late _MockSettingsRepository repo;

    setUp(() {
      repo = _MockSettingsRepository();
      when(
        () => repo.fetchTrash(cancelToken: any(named: 'cancelToken')),
      ).thenAnswer(
        (_) async => [
          TrashItem(
            id: 's1',
            name: 'Kettle',
            deletedAt: DateTime.utc(2026, 5, 1),
            expiresAt: DateTime.now().add(const Duration(days: 2, hours: 1)),
            locationName: 'Kitchen',
          ),
        ],
      );
    });

    Future<void> pumpTrash(WidgetTester tester) => pumpScreenAt(
      tester,
      screenBuilder: () => const TrashScreen(),
      overrides: [
        authControllerProvider.overrideWith(
          (ref) => _TestAuthController(read: ref.read),
        ),
        trashControllerProvider.overrideWith(
          (ref) =>
              TrashController(repository: repo, cancelToken: CancelToken())
                ..load(),
        ),
      ],
    );

    testWidgets('keeps Restore all, Empty trash, row actions and pill', (
      tester,
    ) async {
      when(
        () =>
            repo.restoreTrashItem('s1', cancelToken: any(named: 'cancelToken')),
      ).thenAnswer((_) async {});
      await pumpTrash(tester);

      expect(find.textContaining('Kitchen'), findsOneWidget);
      expect(find.widgetWithText(HFab, 'Restore All'), findsOneWidget);
      expect(find.widgetWithText(HButton, 'Empty trash'), findsOneWidget);
      expect(find.byTooltip('Delete forever'), findsOneWidget);
      final pill = tester.widget<HPill>(find.byType(HPill));
      expect(pill.tone, HTone.warn);

      await tester.tap(find.widgetWithText(HButton, 'Empty trash'));
      await tester.pumpAndSettle();
      expect(find.byType(ConfirmDeleteSheet), findsOneWidget);
      await tester.tap(find.text('Cancel'));
      await tester.pumpAndSettle();

      await tester.tap(find.widgetWithText(HButton, 'Restore'));
      await tester.pumpAndSettle();
      verify(
        () =>
            repo.restoreTrashItem('s1', cancelToken: any(named: 'cancelToken')),
      ).called(1);
      expect(find.text('Item restored.'), findsOneWidget);
    });
  });
}
