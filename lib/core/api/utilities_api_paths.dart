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
  static String contract(String contractId) =>
      '/api/v1/utilities/contracts/$contractId';

  /// List / create prepayments for a contract.
  static String prepayments(String contractId) =>
      '/api/v1/utilities/contracts/$contractId/prepayments';

  /// GET / PUT / DELETE a single prepayment.
  static String prepayment(String id) =>
      '/api/v1/utilities/prepayments/$id';

  /// List / create payments for a contract.
  static String payments(String contractId) =>
      '/api/v1/utilities/contracts/$contractId/payments';

  /// GET / PUT / DELETE a single payment.
  static String payment(String id) => '/api/v1/utilities/payments/$id';

  /// List / create readings for a meter.
  static String readings(String meterId) =>
      '/api/v1/utilities/meters/$meterId/readings';

  /// GET / PATCH / DELETE a single reading.
  static String reading(String meterId, String readingId) =>
      '/api/v1/utilities/meters/$meterId/readings/$readingId';

  /// List / create devices for a meter.
  static String devices(String meterId) =>
      '/api/v1/utilities/meters/$meterId/devices';

  /// GET / PUT / DELETE a single device.
  static String device(String deviceId) =>
      '/api/v1/utilities/devices/$deviceId';

  /// CSV export of a meter's readings.
  static String readingsCsv(String meterId) =>
      '/api/v1/utilities/meters/$meterId/readings/csv';

  /// CSV import of readings for a meter.
  static String readingsImport(String meterId) =>
      '/api/v1/utilities/meters/$meterId/readings/import';

  /// Meter stats projection.
  static String meterStats(String meterId) =>
      '/api/v1/utilities/meters/$meterId/stats';

  /// X-API-Key Home Assistant ingest endpoint.
  static const String ingest = '/api/v1/utilities/ingest';
}