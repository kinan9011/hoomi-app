// Utilities module REST API path constants.
// ignore_for_file: prefer_single_quotes

abstract final class UtilitiesApiPaths {
  /// List / create meters.
  static const String meters = '/api/v1/utilities/meters';

  /// GET / PUT / DELETE a single meter.
  static String meter(String id) => '/api/v1/utilities/meters/$id';

  /// List / create contracts for a meter.
  static String contracts(String meterId) =>
      '/api/v1/utilities/meters/$meterId/contracts';

  /// GET / PUT / DELETE a single contract.
  static String contract(String meterId, String contractId) =>
      '/api/v1/utilities/meters/$meterId/contracts/$contractId';

  /// List / create readings for a meter.
  static String readings(String meterId) =>
      '/api/v1/utilities/meters/$meterId/readings';

  /// GET / DELETE a single reading.
  static String reading(String meterId, String readingId) =>
      '/api/v1/utilities/meters/$meterId/readings/$readingId';

  /// List / create devices for a meter.
  static String devices(String meterId) =>
      '/api/v1/utilities/meters/$meterId/devices';

  /// GET / PUT / DELETE a single device.
  static String device(String meterId, String deviceId) =>
      '/api/v1/utilities/meters/$meterId/devices/$deviceId';

  static String costEngine(String meterId) =>
      '/api/v1/utilities/meters/$meterId/cost-engine';

  static String meterStats(String meterId) =>
      '/api/v1/utilities/meters/$meterId/stats';

  static String haIngestion(String meterId) =>
      '/api/v1/utilities/meters/$meterId/ha-ingestion';
}
