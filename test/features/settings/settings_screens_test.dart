import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/core/api/auth_token_store.dart';
import 'package:hoomi_app/core/api/server_config_provider.dart';
import 'package:hoomi_app/core/api/server_url.dart';
import 'package:hoomi_app/core/theme/app_theme.dart';
import 'package:hoomi_app/core/theme/appearance_notifier.dart';
import 'package:hoomi_app/core/widgets/glass/glass.dart';
import 'package:hoomi_app/features/auth/auth_controller.dart';
import 'package:hoomi_app/features/auth/models/auth_models.dart';
import 'package:hoomi_app/features/settings/data/settings_repository.dart';
import 'package:hoomi_app/features/settings/models/settings_models.dart';
import 'package:hoomi_app/features/settings/ui/api_keys_screen.dart';
import 'package:hoomi_app/features/settings/ui/appearance_screen.dart';
import 'package:hoomi_app/features/settings/ui/change_password_screen.dart';
import 'package:hoomi_app/features/settings/ui/collection_screen.dart';
import 'package:hoomi_app/features/settings/ui/invites_screen.dart';
import 'package:hoomi_app/features/settings/ui/members_screen.dart';
import 'package:hoomi_app/features/settings/ui/notification_log_screen.dart';
import 'package:hoomi_app/features/settings/ui/notifiers_screen.dart';
import 'package:hoomi_app/features/settings/ui/roles_screen.dart';
import 'package:hoomi_app/features/settings/ui/shares_screen.dart';
import 'package:hoomi_app/features/settings/ui/subscription_screen.dart';
import 'package:hoomi_app/features/settings/ui/tools_screen.dart';
import 'package:hoomi_app/features/settings/ui/trash_screen.dart';
import 'package:hoomi_app/l10n/app_localizations.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../../helpers/glass_scroll.dart';

// ── Fakes ──────────────────────────────────────────────────────────────

