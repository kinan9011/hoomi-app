import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/api/admin_api_paths.dart';
import '../../../core/api/admin_collections_api_paths.dart';
import '../../../core/api/api_error_mapper.dart';
import '../../../core/api/backups_api_paths.dart';
import '../../../core/api/dio_provider.dart';
import '../../../core/api/subscriptions_admin_api_paths.dart';
import '../../../core/logging/logs.dart';
import '../../settings/models/settings_models.dart' show GroupRole;
import '../models/admin_models.dart';

final adminRepositoryProvider = Provider<AdminRepository>((ref) {
  return AdminRepository(ref.watch(dioProvider));
});

class AdminRepository {
  const AdminRepository(this._dio);

  final Dio _dio;

  /// Fetches a paginated list of users from GET /api/v1/admin/users.
  Future<PaginatedUsers> fetchUsers({
    int page = 1,
    int pageSize = 20,
    String query = '',
    CancelToken? cancelToken,
  }) async {
    final r = await _guard(
      () => _dio.get<dynamic>(
        AdminApiPaths.users,
        queryParameters: {
          'page': page,
          'pageSize': pageSize,
          if (query.isNotEmpty) 'q': query,
        },
        cancelToken: cancelToken,
      ),
    );
    final data = r.data;
    if (data is List) {
      final items = data
          .whereType<Map<String, dynamic>>()
          .map(AdminUser.fromJson)
          .toList();
      return PaginatedUsers(
        items: items,
        total: items.length,
        page: 1,
        pageSize: items.length,
      );
    }
    return PaginatedUsers.fromJson(data ?? {});
  }

  /// Blocks a user via PUT /api/v1/admin/users/{id}/block (204 No Content).
  Future<void> blockUser(String userId, {CancelToken? cancelToken}) async {
    await _guard(
      () => _dio.put<void>(
        AdminApiPaths.userBlock(userId),
        cancelToken: cancelToken,
      ),
    );
  }

  /// Unblocks a user via PUT /api/v1/admin/users/{id}/unblock (204 No Content).
  Future<void> unblockUser(String userId, {CancelToken? cancelToken}) async {
    await _guard(
      () => _dio.put<void>(
        AdminApiPaths.userUnblock(userId),
        cancelToken: cancelToken,
      ),
    );
  }

  /// Deletes a user via DELETE /api/v1/admin/users/{id} (204 No Content).
  Future<void> deleteUser(String userId, {CancelToken? cancelToken}) async {
    await _guard(
      () => _dio.delete<void>(
        AdminApiPaths.user(userId),
        cancelToken: cancelToken,
      ),
    );
  }

  /// Assigns a role to a user via PUT /api/v1/admin/users/{id}/role.
  Future<void> assignRole(
    String userId,
    String role, {
    CancelToken? cancelToken,
  }) async {
    await _guard(
      () => _dio.put<void>(
        AdminApiPaths.userRole(userId),
        data: {'role': role},
        cancelToken: cancelToken,
      ),
    );
  }

  /// Fetches all unblock requests from GET /api/v1/admin/unblock-requests.
  /// Handles both List and {items:[...]} response shapes.
  Future<List<UnblockRequest>> fetchUnblockRequests({
    CancelToken? cancelToken,
  }) async {
    final r = await _guard(
      () => _dio.get<dynamic>(
        AdminApiPaths.unblockRequests,
        cancelToken: cancelToken,
      ),
    );
    final data = r.data;
    final items = data is List
        ? data
        : (data as Map<String, dynamic>)['items'] as List? ?? [];
    return items
        .cast<Map<String, dynamic>>()
        .map(UnblockRequest.fromJson)
        .toList();
  }

  /// Approves an unblock request via PUT /api/v1/admin/unblock-requests/{id}/approve.
  Future<void> approveUnblockRequest(
    String requestId, {
    CancelToken? cancelToken,
  }) async {
    await _guard(
      () => _dio.put<void>(
        AdminApiPaths.unblockApprove(requestId),
        cancelToken: cancelToken,
      ),
    );
  }

