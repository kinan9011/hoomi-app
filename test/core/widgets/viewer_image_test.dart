import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/core/widgets/image_viewer/viewer_image.dart';

void main() {
  group('resolveNetworkUrl', () {
    test('appends access_token query parameter when token is non-empty', () {
      final image = ViewerImage.url(
        'https://hoomi-backend.kinan.me/api/v1/items/x/attachments/y',
        accessToken: 'jwt-token-abc',
      );

      final resolved = resolveNetworkUrl(image);

      expect(resolved, contains('access_token=jwt-token-abc'));
    });

    test('omits access_token when token is null', () {
      final image = ViewerImage.url(
        'https://hoomi-backend.kinan.me/api/v1/items/x/attachments/y',
      );

      final resolved = resolveNetworkUrl(image);

      expect(resolved, isNot(contains('access_token')));
    });

    test('omits access_token when token is empty string', () {
      final image = ViewerImage.url(
        'https://hoomi-backend.kinan.me/api/v1/items/x/attachments/y',
        accessToken: '',
      );

      final resolved = resolveNetworkUrl(image);

      expect(resolved, isNot(contains('access_token')));
    });

    test('preserves existing query parameters', () {
      final image = ViewerImage.url(
        'https://hoomi-backend.kinan.me/api/v1/items/x/attachments/y?w=800&q=90',
        accessToken: 'tok',
      );

      final resolved = resolveNetworkUrl(image);

      expect(resolved, contains('w=800'));
      expect(resolved, contains('q=90'));
      expect(resolved, contains('access_token=tok'));
    });
  });
}
