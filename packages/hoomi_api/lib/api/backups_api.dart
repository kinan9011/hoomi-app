//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of openapi.api;


class BackupsApi {
  BackupsApi([ApiClient? apiClient]) : apiClient = apiClient ?? defaultApiClient;

  final ApiClient apiClient;

  /// Start a backup export
  ///
  /// Note: This method returns the HTTP [Response].
  ///
  /// Parameters:
  ///
  /// * [Object] body (required):
  ///   Export options
  Future<Response> v1BackupsExportPostWithHttpInfo(Object body,) async {
    // ignore: prefer_const_declarations
    final path = r'/v1/backups/export';

    // ignore: prefer_final_locals
    Object? postBody = body;

    final queryParams = <QueryParam>[];
    final headerParams = <String, String>{};
    final formParams = <String, String>{};

    const contentTypes = <String>['application/json'];


    return apiClient.invokeAPI(
      path,
      'POST',
      queryParams,
      postBody,
      headerParams,
      formParams,
      contentTypes.isEmpty ? null : contentTypes.first,
    );
  }

  /// Start a backup export
  ///
  /// Parameters:
  ///
  /// * [Object] body (required):
  ///   Export options
  Future<V1JobIDResponse?> v1BackupsExportPost(Object body,) async {
    final response = await v1BackupsExportPostWithHttpInfo(body,);
    if (response.statusCode >= HttpStatus.badRequest) {
      throw ApiException(response.statusCode, await _decodeBodyBytes(response));
    }
    // When a remote server returns no body with a status of 204, we shall not decode it.
    // At the time of writing this, `dart:convert` will throw an "Unexpected end of input"
    // FormatException when trying to decode an empty string.
    if (response.body.isNotEmpty && response.statusCode != HttpStatus.noContent) {
      return await apiClient.deserializeAsync(await _decodeBodyBytes(response), 'V1JobIDResponse',) as V1JobIDResponse;
    
    }
    return null;
  }