  /// Denies an unblock request via PUT /api/v1/admin/unblock-requests/{id}/deny.
  Future<void> denyUnblockRequest(
    String requestId,
    String reason, {
    CancelToken? cancelToken,
  }) async {
    await _guard(
      () => _dio.put<void>(
        AdminApiPaths.unblockDeny(requestId),
        data: {'reason': reason},
        cancelToken: cancelToken,
      ),
    );
  }

  // --- Subscription: Admin Ops ---

  /// Bulk-assigns a tier across users via POST /api/v1/admin/subscription/bulk-assign.
  Future<void> bulkAssignSubscriptionsAdmin(
    Map<String, dynamic> payload, {
    CancelToken? cancelToken,
  }) async {
    await _guard(
      () => _dio.post<void>(
        SubscriptionsAdminApiPaths.bulkAssign,
        data: payload,
        cancelToken: cancelToken,
      ),
    );
  }

  /// Fetches payment history for a user via
  /// GET /api/v1/admin/subscription/payments/{userId}.
  Future<List<dynamic>> fetchUserSubscriptionPayments(
    String userId, {
    CancelToken? cancelToken,
  }) async {
    final r = await _guard(
      () => _dio.get<dynamic>(
        SubscriptionsAdminApiPaths.payments(userId),
        cancelToken: cancelToken,
      ),
    );
    final data = r.data;
    return data is List
        ? data
        : (data as Map<String, dynamic>)['items'] as List? ?? [];
  }

  /// Fetches usage stats for a user via
  /// GET /api/v1/admin/subscription/usage/{userId}.
  Future<Map<String, dynamic>> fetchUserSubscriptionUsage(
    String userId, {
    CancelToken? cancelToken,
  }) async {
    final r = await _guard(
      () => _dio.get<Map<String, dynamic>>(
        SubscriptionsAdminApiPaths.usage(userId),
        cancelToken: cancelToken,
      ),
    );
    return r.data ?? const {};
  }

  // --- Subscription Tiers ---

  /// Fetches all subscription tiers from GET /api/v1/admin/subscription/tiers.
  Future<List<AdminSubscriptionTier>> fetchTiers({
    CancelToken? cancelToken,
  }) async {
    final r = await _guard(
      () => _dio.get<dynamic>(
        AdminApiPaths.subscriptionTiers,
        cancelToken: cancelToken,
      ),
    );
    final data = r.data;
    final items = data is List
        ? data
        : (data as Map<String, dynamic>)['items'] as List? ?? [];
    return items
        .cast<Map<String, dynamic>>()
        .map(AdminSubscriptionTier.fromJson)
        .toList();
  }

  /// Creates a subscription tier via POST /api/v1/admin/subscription/tiers.
  Future<AdminSubscriptionTier> createTier(
    AdminSubscriptionTierInput input, {
    CancelToken? cancelToken,
  }) async {
    final r = await _guard(
      () => _dio.post<Map<String, dynamic>>(
        AdminApiPaths.subscriptionTiers,
        data: input.toJson(),
        cancelToken: cancelToken,
      ),
    );
    return AdminSubscriptionTier.fromJson(r.data ?? {});
  }

  /// Updates a subscription tier via PUT /api/v1/admin/subscription/tiers/{id}.
  Future<AdminSubscriptionTier> updateTier(
    String id,
    AdminSubscriptionTierInput input, {
    CancelToken? cancelToken,
  }) async {
    final r = await _guard(
      () => _dio.put<Map<String, dynamic>>(
        AdminApiPaths.subscriptionTier(id),
        data: input.toJson(),
        cancelToken: cancelToken,
      ),
    );
    return AdminSubscriptionTier.fromJson(r.data ?? {});
  }

  /// Deletes a subscription tier via DELETE /api/v1/admin/subscription/tiers/{id}.
  Future<void> deleteTier(String id, {CancelToken? cancelToken}) async {
    await _guard(
      () => _dio.delete<void>(
        AdminApiPaths.subscriptionTier(id),
        cancelToken: cancelToken,
      ),
    );
  }

  // --- User Subscriptions ---

