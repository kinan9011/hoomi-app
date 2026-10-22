// Public wardrobe share viewer repository (Wave 6).
//
// Standalone unauthenticated Dio — mirrors
// `features/shared/data/shared_view_repository.dart`. No Authorization or
// X-Tenant header is ever attached (see shares.md: the backend's public
// routes are mounted with zero middleware and expect none).

import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/api/app_exception.dart';
import '../../../core/api/custom_headers.dart';
import '../../../core/api/server_config_provider.dart';
import '../../../core/api/wardrobe_api_paths.dart';
import '../models/wardrobe_transfer_models.dart';

/// HTTP 410 — the share was revoked or its expiry passed. Distinct from
/// [NotFoundException] (400/404: bad or unknown token) so the viewer can
/// show a different message for "this was deliberately taken down" vs.
/// "this link never existed".
class WardrobeShareExpiredException extends AppException {
  const WardrobeShareExpiredException({
    super.message = 'This shared link has expired or was revoked.',
  });
}

class WardrobePublicShareView {
  const WardrobePublicShareView({required this.share, required this.items});

  final WardrobePublicShare share;
  final List<WardrobeRedactedItem> items;
}

class WardrobePublicShareRepository {
  /// [dio] is exposed only so tests can substitute a fake adapter; the
  /// production provider below never passes one, so every real instance
  /// still gets a standalone Dio with no interceptors attached.
  WardrobePublicShareRepository({
    required String baseUrl,
    Map<String, String> customHeaders = const {},
    Dio? dio,
  }) : _dio =
           dio ??
           Dio(
             BaseOptions(
               baseUrl: baseUrl,
               headers: {
                 ...customHeaders,
                 'Accept': 'application/json',
                 'Content-Type': 'application/json',
               },
             ),
           );

  final Dio _dio;

  /// Fetches both `/shares/{token}` (which writes the access-audit row) and
  /// `/shares/{token}/items` — see shares.md: only the first endpoint
  /// audits, so both calls are made even though `/items` alone already
  /// carries a `share` object.
  Future<WardrobePublicShareView> load(
    String token, {
    CancelToken? cancelToken,
  }) async {
    try {
      final results = await Future.wait([
        _dio.get<Map<String, dynamic>>(
          WardrobeApiPaths.publicShare(token),
          cancelToken: cancelToken,
        ),
        _dio.get<Map<String, dynamic>>(
          WardrobeApiPaths.publicShareItems(token),
          cancelToken: cancelToken,
        ),
      ]);
      final share = WardrobePublicShare.fromJson(results[0].data ?? const {});
      final itemsData = results[1].data ?? const {};
      final rawItems = itemsData['items'] as List<dynamic>? ?? const [];
      final items = rawItems
          .map((e) => WardrobeRedactedItem.fromJson(e as Map<String, dynamic>))
          .toList();
      return WardrobePublicShareView(share: share, items: items);
    } on DioException catch (error) {
      if (error.type == DioExceptionType.cancel) rethrow;
      throw _mapPublicError(error);
    }
  }

  AppException _mapPublicError(DioException error) {
    final statusCode = error.response?.statusCode;
    if (statusCode == 410) {
      return const WardrobeShareExpiredException();
    }
    if (statusCode == 400 || statusCode == 404) {
      return const NotFoundException(
        message: 'This shared link was not found.',
      );
    }
    if (error.response == null) {
      return const NetworkException(
        message: 'Unable to connect. Please try again.',
      );
    }
    return const ServerException(
      message: 'Something went wrong. Please try again.',
    );
  }
}

final wardrobePublicShareRepositoryProvider =
    Provider<WardrobePublicShareRepository>((ref) {
      final baseUrl = ref.watch(currentBaseUrlProvider);
      return WardrobePublicShareRepository(
        baseUrl: baseUrl,
        customHeaders: ref.watch(customHeadersProvider),
      );
    });

/// One load per token — the viewer screen watches this directly rather than
/// driving its own controller, since there is nothing to mutate here.
final wardrobePublicShareViewProvider = FutureProvider.autoDispose
    .family<WardrobePublicShareView, String>((ref, token) {
      final cancelToken = CancelToken();
      ref.onDispose(cancelToken.cancel);
      return ref
          .watch(wardrobePublicShareRepositoryProvider)
          .load(token, cancelToken: cancelToken);
    });
