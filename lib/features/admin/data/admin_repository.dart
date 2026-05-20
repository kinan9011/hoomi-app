import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/api/api_error_mapper.dart';
import '../../../core/api/dio_provider.dart';
import '../../../core/logging/logs.dart';
import '../models/admin_models.dart';

final adminRepositoryProvider = Provider<AdminRepository>((ref) {
  return AdminRepository(ref.read(dioProvider));
});

class AdminRepository {
  const AdminRepository(this._dio);

  final Dio _dio;

  /// Fetches a paginated list of users from GET /api/v1/admin/users.
  Future<PaginatedUsers> fetchUsers({
    int page = 1,
    int pageSize = 20,
    String query = '',
  }) async {
    final r = await _guard(
      () => _dio.get<dynamic>(
        '/api/v1/admin/users',
        queryParameters: {
          'page': page,
          'pageSize': pageSize,
          if (query.isNotEmpty) 'q': query,
        },
      ),
    );
    final data = r.data;
    if (data is List) {
      final items = data.whereType<Map<String, dynamic>>().map(AdminUser.fromJson).toList();
      return PaginatedUsers(items: items, total: items.length, page: 1, pageSize: items.length);
    }
    return PaginatedUsers.fromJson(data ?? {});
  }

  /// Blocks a user via PUT /api/v1/admin/users/{id}/block (204 No Content).
  Future<void> blockUser(String userId) async {
    await _guard(
      () => _dio.put<void>('/api/v1/admin/users/$userId/block'),
    );
  }

  /// Unblocks a user via PUT /api/v1/admin/users/{id}/unblock (204 No Content).
  Future<void> unblockUser(String userId) async {
    await _guard(
      () => _dio.put<void>('/api/v1/admin/users/$userId/unblock'),
    );
  }

  /// Deletes a user via DELETE /api/v1/admin/users/{id} (204 No Content).
  Future<void> deleteUser(String userId) async {
    await _guard(
      () => _dio.delete<void>('/api/v1/admin/users/$userId'),
    );
  }

  /// Assigns a role to a user via PUT /api/v1/admin/users/{id}/role.
  Future<void> assignRole(String userId, String role) async {
    await _guard(
      () => _dio.put<void>(
        '/api/v1/admin/users/$userId/role',
        data: {'role': role},
      ),
    );
  }

  /// Fetches all unblock requests from GET /api/v1/admin/unblock-requests.
  /// Handles both List and {items:[...]} response shapes.
  Future<List<UnblockRequest>> fetchUnblockRequests() async {
    final r = await _guard(
      () => _dio.get<dynamic>('/api/v1/admin/unblock-requests'),
    );
    final data = r.data;
    final items =
        data is List ? data : (data as Map<String, dynamic>)['items'] as List? ?? [];
    return items
        .cast<Map<String, dynamic>>()
        .map(UnblockRequest.fromJson)
        .toList();
  }

  /// Approves an unblock request via PUT /api/v1/admin/unblock-requests/{id}/approve.
  Future<void> approveUnblockRequest(String requestId) async {
    await _guard(
      () => _dio.put<void>('/api/v1/admin/unblock-requests/$requestId/approve'),
    );
  }

  /// Denies an unblock request via PUT /api/v1/admin/unblock-requests/{id}/deny.
  Future<void> denyUnblockRequest(String requestId, String reason) async {
    await _guard(
      () => _dio.put<void>(
        '/api/v1/admin/unblock-requests/$requestId/deny',
        data: {'reason': reason},
      ),
    );
  }

  // --- Subscription Tiers ---

  /// Fetches all subscription tiers from GET /api/v1/admin/subscription/tiers.
  Future<List<AdminSubscriptionTier>> fetchTiers() async {
    final r = await _guard(
      () => _dio.get<dynamic>('/api/v1/admin/subscription/tiers'),
    );
    final data = r.data;
    final items =
        data is List ? data : (data as Map<String, dynamic>)['items'] as List? ?? [];
    return items.cast<Map<String, dynamic>>().map(AdminSubscriptionTier.fromJson).toList();
  }

  /// Creates a subscription tier via POST /api/v1/admin/subscription/tiers.
  Future<AdminSubscriptionTier> createTier(AdminSubscriptionTierInput input) async {
    final r = await _guard(
      () => _dio.post<Map<String, dynamic>>(
        '/api/v1/admin/subscription/tiers',
        data: input.toJson(),
      ),
    );
    return AdminSubscriptionTier.fromJson(r.data ?? {});
  }