  /// Fetches paginated user subscriptions from GET /api/v1/admin/subscription/users.
  Future<PaginatedUserSubscriptions> fetchUserSubscriptions({
    int page = 1,
    int pageSize = 20,
    CancelToken? cancelToken,
  }) async {
    final r = await _guard(
      () => _dio.get<dynamic>(
        AdminApiPaths.subscriptionUsers,
        queryParameters: {'page': page, 'pageSize': pageSize},
        cancelToken: cancelToken,
      ),
    );
    final data = r.data;
    if (data == null || data is! Map<String, dynamic>) {
      throw FormatException(
        'Unexpected response shape for fetchUserSubscriptions: $data',
      );
    }
    return PaginatedUserSubscriptions.fromJson(data);
  }

  /// Assigns a subscription tier to a user via PUT /api/v1/admin/subscription/users/{userId}.
  Future<void> assignUserTier(
    String userId,
    String tierId, {
    CancelToken? cancelToken,
  }) async {
    await _guard(
      () => _dio.put<void>(
        AdminApiPaths.subscriptionUser(userId),
        data: {'tierId': tierId},
        cancelToken: cancelToken,
      ),
    );
  }

  /// Bulk assigns a tier to multiple users via POST /api/v1/admin/subscription/users/bulk.
  Future<void> bulkAssignTier(
    List<String> userIds,
    String tierId, {
    CancelToken? cancelToken,
  }) async {
    await _guard(
      () => _dio.post<void>(
        AdminApiPaths.subscriptionBulkAssign,
        data: {'userIds': userIds, 'tierId': tierId},
        cancelToken: cancelToken,
      ),
    );
  }

  // --- Collections ---

  /// Fetches all collections from GET /api/v1/admin/collections.
  Future<List<AdminCollection>> fetchCollections({
    CancelToken? cancelToken,
  }) async {
    final r = await _guard(
      () => _dio.get<dynamic>(
        AdminApiPaths.collections,
        cancelToken: cancelToken,
      ),
    );
    final data = r.data;
    final items = data is List
        ? data
        : (data as Map<String, dynamic>)['items'] as List? ?? [];
    return items
        .cast<Map<String, dynamic>>()
        .map(AdminCollection.fromJson)
        .toList();
  }

  /// Deletes a collection via DELETE /api/v1/admin/collections/{collectionId}.
  Future<void> deleteCollection(
    String collectionId, {
    CancelToken? cancelToken,
  }) async {
    await _guard(
      () => _dio.delete<void>(
        AdminApiPaths.collection(collectionId),
        cancelToken: cancelToken,
      ),
    );
  }

  // --- Collection Member Management ---

  /// Fetches members of a collection via GET /api/v1/admin/collections/{id}/members.
  Future<List<MemberDetail>> fetchCollectionMembers(
    String collectionId, {
    CancelToken? cancelToken,
  }) async {
    final r = await _guard(
      () => _dio.get<dynamic>(
        AdminCollectionsApiPaths.members(collectionId),
        cancelToken: cancelToken,
      ),
    );
    final data = r.data;
    final items = data is List
        ? data
        : (data as Map<String, dynamic>)['items'] as List? ?? [];
    return items
        .cast<Map<String, dynamic>>()
        .map(MemberDetail.fromJson)
        .toList();
  }

  /// Removes a member from a collection via
  /// DELETE /api/v1/admin/collections/{id}/members/{userId} (204 No Content).
  Future<void> removeCollectionMember(
    String collectionId,
    String userId, {
    CancelToken? cancelToken,
  }) async {
    await _guard(
      () => _dio.delete<void>(
        AdminCollectionsApiPaths.member(collectionId, userId),
        cancelToken: cancelToken,
      ),
    );
  }

  /// Updates a member's role in a collection via
  /// PUT /api/v1/admin/collections/{id}/members/{userId}/role (204 No Content).
  Future<void> updateCollectionMemberRole(
    String collectionId,
    String userId,
    String role, {
    CancelToken? cancelToken,
  }) async {
    await _guard(
      () => _dio.put<void>(
        AdminCollectionsApiPaths.memberRole(collectionId, userId),
        data: {'role': role},
        cancelToken: cancelToken,
      ),
    );
  }

