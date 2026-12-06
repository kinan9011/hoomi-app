// Public item-share viewer: backend contract (`GET /api/v1/shared/{token}`
// returns {page, pageSize, total, items, share}), status → error mapping,
// and the viewer's states / server search / paging / narrow-RTL layout.

import 'dart:convert';

import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:hoomi_app/core/api/app_exception.dart';
import 'package:hoomi_app/core/theme/app_theme.dart';
import 'package:hoomi_app/core/theme/appearance_notifier.dart';
import 'package:hoomi_app/core/widgets/glass/glass.dart';
import 'package:hoomi_app/features/shared/data/shared_view_repository.dart';
import 'package:hoomi_app/features/shared/models/shared_item.dart';
import 'package:hoomi_app/features/shared/ui/shared_item_viewer_screen.dart';
import 'package:hoomi_app/features/shell/widgets/glass_top_bar.dart';
import 'package:hoomi_app/l10n/app_localizations.dart';

class _Adapter implements HttpClientAdapter {
  int statusCode = 200;
  Object? body;
  bool offline = false;
  final paths = <String>[];
  final queries = <Map<String, dynamic>>[];
  final headers = <Map<String, dynamic>>[];

  @override
  void close({bool force = false}) {}

  @override
  Future<ResponseBody> fetch(
    RequestOptions options,
    Stream<List<int>>? requestStream,
    Future<void>? cancelFuture,
  ) async {
    paths.add(options.path);
    queries.add(Map.of(options.queryParameters));
    headers.add(Map.of(options.headers));
    if (offline) {
      throw DioException(
        requestOptions: options,
        type: DioExceptionType.connectionError,
      );
    }
    return ResponseBody.fromString(
      jsonEncode(body ?? {}),
      statusCode,
      headers: {
        Headers.contentTypeHeader: [Headers.jsonContentType],
      },
    );
  }
}

Map<String, dynamic> _summary(
  String name, {
  String assetId = '',
  String? location,
  List<String> tags = const [],
  int quantity = 1,
  String description = '',
}) => {
  'id': 'id-$name',
  'assetId': assetId,
  'name': name,
  'description': description,
  'quantity': quantity,
  if (location != null)
    'location': {'id': 'loc', 'name': location, 'description': ''},
  'tags': [
    for (final t in tags) {'id': 'tag-$t', 'name': t, 'color': ''},
  ],
};

