import 'package:dio/dio.dart';

/// Dio interceptor that injects the [X-Group-Id] header on every request
/// when an active group ID has been selected by the user.
///
/// The [readGroupId] callback is called per-request (not watched) to avoid
/// causing Dio to rebuild on every group state change.
class GroupHeaderInterceptor extends Interceptor {
  GroupHeaderInterceptor({required this.readGroupId});

  final String? Function() readGroupId;

  @override
  void onRequest(RequestOptions options, RequestInterceptorHandler handler) {
    final groupId = readGroupId();
    if (groupId != null) {
      options.headers['X-Group-Id'] = groupId;
    }
    handler.next(options);
  }
}