  /// Fetches the available roles for a collection via
  /// GET /api/v1/admin/collections/{id}/roles.
  /// Reuses GroupRole from settings_models.dart (same schema).
  Future<List<GroupRole>> fetchCollectionRoles(
    String collectionId, {
    CancelToken? cancelToken,
  }) async {
    final r = await _guard(
      () => _dio.get<dynamic>(
        AdminCollectionsApiPaths.roles(collectionId),
        cancelToken: cancelToken,
      ),
    );
    final data = r.data;
    final items = data is List
        ? data
        : (data as Map<String, dynamic>)['items'] as List? ?? [];
    return items.cast<Map<String, dynamic>>().map(GroupRole.fromJson).toList();
  }

  // --- Branding ---

  /// Fetches branding settings from GET /api/v1/branding.
  Future<BrandingSettings> fetchBranding({CancelToken? cancelToken}) async {
    final r = await _guard(
      () => _dio.get<Map<String, dynamic>>(
        AdminApiPaths.branding,
        cancelToken: cancelToken,
      ),
    );
    return BrandingSettings.fromJson(r.data ?? {});
  }

  /// Saves branding text fields via PUT /api/v1/branding.
  Future<void> saveBranding(
    BrandingInput input, {
    CancelToken? cancelToken,
  }) async {
    await _guard(
      () => _dio.put<void>(
        AdminApiPaths.branding,
        data: input.toJson(),
        cancelToken: cancelToken,
      ),
    );
  }

  /// Uploads a logo via POST /api/v1/branding/logo (multipart).
  Future<void> uploadLogo(String filePath, {CancelToken? cancelToken}) async {
    await _guard(
      () => _dio.post<void>(
        AdminApiPaths.brandingLogo,
        data: FormData.fromMap({'file': MultipartFile.fromFileSync(filePath)}),
        cancelToken: cancelToken,
      ),
    );
  }

  /// Deletes the logo via DELETE /api/v1/branding/logo.
  Future<void> deleteLogo({CancelToken? cancelToken}) async {
    await _guard(
      () => _dio.delete<void>(
        AdminApiPaths.brandingLogo,
        cancelToken: cancelToken,
      ),
    );
  }

  // --- Landing Page ---

  /// Fetches landing page HTML from GET /api/v1/admin/landing-page.
  Future<LandingPageContent> fetchLandingPage({
    CancelToken? cancelToken,
  }) async {
    final r = await _guard(
      () => _dio.get<Map<String, dynamic>>(
        AdminApiPaths.landingPage,
        cancelToken: cancelToken,
      ),
    );
    return LandingPageContent.fromJson(r.data ?? {});
  }

  /// Saves landing page content via PUT /api/v1/admin/landing-page.
  Future<void> saveLandingPage(
    String content, {
    CancelToken? cancelToken,
  }) async {
    await _guard(
      () => _dio.put<void>(
        AdminApiPaths.landingPage,
        data: {'mode': 'code', 'customHtml': content},
        cancelToken: cancelToken,
      ),
    );
  }

  // --- Auth Providers ---

  /// Fetches auth providers from GET /api/v1/admin/auth/providers.
  Future<List<AuthProvider>> fetchAuthProviders({
    CancelToken? cancelToken,
  }) async {
    final r = await _guard(
      () => _dio.get<dynamic>(
        AdminApiPaths.authProviders,
        cancelToken: cancelToken,
      ),
    );
    final data = r.data;
    final items = data is List
        ? data
        : (data as Map<String, dynamic>)['items'] as List? ?? [];
    return items
        .cast<Map<String, dynamic>>()
        .map(AuthProvider.fromJson)
        .toList();
  }

  /// Creates an auth provider via POST /api/v1/admin/auth/providers.
  Future<AuthProvider> createAuthProvider(
    AuthProviderInput input, {
    CancelToken? cancelToken,
  }) async {
    final r = await _guard(
      () => _dio.post<Map<String, dynamic>>(
        AdminApiPaths.authProviders,
        data: input.toJson(),
        cancelToken: cancelToken,
      ),
    );
    return AuthProvider.fromJson(r.data ?? {});
  }