const _allPermissions = <String>[
  'items:view',
  'items:edit',
  'items:delete',
  'users:view',
  'users:invite',
  'users:remove',
  'roles:create',
  'roles:edit',
  'roles:delete',
  'shares:create',
  'shares:delete',
  'settings:edit',
  'notifications:view',
  'notifications:manage',
  'api_keys:create',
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

class _TestAuthController extends AuthController {
  _TestAuthController(AuthUser user, {required super.read})
    : super(tokenStore: _FakeTokenStore()) {
    state = AuthState(status: AuthStatus.authenticated, user: user);
  }

  @override
  Future<void> checkSession() async {}
}

class _MemoryStore implements ServerPreferencesStore {
  final Map<String, String> values = {};
  @override
  Future<String?> getString(String key) async => values[key];
  @override
  Future<void> remove(String key) async => values.remove(key);
  @override
  Future<void> setString(String key, String value) async => values[key] = value;
}

class _TestServerConfigController extends ServerConfigController {
  _TestServerConfigController() : super(_MemoryStore(), '') {
    const url = 'https://hoomi.example';
    state = AsyncData(
      ServerConfigState(
        currentBaseUrl: url,
        validation: validateServerUrl(url),
        usesCustomUrl: false,
      ),
    );
  }
}

final _now = DateTime.now();

class _FakeRepo extends SettingsRepository {
  _FakeRepo() : super(Dio());

  final calls = <String>[];

  @override
  Future<List<GroupMember>> fetchMembers({CancelToken? cancelToken}) async => [
    const GroupMember(
      id: 'me',
      name: 'Mara Musterfrau',
      email: 'mara@example.com',
      role: 'Owner',
      roleId: 'r-owner',
    ),
    const GroupMember(
      id: 'u2',
      name: 'Bartholomäus Langnamigerverwandter',
      email: 'bartholomaeus.langnamigerverwandter@example.com',
      role: 'Member',
      roleId: 'r-member',
    ),
  ];

  @override
  Future<void> updateMemberRole(
    String id,
    String roleId, {
    CancelToken? cancelToken,
  }) async => calls.add('role:$id:$roleId');

  @override
  Future<void> removeMember(String id, {CancelToken? cancelToken}) async =>
      calls.add('remove:$id');

  @override
  Future<List<GroupRole>> fetchRoles({CancelToken? cancelToken}) async => [
    const GroupRole(
      id: 'r-owner',
      name: 'Owner',
      description: '',
      permissions: [],
      isSystem: true,
      groupId: 'g1',
      userCount: 1,
    ),
    const GroupRole(
      id: 'r-member',
      name: 'Member',
      description: '',
      permissions: [],
      isSystem: true,
      groupId: 'g1',
      userCount: 1,
    ),
    const GroupRole(
      id: 'r-helper',
      name: 'Haushaltshilfe mit sehr langem Namen',
      description: 'Darf Gegenstände sehen und Wartung eintragen',
      permissions: ['items:view'],
      isSystem: false,
      groupId: 'g1',
      userCount: 0,
    ),
  ];

  @override
  Future<List<RolePermissionCategory>> fetchPermissions({
    CancelToken? cancelToken,
  }) async => const [
    RolePermissionCategory(
      name: 'items',
      permissions: ['items:view', 'items:edit'],
    ),
  ];

  @override
  Future<List<GroupInvitation>> fetchInvitations({
    CancelToken? cancelToken,
  }) async => [
    GroupInvitation(
      id: 'inv-1',
      uses: 3,
      expiresAt: _now.add(const Duration(days: 5)),
    ),
  ];

  @override
  Future<GroupInvitation> createInvitation({
    int uses = 1,
    Duration validFor = const Duration(days: 7),
    CancelToken? cancelToken,
  }) async {
    calls.add('invite:$uses:${validFor.inDays}');
    return GroupInvitation(
      id: 'inv-2',
      token: 'TOKEN123',
      uses: uses,
      expiresAt: _now.add(validFor),
    );
  }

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
      name: 'Familien-Telegram-Benachrichtigungen',
      isActive: true,
      url: 'telegram://secret@telegram/?chats=1',
    ),
  ];

  @override
  Future<void> testNotifier(String url, {CancelToken? cancelToken}) async =>
      calls.add('test:$url');

  @override
  Future<void> deleteNotifier(String id, {CancelToken? cancelToken}) async =>
      calls.add('deleteNotifier:$id');

  @override
  Future<List<GroupShare>> fetchShares({CancelToken? cancelToken}) async => [
    GroupShare(id: 's1', shareToken: 'abc', createdAt: _now, groupId: 'g1'),
  ];

  @override
  Future<GroupShare> createShare(
    CreateShareRequest request, {
    CancelToken? cancelToken,
  }) async {
    calls.add('share');
    return GroupShare(
      id: 's2',
      shareToken: 'newtok',
      createdAt: _now,
      groupId: 'g1',
    );
  }

  @override
  Future<List<TrashItem>> fetchTrash({CancelToken? cancelToken}) async => [
    TrashItem(
      id: 't1',
      name: 'Akku-Bohrschrauber mit Zubehörkoffer',
      deletedAt: _now,
      expiresAt: _now.add(const Duration(days: 30)),
      locationName: 'Werkstattkeller',
    ),
  ];

  @override
  Future<void> deleteTrashItemPermanently(
    String id, {
    CancelToken? cancelToken,
  }) async => calls.add('purge:$id');

  @override
  Future<List<ApiKey>> fetchApiKeys({CancelToken? cancelToken}) async => [
    ApiKey(id: 'k1', name: 'Heimautomatisierung', createdAt: _now),
  ];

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
  Future<List<BillingEntry>> fetchBillingHistory({
    CancelToken? cancelToken,
  }) async => [
    BillingEntry(
      id: 'b1',
      description: 'Hoomi Premium – monatliches Abonnement mit langem Namen',
      amount: 499,
      currency: 'EUR',
      paidAt: _now,
    ),
    BillingEntry(id: 'b2', status: 'failed', paidAt: _now),
  ];

  @override
  Future<GroupInfo> fetchGroup({CancelToken? cancelToken}) async =>
      const GroupInfo(id: 'g1', name: 'Zuhause', currency: 'eur');

  @override
  Future<UserSubscriptionDetail?> fetchSubscriptionDetail({
    CancelToken? cancelToken,
  }) async => const UserSubscriptionDetail(
    tierSlug: 'premium',
    maxCollections: 3,
    storageLimitMb: 1024,
  );

  @override
  Future<UserUsage> fetchUsage({CancelToken? cancelToken}) async =>
      const UserUsage(collectionCount: 1, storageUsedMb: 200);

  @override
  Future<int> runSetPrimaryPhotos({CancelToken? cancelToken}) async {
    calls.add('primaryPhotos');
    return 4;
  }
}