  /// List backup files
  ///
  /// Note: This method returns the HTTP [Response].
  Future<Response> v1BackupsFilesGetWithHttpInfo() async {
    // ignore: prefer_const_declarations
    final path = r'/v1/backups/files';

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

  /// List backup files
  Future<List<RepoBackupJobOut>?> v1BackupsFilesGet() async {
    final response = await v1BackupsFilesGetWithHttpInfo();
    if (response.statusCode >= HttpStatus.badRequest) {
      throw ApiException(response.statusCode, await _decodeBodyBytes(response));
    }
    // When a remote server returns no body with a status of 204, we shall not decode it.
    // At the time of writing this, `dart:convert` will throw an "Unexpected end of input"
    // FormatException when trying to decode an empty string.
    if (response.body.isNotEmpty && response.statusCode != HttpStatus.noContent) {
      final responseBody = await _decodeBodyBytes(response);
      return (await apiClient.deserializeAsync(responseBody, 'List<RepoBackupJobOut>') as List)
        .cast<RepoBackupJobOut>()
        .toList(growable: false);

    }
    return null;
  }

  /// Delete a backup file
  ///
  /// Note: This method returns the HTTP [Response].
  ///
  /// Parameters:
  ///
  /// * [String] id (required):
  ///   Job ID
  Future<Response> v1BackupsFilesIdDeleteWithHttpInfo(String id,) async {
    // ignore: prefer_const_declarations
    final path = r'/v1/backups/files/{id}'
      .replaceAll('{id}', id);

    // ignore: prefer_final_locals
    Object? postBody;

    final queryParams = <QueryParam>[];
    final headerParams = <String, String>{};
    final formParams = <String, String>{};

    const contentTypes = <String>[];


    return apiClient.invokeAPI(
      path,
      'DELETE',
      queryParams,
      postBody,
      headerParams,
      formParams,
      contentTypes.isEmpty ? null : contentTypes.first,
    );
  }

  /// Delete a backup file
  ///
  /// Parameters:
  ///
  /// * [String] id (required):
  ///   Job ID
  Future<void> v1BackupsFilesIdDelete(String id,) async {
    final response = await v1BackupsFilesIdDeleteWithHttpInfo(id,);
    if (response.statusCode >= HttpStatus.badRequest) {
      throw ApiException(response.statusCode, await _decodeBodyBytes(response));
    }
  }

  /// Download a backup file
  ///
  /// Note: This method returns the HTTP [Response].
  ///
  /// Parameters:
  ///
  /// * [String] id (required):
  ///   Job ID
  Future<Response> v1BackupsFilesIdGetWithHttpInfo(String id,) async {
    // ignore: prefer_const_declarations
    final path = r'/v1/backups/files/{id}'
      .replaceAll('{id}', id);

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

  /// Download a backup file
  ///
  /// Parameters:
  ///
  /// * [String] id (required):
  ///   Job ID
  Future<void> v1BackupsFilesIdGet(String id,) async {
    final response = await v1BackupsFilesIdGetWithHttpInfo(id,);
    if (response.statusCode >= HttpStatus.badRequest) {
      throw ApiException(response.statusCode, await _decodeBodyBytes(response));
    }
  }

  /// Start a backup import
  ///
  /// Note: This method returns the HTTP [Response].
  ///
  /// Parameters:
  ///
  /// * [MultipartFile] file (required):
  ///   Backup ZIP archive
  ///
  /// * [String] strategy (required):
  ///   Import strategy
  ///
  /// * [String] modules:
  ///   JSON array of module IDs
  Future<Response> v1BackupsImportPostWithHttpInfo(MultipartFile file, String strategy, { String? modules, }) async {
    // ignore: prefer_const_declarations
    final path = r'/v1/backups/import';

    // ignore: prefer_final_locals
    Object? postBody;

    final queryParams = <QueryParam>[];
    final headerParams = <String, String>{};
    final formParams = <String, String>{};

    const contentTypes = <String>['multipart/form-data'];

    bool hasFields = false;
    final mp = MultipartRequest('POST', Uri.parse(path));
    if (file != null) {
      hasFields = true;
      mp.fields[r'file'] = file.field;
      mp.files.add(file);
    }
    if (strategy != null) {
      hasFields = true;
      mp.fields[r'strategy'] = parameterToString(strategy);
    }
    if (modules != null) {
      hasFields = true;
      mp.fields[r'modules'] = parameterToString(modules);
    }
    if (hasFields) {
      postBody = mp;
    }

    return apiClient.invokeAPI(
      path,
      'POST',
      queryParams,
      postBody,
      headerParams,
      formParams,
      contentTypes.isEmpty ? null : contentTypes.first,
    );
  }

  /// Start a backup import
  ///
  /// Parameters:
  ///
  /// * [MultipartFile] file (required):
  ///   Backup ZIP archive
  ///
  /// * [String] strategy (required):
  ///   Import strategy
  ///
  /// * [String] modules:
  ///   JSON array of module IDs
  Future<V1JobIDResponse?> v1BackupsImportPost(MultipartFile file, String strategy, { String? modules, }) async {
    final response = await v1BackupsImportPostWithHttpInfo(file, strategy,  modules: modules, );
    if (response.statusCode >= HttpStatus.badRequest) {
      throw ApiException(response.statusCode, await _decodeBodyBytes(response));
    }
    // When a remote server returns no body with a status of 204, we shall not decode it.
    // At the time of writing this, `dart:convert` will throw an "Unexpected end of input"
    // FormatException when trying to decode an empty string.
    if (response.body.isNotEmpty && response.statusCode != HttpStatus.noContent) {
      return await apiClient.deserializeAsync(await _decodeBodyBytes(response), 'V1JobIDResponse',) as V1JobIDResponse;
    
    }
    return null;
  }

  /// List backup jobs
  ///
  /// Note: This method returns the HTTP [Response].
  Future<Response> v1BackupsJobsGetWithHttpInfo() async {
    // ignore: prefer_const_declarations
    final path = r'/v1/backups/jobs';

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

  /// List backup jobs
  Future<List<RepoBackupJobOut>?> v1BackupsJobsGet() async {
    final response = await v1BackupsJobsGetWithHttpInfo();
    if (response.statusCode >= HttpStatus.badRequest) {
      throw ApiException(response.statusCode, await _decodeBodyBytes(response));
    }
    // When a remote server returns no body with a status of 204, we shall not decode it.
    // At the time of writing this, `dart:convert` will throw an "Unexpected end of input"
    // FormatException when trying to decode an empty string.
    if (response.body.isNotEmpty && response.statusCode != HttpStatus.noContent) {
      final responseBody = await _decodeBodyBytes(response);
      return (await apiClient.deserializeAsync(responseBody, 'List<RepoBackupJobOut>') as List)
        .cast<RepoBackupJobOut>()
        .toList(growable: false);

    }
    return null;
  }

  /// Cancel a backup job
  ///
  /// Note: This method returns the HTTP [Response].
  ///
  /// Parameters:
  ///
  /// * [String] id (required):
  ///   Job ID
  Future<Response> v1BackupsJobsIdCancelPostWithHttpInfo(String id,) async {
    // ignore: prefer_const_declarations
    final path = r'/v1/backups/jobs/{id}/cancel'
      .replaceAll('{id}', id);

    // ignore: prefer_final_locals
    Object? postBody;

    final queryParams = <QueryParam>[];
    final headerParams = <String, String>{};
    final formParams = <String, String>{};

    const contentTypes = <String>[];


    return apiClient.invokeAPI(
      path,
      'POST',
      queryParams,
      postBody,
      headerParams,
      formParams,
      contentTypes.isEmpty ? null : contentTypes.first,
    );
  }

  /// Cancel a backup job
  ///
  /// Parameters:
  ///
  /// * [String] id (required):
  ///   Job ID
  Future<void> v1BackupsJobsIdCancelPost(String id,) async {
    final response = await v1BackupsJobsIdCancelPostWithHttpInfo(id,);
    if (response.statusCode >= HttpStatus.badRequest) {
      throw ApiException(response.statusCode, await _decodeBodyBytes(response));
    }
  }

  /// Get backup job status
  ///
  /// Note: This method returns the HTTP [Response].
  ///
  /// Parameters:
  ///
  /// * [String] id (required):
  ///   Job ID
  Future<Response> v1BackupsJobsIdGetWithHttpInfo(String id,) async {
    // ignore: prefer_const_declarations
    final path = r'/v1/backups/jobs/{id}'
      .replaceAll('{id}', id);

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

  /// Get backup job status
  ///
  /// Parameters:
  ///
  /// * [String] id (required):
  ///   Job ID
  Future<RepoBackupJobOut?> v1BackupsJobsIdGet(String id,) async {
    final response = await v1BackupsJobsIdGetWithHttpInfo(id,);
    if (response.statusCode >= HttpStatus.badRequest) {
      throw ApiException(response.statusCode, await _decodeBodyBytes(response));
    }
    // When a remote server returns no body with a status of 204, we shall not decode it.
    // At the time of writing this, `dart:convert` will throw an "Unexpected end of input"
    // FormatException when trying to decode an empty string.
    if (response.body.isNotEmpty && response.statusCode != HttpStatus.noContent) {
      return await apiClient.deserializeAsync(await _decodeBodyBytes(response), 'RepoBackupJobOut',) as RepoBackupJobOut;
    
    }
    return null;
  }

  /// List available backup modules
  ///
  /// Note: This method returns the HTTP [Response].
  Future<Response> v1BackupsModulesGetWithHttpInfo() async {
    // ignore: prefer_const_declarations
    final path = r'/v1/backups/modules';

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

  /// List available backup modules
  Future<List<String>?> v1BackupsModulesGet() async {
    final response = await v1BackupsModulesGetWithHttpInfo();
    if (response.statusCode >= HttpStatus.badRequest) {
      throw ApiException(response.statusCode, await _decodeBodyBytes(response));
    }
    // When a remote server returns no body with a status of 204, we shall not decode it.
    // At the time of writing this, `dart:convert` will throw an "Unexpected end of input"
    // FormatException when trying to decode an empty string.
    if (response.body.isNotEmpty && response.statusCode != HttpStatus.noContent) {
      final responseBody = await _decodeBodyBytes(response);
      return (await apiClient.deserializeAsync(responseBody, 'List<String>') as List)
        .cast<String>()
        .toList(growable: false);

    }
    return null;
  }

  /// List backup schedules
  ///
  /// Note: This method returns the HTTP [Response].
  Future<Response> v1BackupsSchedulesGetWithHttpInfo() async {
    // ignore: prefer_const_declarations
    final path = r'/v1/backups/schedules';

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

  /// List backup schedules
  Future<List<KernelBackupScheduleOut>?> v1BackupsSchedulesGet() async {
    final response = await v1BackupsSchedulesGetWithHttpInfo();
    if (response.statusCode >= HttpStatus.badRequest) {
      throw ApiException(response.statusCode, await _decodeBodyBytes(response));
    }
    // When a remote server returns no body with a status of 204, we shall not decode it.
    // At the time of writing this, `dart:convert` will throw an "Unexpected end of input"
    // FormatException when trying to decode an empty string.
    if (response.body.isNotEmpty && response.statusCode != HttpStatus.noContent) {
      final responseBody = await _decodeBodyBytes(response);
      return (await apiClient.deserializeAsync(responseBody, 'List<KernelBackupScheduleOut>') as List)
        .cast<KernelBackupScheduleOut>()
        .toList(growable: false);

    }
    return null;
  }

  /// Delete backup schedule
  ///
  /// Note: This method returns the HTTP [Response].
  ///
  /// Parameters:
  ///
  /// * [String] id (required):
  ///   Schedule ID
  Future<Response> v1BackupsSchedulesIdDeleteWithHttpInfo(String id,) async {
    // ignore: prefer_const_declarations
    final path = r'/v1/backups/schedules/{id}'
      .replaceAll('{id}', id);

    // ignore: prefer_final_locals
    Object? postBody;

    final queryParams = <QueryParam>[];
    final headerParams = <String, String>{};
    final formParams = <String, String>{};

    const contentTypes = <String>[];


    return apiClient.invokeAPI(
      path,
      'DELETE',
      queryParams,
      postBody,
      headerParams,
      formParams,
      contentTypes.isEmpty ? null : contentTypes.first,
    );
  }

  /// Delete backup schedule
  ///
  /// Parameters:
  ///
  /// * [String] id (required):
  ///   Schedule ID
  Future<void> v1BackupsSchedulesIdDelete(String id,) async {
    final response = await v1BackupsSchedulesIdDeleteWithHttpInfo(id,);
    if (response.statusCode >= HttpStatus.badRequest) {
      throw ApiException(response.statusCode, await _decodeBodyBytes(response));
    }
  }

  /// Get backup schedule
  ///
  /// Note: This method returns the HTTP [Response].
  ///
  /// Parameters:
  ///
  /// * [String] id (required):
  ///   Schedule ID
  Future<Response> v1BackupsSchedulesIdGetWithHttpInfo(String id,) async {
    // ignore: prefer_const_declarations
    final path = r'/v1/backups/schedules/{id}'
      .replaceAll('{id}', id);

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

  /// Get backup schedule
  ///
  /// Parameters:
  ///
  /// * [String] id (required):
  ///   Schedule ID
  Future<KernelBackupScheduleOut?> v1BackupsSchedulesIdGet(String id,) async {
    final response = await v1BackupsSchedulesIdGetWithHttpInfo(id,);
    if (response.statusCode >= HttpStatus.badRequest) {
      throw ApiException(response.statusCode, await _decodeBodyBytes(response));
    }
    // When a remote server returns no body with a status of 204, we shall not decode it.
    // At the time of writing this, `dart:convert` will throw an "Unexpected end of input"
    // FormatException when trying to decode an empty string.
    if (response.body.isNotEmpty && response.statusCode != HttpStatus.noContent) {
      return await apiClient.deserializeAsync(await _decodeBodyBytes(response), 'KernelBackupScheduleOut',) as KernelBackupScheduleOut;
    
    }
    return null;
  }

  /// Update backup schedule
  ///
  /// Note: This method returns the HTTP [Response].
  ///
  /// Parameters:
  ///
  /// * [String] id (required):
  ///   Schedule ID
  ///
  /// * [KernelBackupScheduleInput] kernelBackupScheduleInput (required):
  ///   Schedule input
  Future<Response> v1BackupsSchedulesIdPutWithHttpInfo(String id, KernelBackupScheduleInput kernelBackupScheduleInput,) async {
    // ignore: prefer_const_declarations
    final path = r'/v1/backups/schedules/{id}'
      .replaceAll('{id}', id);

    // ignore: prefer_final_locals
    Object? postBody = kernelBackupScheduleInput;

    final queryParams = <QueryParam>[];
    final headerParams = <String, String>{};
    final formParams = <String, String>{};

    const contentTypes = <String>['application/json'];


    return apiClient.invokeAPI(
      path,
      'PUT',
      queryParams,
      postBody,
      headerParams,
      formParams,
      contentTypes.isEmpty ? null : contentTypes.first,
    );
  }

  /// Update backup schedule
  ///
  /// Parameters:
  ///
  /// * [String] id (required):
  ///   Schedule ID
  ///
  /// * [KernelBackupScheduleInput] kernelBackupScheduleInput (required):
  ///   Schedule input
  Future<KernelBackupScheduleOut?> v1BackupsSchedulesIdPut(String id, KernelBackupScheduleInput kernelBackupScheduleInput,) async {
    final response = await v1BackupsSchedulesIdPutWithHttpInfo(id, kernelBackupScheduleInput,);
    if (response.statusCode >= HttpStatus.badRequest) {
      throw ApiException(response.statusCode, await _decodeBodyBytes(response));
    }
    // When a remote server returns no body with a status of 204, we shall not decode it.
    // At the time of writing this, `dart:convert` will throw an "Unexpected end of input"
    // FormatException when trying to decode an empty string.
    if (response.body.isNotEmpty && response.statusCode != HttpStatus.noContent) {
      return await apiClient.deserializeAsync(await _decodeBodyBytes(response), 'KernelBackupScheduleOut',) as KernelBackupScheduleOut;
    
    }
    return null;
  }

  /// Test schedule destinations
  ///
  /// Note: This method returns the HTTP [Response].
  ///
  /// Parameters:
  ///
  /// * [String] id (required):
  ///   Schedule ID
  Future<Response> v1BackupsSchedulesIdTestDestinationsPostWithHttpInfo(String id,) async {
    // ignore: prefer_const_declarations
    final path = r'/v1/backups/schedules/{id}/test-destinations'
      .replaceAll('{id}', id);

    // ignore: prefer_final_locals
    Object? postBody;

    final queryParams = <QueryParam>[];
    final headerParams = <String, String>{};
    final formParams = <String, String>{};

    const contentTypes = <String>[];


    return apiClient.invokeAPI(
      path,
      'POST',
      queryParams,
      postBody,
      headerParams,
      formParams,
      contentTypes.isEmpty ? null : contentTypes.first,
    );
  }

  /// Test schedule destinations
  ///
  /// Parameters:
  ///
  /// * [String] id (required):
  ///   Schedule ID
  Future<Map<String, String>?> v1BackupsSchedulesIdTestDestinationsPost(String id,) async {
    final response = await v1BackupsSchedulesIdTestDestinationsPostWithHttpInfo(id,);
    if (response.statusCode >= HttpStatus.badRequest) {
      throw ApiException(response.statusCode, await _decodeBodyBytes(response));
    }
    // When a remote server returns no body with a status of 204, we shall not decode it.
    // At the time of writing this, `dart:convert` will throw an "Unexpected end of input"
    // FormatException when trying to decode an empty string.
    if (response.body.isNotEmpty && response.statusCode != HttpStatus.noContent) {
      return Map<String, String>.from(await apiClient.deserializeAsync(await _decodeBodyBytes(response), 'Map<String, String>'),);

    }
    return null;
  }

  /// Create backup schedule
  ///
  /// Note: This method returns the HTTP [Response].
  ///
  /// Parameters:
  ///
  /// * [KernelBackupScheduleInput] kernelBackupScheduleInput (required):
  ///   Schedule input
  Future<Response> v1BackupsSchedulesPostWithHttpInfo(KernelBackupScheduleInput kernelBackupScheduleInput,) async {
    // ignore: prefer_const_declarations
    final path = r'/v1/backups/schedules';

    // ignore: prefer_final_locals
    Object? postBody = kernelBackupScheduleInput;

    final queryParams = <QueryParam>[];
    final headerParams = <String, String>{};
    final formParams = <String, String>{};

    const contentTypes = <String>['application/json'];


    return apiClient.invokeAPI(
      path,
      'POST',
      queryParams,
      postBody,
      headerParams,
      formParams,
      contentTypes.isEmpty ? null : contentTypes.first,
    );
  }

  /// Create backup schedule
  ///
  /// Parameters:
  ///
  /// * [KernelBackupScheduleInput] kernelBackupScheduleInput (required):
  ///   Schedule input
  Future<KernelBackupScheduleOut?> v1BackupsSchedulesPost(KernelBackupScheduleInput kernelBackupScheduleInput,) async {
    final response = await v1BackupsSchedulesPostWithHttpInfo(kernelBackupScheduleInput,);
    if (response.statusCode >= HttpStatus.badRequest) {
      throw ApiException(response.statusCode, await _decodeBodyBytes(response));
    }
    // When a remote server returns no body with a status of 204, we shall not decode it.
    // At the time of writing this, `dart:convert` will throw an "Unexpected end of input"
    // FormatException when trying to decode an empty string.
    if (response.body.isNotEmpty && response.statusCode != HttpStatus.noContent) {
      return await apiClient.deserializeAsync(await _decodeBodyBytes(response), 'KernelBackupScheduleOut',) as KernelBackupScheduleOut;
    
    }
    return null;
  }

  /// Get backup settings (deprecated)
  ///
  /// Note: This method returns the HTTP [Response].
  Future<Response> v1BackupsSettingsGetWithHttpInfo() async {
    // ignore: prefer_const_declarations
    final path = r'/v1/backups/settings';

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

  /// Get backup settings (deprecated)
  Future<void> v1BackupsSettingsGet() async {
    final response = await v1BackupsSettingsGetWithHttpInfo();
    if (response.statusCode >= HttpStatus.badRequest) {
      throw ApiException(response.statusCode, await _decodeBodyBytes(response));
    }
  }

  /// Update backup settings (deprecated)
  ///
  /// Note: This method returns the HTTP [Response].
  Future<Response> v1BackupsSettingsPutWithHttpInfo() async {
    // ignore: prefer_const_declarations
    final path = r'/v1/backups/settings';

    // ignore: prefer_final_locals
    Object? postBody;

    final queryParams = <QueryParam>[];
    final headerParams = <String, String>{};
    final formParams = <String, String>{};

    const contentTypes = <String>[];


    return apiClient.invokeAPI(
      path,
      'PUT',
      queryParams,
      postBody,
      headerParams,
      formParams,
      contentTypes.isEmpty ? null : contentTypes.first,
    );
  }

  /// Update backup settings (deprecated)
  Future<void> v1BackupsSettingsPut() async {
    final response = await v1BackupsSettingsPutWithHttpInfo();
    if (response.statusCode >= HttpStatus.badRequest) {
      throw ApiException(response.statusCode, await _decodeBodyBytes(response));
    }
  }

  /// Validate a backup archive
  ///
  /// Note: This method returns the HTTP [Response].
  ///
  /// Parameters:
  ///
  /// * [MultipartFile] file (required):
  ///   Backup ZIP archive
  Future<Response> v1BackupsValidatePostWithHttpInfo(MultipartFile file,) async {
    // ignore: prefer_const_declarations
    final path = r'/v1/backups/validate';

    // ignore: prefer_final_locals
    Object? postBody;

    final queryParams = <QueryParam>[];
    final headerParams = <String, String>{};
    final formParams = <String, String>{};

    const contentTypes = <String>['multipart/form-data'];

    bool hasFields = false;
    final mp = MultipartRequest('POST', Uri.parse(path));
    if (file != null) {
      hasFields = true;
      mp.fields[r'file'] = file.field;
      mp.files.add(file);
    }
    if (hasFields) {
      postBody = mp;
    }

    return apiClient.invokeAPI(
      path,
      'POST',
      queryParams,
      postBody,
      headerParams,
      formParams,
      contentTypes.isEmpty ? null : contentTypes.first,
    );
  }

  /// Validate a backup archive
  ///
  /// Parameters:
  ///
  /// * [MultipartFile] file (required):
  ///   Backup ZIP archive
  Future<KernelBackupManifest?> v1BackupsValidatePost(MultipartFile file,) async {
    final response = await v1BackupsValidatePostWithHttpInfo(file,);
    if (response.statusCode >= HttpStatus.badRequest) {
      throw ApiException(response.statusCode, await _decodeBodyBytes(response));
    }
    // When a remote server returns no body with a status of 204, we shall not decode it.
    // At the time of writing this, `dart:convert` will throw an "Unexpected end of input"
    // FormatException when trying to decode an empty string.
    if (response.body.isNotEmpty && response.statusCode != HttpStatus.noContent) {
      return await apiClient.deserializeAsync(await _decodeBodyBytes(response), 'KernelBackupManifest',) as KernelBackupManifest;
    
    }
    return null;
  }
}
