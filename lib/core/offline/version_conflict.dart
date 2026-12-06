import 'package:dio/dio.dart';

import '../api/app_exception.dart';

/// A write the server rejected because the entity changed since the version
/// the client based it on (`409 {"code":"version_conflict","current":{…}}`).
class VersionConflict {
  const VersionConflict({this.current});

  /// The server's current copy of the entity; null if the body had none.
  final Map<String, dynamic>? current;

  /// `version` of [current], when present.
  int? get currentVersion {
    final v = current?['version'];
    return v is num ? v.toInt() : null;
  }
}

/// Extracts a [VersionConflict] from [error], or null when [error] is
/// anything else (a duplicate-name 409, a 5xx, a network failure, ...).
///
/// Feature repositories throw the already-mapped [ConflictException];
/// unguarded ones throw the raw [DioException], whose body (or mapped
/// `error`) carries the same data.
VersionConflict? versionConflictOf(Object error) {
  if (error is ConflictException) {
    return error.isVersionConflict
        ? VersionConflict(current: error.current)
        : null;
  }
  if (error is DioException) {
    final inner = error.error;
    if (inner is ConflictException) return versionConflictOf(inner);
    final response = error.response;
    if (response?.statusCode != 409) return null;
    final data = response?.data;
    if (data is! Map || data['code'] != ConflictException.versionConflictCode) {
      return null;
    }
    final current = data['current'];
    return VersionConflict(
      current: current is Map ? Map<String, dynamic>.from(current) : null,
    );
  }
  return null;
}

/// True when [error] is a 404: the entity no longer exists on the server.
bool isEntityGone(Object error) {
  if (error is NotFoundException) return true;
  if (error is DioException) {
    if (error.error is NotFoundException) return true;
    return error.response?.statusCode == 404;
  }
  return false;
}
