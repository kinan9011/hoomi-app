import 'package:dio/dio.dart';

enum SourceErrorKind {
  /// Connection refused, timeout, DNS, TLS or blocked by CORS.
  unreachable,

  /// 401 / 403 from the source server.
  unauthorized,

  /// 404: the endpoint is missing (older or different server).
  notFound,

  /// The server answered, but not like Homebox / Spoolman.
  notRecognised,
  other,
}

/// A failure talking to the user's own Homebox / Spoolman server.
class SourceException implements Exception {
  const SourceException(this.kind, [this.detail]);

  factory SourceException.fromDio(DioException e) {
    final code = e.response?.statusCode;
    if (code == 401 || code == 403) {
      return SourceException(SourceErrorKind.unauthorized, '$code');
    }
    if (code == 404) return const SourceException(SourceErrorKind.notFound);
    if (code != null) return SourceException(SourceErrorKind.other, '$code');
    return SourceException(SourceErrorKind.unreachable, e.type.name);
  }

  final SourceErrorKind kind;
  final String? detail;

  @override
  String toString() =>
      'SourceException($kind${detail == null ? '' : ': $detail'})';
}