  /// Updates a subscription tier via PUT /api/v1/admin/subscription/tiers/{id}.
  Future<AdminSubscriptionTier> updateTier(
      String id, AdminSubscriptionTierInput input) async {
    final r = await _guard(
      () => _dio.put<Map<String, dynamic>>(
        '/api/v1/admin/subscription/tiers/$id',
        data: input.toJson(),
      ),
    );
    return AdminSubscriptionTier.fromJson(r.data ?? {});
  }

  /// Deletes a subscription tier via DELETE /api/v1/admin/subscription/tiers/{id}.
  Future<void> deleteTier(String id) async {
    await _guard(
      () => _dio.delete<void>('/api/v1/admin/subscription/tiers/$id'),
    );
  }

  // --- User Subscriptions ---

  /// Fetches paginated user subscriptions from GET /api/v1/admin/subscription/users.
  Future<PaginatedUserSubscriptions> fetchUserSubscriptions({
    int page = 1,
    int pageSize = 20,
  }) async {
    final r = await _guard(
      () => _dio.get<dynamic>(
        '/api/v1/admin/subscription/users',
        queryParameters: {'page': page, 'pageSize': pageSize},
      ),
    );
    final data = r.data;
    if (data == null || data is! Map<String, dynamic>) {
      throw FormatException(
          'Unexpected response shape for fetchUserSubscriptions: $data');
    }
    return PaginatedUserSubscriptions.fromJson(data);
  }

  /// Assigns a subscription tier to a user via PUT /api/v1/admin/subscription/users/{userId}.
  Future<void> assignUserTier(String userId, String tierId) async {
    await _guard(
      () => _dio.put<void>(
        '/api/v1/admin/subscription/users/$userId',
        data: {'tierId': tierId},
      ),
    );
  }

  /// Bulk assigns a tier to multiple users via POST /api/v1/admin/subscription/users/bulk.
  Future<void> bulkAssignTier(List<String> userIds, String tierId) async {
    await _guard(
      () => _dio.post<void>(
        '/api/v1/admin/subscription/users/bulk',
        data: {'userIds': userIds, 'tierId': tierId},
      ),
    );
  }

  // --- Collections ---

  /// Fetches all collections from GET /api/v1/admin/collections.
  Future<List<AdminCollection>> fetchCollections() async {
    final r = await _guard(
      () => _dio.get<dynamic>('/api/v1/admin/collections'),
    );
    final data = r.data;
    final items =
        data is List ? data : (data as Map<String, dynamic>)['items'] as List? ?? [];
    return items.cast<Map<String, dynamic>>().map(AdminCollection.fromJson).toList();
  }

  /// Deletes a collection via DELETE /api/v1/admin/collections/{collectionId}.
  Future<void> deleteCollection(String collectionId) async {
    await _guard(
      () => _dio.delete<void>('/api/v1/admin/collections/$collectionId'),
    );
  }

  // --- Branding ---

  /// Fetches branding settings from GET /api/v1/branding.
  Future<BrandingSettings> fetchBranding() async {
    final r = await _guard(
      () => _dio.get<Map<String, dynamic>>('/api/v1/branding'),
    );
    return BrandingSettings.fromJson(r.data ?? {});
  }

  /// Saves branding text fields via PUT /api/v1/branding.
  Future<void> saveBranding(BrandingInput input) async {
    await _guard(
      () => _dio.put<void>('/api/v1/branding', data: input.toJson()),
    );
  }

  /// Uploads a logo via POST /api/v1/branding/logo (multipart).
  Future<void> uploadLogo(String filePath) async {
    await _guard(
      () => _dio.post<void>(
        '/api/v1/branding/logo',
        data: FormData.fromMap({'file': MultipartFile.fromFileSync(filePath)}),
      ),
    );
  }

  /// Deletes the logo via DELETE /api/v1/branding/logo.
  Future<void> deleteLogo() async {
    await _guard(
      () => _dio.delete<void>('/api/v1/branding/logo'),
    );
  }

  // --- Landing Page ---

  /// Fetches landing page HTML from GET /api/v1/admin/landing-page.
  Future<LandingPageContent> fetchLandingPage() async {
    final r = await _guard(
      () => _dio.get<Map<String, dynamic>>('/api/v1/admin/landing-page'),
    );
    return LandingPageContent.fromJson(r.data ?? {});
  }

