import 'package:dio/dio.dart';

/// Dio interceptor that injects the `X-Tenant` header on every request
/// when an active group ID has been selected by the user. The backend's
/// `mwTenant` reads only `X-Tenant` (or `?tenant=`); without it every request
/// is scoped to the user's default group.
///
/// The [readGroupId] callback is called per-request (not watched) to avoid
/// causing Dio to rebuild on every group state change.
///
/// A request with `extra[skipTenantKey] == true` is sent without the header,
/// so the backend falls back to the user's default group. Used when the
/// active group is known to be unusable (e.g. the user was removed from it).
class GroupHeaderInterceptor extends Interceptor {
  GroupHeaderInterceptor({required this.readGroupId});

  /// `RequestOptions.extra` key that opts a request out of `X-Tenant`.
  static const skipTenantKey = 'skipTenantHeader';

  final String? Function() readGroupId;

  @override
  void onRequest(RequestOptions options, RequestInterceptorHandler handler) {
    if (options.extra[skipTenantKey] == true) {
      options.headers.remove('X-Tenant');
      handler.next(options);
      return;
    }
    final groupId = readGroupId();
    if (groupId != null) {
      options.headers['X-Tenant'] = groupId;
    }
    handler.next(options);
  }
}
