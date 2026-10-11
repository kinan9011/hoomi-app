import 'dart:io';

import 'package:path_provider_platform_interface/path_provider_platform_interface.dart';

/// Makes `HoomiNetworkImage`/`CachedNetworkImage` (via `flutter_cache_manager`)
/// resolve fast instead of hanging under `flutter_test`.
///
/// `flutter_test`'s `TestWidgetsFlutterBinding` already fakes every HTTP
/// request with an instant 400 response (see its own printed warning), so no
/// extra HTTP faking is needed. But `flutter_cache_manager` looks up its
/// on-disk cache directory via `path_provider` *before* ever making that
/// request, and that plugin's default `MethodChannelPathProvider` has no
/// native side under `flutter_test` — it hangs forever waiting for a reply
/// that never comes, leaving a pending `Timer` at teardown or making
/// `pumpAndSettle` time out for real.
///
/// Install once per test file:
/// ```dart
/// setUpAll(() => PathProviderPlatform.instance = FakePathProviderPlatform());
/// ```
///
/// Matches the pattern already used for wardrobe's CSV export tests
/// (`wardrobe_home_screen_test.dart`).
class FakePathProviderPlatform extends PathProviderPlatform {
  @override
  Future<String?> getTemporaryPath() async => Directory.systemTemp.path;

  @override
  Future<String?> getApplicationSupportPath() async =>
      Directory.systemTemp.path;

  @override
  Future<String?> getApplicationDocumentsPath() async =>
      Directory.systemTemp.path;

  @override
  Future<String?> getApplicationCachePath() async => Directory.systemTemp.path;

  @override
  Future<String?> getLibraryPath() async => Directory.systemTemp.path;
}
