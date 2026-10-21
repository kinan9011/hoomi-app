import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/api/admin_api_paths.dart';
import '../../../core/api/dio_provider.dart';
import 'branding_models.dart';

export 'branding_models.dart';

/// Public instance branding: `GET /api/v1/branding` (no admin rights
/// needed). Shared by the admin branding editor (`AdminRepository`) and the
/// More hub's "Help & tips", so More doesn't depend on the admin feature.
Future<BrandingSettings> fetchPublicBranding(
  Dio dio, {
  CancelToken? cancelToken,
}) async {
  final r = await dio.get<Map<String, dynamic>>(
    AdminApiPaths.branding,
    cancelToken: cancelToken,
  );
  return BrandingSettings.fromJson(r.data ?? {});
}

/// The instance branding for read-only screens (More's help and support
/// links). Errors surface as [AsyncError]; callers hide what needs it.
final publicBrandingProvider = FutureProvider.autoDispose<BrandingSettings>(
  (ref) => fetchPublicBranding(ref.watch(dioProvider)),
);
