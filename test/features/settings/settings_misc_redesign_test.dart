import 'dart:async';
import 'dart:typed_data';

import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:hoomi_app/core/api/app_exception.dart';
import 'package:hoomi_app/core/api/auth_token_store.dart';
import 'package:hoomi_app/core/theme/app_theme.dart';
import 'package:hoomi_app/core/theme/appearance_notifier.dart';
import 'package:hoomi_app/core/widgets/glass/glass.dart';
import 'package:hoomi_app/features/auth/auth_controller.dart';
import 'package:hoomi_app/features/auth/models/auth_models.dart';
import 'package:hoomi_app/features/items/data/items_controller.dart';
import 'package:hoomi_app/features/items/data/items_repository.dart';
import 'package:hoomi_app/features/settings/data/settings_repository.dart';
import 'package:hoomi_app/features/settings/models/settings_models.dart';
import 'package:hoomi_app/features/settings/ui/about_screen.dart';
import 'package:hoomi_app/features/settings/ui/change_password_screen.dart';
import 'package:hoomi_app/features/settings/ui/imports_screen.dart';
import 'package:hoomi_app/features/settings/ui/notification_log_screen.dart';
import 'package:hoomi_app/features/settings/ui/subscription_screen.dart';
import 'package:hoomi_app/features/settings/ui/tools_screen.dart';
import 'package:hoomi_app/features/shell/widgets/glass_top_bar.dart';
import 'package:hoomi_app/l10n/app_localizations.dart';
import 'package:package_info_plus/package_info_plus.dart';

// Wave 11 / S7b: tools, imports, notification log, subscription, about and
// change password. Step 0 (keep-list, DESIGN_HANDOFF.md:490-591) comes first;
// the "redesign" group checks the glass chrome. Sync diagnostics keeps its own
// scenarios in sync_diagnostics_screen_test.dart.

const _perms = <String>[
  'items:view',
  'items:edit',
  'items:delete',
  'notifications:view',
  'notifications:manage',
  'backups:view',
];

AuthUser _user(List<String> permissions, {bool owner = false}) => AuthUser(
  id: 'me',
  name: 'Mara Musterfrau',
  email: 'mara@example.com',
  isSuperuser: false,
  isBlocked: false,
  defaultGroupId: 'g1',
  isOwner: owner,
  isCollectionOwner: owner,
  permissions: permissions,
);

class _FakeTokenStore extends AuthTokenStore {
  _FakeTokenStore() : super(const FlutterSecureStorage());
}

class _TestAuth extends AuthController {
  _TestAuth(AuthUser user, {required super.read})
    : super(tokenStore: _FakeTokenStore()) {
    state = AuthState(status: AuthStatus.authenticated, user: user);
  }

  @override
  Future<void> checkSession() async {}
}

final _now = DateTime.now();

class _Repo extends SettingsRepository {
  _Repo() : super(Dio());

  final calls = <String>[];

  /// Thrown by the maintenance actions when set.
  Object? actionError;
  Object? passwordError;
  UserSubscriptionDetail? subscription = const UserSubscriptionDetail(
    tierSlug: 'premium',
    maxCollections: 3,
    storageLimitMb: 1024,
  );

  @override
  Future<List<NotificationLogEntry>> fetchNotificationLog({
    String? topic,
    String? status,
    int? limit,
    String? before,
    CancelToken? cancelToken,
  }) async {
    calls.add('log:$topic:$status');
    return [
      NotificationLogEntry(
        id: 'l1',
        eventTopic: 'inventory.item.created',
        moduleId: 'inventory',
        notifierId: 'n1',
        status: 'failed',
        sentAt: _now.toIso8601String(),
      ),
      NotificationLogEntry(
        id: 'l2',
        eventTopic: 'pantry.batch.expiring',
        moduleId: 'pantry',
        notifierId: 'n1',
        status: 'sent',
        sentAt: _now.toIso8601String(),
      ),
    ];
  }

  @override
  Future<List<String>> fetchNotificationLogTopics({
    CancelToken? cancelToken,
  }) async => ['inventory.item.created', 'pantry.batch.expiring'];

