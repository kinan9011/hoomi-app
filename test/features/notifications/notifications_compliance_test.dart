import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/core/api/actions_api_paths.dart';
import 'package:hoomi_app/core/api/mcp_api_paths.dart';
import 'package:hoomi_app/core/api/notifications_api_paths.dart';

void main() {
  group('NotificationsApiPaths', () {
    test('notifications list path matches backend spec', () {
      expect(
        NotificationsApiPaths.notifications,
        equals('/api/v1/notifications'),
      );
    });

    test('unread count path matches backend spec', () {
      expect(
        NotificationsApiPaths.unreadCount,
        equals('/api/v1/notifications/unread-count'),
      );
    });

    test('mark all read path matches backend spec', () {
      expect(
        NotificationsApiPaths.markAllRead,
        equals('/api/v1/notifications/mark-all-read'),
      );
    });

    test('single notification detail path matches backend spec', () {
      expect(
        NotificationsApiPaths.notification('abc'),
        equals('/api/v1/notifications/abc'),
      );
    });

    test('preferences path matches backend spec', () {
      expect(
        NotificationsApiPaths.preferences,
        equals('/api/v1/notifications/preferences'),
      );
    });

    test('triggers path matches backend spec', () {
      expect(
        NotificationsApiPaths.triggers,
        equals('/api/v1/notifications/triggers'),
      );
    });

    test('log path matches backend spec', () {
      expect(
        NotificationsApiPaths.log,
        equals('/api/v1/notifications/log'),
      );
    });

    test('log export path matches backend spec', () {
      expect(
        NotificationsApiPaths.logExport,
        equals('/api/v1/notifications/log/export'),
      );
    });

    test('log retry path matches backend spec', () {
      expect(
        NotificationsApiPaths.logRetry,
        equals('/api/v1/notifications/log/retry'),
      );
    });

    test('notification channels path matches backend spec', () {
      expect(
        NotificationsApiPaths.notificationChannels,
        equals('/api/v1/users/self/notification-channels'),
      );
    });
  });

  group('ActionsApiPaths', () {
    test('create-missing-thumbnails path matches backend spec', () {
      expect(
        ActionsApiPaths.createMissingThumbnails,
        equals('/api/v1/actions/create-missing-thumbnails'),
      );
    });

    test('ensure-asset-ids path matches backend spec', () {
      expect(
        ActionsApiPaths.ensureAssetIds,
        equals('/api/v1/actions/ensure-asset-ids'),
      );
    });

    test('ensure-import-refs path matches backend spec', () {
      expect(
        ActionsApiPaths.ensureImportRefs,
        equals('/api/v1/actions/ensure-import-refs'),
      );
    });

    test('set-primary-photos path matches backend spec', () {
      expect(
        ActionsApiPaths.setPrimaryPhotos,
        equals('/api/v1/actions/set-primary-photos'),
      );
    });

    test('wipe-inventory path matches backend spec', () {
      expect(
        ActionsApiPaths.wipeInventory,
        equals('/api/v1/actions/wipe-inventory'),
      );
    });

    test('zero-item-time-fields path matches backend spec', () {
      expect(
        ActionsApiPaths.zeroItemTimeFields,
        equals('/api/v1/actions/zero-item-time-fields'),
      );
    });
  });

  group('McpApiPaths', () {
    test('mcp config path matches backend spec', () {
      expect(
        McpApiPaths.mcpConfig,
        equals('/api/v1/mcp/config'),
      );
    });
  });
}