  /// Saves landing page content via PUT /api/v1/admin/landing-page.
  Future<void> saveLandingPage(String content) async {
    await _guard(
      () => _dio.put<void>(
        '/api/v1/admin/landing-page',
        data: {'mode': 'code', 'customHtml': content},
      ),
    );
  }

  // --- Auth Providers ---

  /// Fetches auth providers from GET /api/v1/admin/auth/providers.
  Future<List<AuthProvider>> fetchAuthProviders() async {
    final r = await _guard(
      () => _dio.get<dynamic>('/api/v1/admin/auth/providers'),
    );
    final data = r.data;
    final items =
        data is List ? data : (data as Map<String, dynamic>)['items'] as List? ?? [];
    return items.cast<Map<String, dynamic>>().map(AuthProvider.fromJson).toList();
  }

  /// Creates an auth provider via POST /api/v1/admin/auth/providers.
  Future<AuthProvider> createAuthProvider(AuthProviderInput input) async {
    final r = await _guard(
      () => _dio.post<Map<String, dynamic>>(
        '/api/v1/admin/auth/providers',
        data: input.toJson(),
      ),
    );
    return AuthProvider.fromJson(r.data ?? {});
  }

  /// Updates an auth provider via PUT /api/v1/admin/auth/providers/{id}.
  Future<AuthProvider> updateAuthProvider(String id, AuthProviderInput input) async {
    final r = await _guard(
      () => _dio.put<Map<String, dynamic>>(
        '/api/v1/admin/auth/providers/$id',
        data: input.toJson(),
      ),
    );
    return AuthProvider.fromJson(r.data ?? {});
  }

  /// Deletes an auth provider via DELETE /api/v1/admin/auth/providers/{id}.
  Future<void> deleteAuthProvider(String id) async {
    await _guard(
      () => _dio.delete<void>('/api/v1/admin/auth/providers/$id'),
    );
  }

  // --- AI / MCP Config ---

  /// Fetches MCP configuration from GET /api/v1/admin/mcp/config.
  Future<McpConfig> fetchMcpConfig() async {
    final r = await _guard(
      () => _dio.get<Map<String, dynamic>>('/api/v1/admin/mcp/config'),
    );
    return McpConfig.fromJson(r.data ?? {});
  }

  /// Saves MCP configuration via PUT /api/v1/admin/mcp/config.
  Future<void> saveMcpConfig(McpConfig config) async {
    await _guard(
      () => _dio.put<void>('/api/v1/admin/mcp/config', data: config.settings),
    );
  }

  // --- Backups ---

  /// Fetches backup files from GET /api/v1/admin/backups.
  Future<List<BackupFile>> fetchBackups() async {
    final r = await _guard(
      () => _dio.get<dynamic>('/api/v1/admin/backups'),
    );
    final data = r.data;
    final items =
        data is List ? data : (data as Map<String, dynamic>)['items'] as List? ?? [];
    return items.cast<Map<String, dynamic>>().map(BackupFile.fromJson).toList();
  }

  /// Starts a backup export job via POST /api/v1/admin/backups/export.
  Future<BackupJob> startExport(List<String> modules) async {
    final r = await _guard(
      () => _dio.post<Map<String, dynamic>>(
        '/api/v1/admin/backups/export',
        data: {'modules': modules},
      ),
    );
    return BackupJob.fromJson(r.data ?? {});
  }

  /// Fetches backup job status via GET /api/v1/admin/backups/jobs/{jobId}.
  Future<BackupJob> fetchBackupJob(String jobId) async {
    final r = await _guard(
      () => _dio.get<Map<String, dynamic>>('/api/v1/admin/backups/jobs/$jobId'),
    );
    return BackupJob.fromJson(r.data ?? {});
  }

  /// Imports a backup via POST /api/v1/admin/backups/import (multipart).
  Future<void> importBackup(String filePath, String strategy) async {
    final file = await MultipartFile.fromFile(filePath);
    await _guard(
      () => _dio.post<void>(
        '/api/v1/admin/backups/import',
        data: FormData.fromMap({
          'file': file,
          'strategy': strategy,
        }),
      ),
    );
  }

  /// Deletes a backup file via DELETE /api/v1/admin/backups/{id}.
  Future<void> deleteBackup(String id) async {
    await _guard(
      () => _dio.delete<void>('/api/v1/admin/backups/$id'),
    );
  }

  // --- Backup Schedules ---

