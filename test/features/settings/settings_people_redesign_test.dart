import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/core/api/auth_token_store.dart';
import 'package:hoomi_app/core/api/server_config_provider.dart';
import 'package:hoomi_app/core/api/server_url.dart';
import 'package:hoomi_app/core/theme/app_theme.dart';
import 'package:hoomi_app/core/theme/appearance_notifier.dart';
import 'package:hoomi_app/core/widgets/error_view.dart';
import 'package:hoomi_app/core/widgets/glass/glass.dart';
import 'package:hoomi_app/features/auth/auth_controller.dart';
import 'package:hoomi_app/features/auth/models/auth_models.dart';
import 'package:hoomi_app/features/settings/data/settings_repository.dart';
import 'package:hoomi_app/features/settings/models/settings_models.dart';
import 'package:hoomi_app/features/settings/ui/api_keys_screen.dart';
import 'package:hoomi_app/features/settings/ui/collection_screen.dart';
import 'package:hoomi_app/features/settings/ui/invites_screen.dart';
import 'package:hoomi_app/features/settings/ui/members_screen.dart';
import 'package:hoomi_app/features/settings/ui/notifiers_screen.dart';
import 'package:hoomi_app/features/settings/ui/roles_screen.dart';
import 'package:hoomi_app/features/settings/ui/shares_screen.dart';
import 'package:hoomi_app/features/shell/widgets/glass_top_bar.dart';
import 'package:hoomi_app/l10n/app_localizations.dart';
import 'package:shared_preferences/shared_preferences.dart';

// Wave 11 / S7a: collection, members, invitations, roles, API keys, webhook
// notifiers and shared links in the glass design (Hub / List / Form
// patterns). Part 1 is the keep-list of `DESIGN_HANDOFF.md:517-552`: one
// expectation per action the screens had before the restyle.

