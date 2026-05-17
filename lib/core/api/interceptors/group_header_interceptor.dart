import 'package:dio/dio.dart';

class GroupHeaderInterceptor extends Interceptor {
  GroupHeaderInterceptor({required this.readGroupId});

  final String? Function() readGroupId;

  @override
  void onRequest(
    RequestOptions options,
    RequestInterceptorHandler handler,
  ) => throw UnimplementedError();
}