  /// Fetches scheduled backups from GET /api/v1/admin/backups/schedules.
  Future<List<BackupSchedule>> fetchSchedules() async {
    final r = await _guard(
      () => _dio.get<dynamic>('/api/v1/admin/backups/schedules'),
    );
    final data = r.data;
    final items =
        data is List ? data : (data as Map<String, dynamic>)['items'] as List? ?? [];
    return items.cast<Map<String, dynamic>>().map(BackupSchedule.fromJson).toList();
  }

  /// Creates a backup schedule via POST /api/v1/admin/backups/schedules.
  Future<BackupSchedule> createSchedule(BackupScheduleInput input) async {
    final r = await _guard(
      () => _dio.post<Map<String, dynamic>>(
        '/api/v1/admin/backups/schedules',
        data: input.toJson(),
      ),
    );
    return BackupSchedule.fromJson(r.data ?? {});
  }

  /// Updates a backup schedule via PUT /api/v1/admin/backups/schedules/{id}.
  Future<BackupSchedule> updateSchedule(String id, BackupScheduleInput input) async {
    final r = await _guard(
      () => _dio.put<Map<String, dynamic>>(
        '/api/v1/admin/backups/schedules/$id',
        data: input.toJson(),
      ),
    );
    return BackupSchedule.fromJson(r.data ?? {});
  }

  /// Deletes a backup schedule via DELETE /api/v1/admin/backups/schedules/{id}.
  Future<void> deleteSchedule(String id) async {
    await _guard(
      () => _dio.delete<void>('/api/v1/admin/backups/schedules/$id'),
    );
  }

  // --- Modules ---

  /// Fetches app modules from GET /api/v1/admin/modules.
  Future<List<AppModule>> fetchModules() async {
    final r = await _guard(
      () => _dio.get<dynamic>('/api/v1/admin/modules'),
    );
    final data = r.data;
    final items =
        data is List ? data : (data as Map<String, dynamic>)['modules'] as List? ?? [];
    return items.cast<Map<String, dynamic>>().map(AppModule.fromJson).toList();
  }

  /// Toggles a module via PUT /api/v1/admin/modules/{id}.
  Future<void> toggleModule(String id, bool enabled) async {
    await _guard(
      () => _dio.put<void>(
        '/api/v1/admin/modules/$id',
        data: {'enabled': enabled},
      ),
    );
  }

  // --- Support Links & Help Links ---

  /// Updates support links via PUT /api/v1/branding/support-links.
  /// Filters out entries with empty label or url before sending.
  Future<void> updateSupportLinks(List<SupportLink> links) async {
    final filtered = links
        .where((l) => l.label.trim().isNotEmpty && l.url.trim().isNotEmpty)
        .toList();
    await _guard(
      () => _dio.put<void>(
        '/api/v1/branding/support-links',
        data: {
          'links': filtered
              .map((l) => {'label': l.label, 'url': l.url, 'icon': l.icon})
              .toList(),
        },
      ),
    );
  }

  /// Updates help links via PUT /api/v1/branding/help-links.
  Future<void> updateHelpLinks(HelpLinks links) async {
    await _guard(
      () => _dio.put<void>(
        '/api/v1/branding/help-links',
        data: {
          'documentation': links.documentation,
          'reportBug': links.reportBug,
          'requestFeature': links.requestFeature,
        },
      ),
    );
  }

  // --- Instance Settings ---

  /// Fetches instance settings from GET /api/v1/admin/settings.
  /// Returns raw map — fields are read directly by the controller.
  Future<Map<String, dynamic>> fetchInstanceSettings() async {
    final r = await _guard(
      () => _dio.get<Map<String, dynamic>>('/api/v1/admin/settings'),
    );
    return r.data ?? {};
  }

  /// Updates instance settings via PUT /api/v1/admin/settings.
  Future<void> updateInstanceSettings(Map<String, dynamic> settings) async {
    await _guard(
      () => _dio.put<void>('/api/v1/admin/settings', data: settings),
    );
  }

  Future<Response<T>> _guard<T>(Future<Response<T>> Function() request) async {
    try {
      return await request();
    } on DioException catch (de) {
      printError(de, de.stackTrace, '[AdminRepository] request failed');
      // If an interceptor already mapped the error to a typed exception, re-throw it.
      final inner = de.error;
      if (inner is Exception) throw inner;
      // Otherwise map from the raw DioException so the original is never swallowed.
      throw ApiErrorMapper.map(de);
    }
  }
}