const _allPermissions = <String>[
  'items:view',
  'items:edit',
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

AuthUser _user(List<String> permissions) => AuthUser(
  id: 'me',
  name: 'Mara Musterfrau',
  email: 'mara@example.com',
  isSuperuser: false,
  isBlocked: false,
  isOwner: false,
  defaultGroupId: 'g1',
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

class _Repo extends SettingsRepository {
  _Repo() : super(Dio());

  final calls = <String>[];

  /// Lists come back empty.
  bool empty = false;

  /// Every fetch throws.
  bool fail = false;

  T _gate<T>(T value, T whenEmpty) {
    if (fail) throw DioException(requestOptions: RequestOptions());
    return empty ? whenEmpty : value;
  }

  @override
  Future<GroupInfo> fetchGroup({CancelToken? cancelToken}) async => _gate(
    const GroupInfo(
      id: 'g1',
      name: 'Zuhause',
      currency: 'eur',
      warrantyAlertDays: 30,
    ),
    const GroupInfo(id: 'g1', name: 'Zuhause'),
  );

  @override
  Future<void> updateGroup({
    required String name,
    required String currency,
    required int warrantyAlertDays,
    CancelToken? cancelToken,
  }) async => calls.add('group:$name:$currency:$warrantyAlertDays');

  @override
  Future<List<GroupMember>> fetchMembers({CancelToken? cancelToken}) async =>
      _gate([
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
      ], []);

  @override
  Future<void> removeMember(String id, {CancelToken? cancelToken}) async =>
      calls.add('remove:$id');

  @override
  Future<List<GroupRole>> fetchRoles({CancelToken? cancelToken}) async =>
      _gate([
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
          permissions: ['items:view'],
          isSystem: true,
          groupId: 'g1',
          userCount: 1,
        ),
        const GroupRole(
          id: 'r-helper',
          name: 'Haushaltshilfe',
          description: 'Darf Gegenstände sehen',
          permissions: ['items:view'],
          isSystem: false,
          groupId: 'g1',
          userCount: 0,
        ),
        const GroupRole(
          id: 'r-cook',
          name: 'Koch',
          description: '',
          permissions: [],
          isSystem: false,
          groupId: 'g1',
          userCount: 2,
        ),
      ], []);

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
  Future<GroupRole> createRole(
    String name,
    String description,
    List<String> permissions, {
    CancelToken? cancelToken,
  }) async {
    calls.add('createRole:$name:${permissions.join(',')}');
    return GroupRole(
      id: 'r-new',
      name: name,
      description: description,
      permissions: permissions,
      isSystem: false,
      groupId: 'g1',
      userCount: 0,
    );
  }

  @override
  Future<void> updateRole(
    String id,
    String name,
    String description,
    List<String> permissions, {
    CancelToken? cancelToken,
  }) async => calls.add('updateRole:$id:${permissions.join(',')}');

  @override
  Future<void> deleteRole(String id, {CancelToken? cancelToken}) async =>
      calls.add('deleteRole:$id');

  @override
  Future<List<GroupInvitation>> fetchInvitations({
    CancelToken? cancelToken,
  }) async => _gate([
    GroupInvitation(
      id: 'inv-1',
      uses: 3,
      expiresAt: _now.add(const Duration(days: 5)),
    ),
    GroupInvitation(
      id: 'inv-2',
      uses: 1,
      expiresAt: _now.subtract(const Duration(days: 1)),
    ),
  ], []);

  @override
  Future<void> deleteInvitation(String id, {CancelToken? cancelToken}) async =>
      calls.add('deleteInvitation:$id');

  @override
  Future<GroupInvitation> createInvitation({
    int uses = 1,
    Duration validFor = const Duration(days: 7),
    CancelToken? cancelToken,
  }) async {
    calls.add('invite:$uses:${validFor.inDays}');
    return GroupInvitation(
      id: 'inv-3',
      token: 'TOKEN123',
      uses: uses,
      expiresAt: _now.add(validFor),
    );
  }

  @override
  Future<List<ApiKey>> fetchApiKeys({CancelToken? cancelToken}) async => _gate([
    ApiKey(
      id: 'k1',
      name: 'Heimautomatisierung',
      createdAt: _now,
      keyPrefix: 'hk_abc',
    ),
    ApiKey(
      id: 'k2',
      name: 'Alter Schlüssel',
      createdAt: _now,
      expiresAt: _now.subtract(const Duration(days: 2)),
    ),
  ], []);

  @override
  Future<ApiKey> createApiKey(
    String name, {
    required Map<String, String> permissions,
    DateTime? expiresAt,
    CancelToken? cancelToken,
  }) async {
    calls.add('createKey:$name:${permissions['inventory']}');
    return ApiKey(id: 'k3', name: name, createdAt: _now, value: 'hk_SECRET');
  }

  @override
  Future<void> deleteApiKey(String id, {CancelToken? cancelToken}) async =>
      calls.add('deleteKey:$id');

  @override
  Future<List<GroupNotifier>> fetchNotifiers({
    CancelToken? cancelToken,
  }) async => _gate([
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
    GroupNotifier(
      id: 'n2',
      userId: 'me',
      groupId: 'g1',
      createdAt: _now,
      updatedAt: _now,
      name: 'Gotify Keller',
      isActive: false,
      url: 'gotify://tok@gotify.example.com',
    ),
  ], []);

  @override
  Future<void> updateNotifier(
    String id, {
    required String name,
    String? url,
    required bool isActive,
    CancelToken? cancelToken,
  }) async => calls.add('updateNotifier:$id:$isActive');

  @override
  Future<void> testNotifier(String url, {CancelToken? cancelToken}) async =>
      calls.add('test:$url');

  @override
  Future<void> deleteNotifier(String id, {CancelToken? cancelToken}) async =>
      calls.add('deleteNotifier:$id');

  @override
  Future<List<GroupShare>> fetchShares({CancelToken? cancelToken}) async =>
      _gate([
        GroupShare(id: 's1', shareToken: 'abc', createdAt: _now, groupId: 'g1'),
        GroupShare(
          id: 's2',
          shareToken: 'def',
          createdAt: _now,
          groupId: 'g1',
          scope: 'filtered',
          expiresAt: _now.subtract(const Duration(days: 1)),
        ),
      ], []);

  @override
  Future<GroupShare> createShare(
    CreateShareRequest request, {
    CancelToken? cancelToken,
  }) async {
    calls.add('share');
    return GroupShare(
      id: 's3',
      shareToken: 'newtok',
      createdAt: _now,
      groupId: 'g1',
    );
  }

  @override
  Future<void> deleteShare(String id, {CancelToken? cancelToken}) async =>
      calls.add('revoke:$id');
}

late _Repo _repo;

Future<void> pump(
  WidgetTester tester,
  Widget screen, {
  Locale locale = const Locale('en'),
  Brightness brightness = Brightness.light,
  double width = 360,
  double height = 900,
  double textScale = 1,
  List<String> permissions = _allPermissions,
}) async {
  tester.view.physicalSize = Size(width, height);
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.resetPhysicalSize);
  addTearDown(tester.view.resetDevicePixelRatio);
  // Clipboard.setData (copy link / secret) answers through this channel.
  tester.binding.defaultBinaryMessenger.setMockMethodCallHandler(
    SystemChannels.platform,
    (call) async => null,
  );
  addTearDown(
    () => tester.binding.defaultBinaryMessenger.setMockMethodCallHandler(
      SystemChannels.platform,
      null,
    ),
  );
  SharedPreferences.setMockInitialValues({});
  final prefs = await SharedPreferences.getInstance();
  final container = ProviderContainer();
  addTearDown(container.dispose);

  await tester.pumpWidget(
    ProviderScope(
      overrides: [
        authControllerProvider.overrideWith(
          (ref) =>
              _TestAuthController(_user(permissions), read: container.read),
        ),
        settingsRepositoryProvider.overrideWithValue(_repo),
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
        builder: (context, child) => MediaQuery(
          data: MediaQuery.of(
            context,
          ).copyWith(textScaler: TextScaler.linear(textScale)),
          child: child!,
        ),
        home: screen,
      ),
    ),
  );
  await tester.pumpAndSettle();
}