  /// Updates an auth provider via PUT /api/v1/admin/auth/providers/{id}.
  Future<AuthProvider> updateAuthProvider(
    String id,
    AuthProviderInput input, {
    CancelToken? cancelToken,
  }) async {
    final r = await _guard(
      () => _dio.put<Map<String, dynamic>>(
        AdminApiPaths.authProvider(id),
        data: input.toJson(),
        cancelToken: cancelToken,
      ),
    );
    return AuthProvider.fromJson(r.data ?? {});
  }

  /// Deletes an auth provider via DELETE /api/v1/admin/auth/providers/{id}.
  Future<void> deleteAuthProvider(String id, {CancelToken? cancelToken}) async {
    await _guard(
      () => _dio.delete<void>(
        AdminApiPaths.authProvider(id),
        cancelToken: cancelToken,
      ),
    );
  }

  // --- AI / MCP Config ---

  /// Fetches MCP configuration from GET /api/v1/admin/mcp/config.
  Future<McpConfig> fetchMcpConfig({CancelToken? cancelToken}) async {
    final r = await _guard(
      () => _dio.get<Map<String, dynamic>>(
        AdminApiPaths.mcpConfig,
        cancelToken: cancelToken,
      ),
    );
    return McpConfig.fromJson(r.data ?? {});
  }

  /// Saves MCP configuration via PUT /api/v1/admin/mcp/config.
  Future<void> saveMcpConfig(
    McpConfig config, {
    CancelToken? cancelToken,
  }) async {
    await _guard(
      () => _dio.put<void>(
        AdminApiPaths.mcpConfig,
        data: config.settings,
        cancelToken: cancelToken,
      ),
    );
  }

  // --- Backups ---

  /// Fetches backup files from GET /api/v1/backups/files.
  Future<List<BackupFile>> fetchBackups({CancelToken? cancelToken}) async {
    final r = await _guard(
      () => _dio.get<dynamic>(BackupsApiPaths.files, cancelToken: cancelToken),
    );
    final data = r.data;
    final items = data is List
        ? data
        : (data as Map<String, dynamic>)['items'] as List? ?? [];
    return items.cast<Map<String, dynamic>>().map(BackupFile.fromJson).toList();
  }

  /// Fetches a single backup file metadata via GET /api/v1/backups/files/{id}.
  Future<BackupFile> fetchBackupFile(
    String id, {
    CancelToken? cancelToken,
  }) async {
    final r = await _guard(
      () => _dio.get<Map<String, dynamic>>(
        BackupsApiPaths.file(id),
        cancelToken: cancelToken,
      ),
    );
    return BackupFile.fromJson(r.data ?? {});
  }

  /// Deletes a backup file via DELETE /api/v1/backups/files/{id}.
  Future<void> deleteBackup(String id, {CancelToken? cancelToken}) async {
    await _guard(
      () =>
          _dio.delete<void>(BackupsApiPaths.file(id), cancelToken: cancelToken),
    );
  }

  /// Lists all backup jobs via GET /api/v1/backups/jobs.
  Future<List<BackupJob>> fetchBackupJobs({CancelToken? cancelToken}) async {
    final r = await _guard(
      () => _dio.get<dynamic>(BackupsApiPaths.jobs, cancelToken: cancelToken),
    );
    final data = r.data;
    final items = data is List
        ? data
        : (data as Map<String, dynamic>)['items'] as List? ?? [];
    return items.cast<Map<String, dynamic>>().map(BackupJob.fromJson).toList();
  }

  /// Fetches backup job status via GET /api/v1/backups/jobs/{jobId}.
  Future<BackupJob> fetchBackupJob(
    String jobId, {
    CancelToken? cancelToken,
  }) async {
    final r = await _guard(
      () => _dio.get<Map<String, dynamic>>(
        BackupsApiPaths.job(jobId),
        cancelToken: cancelToken,
      ),
    );
    return BackupJob.fromJson(r.data ?? {});
  }

