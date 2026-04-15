//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of openapi.api;

class ApiClient {
  ApiClient({this.basePath = 'https://api.hoomi.app/api', this.authentication,});

  final String basePath;
  final Authentication? authentication;

  var _client = Client();
  final _defaultHeaderMap = <String, String>{};

  /// Returns the current HTTP [Client] instance to use in this class.
  ///
  /// The return value is guaranteed to never be null.
  Client get client => _client;

  /// Requests to use a new HTTP [Client] in this class.
  set client(Client newClient) {
    _client = newClient;
  }

  Map<String, String> get defaultHeaderMap => _defaultHeaderMap;

  void addDefaultHeader(String key, String value) {
     _defaultHeaderMap[key] = value;
  }

  // We don't use a Map<String, String> for queryParams.
  // If collectionFormat is 'multi', a key might appear multiple times.
  Future<Response> invokeAPI(
    String path,
    String method,
    List<QueryParam> queryParams,
    Object? body,
    Map<String, String> headerParams,
    Map<String, String> formParams,
    String? contentType,
  ) async {
    await authentication?.applyToParams(queryParams, headerParams);

    headerParams.addAll(_defaultHeaderMap);
    if (contentType != null) {
      headerParams['Content-Type'] = contentType;
    }

    final urlEncodedQueryParams = queryParams.map((param) => '$param');
    final queryString = urlEncodedQueryParams.isNotEmpty ? '?${urlEncodedQueryParams.join('&')}' : '';
    final uri = Uri.parse('$basePath$path$queryString');

    try {
      // Special case for uploading a single file which isn't a 'multipart/form-data'.
      if (
        body is MultipartFile && (contentType == null ||
        !contentType.toLowerCase().startsWith('multipart/form-data'))
      ) {
        final request = StreamedRequest(method, uri);
        request.headers.addAll(headerParams);
        request.contentLength = body.length;
        body.finalize().listen(
          request.sink.add,
          onDone: request.sink.close,
          // ignore: avoid_types_on_closure_parameters
          onError: (Object error, StackTrace trace) => request.sink.close(),
          cancelOnError: true,
        );
        final response = await _client.send(request);
        return Response.fromStream(response);
      }

      if (body is MultipartRequest) {
        final request = MultipartRequest(method, uri);
        request.fields.addAll(body.fields);
        request.files.addAll(body.files);
        request.headers.addAll(body.headers);
        request.headers.addAll(headerParams);
        final response = await _client.send(request);
        return Response.fromStream(response);
      }

      final msgBody = contentType == 'application/x-www-form-urlencoded'
        ? formParams
        : await serializeAsync(body);
      final nullableHeaderParams = headerParams.isEmpty ? null : headerParams;

      switch(method) {
        case 'POST': return await _client.post(uri, headers: nullableHeaderParams, body: msgBody,);
        case 'PUT': return await _client.put(uri, headers: nullableHeaderParams, body: msgBody,);
        case 'DELETE': return await _client.delete(uri, headers: nullableHeaderParams, body: msgBody,);
        case 'PATCH': return await _client.patch(uri, headers: nullableHeaderParams, body: msgBody,);
        case 'HEAD': return await _client.head(uri, headers: nullableHeaderParams,);
        case 'GET': return await _client.get(uri, headers: nullableHeaderParams,);
      }
    } on SocketException catch (error, trace) {
      throw ApiException.withInner(
        HttpStatus.badRequest,
        'Socket operation failed: $method $path',
        error,
        trace,
      );
    } on TlsException catch (error, trace) {
      throw ApiException.withInner(
        HttpStatus.badRequest,
        'TLS/SSL communication failed: $method $path',
        error,
        trace,
      );
    } on IOException catch (error, trace) {
      throw ApiException.withInner(
        HttpStatus.badRequest,
        'I/O operation failed: $method $path',
        error,
        trace,
      );
    } on ClientException catch (error, trace) {
      throw ApiException.withInner(
        HttpStatus.badRequest,
        'HTTP connection failed: $method $path',
        error,
        trace,
      );
    } on Exception catch (error, trace) {
      throw ApiException.withInner(
        HttpStatus.badRequest,
        'Exception occurred: $method $path',
        error,
        trace,
      );
    }

    throw ApiException(
      HttpStatus.badRequest,
      'Invalid HTTP operation: $method $path',
    );
  }

  Future<dynamic> deserializeAsync(String value, String targetType, {bool growable = false,}) async =>
    // ignore: deprecated_member_use_from_same_package
    deserialize(value, targetType, growable: growable);

  @Deprecated('Scheduled for removal in OpenAPI Generator 6.x. Use deserializeAsync() instead.')
  dynamic deserialize(String value, String targetType, {bool growable = false,}) {
    // Remove all spaces. Necessary for regular expressions as well.
    targetType = targetType.replaceAll(' ', ''); // ignore: parameter_assignments

    // If the expected target type is String, nothing to do...
    return targetType == 'String'
      ? value
      : fromJson(json.decode(value), targetType, growable: growable);
  }

  // ignore: deprecated_member_use_from_same_package
  Future<String> serializeAsync(Object? value) async => serialize(value);

