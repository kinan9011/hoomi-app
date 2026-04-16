import 'dart:typed_data';
import 'package:dio/dio.dart';
import 'package:http/http.dart' as http;
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hoomi_api/api.dart';
import '../features/settings/data/settings_repository.dart';
import 'dio_provider.dart';

/// A bridge between the `http` package and `dio`.
/// This allows generated clients that use `http.Client` to benefit
/// from Dio's features like interceptors and advanced timeout configuration.
class DioHttpClientAdapter extends http.BaseClient {
  final Dio _dio;

  DioHttpClientAdapter(this._dio);

  @override
  Future<http.StreamedResponse> send(http.BaseRequest request) async {
    try {
      final bodyBytes = await request.finalize().toBytes();
      
      final response = await _dio.request<Uint8List>(
        request.url.toString(),
        data: bodyBytes.isNotEmpty ? bodyBytes : null,
        options: Options(
          method: request.method,
          headers: request.headers,
          responseType: ResponseType.bytes,
          // We let the caller handle status code validation (e.g. ApiClient)
          validateStatus: (status) => true,
          followRedirects: false,
        ),
      );

      final responseHeaders = <String, String>{};
      response.headers.forEach((name, values) {
        responseHeaders[name] = values.join(',');
      });

      return http.StreamedResponse(
        Stream.value(response.data ?? Uint8List(0)),
        response.statusCode ?? 200,
        contentLength: response.data?.length,
        request: request,
        headers: responseHeaders,
        isRedirect: response.statusCode != null &&
            response.statusCode! >= 300 &&
            response.statusCode! < 400,
        reasonPhrase: response.statusMessage,
      );
    } on DioException catch (e) {
      // If Dio throws (e.g. timeout), rethrow as ClientException for http.Client compatibility
      throw http.ClientException(e.message ?? e.toString(), request.url);
    }
  }
}

/// Provider for the generated ApiClient from hoomi_api.
/// It uses a Dio-backed http.Client to benefit from Dio's interceptors.
final hoomiApiProvider = Provider<ApiClient>((ref) {
  final backendUrl = ref.watch(backendUrlProvider);
  final dio = ref.watch(dioProvider);
  
  // Create an ApiClient with the backend URL
  final apiClient = ApiClient(basePath: backendUrl);
  
  // Replace the default http.Client with our Dio-backed adapter
  apiClient.client = DioHttpClientAdapter(dio);
  
  return apiClient;
});