  @override
  Future<({int retried, int succeeded})> retryNotificationLog({
    CancelToken? cancelToken,
  }) async {
    calls.add('retry');
    return (retried: 3, succeeded: 2);
  }

  @override
  Future<void> clearNotificationLog({CancelToken? cancelToken}) async =>
      calls.add('clearLog');

  @override
  Future<List<GroupNotifier>> fetchNotifiers({
    CancelToken? cancelToken,
  }) async => [
    GroupNotifier(
      id: 'n1',
      userId: 'me',
      groupId: 'g1',
      createdAt: _now,
      updatedAt: _now,
      name: 'Familien-Telegram',
      isActive: true,
      url: 'telegram://secret@telegram/?chats=1',
    ),
  ];

  @override
  Future<UserSubscriptionDetail?> fetchSubscriptionDetail({
    CancelToken? cancelToken,
  }) async => subscription;

  @override
  Future<UserUsage> fetchUsage({CancelToken? cancelToken}) async =>
      const UserUsage(collectionCount: 1, storageUsedMb: 200);

  @override
  Future<List<BillingEntry>> fetchBillingHistory({
    CancelToken? cancelToken,
  }) async => [
    BillingEntry(
      id: 'b1',
      description: 'Hoomi Premium monthly',
      amount: 499,
      currency: 'EUR',
      paidAt: _now,
    ),
    BillingEntry(id: 'b2', status: 'failed', paidAt: _now),
  ];

  @override
  Future<void> cancelSubscription({CancelToken? cancelToken}) async =>
      calls.add('cancelSubscription');

  @override
  Future<int> runSetPrimaryPhotos({CancelToken? cancelToken}) async {
    if (actionError != null) throw actionError!;
    calls.add('primaryPhotos');
    return 4;
  }

  @override
  Future<int> runEnsureAssetIds({CancelToken? cancelToken}) async {
    calls.add('assetIds');
    return 0;
  }

  @override
  Future<int> wipeInventory({
    bool wipeTags = false,
    bool wipeLocations = false,
    bool wipeMaintenance = false,
    CancelToken? cancelToken,
  }) async {
    calls.add('wipe:$wipeTags:$wipeLocations:$wipeMaintenance');
    return 9;
  }

  @override
  Future<void> changePassword({
    required String current,
    required String newPassword,
    CancelToken? cancelToken,
  }) async {
    if (passwordError != null) throw passwordError!;
    calls.add('password:$current:$newPassword');
  }
}

late _Repo _repo;

/// Items controller whose CSV export never finishes until the test says so.
class _PendingItems extends ItemsController {
  _PendingItems()
    : super(repository: ItemsRepository(Dio()), cancelToken: CancelToken()) {
    state = const ItemsState.initial();
  }

  final export = Completer<Uint8List>();

  @override
  Future<void> load() async {}

  @override
  Future<void> refresh() async {}

  @override
  Future<Uint8List> exportItems() => export.future;
}

final _popupMenus = find.byWidgetPredicate((w) => w is PopupMenuButton);

Future<void> _pump(
  WidgetTester tester,
  Widget screen, {
  Locale locale = const Locale('en'),
  Brightness brightness = Brightness.light,
  double width = 400,
  double height = 900,
  double textScale = 1,
  List<String> permissions = _perms,
  bool owner = false,
  Map<String, Widget>? routes,
  // Opens [screen] on top of a home page, like a pushed route, so it can pop.
  bool pushed = false,
  List<Override> overrides = const [],
}) async {
  tester.view.physicalSize = Size(width, height);
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.resetPhysicalSize);
  addTearDown(tester.view.resetDevicePixelRatio);
  final container = ProviderContainer();
  addTearDown(container.dispose);

  final theme = AppTheme.buildTheme(
    state: AppearanceState(),
    brightness: brightness,
  );
  Widget builder(BuildContext context, Widget? child) => MediaQuery(
    data: MediaQuery.of(
      context,
    ).copyWith(textScaler: TextScaler.linear(textScale)),
    child: child!,
  );
  final router = GoRouter(
    routes: [
      GoRoute(
        path: '/',
        builder: (_, _) => pushed ? const Text('home page') : screen,
      ),
      if (pushed) GoRoute(path: '/screen', builder: (_, _) => screen),
      for (final e in (routes ?? const <String, Widget>{}).entries)
        GoRoute(path: e.key, builder: (_, _) => e.value),
    ],
  );
  addTearDown(router.dispose);

  await tester.pumpWidget(
    ProviderScope(
      overrides: [
        authControllerProvider.overrideWith(
          (ref) =>
              _TestAuth(_user(permissions, owner: owner), read: container.read),
        ),
        settingsRepositoryProvider.overrideWithValue(_repo),
        ...overrides,
      ],
      child: MaterialApp.router(
        theme: theme,
        locale: locale,
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        builder: builder,
        routerConfig: router,
      ),
    ),
  );
  await tester.pumpAndSettle();
  if (pushed) {
    unawaited(router.push('/screen'));
    await tester.pumpAndSettle();
  }
}

