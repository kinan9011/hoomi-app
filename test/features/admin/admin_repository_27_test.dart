import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

import 'package:hoomi_app/features/admin/data/admin_repository.dart';
import 'package:hoomi_app/features/admin/models/admin_models.dart';

class MockDio extends Mock implements Dio {}

void main() {
  late MockDio mockDio;
  late AdminRepository repository;

  setUp(() {
    mockDio = MockDio();
    repository = AdminRepository(mockDio);
  });

  group('AdminRepository — Phase 27 methods', () {
    test(
      'REPO27-01: fetchTiers() returns tiers from the canonical admin endpoint',
      () async {
        when(
          () => mockDio.get<dynamic>(
            '/api/v1/admin/subscription/tiers',
            cancelToken: any(named: 'cancelToken'),
          ),
        ).thenAnswer(
          (_) async => Response(
            // Backend repo.SubscriptionTierOut, as a plain list.
            data: [
              {
                'id': 't1',
                'name': 'Pro',
                'slug': 'pro',
                'description': '',
                'sortOrder': 1,
                'isDefault': false,
                'isTrial': false,
                'isActive': true,
                'maxCollections': 3,
                'storageLimitMb': 0,
                'allowedModules': null,
                'priceDisplay': '',
                'stripeLink': '',
                'stripePriceIds': null,
                'priceCents': 999,
                'currency': 'usd',
                'createdAt': '2026-01-01T00:00:00Z',
                'updatedAt': '2026-01-01T00:00:00Z',
              },
            ],
            statusCode: 200,
            requestOptions: RequestOptions(path: ''),
          ),
        );

        final result = await repository.fetchTiers();
        expect(result, isA<List<AdminSubscriptionTier>>());
        expect(result.first.id, 't1');
        expect(result.first.priceCents, 999);
        expect(result.first.maxCollections, 3);
        expect(result.first.billingInterval, isNull);
      },
    );

    test(
      'REPO27-02: fetchCollections() returns List<AdminCollection> from GET /api/v1/admin/collections',
      () async {
        when(
          () => mockDio.get<dynamic>('/api/v1/admin/collections'),
        ).thenAnswer(
          (_) async => Response(
            data: [
              {
                'id': 'c1',
                'name': 'My Home',
                // Go encodes a collection without owners as null.
                'owners': null,
                'memberCount': 42,
                'require2fa': true,
                'currency': 'usd',
                'createdAt': '2026-01-01T00:00:00Z',
              },
            ],
            statusCode: 200,
            requestOptions: RequestOptions(path: ''),
          ),
        );

        final result = await repository.fetchCollections();
        expect(result, isA<List<AdminCollection>>());
        expect(result.first.id, 'c1');
        expect(result.first.owners, isEmpty);
        expect(result.first.require2fa, isTrue);
      },
    );

    test(
      'REPO27-03: fetchBranding() returns BrandingSettings from GET /api/v1/branding',
      () async {
        when(
          () => mockDio.get<Map<String, dynamic>>('/api/v1/branding'),
        ).thenAnswer(
          (_) async => Response(
            data: {
              'appName': 'Hoomi',
              'supportUrl': 'https://support.hoomi.app',
              'privacyUrl': 'https://hoomi.app/privacy',
              'logoUrl': null,
            },
            statusCode: 200,
            requestOptions: RequestOptions(path: ''),
          ),
        );

        final result = await repository.fetchBranding();
        expect(result, isA<BrandingSettings>());
        expect(result.appName, 'Hoomi');
      },
    );
  });
}
