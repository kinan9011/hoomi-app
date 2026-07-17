import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/features/locations/ui/widgets/floor_plan_canvas.dart';

void main() {
  group('floorPlanImageUrl', () {
    test('appends access_token query parameter when token is provided', () {
      final url = floorPlanImageUrl(
        baseUrl: 'https://hoomi-backend.kinan.me',
        locationId: 'bcc6e659-7ad5-4df8-a7ef-8a5e08f81fab',
        authToken: 'abc123',
      );

      expect(
        url,
        'https://hoomi-backend.kinan.me/api/v1/locations/bcc6e659-7ad5-4df8-a7ef-8a5e08f81fab/floor-plan/image?access_token=abc123',
      );
    });

    test('omits query string when token is null or empty', () {
      final withoutToken = floorPlanImageUrl(
        baseUrl: 'https://hoomi-backend.kinan.me',
        locationId: 'loc-1',
        authToken: null,
      );
      expect(withoutToken, endsWith('/floor-plan/image'));

      final withEmpty = floorPlanImageUrl(
        baseUrl: 'https://hoomi-backend.kinan.me',
        locationId: 'loc-1',
        authToken: '',
      );
      expect(withEmpty, endsWith('/floor-plan/image'));
    });

    test('preserves base URL path without trailing slash', () {
      final url = floorPlanImageUrl(
        baseUrl: 'https://hoomi-backend.kinan.me/',
        locationId: 'loc-1',
        authToken: 'tok',
      );

      // Uri.parse collapses the trailing slash, but the path stays correct.
      expect(url, contains('/api/v1/locations/loc-1/floor-plan/image'));
      expect(url, contains('access_token=tok'));
    });
  });
}
