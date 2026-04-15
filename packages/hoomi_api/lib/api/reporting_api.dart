//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of openapi.api;


class ReportingApi {
  ReportingApi([ApiClient? apiClient]) : apiClient = apiClient ?? defaultApiClient;

  final ApiClient apiClient;

  /// Export Bill of Materials
  ///
  /// Note: This method returns the HTTP [Response].
  Future<Response> v1ReportingBillOfMaterialsGetWithHttpInfo() async {
    // ignore: prefer_const_declarations
    final path = r'/v1/reporting/bill-of-materials';

    // ignore: prefer_final_locals
    Object? postBody;

    final queryParams = <QueryParam>[];
    final headerParams = <String, String>{};
    final formParams = <String, String>{};

    const contentTypes = <String>[];


    return apiClient.invokeAPI(
      path,
      'GET',
      queryParams,
      postBody,
      headerParams,
      formParams,
      contentTypes.isEmpty ? null : contentTypes.first,
    );
  }

  /// Export Bill of Materials
  Future<String?> v1ReportingBillOfMaterialsGet() async {
    final response = await v1ReportingBillOfMaterialsGetWithHttpInfo();
    if (response.statusCode >= HttpStatus.badRequest) {
      throw ApiException(response.statusCode, await _decodeBodyBytes(response));
    }
    // When a remote server returns no body with a status of 204, we shall not decode it.
    // At the time of writing this, `dart:convert` will throw an "Unexpected end of input"
    // FormatException when trying to decode an empty string.
    if (response.body.isNotEmpty && response.statusCode != HttpStatus.noContent) {
      return await apiClient.deserializeAsync(await _decodeBodyBytes(response), 'String',) as String;
    
    }
    return null;
  }

  /// Generate Insurance Report PDF
  ///
  /// Note: This method returns the HTTP [Response].
  ///
  /// Parameters:
  ///
  /// * [String] locationId:
  ///   Comma-separated location UUIDs to filter by
  ///
  /// * [String] tagId:
  ///   Comma-separated tag UUIDs to filter by
  ///
  /// * [bool] insuredOnly:
  ///   If true, only include insured items
  Future<Response> v1ReportingInsuranceGetWithHttpInfo({ String? locationId, String? tagId, bool? insuredOnly, }) async {
    // ignore: prefer_const_declarations
    final path = r'/v1/reporting/insurance';

    // ignore: prefer_final_locals
    Object? postBody;

    final queryParams = <QueryParam>[];
    final headerParams = <String, String>{};
    final formParams = <String, String>{};

    if (locationId != null) {
      queryParams.addAll(_queryParams('', 'location_id', locationId));
    }
    if (tagId != null) {
      queryParams.addAll(_queryParams('', 'tag_id', tagId));
    }
    if (insuredOnly != null) {
      queryParams.addAll(_queryParams('', 'insured_only', insuredOnly));
    }

    const contentTypes = <String>[];


    return apiClient.invokeAPI(
      path,
      'GET',
      queryParams,
      postBody,
      headerParams,
      formParams,
      contentTypes.isEmpty ? null : contentTypes.first,
    );
  }

  /// Generate Insurance Report PDF
  ///
  /// Parameters:
  ///
  /// * [String] locationId:
  ///   Comma-separated location UUIDs to filter by
  ///
  /// * [String] tagId:
  ///   Comma-separated tag UUIDs to filter by
  ///
  /// * [bool] insuredOnly:
  ///   If true, only include insured items
  Future<String?> v1ReportingInsuranceGet({ String? locationId, String? tagId, bool? insuredOnly, }) async {
    final response = await v1ReportingInsuranceGetWithHttpInfo( locationId: locationId, tagId: tagId, insuredOnly: insuredOnly, );
    if (response.statusCode >= HttpStatus.badRequest) {
      throw ApiException(response.statusCode, await _decodeBodyBytes(response));
    }
    // When a remote server returns no body with a status of 204, we shall not decode it.
    // At the time of writing this, `dart:convert` will throw an "Unexpected end of input"
    // FormatException when trying to decode an empty string.
    if (response.body.isNotEmpty && response.statusCode != HttpStatus.noContent) {
      return await apiClient.deserializeAsync(await _decodeBodyBytes(response), 'String',) as String;
    
    }
    return null;
  }
}