// ── Harness ────────────────────────────────────────────────────────────

// ignore: library_private_types_in_public_api
late _FakeRepo repo;

Future<void> pump(
  WidgetTester tester,
  Widget screen, {
  Locale locale = const Locale('en'),
  Brightness brightness = Brightness.light,
  double width = 320,
  double height = 700,
  List<String> permissions = _allPermissions,
  bool owner = false,
}) async {
  tester.view.physicalSize = Size(width, height);
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.resetPhysicalSize);
  addTearDown(tester.view.resetDevicePixelRatio);
  SharedPreferences.setMockInitialValues({});
  final prefs = await SharedPreferences.getInstance();
  final container = ProviderContainer();
  addTearDown(container.dispose);

  await tester.pumpWidget(
    ProviderScope(
      overrides: [
        authControllerProvider.overrideWith(
          (ref) => _TestAuthController(
            _user(permissions, owner: owner),
            read: container.read,
          ),
        ),
        settingsRepositoryProvider.overrideWithValue(repo),
        serverConfigControllerProvider.overrideWith(
          (ref) => _TestServerConfigController(),
        ),
        appPreferencesStoreProvider.overrideWithValue(_MemoryStore()),
        sharedPreferencesProvider.overrideWithValue(prefs),
      ],
      child: MaterialApp(
        theme: AppTheme.buildTheme(
          state: AppearanceState(),
          brightness: brightness,
        ),
        locale: locale,
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        home: screen,
      ),
    ),
  );
  await tester.pumpAndSettle();
}

/// The text renders on one line (not wrapped letter by letter).
void expectOneLine(WidgetTester tester, String text) {
  final finder = find.text(text);
  expect(finder, findsWidgets, reason: text);
  final size = tester.getSize(finder.first);
  final style = tester.widget<Text>(finder.first).style;
  // One line is ~1.5× the font size; two lines would be ~3×.
  final lineHeight = (style?.fontSize ?? 14) * 2.2;
  expect(size.height, lessThan(lineHeight), reason: '"$text" wrapped');
}

final _popupMenus = find.byWidgetPredicate((w) => w is PopupMenuButton);