  /// Cancels an in-flight backup job via POST /api/v1/backups/jobs/{jobId}/cancel.
  Future<void> cancelBackupJob(String jobId, {CancelToken? cancelToken}) async {
    await _guard(
      () => _dio.post<void>(
        BackupsApiPaths.cancelJob(jobId),
        cancelToken: cancelToken,
      ),
    );
  }

  /// Starts a backup export job via POST /api/v1/backups/export.
  Future<BackupJob> startExport(
    List<String> modules, {
    CancelToken? cancelToken,
  }) async {
    final r = await _guard(
      () => _dio.post<Map<String, dynamic>>(
        BackupsApiPaths.export,
        data: {'modules': modules},
        cancelToken: cancelToken,
      ),
    );
    return BackupJob.fromJson(r.data ?? {});
  }

  /// Validates a backup payload before import via POST /api/v1/backups/validate.
  Future<void> validateBackup(
    String filePath, {
    CancelToken? cancelToken,
  }) async {
    final file = await MultipartFile.fromFile(filePath);
    await _guard(
      () => _dio.post<void>(
        BackupsApiPaths.validate,
        data: FormData.fromMap({'file': file}),
        cancelToken: cancelToken,
      ),
    );
  }

  /// Imports a backup via POST /api/v1/backups/import (multipart).
  Future<void> importBackup(
    String filePath,
    String strategy, {
    CancelToken? cancelToken,
  }) async {
    final file = await MultipartFile.fromFile(filePath);
    await _guard(
      () => _dio.post<void>(
        BackupsApiPaths.import_,
        data: FormData.fromMap({'file': file, 'strategy': strategy}),
        cancelToken: cancelToken,
      ),
    );
  }

  /// Lists data modules available for backup via GET /api/v1/backups/modules.
  Future<List<AppModule>> fetchBackupModules({CancelToken? cancelToken}) async {
    final r = await _guard(
      () =>
          _dio.get<dynamic>(BackupsApiPaths.modules, cancelToken: cancelToken),
    );
    final data = r.data;
    final items = data is List
        ? data
        : (data as Map<String, dynamic>)['modules'] as List? ?? [];
    return items.cast<Map<String, dynamic>>().map(AppModule.fromJson).toList();
  }

  // --- Backup Schedules ---

  /// Fetches scheduled backups from GET /api/v1/backups/schedules.
  Future<List<BackupSchedule>> fetchSchedules({
    CancelToken? cancelToken,
  }) async {
    final r = await _guard(
      () => _dio.get<dynamic>(
        BackupsApiPaths.schedules,
        cancelToken: cancelToken,
      ),
    );
    final data = r.data;
    final items = data is List
        ? data
        : (data as Map<String, dynamic>)['items'] as List? ?? [];
    return items
        .cast<Map<String, dynamic>>()
        .map(BackupSchedule.fromJson)
        .toList();
  }

  /// Creates a backup schedule via POST /api/v1/backups/schedules.
  Future<BackupSchedule> createSchedule(
    BackupScheduleInput input, {
    CancelToken? cancelToken,
  }) async {
    final r = await _guard(
      () => _dio.post<Map<String, dynamic>>(
        BackupsApiPaths.schedules,
        data: input.toJson(),
        cancelToken: cancelToken,
      ),
    );
    return BackupSchedule.fromJson(r.data ?? {});
  }

  /// Updates a backup schedule via PUT /api/v1/backups/schedules/{id}.
  Future<BackupSchedule> updateSchedule(
    String id,
    BackupScheduleInput input, {
    CancelToken? cancelToken,
  }) async {
    final r = await _guard(
      () => _dio.put<Map<String, dynamic>>(
        BackupsApiPaths.schedule(id),
        data: input.toJson(),
        cancelToken: cancelToken,
      ),
    );
    return BackupSchedule.fromJson(r.data ?? {});
  }

