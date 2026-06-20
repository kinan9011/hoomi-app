// Utilities module REST API path constants.
// ignore_for_file: prefer_single_quotes

abstract final class UtilitiesApiPaths {
  /// List / create meters.
  static const String meters = '/api/v1/utilities/meters';

  /// GET / PUT / DELETE a single meter.
  static String meter(String id) => '/api/v1/utilities/meters/$id';
}
