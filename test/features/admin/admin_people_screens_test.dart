// Widget smoke tests for the admin "people & access" screens: users,
// subscriptions (tiers + users), collections and unblock requests.
//
// Each screen is pumped against a fake backend (Dio adapter serving the Go
// handlers' real JSON shapes) at 320 px with 130 % text in en/de/ar and at
// tablet width, and must render without overflow and without any text box
// squeezed so narrow that it wraps a letter per line.
import 'dart:convert';

import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:hoomi_app/core/api/server_config_provider.dart';
import 'package:hoomi_app/core/theme/appearance_notifier.dart';
import 'package:hoomi_app/core/widgets/glass/glass.dart';
import 'package:hoomi_app/features/admin/controllers/users_controller.dart';
import 'package:hoomi_app/features/admin/data/admin_repository.dart';
import 'package:hoomi_app/features/admin/ui/admin_collections_screen.dart';
import 'package:hoomi_app/features/admin/ui/admin_subscriptions_screen.dart';
import 'package:hoomi_app/features/admin/ui/admin_unblock_screen.dart';
import 'package:hoomi_app/features/admin/ui/admin_users_screen.dart';

import '../../helpers/screen_matrix.dart';

const _longName = 'Maximilian Alexander von Hohenzollern-Sigmaringen';

final _routes = <String, Object?>{
  'GET /api/v1/admin/users': [
    for (final (user, group, blocked, superuser) in [
      ('me', 'Home', false, true),
      ('u1', 'Home', false, false),
      ('u1', 'Office with a very long collection name', false, false),
      ('u2', 'Office with a very long collection name', true, false),
    ])
      {
        'id': 'm-$user-$group',
        'userId': user,
        'userName': user == 'u1' ? _longName : 'User $user',
        'userEmail': '$user.with.a.long.address@example-company.test',
        'groupId': group,
        'groupName': group,
        'roleId': 'r1',
        'roleName': user == 'u2' ? 'Viewer' : 'Owner',
        'isSuperuser': superuser,
        'isBlocked': blocked,
        'has2fa': user != 'u2',
        'joinedAt': '2026-01-01T00:00:00Z',
      },
  ],
  'GET /api/v1/admin/subscription/tiers': [
    {
      'id': 't1',
      'name': 'Professional household plan',
      'slug': 'pro',
      'description': 'Everything a busy family needs, with room to grow.',
      'isDefault': true,
      'isActive': true,
      'maxCollections': 5,
      'maxMembersPerCollection': 0,
      'storageLimitMb': 10240,
      'aiCallsPerMonth': 500,
      'priceCents': 999,
      'currency': 'eur',
      'billingInterval': 'monthly',
    },
    {
      'id': 't2',
      'name': 'Legacy',
      'slug': 'legacy',
      'isActive': false,
      'isTrial': true,
    },
  ],
  'GET /api/v1/admin/subscription/users': [
    {
      'userId': 'u1',
      'userName': _longName,
      'userEmail': 'u1@example.test',
      'subscription': {
        'tierId': 't1',
        'status': 'active',
        'expiresAt': '2027-01-01T00:00:00Z',
        'assignedBy': 'stripe',
      },
    },
    {
      'userId': 'u2',
      'userName': 'Bob',
      'userEmail': 'b@example.test',
      'subscription': null,
    },
  ],
  'GET /api/v1/admin/collections': [
    {
      'id': 'c1',
      'name': 'The extended family holiday house in the mountains',
      'createdAt': '2026-01-01T00:00:00Z',
      'currency': 'usd',
      'memberCount': 3,
      'owners': [_longName, 'Bob'],
      'require2fa': true,
    },
    {
      'id': 'c2',
      'name': 'Office',
      'createdAt': '2026-02-01T00:00:00Z',
      'memberCount': 0,
      'owners': null,
      'require2fa': false,
    },
  ],
  'GET /api/v1/admin/collections/c1/members': [
    {
      'id': 'm1',
      'userId': 'u1',
      'userName': _longName,
      'userEmail': 'u1@example.test',
      'groupId': 'c1',
      'groupName': 'Holiday',
      'roleId': 'r1',
      'roleName': 'Owner',
      'joinedAt': '2026-01-01T00:00:00Z',
    },
  ],
  'GET /api/v1/admin/unblock-requests': [
    {
      'id': 'r1',
      'createdAt': '2026-01-01T10:00:00Z',
      'userId': 'u2',
      'userName': _longName,
      'userEmail': 'u2@example.test',
      'message':
          'I was blocked by mistake while travelling. Please let me back in.',
      'status': 'pending',
      'adminReason': null,
    },
  ],
};

class _FakeBackend implements HttpClientAdapter {
  @override
  Future<ResponseBody> fetch(
    RequestOptions options,
    Stream<List<int>>? requestStream,
    Future<void>? cancelFuture,
  ) async {
    final body = _routes['${options.method} ${options.path}'];
    return ResponseBody.fromBytes(
      utf8.encode(json.encode(body ?? const {})),
      body == null ? 404 : 200,
      headers: {
        Headers.contentTypeHeader: [Headers.jsonContentType],
      },
    );
  }