Finder _confirm(String label) => find.widgetWithText(HButton, label);

void main() {
  setUp(() => _repo = _Repo());

  group('chrome: every state keeps a top bar and a big title', () {
    final screens = <String, (Widget Function(), String)>{
      'collection': (CollectionScreen.new, 'Collection Settings'),
      'members': (MembersScreen.new, 'Members'),
      'invites': (InvitesScreen.new, 'Invitations'),
      'roles': (RolesScreen.new, 'Roles'),
      'apiKeys': (ApiKeysScreen.new, 'API Keys'),
      'notifiers': (NotifiersScreen.new, 'Webhook Notifiers'),
      'shares': (SharesScreen.new, 'Shared Links'),
    };
    for (final e in screens.entries) {
      testWidgets('${e.key}: data', (tester) async {
        await pump(tester, e.value.$1());
        expect(find.byType(GlassTopBar), findsOneWidget);
        expect(find.byType(AppBar), findsNothing);
        expect(
          find.descendant(
            of: find.byType(BigTitle),
            matching: find.text(e.value.$2),
          ),
          findsOneWidget,
        );
      });
      testWidgets('${e.key}: error state', (tester) async {
        _repo.fail = true;
        await pump(tester, e.value.$1());
        expect(find.byType(GlassTopBar), findsOneWidget);
        expect(find.byType(ErrorView), findsOneWidget);
        expect(find.text(e.value.$2), findsOneWidget);
      });
      if (e.key != 'collection') {
        testWidgets('${e.key}: empty state', (tester) async {
          _repo.empty = true;
          await pump(tester, e.value.$1());
          expect(find.byType(GlassTopBar), findsOneWidget);
          expect(find.text(e.value.$2), findsOneWidget);
        });
      }
      for (final (locale, brightness) in const [
        (Locale('de'), Brightness.light),
        (Locale('ar'), Brightness.dark),
      ]) {
        testWidgets('${e.key}: 320 px, text 2x, ${locale.languageCode} '
            '(${brightness.name}) does not overflow', (tester) async {
          await pump(
            tester,
            e.value.$1(),
            locale: locale,
            brightness: brightness,
            width: 320,
            height: 640,
            textScale: 2,
          );
          final error = tester.takeException();
          expect(
            error,
            isNull,
            reason: error is FlutterError
                ? error.toStringDeep()
                : error?.toString(),
          );
        });
      }
    }
  });

  group('collection (DESIGN_HANDOFF.md:517-521)', () {
    testWidgets('Save writes name, currency and warranty days', (tester) async {
      await pump(tester, const CollectionScreen());
      expect(find.text('Collection Name'), findsWidgets);
      expect(find.textContaining('EUR'), findsOneWidget);
      expect(find.text('days'), findsOneWidget);
      await tester.enterText(find.byType(TextFormField).first, 'Neues Heim');
      await tester.tap(find.text('Save'));
      await tester.pumpAndSettle();
      expect(_repo.calls, contains('group:Neues Heim:EUR:30'));
      expect(find.text('Collection settings saved.'), findsOneWidget);
    });

    testWidgets('warranty days must be 0 to 365', (tester) async {
      await pump(tester, const CollectionScreen());
      await tester.enterText(find.byType(TextFormField).last, '400');
      await tester.tap(find.text('Save'));
      await tester.pumpAndSettle();
      expect(find.text('Enter a number from 0 to 365.'), findsOneWidget);
      expect(_repo.calls, isEmpty);
    });

    testWidgets('an empty name is rejected', (tester) async {
      await pump(tester, const CollectionScreen());
      await tester.enterText(find.byType(TextFormField).first, '');
      await tester.tap(find.text('Save'));
      await tester.pumpAndSettle();
      expect(find.text('Enter a collection name.'), findsOneWidget);
      expect(_repo.calls, isEmpty);
    });

    testWidgets('without settings:edit it is read-only with a hint', (
      tester,
    ) async {
      await pump(tester, const CollectionScreen(), permissions: const []);
      expect(find.text('Save'), findsNothing);
      expect(
        find.text(
          'Only members who can manage collection settings can change these.',
        ),
        findsOneWidget,
      );
      expect(
        tester.widget<TextFormField>(find.byType(TextFormField).first).enabled,
        isFalse,
      );
    });

    testWidgets('Save is a glass button in the top bar', (tester) async {
      await pump(tester, const CollectionScreen());
      expect(
        find.descendant(
          of: find.byType(GlassTopBar),
          matching: find.widgetWithText(HButton, 'Save'),
        ),
        findsOneWidget,
      );
    });
  });

  group('members (DESIGN_HANDOFF.md:523-526)', () {
    testWidgets('lists members with their role and marks me as (you)', (
      tester,
    ) async {
      await pump(tester, const MembersScreen());
      expect(find.byType(GlassList), findsOneWidget);
      expect(find.text('Mara Musterfrau (you)'), findsOneWidget);
      expect(find.text('Bartholomäus Langnamigerverwandter'), findsOneWidget);
      expect(find.byType(HPill), findsNWidgets(2));
      expect(find.text('Owner'), findsOneWidget);
      expect(find.text('Member'), findsOneWidget);
    });

    testWidgets('the search field narrows the list', (tester) async {
      await pump(tester, const MembersScreen());
      expect(find.byType(HField), findsOneWidget);
      expect(find.text('Search members…'), findsOneWidget);
      await tester.enterText(find.byType(TextField), 'bartho');
      await tester.pumpAndSettle();
      expect(find.text('Mara Musterfrau (you)'), findsNothing);
      expect(find.text('Bartholomäus Langnamigerverwandter'), findsOneWidget);
      await tester.enterText(find.byType(TextField), 'zzz');
      await tester.pumpAndSettle();
      expect(find.text('No members match your search.'), findsOneWidget);
    });

    testWidgets('actions menu: Change role and Remove Member', (tester) async {
      await pump(tester, const MembersScreen());
      final menu = find.byTooltip(
        'Actions for Bartholomäus Langnamigerverwandter',
      );
      expect(menu, findsOneWidget);
      await tester.tap(menu);
      await tester.pumpAndSettle();
      expect(find.text('Change role'), findsOneWidget);
      await tester.tap(find.text('Remove Member'));
      await tester.pumpAndSettle();
      expect(
        find.text('Remove Bartholomäus Langnamigerverwandter?'),
        findsWidgets,
      );
      expect(
        find.text('This member will lose access to the collection.'),
        findsOneWidget,
      );
      expect(_repo.calls, isEmpty);
      await tester.tap(_confirm('Remove Member'));
      await tester.pumpAndSettle();
      expect(_repo.calls, contains('remove:u2'));
    });

    testWidgets('the role picker lists every role', (tester) async {
      await pump(tester, const MembersScreen());
      await tester.tap(
        find.byTooltip('Actions for Bartholomäus Langnamigerverwandter'),
      );
      await tester.pumpAndSettle();
      await tester.tap(find.text('Change role'));
      await tester.pumpAndSettle();
      expect(
        find.text('Role for Bartholomäus Langnamigerverwandter'),
        findsOneWidget,
      );
      // One row per role (the RadioListTiles are glass rows now); the
      // current role carries the check.
      expect(find.byIcon(Icons.check_rounded), findsOneWidget);
      expect(find.text('Koch'), findsOneWidget);
      expect(find.text('Haushaltshilfe'), findsOneWidget);
      expect(find.text('Darf Gegenstände sehen'), findsOneWidget);
    });

    testWidgets('empty list: explains how to add members', (tester) async {
      _repo.empty = true;
      await pump(tester, const MembersScreen());
      expect(find.text('No members yet.'), findsOneWidget);
      expect(
        find.text('Invite someone using the Invitations screen.'),
        findsOneWidget,
      );
    });
  });

  group('invitations (DESIGN_HANDOFF.md:528-531)', () {
    testWidgets('rows show validity and uses; the hint explains tokens', (
      tester,
    ) async {
      await pump(tester, const InvitesScreen());
      expect(find.text('Invitation link'), findsNWidgets(2));
      expect(find.text('3 uses left'), findsOneWidget);
      expect(find.text('Expired'), findsOneWidget);
      expect(find.textContaining('Expires '), findsOneWidget);
      expect(
        find.text(
          'A link is shown only when you create it. Lost one? Delete it and '
          'create a new invitation.',
        ),
        findsOneWidget,
      );
      expect(find.byType(GlassList), findsOneWidget);
    });

    testWidgets('Create Invitation is a glass FAB', (tester) async {
      await pump(tester, const InvitesScreen(), width: 480);
      expect(find.widgetWithText(HFab, 'Create Invitation'), findsOneWidget);
    });

    testWidgets('create sheet: uses, validity, then the one-time link', (
      tester,
    ) async {
      await pump(tester, const InvitesScreen(), width: 480);
      await tester.tap(find.text('Create Invitation'));
      await tester.pumpAndSettle();
      expect(find.text('New Invitation'), findsOneWidget);
      expect(
        find.text(
          'New members join with the Member role. You can change it later '
          'under Members.',
        ),
        findsOneWidget,
      );
      expect(find.text('How many people can use it'), findsOneWidget);
      expect(find.text('Valid for'), findsOneWidget);
      await tester.tap(find.text('5'));
      await tester.tap(find.text('30 days'));
      await tester.pumpAndSettle();
      await tester.tap(_confirm('Create Invitation'));
      await tester.pumpAndSettle();
      expect(_repo.calls, contains('invite:5:30'));
      expect(find.text('Invitation link ready'), findsOneWidget);
      expect(
        find.text('https://hoomi.example/invite/TOKEN123'),
        findsOneWidget,
      );
    });

    testWidgets('delete asks first', (tester) async {
      await pump(tester, const InvitesScreen());
      await tester.tap(find.byTooltip('Delete invitation').first);
      await tester.pumpAndSettle();
      expect(find.text('Delete invitation?'), findsWidgets);
      expect(_repo.calls, isEmpty);
      await tester.tap(_confirm('Delete invitation'));
      await tester.pumpAndSettle();
      expect(_repo.calls, contains('deleteInvitation:inv-1'));
    });

    testWidgets('empty: title, hint and the create action', (tester) async {
      _repo.empty = true;
      await pump(tester, const InvitesScreen(), width: 480);
      expect(find.text('No active invitations.'), findsOneWidget);
      expect(find.text('Create an invitation to add someone.'), findsOneWidget);
      expect(find.widgetWithText(HFab, 'Create Invitation'), findsOneWidget);
    });

    testWidgets('without users:invite there is no create and no delete', (
      tester,
    ) async {
      await pump(tester, const InvitesScreen(), permissions: const []);
      expect(find.byType(HFab), findsNothing);
      expect(find.byTooltip('Delete invitation'), findsNothing);
    });
  });

  group('roles (DESIGN_HANDOFF.md:533-536)', () {
    testWidgets('info banner, System tag and member counts', (tester) async {
      await pump(tester, const RolesScreen());
      expect(
        find.textContaining('Built-in roles keep their names'),
        findsOneWidget,
      );
      expect(find.text('System'), findsNWidgets(2));
      expect(find.text('No members'), findsOneWidget);
      expect(find.text('2 members'), findsOneWidget);
      expect(find.widgetWithText(HFab, 'Create'), findsOneWidget);
    });

    testWidgets('without role permissions the banner says so', (tester) async {
      await pump(tester, const RolesScreen(), permissions: const []);
      expect(
        find.text('Only administrators can manage roles.'),
        findsOneWidget,
      );
      expect(find.byType(HFab), findsNothing);
      expect(find.byTooltip('Delete role'), findsNothing);
    });

    testWidgets('deleting an unused custom role asks first', (tester) async {
      await pump(tester, const RolesScreen());
      expect(find.byTooltip('Delete role'), findsNWidgets(2));
      await tester.tap(find.byTooltip('Delete role').first);
      await tester.pumpAndSettle();
      expect(find.text('Delete role?'), findsWidgets);
      expect(_repo.calls, isEmpty);
      await tester.tap(_confirm('Delete role'));
      await tester.pumpAndSettle();
      expect(_repo.calls, contains('deleteRole:r-helper'));
    });

    testWidgets('a role that members still hold cannot be deleted', (
      tester,
    ) async {
      await pump(tester, const RolesScreen());
      await tester.tap(find.byTooltip('Delete role').last);
      await tester.pumpAndSettle();
      expect(
        find.text(
          '2 members still have this role. Give them another role first.',
        ),
        findsOneWidget,
      );
      expect(_repo.calls, isEmpty);
    });

    testWidgets('Create opens the editor: name, description, permissions', (
      tester,
    ) async {
      await pump(tester, const RolesScreen());
      await tester.tap(find.widgetWithText(HFab, 'Create'));
      await tester.pumpAndSettle();
      expect(find.text('Create Role'), findsOneWidget);
      expect(find.text('Role name'), findsOneWidget);
      expect(find.text('Description'), findsOneWidget);
      expect(find.text('Permissions'), findsOneWidget);
      expect(find.text('0 of 2'), findsOneWidget);
      // Empty name is refused.
      await tester.tap(_confirm('Create'));
      await tester.pumpAndSettle();
      expect(find.text('Enter a role name.'), findsOneWidget);
      await tester.enterText(find.byType(TextFormField).first, 'Gast');
      await tester.tap(find.text('Items'));
      await tester.pumpAndSettle();
      await tester.tap(find.byType(CheckboxListTile).first);
      await tester.pumpAndSettle();
      expect(find.text('1 of 2'), findsOneWidget);
      await tester.tap(_confirm('Create'));
      await tester.pumpAndSettle();
      expect(_repo.calls, contains('createRole:Gast:items:view'));
    });

    testWidgets('a built-in role keeps its name but edits permissions', (
      tester,
    ) async {
      await pump(tester, const RolesScreen());
      await tester.tap(find.text('Member').first);
      await tester.pumpAndSettle();
      expect(find.text('Edit Role'), findsOneWidget);
      expect(
        find.text("Built-in role names can't be changed."),
        findsOneWidget,
      );
      await tester.tap(_confirm('Save'));
      await tester.pumpAndSettle();
      expect(_repo.calls, contains('updateRole:r-member:items:view'));
    });

    testWidgets('Owner is locked: tapping it opens nothing', (tester) async {
      await pump(tester, const RolesScreen());
      await tester.tap(find.text('Owner').first);
      await tester.pumpAndSettle();
      expect(find.text('Edit Role'), findsNothing);
    });
  });

  group('API keys (DESIGN_HANDOFF.md:538-541)', () {
    testWidgets('rows: prefix, usage, expiry; the FAB is a glass pill', (
      tester,
    ) async {
      await pump(tester, const ApiKeysScreen());
      expect(find.text('Heimautomatisierung'), findsOneWidget);
      expect(find.text('hk_abc…'), findsOneWidget);
      expect(find.textContaining('Never used'), findsNWidgets(2));
      expect(find.text('Expired'), findsOneWidget);
      expect(find.widgetWithText(HFab, 'Create API Key'), findsOneWidget);
    });

    testWidgets('create sheet, then the secret is shown once', (tester) async {
      await pump(tester, const ApiKeysScreen());
      await tester.tap(find.text('Create API Key'));
      await tester.pumpAndSettle();
      expect(find.text('New API Key'), findsOneWidget);
      expect(find.text('Key Name'), findsOneWidget);
      expect(find.text('Inventory access'), findsOneWidget);
      expect(find.text('Expires after'), findsOneWidget);
      expect(find.text('Read only'), findsWidgets);
      // Empty name is refused.
      await tester.tap(_confirm('Create API Key'));
      await tester.pumpAndSettle();
      expect(_repo.calls, isEmpty);
      await tester.enterText(find.byType(TextFormField), 'Skript');
      await tester.tap(find.text('Read & write').first);
      await tester.pumpAndSettle();
      await tester.tap(_confirm('Create API Key'));
      await tester.pumpAndSettle();
      expect(_repo.calls, contains('createKey:Skript:read_write'));
      expect(find.text('API Key Created'), findsOneWidget);
      expect(find.text('hk_SECRET'), findsOneWidget);
      await tester.tap(find.text('Copy and Close'));
      await tester.pumpAndSettle();
      expect(find.text('API Key Created'), findsNothing);
      expect(
        find.text('Keep this key secret — treat it like a password.'),
        findsOneWidget,
      );
    });

    testWidgets('delete asks first', (tester) async {
      await pump(tester, const ApiKeysScreen());
      await tester.tap(find.byTooltip('Delete API Key?').first);
      await tester.pumpAndSettle();
      expect(_repo.calls, isEmpty);
      await tester.tap(_confirm('Delete'));
      await tester.pumpAndSettle();
      expect(_repo.calls, contains('deleteKey:k1'));
    });

    testWidgets('empty: title and hint', (tester) async {
      _repo.empty = true;
      await pump(tester, const ApiKeysScreen());
      expect(find.text('No API keys yet'), findsOneWidget);
      expect(
        find.text('Create an API key to integrate with external services.'),
        findsOneWidget,
      );
    });

    testWidgets('without api_keys:create nothing can be made or deleted', (
      tester,
    ) async {
      await pump(tester, const ApiKeysScreen(), permissions: const []);
      expect(find.byType(HFab), findsNothing);
      expect(find.byTooltip('Delete API Key?'), findsNothing);
    });
  });

  group('webhook notifiers (DESIGN_HANDOFF.md:543-546)', () {
    testWidgets('rows: service, Active / Inactive pill and a toggle each', (
      tester,
    ) async {
      await pump(tester, const NotifiersScreen());
      expect(find.text('Familien-Telegram'), findsOneWidget);
      expect(find.text('Gotify Keller'), findsOneWidget);
      expect(find.text('Telegram'), findsOneWidget);
      expect(find.text('Gotify'), findsOneWidget);
      expect(find.widgetWithText(HPill, 'Active'), findsOneWidget);
      expect(find.widgetWithText(HPill, 'Inactive'), findsOneWidget);
      expect(find.byType(HToggle), findsNWidgets(2));
      expect(find.widgetWithText(HFab, 'Add'), findsOneWidget);
    });

    testWidgets('the toggle switches a notifier on and off', (tester) async {
      await pump(tester, const NotifiersScreen());
      await tester.tap(find.byType(HToggle).first);
      await tester.pumpAndSettle();
      expect(_repo.calls, contains('updateNotifier:n1:false'));
      await tester.tap(find.byType(HToggle).last);
      await tester.pumpAndSettle();
      expect(_repo.calls, contains('updateNotifier:n2:true'));
    });

    testWidgets('menu: Test notifier, Edit Notifier, Delete', (tester) async {
      await pump(tester, const NotifiersScreen());
      await tester.tap(find.byTooltip('Actions for Familien-Telegram'));
      await tester.pumpAndSettle();
      expect(find.text('Test notifier'), findsOneWidget);
      expect(find.text('Delete'), findsOneWidget);
      await tester.tap(find.text('Edit Notifier'));
      await tester.pumpAndSettle();
      expect(find.byType(AlertDialog), findsOneWidget);
      expect(find.text('Edit Notifier'), findsOneWidget);
      expect(
        find.widgetWithText(TextField, 'Familien-Telegram'),
        findsOneWidget,
      );
    });

    testWidgets('Add opens the New Notifier dialog', (tester) async {
      await pump(tester, const NotifiersScreen());
      await tester.tap(find.text('Add'));
      await tester.pumpAndSettle();
      expect(find.text('New Notifier'), findsOneWidget);
      expect(find.text('Cancel'), findsOneWidget);
    });

    testWidgets('empty: title and hint', (tester) async {
      _repo.empty = true;
      await pump(tester, const NotifiersScreen());
      expect(find.text('No webhook notifiers yet.'), findsOneWidget);
      expect(
        find.text(
          'Add one to send alerts to Discord, Slack, Telegram and more.',
        ),
        findsOneWidget,
      );
    });

    testWidgets('without notifications:manage the rows are read-only', (
      tester,
    ) async {
      await pump(tester, const NotifiersScreen(), permissions: const []);
      expect(find.byType(HFab), findsNothing);
      expect(find.byType(HToggle), findsNothing);
      expect(find.byTooltip('Actions for Familien-Telegram'), findsNothing);
    });
  });

  group('shared links (DESIGN_HANDOFF.md:548-552)', () {
    testWidgets('rows: scope, created, expiry; the FAB is a glass pill', (
      tester,
    ) async {
      await pump(tester, const SharesScreen());
      expect(find.text('Whole collection'), findsOneWidget);
      expect(find.text('Selected items'), findsOneWidget);
      expect(find.text('No expiry'), findsOneWidget);
      expect(find.text('Expired'), findsOneWidget);
      expect(find.widgetWithText(HFab, 'Create'), findsOneWidget);
    });

    testWidgets('tapping a live row copies its link', (tester) async {
      await pump(tester, const SharesScreen());
      await tester.tap(find.text('Whole collection'));
      await tester.pumpAndSettle();
      expect(find.text('Link copied to clipboard.'), findsOneWidget);
    });

    testWidgets('create sheet offers an expiry date, then shows the link', (
      tester,
    ) async {
      await pump(tester, const SharesScreen());
      await tester.tap(find.widgetWithText(HFab, 'Create'));
      await tester.pumpAndSettle();
      expect(find.text('Create share link'), findsOneWidget);
      expect(find.text('Select an optional expiry date.'), findsOneWidget);
      await tester.tap(_confirm('Create'));
      await tester.pumpAndSettle();
      expect(_repo.calls, contains('share'));
      expect(find.text('Share link ready'), findsOneWidget);
      expect(find.text('https://hoomi.example/shared/newtok'), findsOneWidget);
    });

    testWidgets('revoking asks first', (tester) async {
      await pump(tester, const SharesScreen());
      await tester.tap(find.byTooltip('Revoke share').first);
      await tester.pumpAndSettle();
      expect(find.text('Revoke share link?'), findsWidgets);
      expect(_repo.calls, isEmpty);
      await tester.tap(_confirm('Revoke share'));
      await tester.pumpAndSettle();
      expect(_repo.calls, contains('revoke:s1'));
    });

    testWidgets('empty: title and hint', (tester) async {
      _repo.empty = true;
      await pump(tester, const SharesScreen());
      expect(find.text('No share links yet.'), findsOneWidget);
      expect(
        find.text('Create a link so anyone can browse this collection.'),
        findsOneWidget,
      );
    });

    testWidgets('without shares:create nothing can be made or revoked', (
      tester,
    ) async {
      await pump(tester, const SharesScreen(), permissions: const []);
      expect(find.byType(HFab), findsNothing);
      expect(find.byTooltip('Revoke share'), findsNothing);
    });
  });
}