void main() {
  group('SharedItem.fromJson', () {
    test('reads nested location name, tag names and blank asset id', () {
      final item = SharedItem.fromJson(
        _summary(
          'Drill',
          location: 'Garage',
          tags: ['Tools', 'Power'],
          quantity: 2,
          description: 'Cordless',
        ),
      );
      expect(item.locationName, 'Garage');
      expect(item.tags, ['Tools', 'Power']);
      expect(item.quantity, 2);
      expect(item.description, 'Cordless');
      expect(item.assetId, '');
    });

    test('tolerates missing optional fields', () {
      final item = SharedItem.fromJson({'id': '1', 'name': 'Box'});
      expect(item.locationName, isNull);
      expect(item.tags, isEmpty);
      expect(item.quantity, 1);
    });
  });

  group('SharedViewRepository', () {
    late _Adapter adapter;
    late SharedViewRepository repo;

    setUp(() {
      adapter = _Adapter();
      final dio = Dio(BaseOptions(baseUrl: 'https://example.test'))
        ..httpClientAdapter = adapter;
      repo = SharedViewRepository(baseUrl: 'unused', dio: dio);
    });

    test('reads a page with share info; public path, paging, q', () async {
      adapter.body = {
        'page': 2,
        'pageSize': 50,
        'total': 51,
        'items': [
          {
            ..._summary('Lamp'),
            'thumbnailUrl': '/api/v1/shared/tok/items/id-Lamp/thumbnail',
          },
          _summary('Box'),
        ],
        'share': {
          'expiresAt': '2026-11-01T00:00:00Z',
          'createdAt': '2026-10-01T00:00:00Z',
          'scope': 'filtered',
          'collectionName': 'Our flat',
          'ownerName': 'Sam',
        },
      };
      final page = await repo.fetchSharedPage('tok', page: 2, q: 'lam');
      expect(page.items.map((i) => i.name), ['Lamp', 'Box']);
      expect(page.total, 51);
      expect(page.share?.ownerName, 'Sam');
      expect(page.share?.collectionName, 'Our flat');
      expect(page.share?.expiresAt, DateTime.utc(2026, 11));
      // Relative thumbnail URLs are resolved against the server.
      expect(
        page.items.first.thumbnailUrl,
        'https://example.test/api/v1/shared/tok/items/id-Lamp/thumbnail',
      );
      expect(page.items.last.thumbnailUrl, isNull);
      expect(adapter.paths.single, '/api/v1/shared/tok');
      expect(adapter.queries.single, {'page': 2, 'pageSize': 50, 'q': 'lam'});
      expect(adapter.headers.single.containsKey('Authorization'), isFalse);
    });

    Future<Object?> errorFor(int status) async {
      adapter.statusCode = status;
      try {
        await repo.fetchSharedPage('tok');
      } catch (e) {
        return e;
      }
      return null;
    }

    test('maps status codes to typed errors', () async {
      expect(await errorFor(410), isA<SharedLinkExpiredException>());
      expect(await errorFor(404), isA<NotFoundException>());
      expect(await errorFor(400), isA<NotFoundException>());
      expect(await errorFor(500), isA<ServerException>());
      adapter.offline = true;
      expect(await errorFor(200), isA<NetworkException>());
    });
  });

  group('SharedItemViewerScreen', () {
    late _FakeRepo repo;

    setUp(() => repo = _FakeRepo());

    Future<void> pump(
      WidgetTester tester, {
      Locale locale = const Locale('en'),
      double textScale = 1,
    }) async {
      await tester.pumpWidget(
        ProviderScope(
          overrides: [sharedViewRepositoryProvider.overrideWithValue(repo)],
          child: MaterialApp(
            locale: locale,
            localizationsDelegates: const [
              AppLocalizations.delegate,
              GlobalMaterialLocalizations.delegate,
              GlobalWidgetsLocalizations.delegate,
              GlobalCupertinoLocalizations.delegate,
            ],
            supportedLocales: AppLocalizations.supportedLocales,
            builder: (context, child) => MediaQuery(
              data: MediaQuery.of(
                context,
              ).copyWith(textScaler: TextScaler.linear(textScale)),
              child: child!,
            ),
            home: const SharedItemViewerScreen(token: 'tok'),
          ),
        ),
      );
      await tester.pumpAndSettle();
    }

    List<SharedItem> items(int n) => [
      for (var i = 0; i < n; i++)
        SharedItem.fromJson(
          _summary(
            'Item $i',
            location: i.isEven ? 'Garage' : 'Kitchen',
            tags: i == 0 ? ['Fragile'] : const [],
          ),
        ),
    ];

    testWidgets('lists items with count, location and share info', (
      tester,
    ) async {
      repo.all = items(2);
      repo.share = SharedInfo(
        ownerName: 'Sam',
        collectionName: 'Our flat',
        expiresAt: DateTime(2026, 11, 1),
      );
      await pump(tester);
      expect(find.text('2 items'), findsOneWidget);
      expect(find.text('Item 0'), findsOneWidget);
      expect(find.text('Garage'), findsOneWidget);
      expect(find.text('Fragile'), findsOneWidget);
      expect(find.text('Our flat'), findsOneWidget);
      expect(find.text('Shared by Sam'), findsOneWidget);
      expect(find.text('Available until Nov 1, 2026'), findsOneWidget);
      // Search hidden for short lists.
      expect(find.byType(TextField), findsNothing);
    });

    testWidgets('search asks the server, debounced', (tester) async {
      repo.all = items(8);
      await pump(tester);
      await tester.enterText(find.byType(TextField), 'item 1');
      await tester.pump(const Duration(milliseconds: 100));
      expect(repo.queries, ['']);
      await tester.pumpAndSettle(const Duration(milliseconds: 300));
      expect(repo.queries, ['', 'item 1']);
      expect(find.text('Item 1'), findsOneWidget);
      expect(find.text('Item 0'), findsNothing);

      await tester.enterText(find.byType(TextField), 'zzz');
      await tester.pumpAndSettle(const Duration(milliseconds: 300));
      expect(find.text('No items match "zzz"'), findsOneWidget);
    });

    testWidgets('scrolling to the end loads the next page', (tester) async {
      repo.all = items(60);
      await pump(tester);
      expect(find.text('60 items'), findsOneWidget);
      expect(repo.pages, [1]);

      await tester.scrollUntilVisible(
        find.text('Item 59'),
        500,
        scrollable: find.byType(Scrollable).first,
      );
      await tester.pumpAndSettle();
      expect(repo.pages, [1, 2]);
      expect(find.byType(CircularProgressIndicator), findsNothing);
    });

    testWidgets('a failed next page offers retry instead of looping', (
      tester,
    ) async {
      repo.all = items(60);
      repo.failPage = 2;
      await pump(tester);
      await tester.scrollUntilVisible(
        find.text('Item 49'),
        500,
        scrollable: find.byType(Scrollable).first,
      );
      await tester.pumpAndSettle();
      await tester.scrollUntilVisible(
        find.text('Retry'),
        200,
        scrollable: find.byType(Scrollable).first,
      );
      expect(repo.pages, [1, 2]);

      repo.failPage = null;
      await tester.tap(find.text('Retry'));
      await tester.pumpAndSettle();
      expect(repo.pages, [1, 2, 2]);
      expect(find.text('Retry'), findsNothing);
    });

    testWidgets('expired link shows no retry button', (tester) async {
      repo.error = const SharedLinkExpiredException();
      await pump(tester);
      expect(find.text('This link has expired'), findsOneWidget);
      expect(find.text('Retry'), findsNothing);
    });

    testWidgets('network error offers retry', (tester) async {
      repo.error = const NetworkException(message: 'offline');
      await pump(tester);
      expect(find.text("Couldn't load the shared items."), findsOneWidget);
      expect(find.text('Retry'), findsOneWidget);
    });

    testWidgets('narrow Arabic layout at 2x text does not overflow', (
      tester,
    ) async {
      tester.view.physicalSize = const Size(320, 640);
      tester.view.devicePixelRatio = 1;
      addTearDown(tester.view.reset);
      repo.all = [
        SharedItem.fromJson(
          _summary(
            'مثقاب كهربائي لاسلكي بطارية ليثيوم طويلة الاسم جدا',
            assetId: '000-123',
            location: 'المرآب الخلفي بجانب الحديقة والمخزن الكبير',
            tags: ['أدوات', 'كهرباء'],
            quantity: 3,
          ),
        ),
      ];
      await pump(tester, locale: const Locale('ar'), textScale: 2);
      expect(tester.takeException(), isNull);
      expect(
        Directionality.of(tester.element(find.byType(SharedItemViewerScreen))),
        TextDirection.rtl,
      );
    });

    // --- Wave 11 / S9 keep-list (DESIGN_HANDOFF 483-489) + glass restyle ----

    /// The real route shape: `/shared/:token` outside the shell, no auth
    /// provider overridden, a `/` to land on from "Open Hoomi".
    Future<GoRouter> pumpRouted(
      WidgetTester tester, {
      Locale locale = const Locale('en'),
      double width = 390,
      double height = 844,
      double textScale = 1,
    }) async {
      tester.view.physicalSize = Size(width, height);
      tester.view.devicePixelRatio = 1;
      addTearDown(tester.view.reset);
      final router = GoRouter(
        initialLocation: '/shared/tok',
        routes: [
          GoRoute(path: '/', builder: (_, _) => const Text('home')),
          GoRoute(
            path: '/shared/:token',
            builder: (_, state) =>
                SharedItemViewerScreen(token: state.pathParameters['token']!),
          ),
        ],
      );
      await tester.pumpWidget(
        ProviderScope(
          overrides: [sharedViewRepositoryProvider.overrideWithValue(repo)],
          child: MaterialApp.router(
            theme: AppTheme.buildTheme(
              state: AppearanceState(),
              brightness: Brightness.light,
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
            routerConfig: router,
          ),
        ),
      );
      await tester.pumpAndSettle();
      return router;
    }

    testWidgets('renders with no auth session and without shell chrome', (
      tester,
    ) async {
      repo.all = items(2);
      repo.share = const SharedInfo(collectionName: 'Our flat');
      await pumpRouted(tester);
      expect(find.text('Item 0'), findsOneWidget);
      expect(find.byType(NavigationBar), findsNothing);
      expect(find.byType(NavigationRail), findsNothing);
      expect(find.byType(BottomNavigationBar), findsNothing);
      expect(find.byType(Drawer), findsNothing);
      expect(find.byTooltip('Open navigation menu'), findsNothing);
      // No back arrow either: the page has no history to return to.
      expect(find.byType(BackButton), findsNothing);
      expect(find.byTooltip('Back'), findsNothing);
      // A glass bar without the shell's search / bell / Add.
      expect(find.byType(GlassTopBar), findsOneWidget);
      expect(find.byType(AppBar), findsNothing);
      expect(find.byType(ShellSearchButton), findsNothing);
      expect(find.text('Our flat'), findsOneWidget);
    });

    testWidgets('Open Hoomi leads to the app root', (tester) async {
      repo.all = items(1);
      final router = await pumpRouted(tester);
      await tester.tap(find.text('Open Hoomi'));
      await tester.pumpAndSettle();
      expect(router.routeInformationProvider.value.uri.path, '/');
      expect(find.text('home'), findsOneWidget);
    });

    testWidgets(
      'cards are glass: thumbnail icon, qty, asset id, location, tags',
      (tester) async {
        repo.all = [
          SharedItem.fromJson(
            _summary(
              'Drill',
              assetId: '000-123',
              location: 'Garage',
              tags: ['Tools'],
              quantity: 3,
              description: 'Cordless',
            ),
          ),
        ];
        await pumpRouted(tester);
        expect(find.byType(GlassCard), findsOneWidget);
        expect(find.byIcon(Icons.inventory_2_outlined), findsWidgets);
        expect(find.text('Qty 3'), findsOneWidget);
        expect(find.text('#000-123'), findsOneWidget);
        expect(find.text('Garage'), findsOneWidget);
        expect(find.text('Cordless'), findsOneWidget);
        expect(find.text('Tools'), findsOneWidget);
      },
    );

    testWidgets('tapping an item opens its Detail page, back returns', (
      tester,
    ) async {
      repo.all = [
        SharedItem.fromJson(
          _summary(
            'Drill',
            assetId: '000-123',
            location: 'Garage',
            tags: ['Tools'],
            quantity: 3,
            description: 'Cordless drill with two batteries',
          ),
        ),
      ];
      await pumpRouted(tester);
      await tester.tap(find.text('Drill'));
      await tester.pumpAndSettle();

      expect(find.byType(DetailScreen), findsOneWidget);
      expect(find.byType(HeroBox), findsOneWidget);
      expect(find.byType(HeroTitle), findsOneWidget);
      expect(find.byType(HFacts), findsOneWidget);
      expect(find.text('Drill'), findsOneWidget);
      expect(find.text('3'), findsOneWidget);
      expect(find.text('000-123'), findsOneWidget);
      expect(find.text('Garage'), findsOneWidget);
      expect(find.text('Cordless drill with two batteries'), findsOneWidget);
      expect(find.text('Tools'), findsOneWidget);

      await tester.tap(find.byTooltip('Back'));
      await tester.pumpAndSettle();
      expect(find.byType(DetailScreen), findsNothing);
      expect(find.text('Drill'), findsOneWidget);
    });

    testWidgets('search clear (X) empties the query and asks the server', (
      tester,
    ) async {
      repo.all = items(8);
      await pumpRouted(tester);
      await tester.enterText(find.byType(TextField), 'item 1');
      await tester.pumpAndSettle(const Duration(milliseconds: 300));
      expect(find.text('Item 0'), findsNothing);
      await tester.tap(find.byTooltip('Clear'));
      await tester.pumpAndSettle(const Duration(milliseconds: 300));
      expect(repo.queries.last, '');
      expect(find.text('Item 0'), findsOneWidget);
    });

    testWidgets('empty share keeps Open Hoomi', (tester) async {
      repo.all = const [];
      await pumpRouted(tester);
      expect(find.text('No items in this share'), findsOneWidget);
      expect(find.text('Open Hoomi'), findsOneWidget);
    });

    testWidgets('not found keeps Open Hoomi and has no retry', (tester) async {
      repo.error = const NotFoundException(message: 'gone');
      await pumpRouted(tester);
      expect(find.text('Link not found'), findsOneWidget);
      expect(
        find.text('It may have been removed, or the link is incomplete.'),
        findsOneWidget,
      );
      expect(find.text('Open Hoomi'), findsOneWidget);
      expect(find.text('Retry'), findsNothing);
    });

    testWidgets('expired keeps Open Hoomi', (tester) async {
      repo.error = const SharedLinkExpiredException();
      await pumpRouted(tester);
      expect(find.text('Ask the owner to share a new link.'), findsOneWidget);
      expect(find.text('Open Hoomi'), findsOneWidget);
    });

    testWidgets('pull to refresh reloads the first page', (tester) async {
      repo.all = items(3);
      await pumpRouted(tester);
      final before = repo.pages.length;
      await tester.fling(find.text('Item 0'), const Offset(0, 400), 1000);
      await tester.pumpAndSettle();
      expect(repo.pages.length, greaterThan(before));
    });

    testWidgets('320 px, 2x text, German: no overflow incl. the Detail page', (
      tester,
    ) async {
      repo.all = [
        SharedItem.fromJson(
          _summary(
            'Akkuschrauber mit sehr langem Produktnamen',
            assetId: '000-123',
            location: 'Hinterer Garagenschrank neben dem Gartenhaus',
            tags: ['Werkzeug', 'Elektrowerkzeug'],
            quantity: 3,
            description: 'Beschreibung ' * 12,
          ),
        ),
      ];
      repo.share = const SharedInfo(
        collectionName: 'Unsere gemeinsame Wohnung',
        ownerName: 'Samantha',
      );
      await pumpRouted(
        tester,
        locale: const Locale('de'),
        width: 320,
        height: 640,
        textScale: 2,
      );
      expect(tester.takeException(), isNull);
      await tester.tap(find.textContaining('Akkuschrauber'));
      await tester.pumpAndSettle();
      expect(tester.takeException(), isNull);
      expect(find.byType(DetailScreen), findsOneWidget);
    });
  });
}

/// Serves [all] in pages of [SharedViewRepository.pageSize], filtered by
/// name like the server's `q`.
class _FakeRepo extends SharedViewRepository {
  _FakeRepo() : super(baseUrl: 'https://example.test');

  List<SharedItem> all = const [];
  SharedInfo? share;
  Object? error;
  int? failPage;
  final queries = <String>[];
  final pages = <int>[];

  @override
  Future<SharedPage> fetchSharedPage(
    String token, {
    int page = 1,
    String q = '',
    CancelToken? cancelToken,
  }) async {
    if (page == 1) queries.add(q);
    pages.add(page);
    if (error case final e?) throw e;
    if (page == failPage) throw const NetworkException(message: 'offline');
    final hits = [
      for (final i in all)
        if (i.name.toLowerCase().contains(q.toLowerCase())) i,
    ];
    const size = SharedViewRepository.pageSize;
    return SharedPage(
      items: hits.skip((page - 1) * size).take(size).toList(),
      page: page,
      total: hits.length,
      share: share,
    );
  }
}