void main() {
  setUp(() => repo = _FakeRepo());

  final screens = <String, Widget Function()>{
    'members': MembersScreen.new,
    'invites': InvitesScreen.new,
    'roles': RolesScreen.new,
    'notifiers': NotifiersScreen.new,
    'shares': SharesScreen.new,
    'trash': TrashScreen.new,
    'tools': ToolsScreen.new,
    'apiKeys': ApiKeysScreen.new,
    'notificationLog': NotificationLogScreen.new,
    'collection': CollectionScreen.new,
    'appearance': AppearanceScreen.new,
    'subscription': SubscriptionScreen.new,
    'changePassword': ChangePasswordScreen.new,
  };

  for (final entry in screens.entries) {
    for (final (locale, brightness) in const [
      (Locale('de'), Brightness.light),
      (Locale('ar'), Brightness.dark),
    ]) {
      testWidgets('${entry.key} renders at 320dp in ${locale.languageCode} '
          '(${brightness.name}) without overflow', (tester) async {
        await pump(
          tester,
          entry.value(),
          locale: locale,
          brightness: brightness,
        );
        expect(tester.takeException(), isNull);
        if (locale.languageCode == 'ar') {
          expect(
            Directionality.of(tester.element(find.byType(Scaffold).first)),
            TextDirection.rtl,
          );
        }
      });
    }
  }

  testWidgets('German labels stay on one line at 320dp', (tester) async {
    // Tall enough that every row is built without scrolling.
    await pump(
      tester,
      const AppearanceScreen(),
      locale: const Locale('de'),
      height: 5000,
    );
    for (final label in [
      'Bequem',
      'Großzügig',
      'Schwebend',
      'Am größten',
      'Arabisch',
    ]) {
      expectOneLine(tester, label);
    }
  });

  testWidgets('a long notifier name keeps the row width', (tester) async {
    await pump(tester, const NotifiersScreen(), locale: const Locale('de'));
    expectOneLine(tester, 'Familien-Telegram-Benachrichtigungen');
    // The URL may hold a token: only the service name is shown.
    expect(find.textContaining('secret'), findsNothing);
  });

  testWidgets('notifier test sends its URL; delete asks first', (tester) async {
    await pump(tester, const NotifiersScreen());
    await tester.tap(_popupMenus.first);
    await tester.pumpAndSettle();
    await tester.tap(find.text('Test notifier'));
    await tester.pumpAndSettle();
    expect(repo.calls, contains('test:telegram://secret@telegram/?chats=1'));

    await tester.tap(_popupMenus.first);
    await tester.pumpAndSettle();
    await tester.tap(find.text('Delete').last);
    await tester.pumpAndSettle();
    expect(repo.calls, isNot(contains('deleteNotifier:n1')));
    await tester.tap(find.widgetWithText(HButton, 'Delete'));
    await tester.pumpAndSettle();
    expect(repo.calls, contains('deleteNotifier:n1'));
  });

  testWidgets('creating an invitation shows its one-time link', (tester) async {
    await pump(tester, const InvitesScreen());
    expect(find.text('3 uses left'), findsOneWidget);
    expect(find.byTooltip('Delete invitation'), findsOneWidget);
    await tester.tap(find.byType(HFab));
    await tester.pumpAndSettle();
    await tester.tap(find.widgetWithText(HChip, '5'));
    await tester.tap(find.widgetWithText(HChip, '30 days'));
    await tester.pumpAndSettle();
    await tester.tap(find.widgetWithText(HButton, 'Create Invitation'));
    await tester.pumpAndSettle();

    expect(repo.calls, contains('invite:5:30'));
    expect(find.text('https://hoomi.example/invite/TOKEN123'), findsOneWidget);
  });

  testWidgets('without users:invite there is no create button', (tester) async {
    await pump(tester, const InvitesScreen(), permissions: const []);
    // The seeded invitation is listed, just without a delete button.
    expect(find.text('3 uses left'), findsOneWidget);
    expect(find.text('Create Invitation'), findsNothing);
    expect(find.byTooltip('Delete invitation'), findsNothing);
  });

  testWidgets('member role change sends the picked role id', (tester) async {
    await pump(tester, const MembersScreen());
    expect(find.text('Mara Musterfrau (you)'), findsOneWidget);
    // Only the other member has an actions menu.
    expect(_popupMenus, findsOneWidget);
    await tester.tap(_popupMenus);
    await tester.pumpAndSettle();
    await tester.tap(find.text('Change role'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Haushaltshilfe mit sehr langem Namen'));
    await tester.pumpAndSettle();
    expect(repo.calls, contains('role:u2:r-helper'));
    expect(find.textContaining('Haushaltshilfe'), findsOneWidget);
  });

  testWidgets('members without manage permissions get no actions', (
    tester,
  ) async {
    await pump(tester, const MembersScreen(), permissions: const []);
    expect(_popupMenus, findsNothing);
  });

  testWidgets('share creation shows the public link', (tester) async {
    await pump(tester, const SharesScreen());
    await tester.tap(find.byType(HFab));
    await tester.pumpAndSettle();
    await tester.tap(find.widgetWithText(HButton, 'Create'));
    await tester.pumpAndSettle();
    expect(repo.calls, contains('share'));
    expect(find.text('https://hoomi.example/shared/newtok'), findsOneWidget);
  });

  testWidgets('trash item can be deleted forever after confirming', (
    tester,
  ) async {
    await pump(tester, const TrashScreen());
    expect(find.textContaining('Werkstattkeller'), findsOneWidget);
    await tester.tap(find.byTooltip('Delete forever'));
    await tester.pumpAndSettle();
    expect(repo.calls, isEmpty);
    await tester.tap(find.widgetWithText(HButton, 'Delete forever'));
    await tester.pumpAndSettle();
    expect(repo.calls, contains('purge:t1'));
    expect(find.text('Akku-Bohrschrauber mit Zubehörkoffer'), findsNothing);
  });

  testWidgets('tools: utilities and wipe need item permissions', (
    tester,
  ) async {
    await pump(tester, const ToolsScreen(), permissions: const ['items:view']);
    expect(find.text('Set Primary Photos'), findsNothing);
    expect(find.text('Wipe Inventory'), findsNothing);
  });

  // items:delete alone is not enough: the server answers 403 owner_required.
  testWidgets('tools: wipe is hidden from non-owners', (tester) async {
    await pump(tester, const ToolsScreen(), height: 2000);
    expect(find.text('Wipe Inventory'), findsNothing);
  });

  testWidgets('tools: the collection owner can wipe', (tester) async {
    await pump(tester, const ToolsScreen(), height: 2000, owner: true);
    expect(find.text('Wipe Inventory'), findsOneWidget);
  });

  testWidgets('tools: backups follow the backups:view permission', (
    tester,
  ) async {
    await pump(tester, const ToolsScreen(), permissions: const ['items:view']);
    expect(find.text('Backup'), findsNothing);
  });

  testWidgets('tools: backups:view shows the backup tile', (tester) async {
    await pump(
      tester,
      const ToolsScreen(),
      permissions: const ['backups:view'],
    );
    expect(find.text('Backup'), findsOneWidget);
  });

  testWidgets('notification log offers the server topics and reports '
      'retry successes', (tester) async {
    await pump(tester, const NotificationLogScreen());
    // The topic filter is a chip row: every server topic is a chip.
    expect(find.text('All topics'), findsOneWidget);
    expect(find.widgetWithText(HChip, 'pantry.batch.expiring'), findsOneWidget);

    await tester.tap(_popupMenus.first);
    await tester.pumpAndSettle();
    await tester.tap(find.text('Retry Failed'));
    await tester.pumpAndSettle();
    expect(repo.calls, contains('retry'));
    expect(find.text('2 of 3 notifications delivered.'), findsOneWidget);
  });

  testWidgets('subscription lists the billing history', (tester) async {
    await pump(tester, const SubscriptionScreen(), height: 2000);
    expect(find.text('Billing history'), findsOneWidget);
    expect(find.text('€4.99'), findsOneWidget);
    expect(find.textContaining('Payment failed'), findsOneWidget);
  });

  testWidgets('tools: a utility asks first and reports the count', (
    tester,
  ) async {
    await pump(tester, const ToolsScreen());
    await tester.ensureCentered(find.text('Set Primary Photos'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Set Primary Photos'));
    await tester.pumpAndSettle();
    expect(repo.calls, isEmpty);
    await tester.tap(find.widgetWithText(HButton, 'Run'));
    await tester.pumpAndSettle();
    expect(repo.calls, contains('primaryPhotos'));
    expect(find.text('Done. 4 items updated.'), findsOneWidget);
  });

  testWidgets('notification log names the notifier, not its id', (
    tester,
  ) async {
    await pump(tester, const NotificationLogScreen());
    expect(
      find.textContaining('Familien-Telegram-Benachrichtigungen'),
      findsOneWidget,
    );
    expect(find.textContaining('n1'), findsNothing);
  });

  testWidgets('collection shows the lowercase server currency', (tester) async {
    await pump(tester, const CollectionScreen());
    // "eur" from the server matches the EUR option instead of asserting.
    expect(find.textContaining('EUR'), findsOneWidget);
    expect(find.text('Save'), findsOneWidget);
  });

  testWidgets('collection is read-only without settings:edit', (tester) async {
    await pump(tester, const CollectionScreen(), permissions: const []);
    expect(find.text('Save'), findsNothing);
    expect(
      find.text(
        'Only members who can manage collection settings can change these.',
      ),
      findsOneWidget,
    );
  });
}
