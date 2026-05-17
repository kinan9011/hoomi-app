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
      'REPO27-01: fetchTiers() returns List<SubscriptionTier> from GET /api/v1/admin/subscriptions/tiers',
      () async {
        when(
          () => mockDio.get<Map<String, dynamic>>(
            '/api/v1/admin/subscriptions/tiers',
            queryParameters: any(named: 'queryParameters'),
          ),
        ).thenAnswer(
          (_) async => Response(
            data: {
              'items': [
                {
                  'id': 't1',
                  'name': 'Pro',
                  'limits': {'itemLimit': 100},
                  'price': 9.99,
                  'stripeLink': null,
                },
              ],
            },
            statusCode: 200,
            requestOptions: RequestOptions(path: ''),
          ),
        );

        final result = await repository.fetchTiers();
        expect(result, isA<List<AdminSubscriptionTier>>());
        expect(result.first.id, 't1');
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
                'ownerEmail': 'a@test.com',
                'itemCount': 42,
                'createdAt': '2026-01-01T00:00:00.000Z',
              },
            ],
            statusCode: 200,
            requestOptions: RequestOptions(path: ''),
          ),
        );

        final result = await repository.fetchCollections();
        expect(result, isA<List<AdminCollection>>());
        expect(result.first.id, 'c1');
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