  @override
  void close({bool force = false}) {}
}

List<Override> _overrides() => [
  adminRepositoryProvider.overrideWithValue(
    AdminRepository(
      Dio(BaseOptions(baseUrl: 'https://test.local'))
        ..httpClientAdapter = _FakeBackend(),
    ),
  ),
  adminCurrentUserIdProvider.overrideWithValue('me'),
  appPreferencesStoreProvider.overrideWithValue(InMemoryServerStore()),
];

/// Fails when a text box fits fewer than four glyphs per line — the "one
/// letter per line" squeeze. (The test font draws every glyph as a square,
/// so long words wrapping inside big titles is expected here; a box this
/// narrow is not.)
void _expectNoSqueezedText(WidgetTester tester) {
  for (final element in find.byType(RichText).evaluate()) {
    final paragraph = element.renderObject! as RenderParagraph;
    if (!paragraph.hasSize) continue;
    final text = paragraph.text.toPlainText().trim();
    if (text.length < 6) continue;
    final glyph =
        paragraph.getMaxIntrinsicWidth(double.infinity) /
        paragraph.text.toPlainText().length;
    expect(
      paragraph.size.width,
      greaterThanOrEqualTo(glyph * 4),
      reason: '"$text" is squeezed to ${paragraph.size.width}px',
    );
  }
}

Future<void> _pump(
  WidgetTester tester,
  Widget Function() screen, {
  required MatrixLocale locale,
  double width = 320,
  double height = 1600,
}) async {
  await pumpScreenAt(
    tester,
    screenBuilder: screen,
    overrides: _overrides(),
    width: width,
    height: height,
    locale: locale,
  );
  expect(tester.takeException(), isNull);
  _expectNoSqueezedText(tester);
}

const _phoneLocales = [
  MatrixLocale(Locale('en'), 1.3),
  MatrixLocale(Locale('de'), 1.3),
  MatrixLocale(Locale('ar'), 1.3),
];

void main() {
  for (final locale in _phoneLocales) {
    group('320px $locale', () {
      testWidgets('users list', (tester) async {
        await _pump(tester, () => const AdminUsersScreen(), locale: locale);
        // Two membership rows for u1 fold into one user.
        expect(find.text(_longName), findsOneWidget);
        // No block/delete menu on the signed-in admin's own row.
        expect(find.byIcon(Icons.more_vert), findsNWidgets(2));
      });

      testWidgets('subscriptions: tiers then users', (tester) async {
        await _pump(
          tester,
          () => const AdminSubscriptionsScreen(),
          locale: locale,
        );
        expect(find.text('Professional household plan'), findsOneWidget);

        await tester.tap(find.byIcon(Icons.people_outline).first);
        await tester.pumpAndSettle();
        expect(tester.takeException(), isNull);
        expect(find.text(_longName), findsOneWidget);

        // Selecting a user opens the bulk bar.
        await tester.tap(find.byType(Checkbox).at(1));
        await tester.pumpAndSettle();
        expect(tester.takeException(), isNull);
        _expectNoSqueezedText(tester);
      });

      testWidgets('collections with members expanded', (tester) async {
        await _pump(
          tester,
          () => const AdminCollectionsScreen(),
          locale: locale,
        );
        await tester.tap(
          find.text('The extended family holiday house in the mountains'),
        );
        await tester.pumpAndSettle();
        expect(tester.takeException(), isNull);
        _expectNoSqueezedText(tester);
      });

      testWidgets('unblock requests', (tester) async {
        await _pump(tester, () => const AdminUnblockScreen(), locale: locale);
        expect(find.byType(HButton), findsNWidgets(2));
      });
    });
  }

  group('tablet', () {
    for (final (name, screen) in <(String, Widget Function())>[
      ('users', () => const AdminUsersScreen()),
      ('subscriptions', () => const AdminSubscriptionsScreen()),
      ('collections', () => const AdminCollectionsScreen()),
      ('unblock', () => const AdminUnblockScreen()),
    ]) {
      testWidgets(name, (tester) async {
        await _pump(
          tester,
          screen,
          locale: const MatrixLocale(Locale('en'), 1.0),
          width: 1024,
          height: 768,
        );
      });
    }
  });

  testWidgets('tier form fits a phone at 130% text', (tester) async {
    await _pump(
      tester,
      () => const AdminSubscriptionsScreen(),
      locale: const MatrixLocale(Locale('de'), 1.3),
    );
    await tester.tap(find.byIcon(Icons.add));
    await tester.pumpAndSettle();
    expect(tester.takeException(), isNull);
    _expectNoSqueezedText(tester);
    // Save with an empty form shows validation instead of calling the API.
    await tester.tap(find.byType(HButton).last);
    await tester.pumpAndSettle();
    expect(find.text('Dieses Feld ist erforderlich.'), findsWidgets);
  });
}