  @Deprecated('Scheduled for removal in OpenAPI Generator 6.x. Use serializeAsync() instead.')
  String serialize(Object? value) => value == null ? '' : json.encode(value);

  /// Returns a native instance of an OpenAPI class matching the [specified type][targetType].
  static dynamic fromJson(dynamic value, String targetType, {bool growable = false,}) {
    try {
      switch (targetType) {
        case 'String':
          return value is String ? value : value.toString();
        case 'int':
          return value is int ? value : int.parse('$value');
        case 'double':
          return value is double ? value : double.parse('$value');
        case 'bool':
          if (value is bool) {
            return value;
          }
          final valueString = '$value'.toLowerCase();
          return valueString == 'true' || valueString == '1';
        case 'DateTime':
          return value is DateTime ? value : DateTime.tryParse(value);
        case 'ActivitylogEventType':
          return ActivitylogEventTypeTypeTransformer().decode(value);
        case 'AttachmentStatus':
          return AttachmentStatusTypeTransformer().decode(value);
        case 'AttachmentType':
          return AttachmentTypeTypeTransformer().decode(value);
        case 'AuthrolesRole':
          return AuthrolesRoleTypeTransformer().decode(value);
        case 'BackupjobMode':
          return BackupjobModeTypeTransformer().decode(value);
        case 'BackupjobSource':
          return BackupjobSourceTypeTransformer().decode(value);
        case 'BackupjobStatus':
          return BackupjobStatusTypeTransformer().decode(value);
        case 'BackupjobStrategy':
          return BackupjobStrategyTypeTransformer().decode(value);
        case 'BackupjobType':
          return BackupjobTypeTypeTransformer().decode(value);
        case 'BackupscheduleFrequency':
          return BackupscheduleFrequencyTypeTransformer().decode(value);
        case 'ConditionentryCondition':
          return ConditionentryConditionTypeTransformer().decode(value);
        case 'CurrenciesCurrency':
          return CurrenciesCurrency.fromJson(value);
        case 'EntActivityLog':
          return EntActivityLog.fromJson(value);
        case 'EntActivityLogEdges':
          return EntActivityLogEdges.fromJson(value);
        case 'EntApiKey':
          return EntApiKey.fromJson(value);
        case 'EntApiKeyEdges':
          return EntApiKeyEdges.fromJson(value);
        case 'EntAttachment':
          return EntAttachment.fromJson(value);
        case 'EntAttachmentEdges':
          return EntAttachmentEdges.fromJson(value);
        case 'EntAuthRoles':
          return EntAuthRoles.fromJson(value);
        case 'EntAuthRolesEdges':
          return EntAuthRolesEdges.fromJson(value);
        case 'EntAuthTokens':
          return EntAuthTokens.fromJson(value);
        case 'EntAuthTokensEdges':
          return EntAuthTokensEdges.fromJson(value);
        case 'EntBackupJob':
          return EntBackupJob.fromJson(value);
        case 'EntBackupJobEdges':
          return EntBackupJobEdges.fromJson(value);
        case 'EntBackupSchedule':
          return EntBackupSchedule.fromJson(value);
        case 'EntBackupScheduleEdges':
          return EntBackupScheduleEdges.fromJson(value);
        case 'EntConditionEntry':
          return EntConditionEntry.fromJson(value);
        case 'EntConditionEntryEdges':
          return EntConditionEntryEdges.fromJson(value);
        case 'EntFloorPlan':
          return EntFloorPlan.fromJson(value);
        case 'EntFloorPlanEdges':
          return EntFloorPlanEdges.fromJson(value);
        case 'EntFoodAuditLog':
          return EntFoodAuditLog.fromJson(value);
        case 'EntFoodAuditLogEdges':
          return EntFoodAuditLogEdges.fromJson(value);
        case 'EntFoodCategory':
          return EntFoodCategory.fromJson(value);
        case 'EntFoodCategoryEdges':
          return EntFoodCategoryEdges.fromJson(value);
        case 'EntFoodItem':
          return EntFoodItem.fromJson(value);
        case 'EntFoodItemEdges':
          return EntFoodItemEdges.fromJson(value);
        case 'EntFoodPriceHistory':
          return EntFoodPriceHistory.fromJson(value);
        case 'EntFoodPriceHistoryEdges':
          return EntFoodPriceHistoryEdges.fromJson(value);
        case 'EntGroup':
          return EntGroup.fromJson(value);
        case 'EntGroupEdges':
          return EntGroupEdges.fromJson(value);
        case 'EntGroupInvitationToken':
          return EntGroupInvitationToken.fromJson(value);
        case 'EntGroupInvitationTokenEdges':
          return EntGroupInvitationTokenEdges.fromJson(value);
        case 'EntGroupMember':
          return EntGroupMember.fromJson(value);
        case 'EntGroupMemberEdges':
          return EntGroupMemberEdges.fromJson(value);
        case 'EntGroupModule':
          return EntGroupModule.fromJson(value);
        case 'EntGroupModuleEdges':
          return EntGroupModuleEdges.fromJson(value);
        case 'EntItem':
          return EntItem.fromJson(value);
        case 'EntItemEdges':
          return EntItemEdges.fromJson(value);
        case 'EntItemField':
          return EntItemField.fromJson(value);
        case 'EntItemFieldEdges':
          return EntItemFieldEdges.fromJson(value);
        case 'EntItemShare':
          return EntItemShare.fromJson(value);
        case 'EntItemShareEdges':
          return EntItemShareEdges.fromJson(value);
        case 'EntItemTemplate':
          return EntItemTemplate.fromJson(value);
        case 'EntItemTemplateEdges':
          return EntItemTemplateEdges.fromJson(value);
        case 'EntLendingRecord':
          return EntLendingRecord.fromJson(value);
        case 'EntLendingRecordEdges':
          return EntLendingRecordEdges.fromJson(value);
        case 'EntLocation':
          return EntLocation.fromJson(value);
        case 'EntLocationEdges':
          return EntLocationEdges.fromJson(value);
        case 'EntMaintenanceEntry':
          return EntMaintenanceEntry.fromJson(value);
        case 'EntMaintenanceEntryEdges':
          return EntMaintenanceEntryEdges.fromJson(value);
        case 'EntNotificationPreference':
          return EntNotificationPreference.fromJson(value);
        case 'EntNotificationPreferenceEdges':
          return EntNotificationPreferenceEdges.fromJson(value);
        case 'EntNotificationTrigger':
          return EntNotificationTrigger.fromJson(value);
        case 'EntNotificationTriggerEdges':
          return EntNotificationTriggerEdges.fromJson(value);
        case 'EntNotifier':
          return EntNotifier.fromJson(value);
        case 'EntNotifierEdges':
          return EntNotifierEdges.fromJson(value);
        case 'EntPantryTag':
          return EntPantryTag.fromJson(value);
        case 'EntPantryTagEdges':
          return EntPantryTagEdges.fromJson(value);
        case 'EntRecipe':
          return EntRecipe.fromJson(value);
        case 'EntRecipeEdges':
          return EntRecipeEdges.fromJson(value);
        case 'EntRecipeIngredient':
          return EntRecipeIngredient.fromJson(value);
        case 'EntRecipeIngredientEdges':
          return EntRecipeIngredientEdges.fromJson(value);
        case 'EntRecipePhoto':
          return EntRecipePhoto.fromJson(value);
        case 'EntRecipePhotoEdges':
          return EntRecipePhotoEdges.fromJson(value);
        case 'EntRecipeStep':
          return EntRecipeStep.fromJson(value);
        case 'EntRecipeStepEdges':
          return EntRecipeStepEdges.fromJson(value);
        case 'EntRole':
          return EntRole.fromJson(value);
        case 'EntRoleEdges':
          return EntRoleEdges.fromJson(value);
        case 'EntShoppingItem':
          return EntShoppingItem.fromJson(value);
        case 'EntShoppingItemEdges':
          return EntShoppingItemEdges.fromJson(value);
        case 'EntShoppingList':
          return EntShoppingList.fromJson(value);
        case 'EntShoppingListEdges':
          return EntShoppingListEdges.fromJson(value);
        case 'EntShoppingPriceHistory':
          return EntShoppingPriceHistory.fromJson(value);
        case 'EntShoppingPriceHistoryEdges':
          return EntShoppingPriceHistoryEdges.fromJson(value);
        case 'EntStore':
          return EntStore.fromJson(value);
        case 'EntStoreEdges':
          return EntStoreEdges.fromJson(value);
        case 'EntSubscriptionTier':
          return EntSubscriptionTier.fromJson(value);
        case 'EntSubscriptionTierEdges':
          return EntSubscriptionTierEdges.fromJson(value);
        case 'EntSuppliesAuditLog':
          return EntSuppliesAuditLog.fromJson(value);
        case 'EntSuppliesAuditLogEdges':
          return EntSuppliesAuditLogEdges.fromJson(value);
        case 'EntSuppliesItem':
          return EntSuppliesItem.fromJson(value);
        case 'EntSuppliesItemEdges':
          return EntSuppliesItemEdges.fromJson(value);
        case 'EntTag':
          return EntTag.fromJson(value);
        case 'EntTagEdges':
          return EntTagEdges.fromJson(value);
        case 'EntTemplateField':
          return EntTemplateField.fromJson(value);
        case 'EntTemplateFieldEdges':
          return EntTemplateFieldEdges.fromJson(value);
        case 'EntUnblockRequest':
          return EntUnblockRequest.fromJson(value);
        case 'EntUnblockRequestEdges':
          return EntUnblockRequestEdges.fromJson(value);
        case 'EntUsageRecord':
          return EntUsageRecord.fromJson(value);
        case 'EntUsageRecordEdges':
          return EntUsageRecordEdges.fromJson(value);
        case 'EntUser':
          return EntUser.fromJson(value);
        case 'EntUserAuthLink':
          return EntUserAuthLink.fromJson(value);
        case 'EntUserAuthLinkEdges':
          return EntUserAuthLinkEdges.fromJson(value);
        case 'EntUserEdges':
          return EntUserEdges.fromJson(value);
        case 'EntUserNotification':
          return EntUserNotification.fromJson(value);
        case 'EntUserNotificationEdges':
          return EntUserNotificationEdges.fromJson(value);
        case 'EntUserRecoveryCode':
          return EntUserRecoveryCode.fromJson(value);
        case 'EntUserRecoveryCodeEdges':
          return EntUserRecoveryCodeEdges.fromJson(value);
        case 'EntUserSubscription':
          return EntUserSubscription.fromJson(value);
        case 'EntUserSubscriptionEdges':
          return EntUserSubscriptionEdges.fromJson(value);
        case 'EntUserTOTP':
          return EntUserTOTP.fromJson(value);
        case 'EntUserTOTPEdges':
          return EntUserTOTPEdges.fromJson(value);
        case 'EntUserWebauthnCredential':
          return EntUserWebauthnCredential.fromJson(value);
        case 'EntUserWebauthnCredentialEdges':
          return EntUserWebauthnCredentialEdges.fromJson(value);
        case 'FoodauditlogAction':
          return FoodauditlogActionTypeTransformer().decode(value);
        case 'FooditemUnit':
          return FooditemUnitTypeTransformer().decode(value);
        case 'GroupStatus':
          return GroupStatusTypeTransformer().decode(value);
        case 'GroupmoduleStatus':
          return GroupmoduleStatusTypeTransformer().decode(value);
        case 'ItemCondition':
          return ItemConditionTypeTransformer().decode(value);
        case 'ItemItemType':
          return ItemItemTypeTypeTransformer().decode(value);
        case 'ItemfieldType':
          return ItemfieldTypeTypeTransformer().decode(value);
        case 'KernelBackupManifest':
          return KernelBackupManifest.fromJson(value);
        case 'KernelBackupScheduleInput':
          return KernelBackupScheduleInput.fromJson(value);
        case 'KernelBackupScheduleOut':
          return KernelBackupScheduleOut.fromJson(value);
        case 'RecipeingredientUnit':
          return RecipeingredientUnitTypeTransformer().decode(value);
        case 'RepoActivityLogOut':
          return RepoActivityLogOut.fromJson(value);
        case 'RepoApiKeyCreateResult':
          return RepoApiKeyCreateResult.fromJson(value);
        case 'RepoApiKeyOut':
          return RepoApiKeyOut.fromJson(value);
        case 'RepoAuthLinkOut':
          return RepoAuthLinkOut.fromJson(value);
        case 'RepoAuthProviderCreate':
          return RepoAuthProviderCreate.fromJson(value);
        case 'RepoAuthProviderOut':
          return RepoAuthProviderOut.fromJson(value);
        case 'RepoBackupJobOut':
          return RepoBackupJobOut.fromJson(value);
        case 'RepoBarcodeProduct':
          return RepoBarcodeProduct.fromJson(value);
        case 'RepoConsumeRequest':
          return RepoConsumeRequest.fromJson(value);
        case 'RepoDuplicateOptions':
          return RepoDuplicateOptions.fromJson(value);
        case 'RepoFloorPlanOut':
          return RepoFloorPlanOut.fromJson(value);
        case 'RepoFoodCategoryCreate':
          return RepoFoodCategoryCreate.fromJson(value);
        case 'RepoFoodCategoryOut':
          return RepoFoodCategoryOut.fromJson(value);
        case 'RepoFoodCategoryUpdate':
          return RepoFoodCategoryUpdate.fromJson(value);
        case 'RepoFoodItemCreate':
          return RepoFoodItemCreate.fromJson(value);
        case 'RepoFoodItemOut':
          return RepoFoodItemOut.fromJson(value);
        case 'RepoFoodItemPaginatedResult':
          return RepoFoodItemPaginatedResult.fromJson(value);
        case 'RepoFoodItemSummary':
          return RepoFoodItemSummary.fromJson(value);
        case 'RepoFoodItemUpdate':
          return RepoFoodItemUpdate.fromJson(value);
        case 'RepoFrequencyItem':
          return RepoFrequencyItem.fromJson(value);
        case 'RepoFrequencyResult':
          return RepoFrequencyResult.fromJson(value);
        case 'RepoGroup':
          return RepoGroup.fromJson(value);
        case 'RepoGroupInvitation':
          return RepoGroupInvitation.fromJson(value);
        case 'RepoGroupMemberOut':
          return RepoGroupMemberOut.fromJson(value);
        case 'RepoGroupStatistics':
          return RepoGroupStatistics.fromJson(value);
        case 'RepoGroupStorageInfo':
          return RepoGroupStorageInfo.fromJson(value);
        case 'RepoGroupStorageLimitUpdate':
          return RepoGroupStorageLimitUpdate.fromJson(value);
        case 'RepoGroupUpdate':
          return RepoGroupUpdate.fromJson(value);
        case 'RepoInstanceSettings':
          return RepoInstanceSettings.fromJson(value);
        case 'RepoItemAttachment':
          return RepoItemAttachment.fromJson(value);
        case 'RepoItemAttachmentUpdate':
          return RepoItemAttachmentUpdate.fromJson(value);
        case 'RepoItemCreate':
          return RepoItemCreate.fromJson(value);
        case 'RepoItemField':
          return RepoItemField.fromJson(value);
        case 'RepoItemOut':
          return RepoItemOut.fromJson(value);
        case 'RepoItemOutLocation':
          return RepoItemOutLocation.fromJson(value);
        case 'RepoItemOutParent':
          return RepoItemOutParent.fromJson(value);
        case 'RepoItemPatch':
          return RepoItemPatch.fromJson(value);
        case 'RepoItemPath':
          return RepoItemPath.fromJson(value);
        case 'RepoItemShareCreate':
          return RepoItemShareCreate.fromJson(value);
        case 'RepoItemShareOut':
          return RepoItemShareOut.fromJson(value);
        case 'RepoItemSummary':
          return RepoItemSummary.fromJson(value);
        case 'RepoItemTemplateCreate':
          return RepoItemTemplateCreate.fromJson(value);
        case 'RepoItemTemplateOut':
          return RepoItemTemplateOut.fromJson(value);
        case 'RepoItemTemplateSummary':
          return RepoItemTemplateSummary.fromJson(value);
        case 'RepoItemTemplateUpdate':
          return RepoItemTemplateUpdate.fromJson(value);
        case 'RepoItemType':
          return RepoItemTypeTypeTransformer().decode(value);
        case 'RepoItemUpdate':
          return RepoItemUpdate.fromJson(value);
        case 'RepoLendingRecordCreate':
          return RepoLendingRecordCreate.fromJson(value);
        case 'RepoLendingRecordOut':
          return RepoLendingRecordOut.fromJson(value);
        case 'RepoLendingReturnBody':
          return RepoLendingReturnBody.fromJson(value);
        case 'RepoLocationCreate':
          return RepoLocationCreate.fromJson(value);
        case 'RepoLocationOut':
          return RepoLocationOut.fromJson(value);
        case 'RepoLocationOutCount':
          return RepoLocationOutCount.fromJson(value);
        case 'RepoLocationSummary':
          return RepoLocationSummary.fromJson(value);
        case 'RepoLocationUpdate':
          return RepoLocationUpdate.fromJson(value);
        case 'RepoMaintenanceCostByPeriod':
          return RepoMaintenanceCostByPeriod.fromJson(value);
        case 'RepoMaintenanceEntry':
          return RepoMaintenanceEntry.fromJson(value);
        case 'RepoMaintenanceEntryCreate':
          return RepoMaintenanceEntryCreate.fromJson(value);
        case 'RepoMaintenanceEntryUpdate':
          return RepoMaintenanceEntryUpdate.fromJson(value);
        case 'RepoMaintenanceEntryWithDetails':
          return RepoMaintenanceEntryWithDetails.fromJson(value);
        case 'RepoMaintenanceFilterStatus':
          return RepoMaintenanceFilterStatusTypeTransformer().decode(value);
        case 'RepoMemberDetail':
          return RepoMemberDetail.fromJson(value);
        case 'RepoNotificationLogOut':
          return RepoNotificationLogOut.fromJson(value);
        case 'RepoNotificationPreferenceIn':
          return RepoNotificationPreferenceIn.fromJson(value);
        case 'RepoNotificationPreferenceOut':
          return RepoNotificationPreferenceOut.fromJson(value);
        case 'RepoNotificationTriggerIn':
          return RepoNotificationTriggerIn.fromJson(value);
        case 'RepoNotificationTriggerOut':
          return RepoNotificationTriggerOut.fromJson(value);
        case 'RepoNotifierCreate':
          return RepoNotifierCreate.fromJson(value);
        case 'RepoNotifierOut':
          return RepoNotifierOut.fromJson(value);
        case 'RepoNotifierUpdate':
          return RepoNotifierUpdate.fromJson(value);
        case 'RepoPaginationResultRepoActivityLogOut':
          return RepoPaginationResultRepoActivityLogOut.fromJson(value);
        case 'RepoPaginationResultRepoItemSummary':
          return RepoPaginationResultRepoItemSummary.fromJson(value);
        case 'RepoPaymentEventOut':
          return RepoPaymentEventOut.fromJson(value);
        case 'RepoRecipeCreate':
          return RepoRecipeCreate.fromJson(value);
        case 'RepoRecipeIngredientCreate':
          return RepoRecipeIngredientCreate.fromJson(value);
        case 'RepoRecipeIngredientOut':
          return RepoRecipeIngredientOut.fromJson(value);
        case 'RepoRecipeIngredientUpdate':
          return RepoRecipeIngredientUpdate.fromJson(value);
        case 'RepoRecipeOut':
          return RepoRecipeOut.fromJson(value);
        case 'RepoRecipeOutSummary':
          return RepoRecipeOutSummary.fromJson(value);
        case 'RepoRecipePhotoOut':
          return RepoRecipePhotoOut.fromJson(value);
        case 'RepoRecipeReadiness':
          return RepoRecipeReadiness.fromJson(value);
        case 'RepoRecipeStepCreate':
          return RepoRecipeStepCreate.fromJson(value);
        case 'RepoRecipeStepOut':
          return RepoRecipeStepOut.fromJson(value);
        case 'RepoRecipeStepUpdate':
          return RepoRecipeStepUpdate.fromJson(value);
        case 'RepoRecipeTagCreate':
          return RepoRecipeTagCreate.fromJson(value);
        case 'RepoRecipeTagOut':
          return RepoRecipeTagOut.fromJson(value);
        case 'RepoRecipeTagUpdate':
          return RepoRecipeTagUpdate.fromJson(value);
        case 'RepoRecipeUpdate':
          return RepoRecipeUpdate.fromJson(value);
        case 'RepoRoleOut':
          return RepoRoleOut.fromJson(value);
        case 'RepoSeasonalItem':
          return RepoSeasonalItem.fromJson(value);
        case 'RepoSeasonalResult':
          return RepoSeasonalResult.fromJson(value);
        case 'RepoShoppingItemCreate':
          return RepoShoppingItemCreate.fromJson(value);
        case 'RepoShoppingItemOut':
          return RepoShoppingItemOut.fromJson(value);
        case 'RepoShoppingItemUpdate':
          return RepoShoppingItemUpdate.fromJson(value);
        case 'RepoShoppingListCreate':
          return RepoShoppingListCreate.fromJson(value);
        case 'RepoShoppingListOut':
          return RepoShoppingListOut.fromJson(value);
        case 'RepoShoppingListUpdate':
          return RepoShoppingListUpdate.fromJson(value);
        case 'RepoShoppingPriceHistoryOut':
          return RepoShoppingPriceHistoryOut.fromJson(value);
        case 'RepoSpendingOverview':
          return RepoSpendingOverview.fromJson(value);
        case 'RepoSpendingPeriod':
          return RepoSpendingPeriod.fromJson(value);
        case 'RepoStoreAisle':
          return RepoStoreAisle.fromJson(value);
        case 'RepoStoreCreate':
          return RepoStoreCreate.fromJson(value);
        case 'RepoStoreOut':
          return RepoStoreOut.fromJson(value);
        case 'RepoStoreSpending':
          return RepoStoreSpending.fromJson(value);
        case 'RepoStoreUpdate':
          return RepoStoreUpdate.fromJson(value);
        case 'RepoSubStepData':
          return RepoSubStepData.fromJson(value);
        case 'RepoSubscriptionTierCreate':
          return RepoSubscriptionTierCreate.fromJson(value);
        case 'RepoSubscriptionTierOut':
          return RepoSubscriptionTierOut.fromJson(value);
        case 'RepoSubscriptionTierUpdate':
          return RepoSubscriptionTierUpdate.fromJson(value);
        case 'RepoSuppliesItemCreate':
          return RepoSuppliesItemCreate.fromJson(value);
        case 'RepoSuppliesItemOut':
          return RepoSuppliesItemOut.fromJson(value);
        case 'RepoSuppliesItemPaginatedResult':
          return RepoSuppliesItemPaginatedResult.fromJson(value);
        case 'RepoSuppliesItemSummary':
          return RepoSuppliesItemSummary.fromJson(value);
        case 'RepoSuppliesItemUpdate':
          return RepoSuppliesItemUpdate.fromJson(value);
        case 'RepoTagCreate':
          return RepoTagCreate.fromJson(value);
        case 'RepoTagOut':
          return RepoTagOut.fromJson(value);
        case 'RepoTagSummary':
          return RepoTagSummary.fromJson(value);
        case 'RepoTemplateField':
          return RepoTemplateField.fromJson(value);
        case 'RepoTemplateLocationSummary':
          return RepoTemplateLocationSummary.fromJson(value);
        case 'RepoTemplateTagSummary':
          return RepoTemplateTagSummary.fromJson(value);
        case 'RepoTopItem':
          return RepoTopItem.fromJson(value);
        case 'RepoTotalsByOrganizer':
          return RepoTotalsByOrganizer.fromJson(value);
        case 'RepoTreeItem':
          return RepoTreeItem.fromJson(value);
        case 'RepoUnreadCount':
          return RepoUnreadCount.fromJson(value);
        case 'RepoUserNotificationOut':
          return RepoUserNotificationOut.fromJson(value);
        case 'RepoUserOut':
          return RepoUserOut.fromJson(value);
        case 'RepoUserSubscriptionOut':
          return RepoUserSubscriptionOut.fromJson(value);
        case 'RepoUserSummary':
          return RepoUserSummary.fromJson(value);
        case 'RepoUserUpdate':
          return RepoUserUpdate.fromJson(value);
        case 'RepoValueOverTime':
          return RepoValueOverTime.fromJson(value);
        case 'RepoValueOverTimeEntry':
          return RepoValueOverTimeEntry.fromJson(value);
        case 'ServicesAuthProviderInfo':
          return ServicesAuthProviderInfo.fromJson(value);
        case 'ServicesLatest':
          return ServicesLatest.fromJson(value);
        case 'ServicesSubscriptionContext':
          return ServicesSubscriptionContext.fromJson(value);
        case 'ServicesTOTPSetupResult':
          return ServicesTOTPSetupResult.fromJson(value);
        case 'ServicesTwoFactorStatus':
          return ServicesTwoFactorStatus.fromJson(value);
        case 'ServicesUserRegistration':
          return ServicesUserRegistration.fromJson(value);
        case 'ServicesUserUsageSummary':
          return ServicesUserUsageSummary.fromJson(value);
        case 'ShoppingitemCategory':
          return ShoppingitemCategoryTypeTransformer().decode(value);
        case 'ShoppingitemOrigin':
          return ShoppingitemOriginTypeTransformer().decode(value);
        case 'ShoppingitemUnit':
          return ShoppingitemUnitTypeTransformer().decode(value);
        case 'ShoppinglistDefaultCategory':
          return ShoppinglistDefaultCategoryTypeTransformer().decode(value);
        case 'ShoppinglistStatus':
          return ShoppinglistStatusTypeTransformer().decode(value);
        case 'SubscriptiontierBillingInterval':
          return SubscriptiontierBillingIntervalTypeTransformer().decode(value);
        case 'SuppliesauditlogAction':
          return SuppliesauditlogActionTypeTransformer().decode(value);
        case 'SuppliesitemUnit':
          return SuppliesitemUnitTypeTransformer().decode(value);
        case 'TemplatefieldType':
          return TemplatefieldTypeTypeTransformer().decode(value);
        case 'UnblockrequestStatus':
          return UnblockrequestStatusTypeTransformer().decode(value);
        case 'UsersubscriptionPaymentStatus':
          return UsersubscriptionPaymentStatusTypeTransformer().decode(value);
        case 'UsersubscriptionStatus':
          return UsersubscriptionStatusTypeTransformer().decode(value);
        case 'V1APISummary':
          return V1APISummary.fromJson(value);
        case 'V1ActionAmountResult':
          return V1ActionAmountResult.fromJson(value);
        case 'V1ActiveLendingResponse':
          return V1ActiveLendingResponse.fromJson(value);
        case 'V1AddToListRequest':
          return V1AddToListRequest.fromJson(value);
        case 'V1AddToListResponse':
          return V1AddToListResponse.fromJson(value);
        case 'V1AdminAssignTierRequest':
          return V1AdminAssignTierRequest.fromJson(value);
        case 'V1AdminCollectionSummary':
          return V1AdminCollectionSummary.fromJson(value);
        case 'V1AdminUserSubscriptionResponse':
          return V1AdminUserSubscriptionResponse.fromJson(value);
        case 'V1ApiKeyCreateRequest':
          return V1ApiKeyCreateRequest.fromJson(value);
        case 'V1ApiKeyModulePermission':
          return V1ApiKeyModulePermission.fromJson(value);
        case 'V1ApiKeyUpdateRequest':
          return V1ApiKeyUpdateRequest.fromJson(value);
        case 'V1AssignRoleBody':
          return V1AssignRoleBody.fromJson(value);
        case 'V1BrandingInfo':
          return V1BrandingInfo.fromJson(value);
        case 'V1BrandingUpdateBody':
          return V1BrandingUpdateBody.fromJson(value);
        case 'V1Build':
          return V1Build.fromJson(value);
        case 'V1BulkAssignResponse':
          return V1BulkAssignResponse.fromJson(value);
        case 'V1ChangePassword':
          return V1ChangePassword.fromJson(value);
        case 'V1CreateRequest':
          return V1CreateRequest.fromJson(value);
        case 'V1GroupAcceptInvitationResponse':
          return V1GroupAcceptInvitationResponse.fromJson(value);
        case 'V1GroupInvitation':
          return V1GroupInvitation.fromJson(value);
        case 'V1GroupInvitationCreate':
          return V1GroupInvitationCreate.fromJson(value);
        case 'V1GroupMemberAdd':
          return V1GroupMemberAdd.fromJson(value);
        case 'V1HelpLinks':
          return V1HelpLinks.fromJson(value);
        case 'V1HelpLinksUpdateBody':
          return V1HelpLinksUpdateBody.fromJson(value);
        case 'V1IngredientSelection':
          return V1IngredientSelection.fromJson(value);
        case 'V1ItemAttachmentToken':
          return V1ItemAttachmentToken.fromJson(value);
        case 'V1ItemBulkEditRequest':
          return V1ItemBulkEditRequest.fromJson(value);
        case 'V1ItemBulkEditResult':
          return V1ItemBulkEditResult.fromJson(value);
        case 'V1ItemTemplateCreateItemRequest':
          return V1ItemTemplateCreateItemRequest.fromJson(value);
        case 'V1JobIDResponse':
          return V1JobIDResponse.fromJson(value);
        case 'V1LandingPageContent':
          return V1LandingPageContent.fromJson(value);
        case 'V1LandingPageContentCta':
          return V1LandingPageContentCta.fromJson(value);
        case 'V1LandingPageContentFeatures':
          return V1LandingPageContentFeatures.fromJson(value);
        case 'V1LandingPageContentFeaturesItemsInner':
          return V1LandingPageContentFeaturesItemsInner.fromJson(value);
        case 'V1LandingPageContentHero':
          return V1LandingPageContentHero.fromJson(value);
        case 'V1LandingPageContentTestimonials':
          return V1LandingPageContentTestimonials.fromJson(value);
        case 'V1LandingPageContentTestimonialsItemsInner':
          return V1LandingPageContentTestimonialsItemsInner.fromJson(value);
        case 'V1LoginForm':
          return V1LoginForm.fromJson(value);
        case 'V1McpConfig':
          return V1McpConfig.fromJson(value);
        case 'V1McpModuleConf':
          return V1McpModuleConf.fromJson(value);
        case 'V1NotificationPreferencesBulkUpdate':
          return V1NotificationPreferencesBulkUpdate.fromJson(value);
        case 'V1NotificationTriggersBulkUpdate':
          return V1NotificationTriggersBulkUpdate.fromJson(value);
        case 'V1OIDCStatus':
          return V1OIDCStatus.fromJson(value);
        case 'V1PublicTierOut':
          return V1PublicTierOut.fromJson(value);
        case 'V1ReorderPhotosRequest':
          return V1ReorderPhotosRequest.fromJson(value);
        case 'V1ReorderStepsRequest':
          return V1ReorderStepsRequest.fromJson(value);
        case 'V1ResultsRepoAuthLinkOut':
          return V1ResultsRepoAuthLinkOut.fromJson(value);
        case 'V1ResultsRepoAuthProviderOut':
          return V1ResultsRepoAuthProviderOut.fromJson(value);
        case 'V1ResultsV1PublicTierOut':
          return V1ResultsV1PublicTierOut.fromJson(value);
        case 'V1SaveAsTemplateRequest':
          return V1SaveAsTemplateRequest.fromJson(value);
        case 'V1SupportLink':
          return V1SupportLink.fromJson(value);
        case 'V1SupportLinksUpdateBody':
          return V1SupportLinksUpdateBody.fromJson(value);
        case 'V1SyncItemsRequest':
          return V1SyncItemsRequest.fromJson(value);
        case 'V1TelemetryStatus':
          return V1TelemetryStatus.fromJson(value);
        case 'V1TokenResponse':
          return V1TokenResponse.fromJson(value);
        case 'V1UpdateGalleryPhotoRequest':
          return V1UpdateGalleryPhotoRequest.fromJson(value);
        case 'V1UsersSelfGet200Response':
          return V1UsersSelfGet200Response.fromJson(value);
        case 'V1UsersSelfPut200Response':
          return V1UsersSelfPut200Response.fromJson(value);
        case 'V1WipeInventoryOptions':
          return V1WipeInventoryOptions.fromJson(value);
        case 'V1Wrapped':
          return V1Wrapped.fromJson(value);
        case 'ValidateErrorResponse':
          return ValidateErrorResponse.fromJson(value);
        default:
          dynamic match;
          if (value is List && (match = _regList.firstMatch(targetType)?.group(1)) != null) {
            return value
              .map<dynamic>((dynamic v) => fromJson(v, match, growable: growable,))
              .toList(growable: growable);
          }
          if (value is Set && (match = _regSet.firstMatch(targetType)?.group(1)) != null) {
            return value
              .map<dynamic>((dynamic v) => fromJson(v, match, growable: growable,))
              .toSet();
          }
          if (value is Map && (match = _regMap.firstMatch(targetType)?.group(1)) != null) {
            return Map<String, dynamic>.fromIterables(
              value.keys.cast<String>(),
              value.values.map<dynamic>((dynamic v) => fromJson(v, match, growable: growable,)),
            );
          }
      }
    } on Exception catch (error, trace) {
      throw ApiException.withInner(HttpStatus.internalServerError, 'Exception during deserialization.', error, trace,);
    }
    throw ApiException(HttpStatus.internalServerError, 'Could not find a suitable class for deserialization',);
  }
}