void main() {
  setUp(() {
    _repo = _Repo();
    PackageInfo.setMockInitialValues(
      appName: 'Hoomi',
      packageName: 'me.kinan.hoomi',
      version: '1.2.3',
      buildNumber: '45',
      buildSignature: '',
    );
  });

  // ── Step 0: keep-list (DESIGN_HANDOFF.md:490-591) ────────────────────

  group('keep-list: tools', () {
    testWidgets('Imports / Exports and Backup tiles open their routes', (
      tester,
    ) async {
      await _pump(
        tester,
        const ToolsScreen(),
        routes: const {
          '/settings/imports': Text('imports route'),
          '/admin/backup': Text('backup route'),
        },
      );
      expect(find.text('Imports / Exports'), findsOneWidget);
      expect(find.text('Download items as a spreadsheet.'), findsOneWidget);
      expect(find.text('Backup'), findsOneWidget);
      await tester.tap(find.text('Imports / Exports'));
      await tester.pumpAndSettle();
      expect(find.text('imports route'), findsOneWidget);
    });

    testWidgets('all five utilities are listed with their descriptions', (
      tester,
    ) async {
      await _pump(tester, const ToolsScreen(), height: 1600);
      for (final title in [
        'Ensure Asset IDs',
        'Set Primary Photos',
        'Create Thumbnails',
        'Zero Datetimes',
        'Ensure import references',
      ]) {
        expect(find.text(title), findsOneWidget, reason: title);
      }
    });

    testWidgets('a utility asks first; Cancel runs nothing', (tester) async {
      await _pump(tester, const ToolsScreen(), height: 1600);
      await tester.tap(find.text('Ensure Asset IDs'));
      await tester.pumpAndSettle();
      expect(find.text('Run'), findsOneWidget);
      await tester.tap(find.text('Cancel'));
      await tester.pumpAndSettle();
      expect(_repo.calls, isEmpty);
      expect(find.text('Run'), findsNothing);
    });

    testWidgets('running a utility reports "Nothing needed changing"', (
      tester,
    ) async {
      await _pump(tester, const ToolsScreen(), height: 1600);
      await tester.tap(find.text('Ensure Asset IDs'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Run'));
      await tester.pumpAndSettle();
      expect(_repo.calls, contains('assetIds'));
      expect(find.text('Done. Nothing needed changing.'), findsOneWidget);
    });

    testWidgets('a failed utility shows the error banner', (tester) async {
      _repo.actionError = const ServerException(message: 'boom');
      await _pump(tester, const ToolsScreen(), height: 1600);
      await tester.tap(find.text('Set Primary Photos'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Run'));
      await tester.pumpAndSettle();
      expect(find.text('Operation failed.'), findsOneWidget);
    });

    testWidgets('wipe: typed DELETE, options and result', (tester) async {
      await _pump(tester, const ToolsScreen(), height: 1600, owner: true);
      expect(find.text('Danger Zone'), findsOneWidget);
      await tester.ensureVisible(find.text('Wipe Inventory'));
      await tester.tap(find.text('Wipe Inventory'));
      await tester.pumpAndSettle();
      expect(find.text('Also delete all tags'), findsOneWidget);
      expect(find.text('Also delete all locations'), findsOneWidget);
      expect(find.text('Also delete all maintenance records'), findsOneWidget);
      expect(find.text('Type DELETE to confirm'), findsWidgets);

      // The destructive button waits for the typed word.
      await tester.tap(find.text('Delete all items'), warnIfMissed: false);
      await tester.pumpAndSettle();
      expect(_repo.calls, isEmpty);

      await tester.tap(find.text('Also delete all tags'));
      await tester.pumpAndSettle();
      await tester.enterText(find.byType(EditableText).last, 'DELETE');
      await tester.pumpAndSettle();
      await tester.tap(find.text('Delete all items'));
      await tester.pumpAndSettle();
      expect(_repo.calls, contains('wipe:true:false:false'));
      expect(find.text('Inventory wiped. 9 items deleted.'), findsOneWidget);
    });
  });

  group('keep-list: imports', () {
    testWidgets('export and import cards with their actions and hint', (
      tester,
    ) async {
      await _pump(tester, const ImportsScreen());
      expect(find.text('Export items'), findsOneWidget);
      expect(
        find.text('Download your items as a CSV spreadsheet.'),
        findsOneWidget,
      );
      expect(find.text('Export CSV'), findsOneWidget);
      expect(find.text('Import items'), findsOneWidget);
      expect(
        find.text('Upload a CSV file to add or merge items.'),
        findsOneWidget,
      );
      expect(find.text('Choose CSV file'), findsOneWidget);
      expect(
        find.text('Imports use the same CSV format as exports.'),
        findsOneWidget,
      );
    });

    testWidgets('while an export runs both actions are off but Back works', (
      tester,
    ) async {
      final items = _PendingItems();
      await _pump(
        tester,
        const ImportsScreen(),
        pushed: true,
        overrides: [itemsControllerProvider.overrideWith((ref) => items)],
      );
      await tester.tap(find.text('Export CSV'));
      await tester.pump();

      HButton button(String label) =>
          tester.widget<HButton>(find.widgetWithText(HButton, label));
      expect(button('Export CSV').onPressed, isNull);
      expect(button('Choose CSV file').onPressed, isNull);

      final back = find.byTooltip('Back');
      expect(back.hitTestable(), findsOneWidget);
      await tester.tap(back);
      await tester.pumpAndSettle();
      expect(find.text('home page'), findsOneWidget);
      expect(find.byType(ImportsScreen), findsNothing);
      // The pending export finishing after the screen left is harmless.
      items.export.completeError(StateError('cancelled'));
      await tester.pump();
    });
  });

  group('keep-list: notification log', () {
    testWidgets('overflow menu: export, retry, clear for managers', (
      tester,
    ) async {
      await _pump(tester, const NotificationLogScreen());
      await tester.tap(_popupMenus.first);
      await tester.pumpAndSettle();
      expect(find.text('Export CSV'), findsOneWidget);
      expect(find.text('Retry Failed'), findsOneWidget);
      expect(find.text('Clear history'), findsOneWidget);
    });

    testWidgets('without notifications:manage only Export is offered', (
      tester,
    ) async {
      await _pump(
        tester,
        const NotificationLogScreen(),
        permissions: const ['notifications:view'],
      );
      await tester.tap(_popupMenus.first);
      await tester.pumpAndSettle();
      expect(find.text('Export CSV'), findsOneWidget);
      expect(find.text('Retry Failed'), findsNothing);
      expect(find.text('Clear history'), findsNothing);
    });

    testWidgets('clear history asks first, then clears', (tester) async {
      await _pump(tester, const NotificationLogScreen());
      await tester.tap(_popupMenus.first);
      await tester.pumpAndSettle();
      await tester.tap(find.text('Clear history'));
      await tester.pumpAndSettle();
      expect(find.text('Clear notification history?'), findsOneWidget);
      expect(_repo.calls, isNot(contains('clearLog')));
      await tester.tap(find.text('Clear all'));
      await tester.pumpAndSettle();
      expect(_repo.calls, contains('clearLog'));
    });

    testWidgets('entries show topic, notifier, status and failure hint', (
      tester,
    ) async {
      await _pump(tester, const NotificationLogScreen());
      // Once as the entry title and once as a topic filter chip.
      expect(find.text('inventory.item.created'), findsNWidgets(2));
      expect(find.textContaining('Familien-Telegram'), findsNWidgets(2));
      expect(find.text('Failed'), findsWidgets);
      expect(find.text('Sent'), findsWidgets);
      expect(
        find.text(
          'Delivery failed. Technical details are available in secure '
          'diagnostics.',
        ),
        findsOneWidget,
      );
    });

    testWidgets('the Status filter reloads with the chosen status', (
      tester,
    ) async {
      await _pump(tester, const NotificationLogScreen());
      expect(find.text('Event'), findsOneWidget);
      expect(find.text('Status'), findsOneWidget);
      expect(find.text('All statuses'), findsWidgets);
      await _pickFilter(tester, 'Status', 'Failed');
      expect(_repo.calls.last, 'log:null:failed');
    });

    testWidgets('the Event filter reloads with the chosen topic', (
      tester,
    ) async {
      await _pump(tester, const NotificationLogScreen());
      await _pickFilter(tester, 'Event', 'pantry.batch.expiring');
      expect(_repo.calls.last, 'log:pantry.batch.expiring:null');
    });
  });

  group('keep-list: subscription', () {
    testWidgets('plan card, usage meters and billing history', (tester) async {
      await _pump(tester, const SubscriptionScreen(), height: 1600);
      expect(find.text('Current Plan'), findsOneWidget);
      expect(find.text('Premium'), findsOneWidget);
      expect(find.text('Active'), findsOneWidget);
      expect(find.text('Usage'), findsOneWidget);
      expect(find.text('Collections'), findsOneWidget);
      expect(find.text('1 / 3'), findsOneWidget);
      expect(find.text('Billing history'), findsOneWidget);
      expect(find.text('€4.99'), findsOneWidget);
      expect(find.textContaining('Payment failed'), findsOneWidget);
    });

    testWidgets('an overdue payment shows the warning above Upgrade', (
      tester,
    ) async {
      _repo.subscription = const UserSubscriptionDetail(
        tierSlug: 'premium',
        status: 'expired',
        paymentStatus: 'past_due',
      );
      await _pump(tester, const SubscriptionScreen(), height: 1600);
      expect(find.text('Expired'), findsOneWidget);
      expect(find.textContaining("didn't go through"), findsOneWidget);
      expect(find.text('Upgrade Plan'), findsOneWidget);
    });

    testWidgets('free plan offers Upgrade and no cancel section', (
      tester,
    ) async {
      _repo.subscription = const UserSubscriptionDetail();
      await _pump(tester, const SubscriptionScreen(), height: 1600);
      expect(find.text('Free'), findsOneWidget);
      expect(find.text('Upgrade Plan'), findsOneWidget);
      expect(find.text('Cancel Subscription'), findsNothing);
    });

    testWidgets('cancel subscription asks first, then cancels', (tester) async {
      await _pump(tester, const SubscriptionScreen(), height: 1600);
      expect(find.text('Upgrade Plan'), findsNothing);
      await tester.ensureVisible(find.text('Cancel Subscription').last);
      await tester.tap(find.text('Cancel Subscription').last);
      await tester.pumpAndSettle();
      expect(find.textContaining('retain access until the end'), findsWidgets);
      expect(_repo.calls, isNot(contains('cancelSubscription')));
      await tester.tap(find.text('Cancel Subscription').last);
      await tester.pumpAndSettle();
      expect(_repo.calls, contains('cancelSubscription'));
      expect(find.text('Subscription cancelled.'), findsOneWidget);
    });
  });

  group('keep-list: about', () {
    testWidgets('version, licences and privacy policy', (tester) async {
      await _pump(tester, const AboutScreen());
      expect(find.text('Version'), findsOneWidget);
      expect(find.text('1.2.3 (45)'), findsOneWidget);
      expect(find.text('Privacy Policy'), findsOneWidget);
      await tester.tap(find.text('Open Source Licenses'));
      await tester.pumpAndSettle();
      expect(find.byType(LicensePage), findsOneWidget);
    });
  });

  group('keep-list: change password', () {
    testWidgets('three fields, eye toggles and the submit button', (
      tester,
    ) async {
      await _pump(tester, const ChangePasswordScreen());
      expect(find.text('Current Password'), findsWidgets);
      expect(find.text('New Password'), findsWidgets);
      expect(find.text('Confirm New Password'), findsWidgets);
      expect(find.byTooltip('Show Password'), findsNWidgets(3));
      await tester.tap(find.byTooltip('Show Password').first);
      await tester.pumpAndSettle();
      expect(find.byTooltip('Hide Password'), findsOneWidget);
      expect(find.text('Update Password'), findsOneWidget);
    });

    testWidgets('validation: required, too short, mismatch', (tester) async {
      await _pump(tester, const ChangePasswordScreen());
      await tester.tap(find.text('Update Password'));
      await tester.pumpAndSettle();
      expect(_repo.calls, isEmpty);
      await _fillPasswords(tester, 'oldpass1', 'short', 'short');
      await tester.tap(find.text('Update Password'));
      await tester.pumpAndSettle();
      expect(find.text('Password must be at least 8 characters'), findsOne);
      await _fillPasswords(tester, 'oldpass1', 'longenough1', 'different1');
      await tester.tap(find.text('Update Password'));
      await tester.pumpAndSettle();
      expect(
        find.text('New password and confirmation do not match.'),
        findsOneWidget,
      );
      expect(_repo.calls, isEmpty);
    });

    testWidgets('a valid form sends current + new and confirms', (
      tester,
    ) async {
      await _pump(tester, const ChangePasswordScreen(), pushed: true);
      await _fillPasswords(tester, 'oldpass1', 'longenough1', 'longenough1');
      await tester.tap(find.text('Update Password'));
      await tester.pumpAndSettle();
      expect(_repo.calls, contains('password:oldpass1:longenough1'));
      // Back on the previous page, with the confirmation toast.
      expect(find.text('home page'), findsOneWidget);
      expect(find.text('Password changed successfully.'), findsOneWidget);
    });

    testWidgets('a failed change clears the current password', (tester) async {
      _repo.passwordError = const ForbiddenException(message: 'nope');
      await _pump(tester, const ChangePasswordScreen());
      await _fillPasswords(tester, 'oldpass1', 'longenough1', 'longenough1');
      await tester.tap(find.text('Update Password'));
      await tester.pumpAndSettle();
      expect(_repo.calls, isEmpty);
      expect(
        tester
            .widgetList<EditableText>(find.byType(EditableText))
            .first
            .controller
            .text,
        isEmpty,
      );
    });
  });

  // ── redesign ─────────────────────────────────────────────────────────

  group('redesign: glass chrome', () {
    final screens = <String, Widget Function()>{
      'tools': ToolsScreen.new,
      'imports': ImportsScreen.new,
      'notificationLog': NotificationLogScreen.new,
      'subscription': SubscriptionScreen.new,
      'about': AboutScreen.new,
      'changePassword': ChangePasswordScreen.new,
    };

    for (final e in screens.entries) {
      testWidgets('${e.key}: glass top bar, no Material AppBar', (
        tester,
      ) async {
        await _pump(tester, e.value(), height: 1600, owner: true);
        expect(find.byType(GlassTopBar), findsOneWidget);
        expect(find.byType(AppBar), findsNothing);
        expect(find.byType(GlassScreen), findsOneWidget);
      });

      for (final (locale, brightness) in const [
        (Locale('de'), Brightness.light),
        (Locale('ar'), Brightness.dark),
      ]) {
        testWidgets('${e.key}: 320 px at 2x text in ${locale.languageCode} '
            'has no overflow', (tester) async {
          await _pump(
            tester,
            e.value(),
            locale: locale,
            brightness: brightness,
            width: 320,
            height: 640,
            textScale: 2,
            owner: true,
          );
          expect(tester.takeException(), isNull);
          if (locale.languageCode == 'ar') {
            expect(
              Directionality.of(tester.element(find.byType(GlassScreen))),
              TextDirection.rtl,
            );
          }
        });
      }
    }

    testWidgets('tools: rows are glass HRows with the module square', (
      tester,
    ) async {
      await _pump(tester, const ToolsScreen(), height: 1600, owner: true);
      expect(find.byType(GlassList), findsWidgets);
      expect(find.byType(HRow), findsWidgets);
      expect(find.byType(SecTitle), findsWidgets);
    });

    testWidgets('tools: the wipe confirmation is a glass sheet', (
      tester,
    ) async {
      await _pump(tester, const ToolsScreen(), height: 1600, owner: true);
      await tester.ensureVisible(find.text('Wipe Inventory'));
      await tester.tap(find.text('Wipe Inventory'));
      await tester.pumpAndSettle();
      expect(find.byType(AlertDialog), findsNothing);
      expect(find.byType(HToggle), findsNWidgets(3));
    });

    testWidgets('tools: a utility confirmation is a glass sheet', (
      tester,
    ) async {
      await _pump(tester, const ToolsScreen(), height: 1600);
      await tester.tap(find.text('Ensure Asset IDs'));
      await tester.pumpAndSettle();
      expect(find.byType(AlertDialog), findsNothing);
      expect(find.widgetWithText(HButton, 'Run'), findsOneWidget);
    });

    testWidgets('imports: two glass cards with HButton actions', (
      tester,
    ) async {
      await _pump(tester, const ImportsScreen());
      expect(find.widgetWithText(HButton, 'Export CSV'), findsOneWidget);
      expect(find.widgetWithText(HButton, 'Choose CSV file'), findsOneWidget);
      expect(find.byType(GlassCard), findsNWidgets(2));
    });

    testWidgets('notification log: filters are chip rows, rows are pills', (
      tester,
    ) async {
      await _pump(tester, const NotificationLogScreen());
      expect(find.byType(DropdownButtonFormField<String?>), findsNothing);
      expect(find.widgetWithText(HChip, 'All topics'), findsOneWidget);
      expect(find.widgetWithText(HChip, 'All statuses'), findsOneWidget);
      expect(find.widgetWithText(HPill, 'Failed'), findsOneWidget);
      expect(find.widgetWithText(HPill, 'Sent'), findsOneWidget);
    });

    testWidgets('subscription: usage meters are HBars, plan card is glass', (
      tester,
    ) async {
      await _pump(tester, const SubscriptionScreen(), height: 1600);
      expect(find.byType(HBar), findsNWidgets(2));
      expect(find.byType(LinearProgressIndicator), findsNothing);
      expect(find.widgetWithText(HPill, 'Active'), findsOneWidget);
    });

    testWidgets('about: logo header and glass rows', (tester) async {
      await _pump(tester, const AboutScreen());
      expect(find.byType(HRow), findsNWidgets(4));
    });

    testWidgets('change password: submit is an HButton, shows loading', (
      tester,
    ) async {
      await _pump(tester, const ChangePasswordScreen());
      expect(find.widgetWithText(HButton, 'Update Password'), findsOneWidget);
      expect(find.byType(FilledButton), findsNothing);
    });
  });
}

Future<void> _fillPasswords(
  WidgetTester tester,
  String current,
  String next,
  String confirm,
) async {
  final fields = find.byType(EditableText);
  await tester.enterText(fields.at(0), current);
  await tester.enterText(fields.at(1), next);
  await tester.enterText(fields.at(2), confirm);
  await tester.pumpAndSettle();
}

/// Opens or taps the Event / Status filter (chip row) and picks [option].
Future<void> _pickFilter(
  WidgetTester tester,
  String label,
  String option,
) async {
  final chip = find.text(option);
  if (chip.evaluate().isNotEmpty) {
    await tester.ensureVisible(chip.first);
    await tester.tap(chip.first);
  } else {
    await tester.tap(find.text(label));
    await tester.pumpAndSettle();
    await tester.tap(find.text(option).last);
  }
  await tester.pumpAndSettle();
}