  /// Deletes a backup schedule via DELETE /api/v1/backups/schedules/{id}.
  Future<void> deleteSchedule(String id, {CancelToken? cancelToken}) async {
    await _guard(
      () => _dio.delete<void>(
        BackupsApiPaths.schedule(id),
        cancelToken: cancelToken,
      ),
    );
  }

  /// Tests destinations for a schedule via
  /// POST /api/v1/backups/schedules/{id}/test-destinations.
  Future<void> testScheduleDestinations(
    String id, {
    CancelToken? cancelToken,
  }) async {
    await _guard(
      () => _dio.post<void>(
        BackupsApiPaths.scheduleDestinations(id),
        cancelToken: cancelToken,
      ),
    );
  }

  // --- Modules ---

  /// Fetches app modules from GET /api/v1/admin/modules.
  Future<List<AppModule>> fetchModules({CancelToken? cancelToken}) async {
    final r = await _guard(
      () => _dio.get<dynamic>(AdminApiPaths.modules, cancelToken: cancelToken),
    );
    final data = r.data;
    final items = data is List
        ? data
        : (data as Map<String, dynamic>)['modules'] as List? ?? [];
    return items.cast<Map<String, dynamic>>().map(AppModule.fromJson).toList();
  }

  /// Toggles a module via PUT /api/v1/admin/modules/{id}.
  Future<void> toggleModule(
    String id,
    bool enabled, {
    CancelToken? cancelToken,
  }) async {
    await _guard(
      () => _dio.put<void>(
        AdminApiPaths.module(id),
        data: {'enabled': enabled},
        cancelToken: cancelToken,
      ),
    );
  }

  // --- Support Links & Help Links ---

  /// Updates support links via PUT /api/v1/branding/support-links.
  /// Filters out entries with empty label or url before sending.
  Future<void> updateSupportLinks(
    List<SupportLink> links, {
    CancelToken? cancelToken,
  }) async {
    final filtered = links
        .where((l) => l.label.trim().isNotEmpty && l.url.trim().isNotEmpty)
        .toList();
    await _guard(
      () => _dio.put<void>(
        AdminApiPaths.brandingSupportLinks,
        data: {
          'links': filtered
              .map((l) => {'label': l.label, 'url': l.url, 'icon': l.icon})
              .toList(),
        },
        cancelToken: cancelToken,
      ),
    );
  }

  /// Updates help links via PUT /api/v1/branding/help-links.
  Future<void> updateHelpLinks(
    HelpLinks links, {
    CancelToken? cancelToken,
  }) async {
    await _guard(
      () => _dio.put<void>(
        AdminApiPaths.brandingHelpLinks,
        data: {
          'documentation': links.documentation,
          'reportBug': links.reportBug,
          'requestFeature': links.requestFeature,
        },
        cancelToken: cancelToken,
      ),
    );
  }

  // --- Instance Settings ---

  /// Fetches instance settings from GET /api/v1/admin/settings.
  /// Returns raw map — fields are read directly by the controller.
  Future<Map<String, dynamic>> fetchInstanceSettings({
    CancelToken? cancelToken,
  }) async {
    final r = await _guard(
      () => _dio.get<Map<String, dynamic>>(
        AdminApiPaths.settings,
        cancelToken: cancelToken,
      ),
    );
    return r.data ?? {};
  }

  /// Updates instance settings via PUT /api/v1/admin/settings.
  Future<void> updateInstanceSettings(
    Map<String, dynamic> settings, {
    CancelToken? cancelToken,
  }) async {
    await _guard(
      () => _dio.put<void>(
        AdminApiPaths.settings,
        data: settings,
        cancelToken: cancelToken,
      ),
    );
  }

  Future<Response<T>> _guard<T>(Future<Response<T>> Function() request) async {
    try {
      return await request();
    } on DioException catch (de) {
      if (de.type == DioExceptionType.cancel) rethrow;
      printError(de, de.stackTrace, '[AdminRepository] request failed');
      // If an interceptor already mapped the error to a typed exception, re-throw it.
      final inner = de.error;
      if (inner is Exception) throw inner;
      // Otherwise map from the raw DioException so the original is never swallowed.
      throw ApiErrorMapper.map(de);
    }
  }
}