/// Primarily intended for use in an isolate.
class DeserializationMessage {
  const DeserializationMessage({
    required this.json,
    required this.targetType,
    this.growable = false,
  });

  /// The JSON value to deserialize.
  final String json;

  /// Target type to deserialize to.
  final String targetType;

  /// Whether to make deserialized lists or maps growable.
  final bool growable;
}

/// Primarily intended for use in an isolate.
Future<dynamic> decodeAsync(DeserializationMessage message) async {
  // Remove all spaces. Necessary for regular expressions as well.
  final targetType = message.targetType.replaceAll(' ', '');

  // If the expected target type is String, nothing to do...
  return targetType == 'String'
    ? message.json
    : json.decode(message.json);
}

/// Primarily intended for use in an isolate.
Future<dynamic> deserializeAsync(DeserializationMessage message) async {
  // Remove all spaces. Necessary for regular expressions as well.
  final targetType = message.targetType.replaceAll(' ', '');

  // If the expected target type is String, nothing to do...
  return targetType == 'String'
    ? message.json
    : ApiClient.fromJson(
        json.decode(message.json),
        targetType,
        growable: message.growable,
      );
}

/// Primarily intended for use in an isolate.
Future<String> serializeAsync(Object? value) async => value == null ? '' : json.encode(value);
