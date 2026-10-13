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

  /// Fetches every user from GET /api/v1/admin/users.
  ///
  /// The backend returns one `MemberDetail` row per collection membership,
  /// unpaginated and unfiltered, so rows are folded into one [AdminUser] per
  /// `userId` here. Search, filter and sort happen client-side.
  Future<List<AdminUser>> fetchUsers({CancelToken? cancelToken}) async {
    final r = await _guard(
      () => _dio.get<dynamic>(AdminApiPaths.users, cancelToken: cancelToken),
    );
    final data = r.data;
    final rows = data is List
        ? data
        : (data is Map<String, dynamic> ? data['items'] as List? : null) ??
              const [];
    return foldAdminUsers(
      rows.whereType<Map<String, dynamic>>().map(MemberDetail.fromJson),
    );
  }

  /// Groups membership rows by user, keeping the earliest join date and
  /// first-seen order.
  static List<AdminUser> foldAdminUsers(Iterable<MemberDetail> rows) {
    final byId = <String, AdminUser>{};
    for (final row in rows) {
      final membership = AdminUserMembership(
        groupId: row.groupId,
        groupName: row.groupName,
        roleId: row.roleId,
        roleName: row.roleName,
      );
      final existing = byId[row.userId];
      if (existing == null) {
        byId[row.userId] = AdminUser(
          id: row.userId,
          name: row.userName,
          email: row.userEmail,
          isBlocked: row.isBlocked,
          isSuperuser: row.isSuperuser,
          has2fa: row.has2fa,
          joinedAt: row.joinedAt,
          memberships: [membership],
        );
        continue;
      }
      final joined = existing.joinedAt;
      byId[row.userId] = existing.copyWith(
        joinedAt: joined == null || row.joinedAt.isBefore(joined)
            ? row.joinedAt
            : joined,
        memberships: [...existing.memberships, membership],
      );
    }
    return byId.values.toList();
  }

  /// Blocks a user via PUT /api/v1/admin/users/{id}/block `{"blocked": true}`.
  /// The body is required: the backend decodes it and an empty body never
  /// blocked anyone.
  Future<void> blockUser(String userId, {CancelToken? cancelToken}) async {
    await _guard(
      () => _dio.put<void>(
        AdminApiPaths.userBlock(userId),
        data: const {'blocked': true},
        cancelToken: cancelToken,
      ),
    );
  }

  /// Unblocks a user via the same PUT /api/v1/admin/users/{id}/block route
  /// with `{"blocked": false}` (the backend has no /unblock route).
  Future<void> unblockUser(String userId, {CancelToken? cancelToken}) async {
    await _guard(
      () => _dio.put<void>(
        AdminApiPaths.userBlock(userId),
        data: const {'blocked': false},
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

  /// Fetches unblock requests from GET /api/v1/admin/unblock-requests,
  /// newest first. [status] (`pending`, `approved`, `denied`) filters
  /// server-side; null returns every request.
  /// Handles both List and {items:[...]} response shapes.
  Future<List<UnblockRequest>> fetchUnblockRequests({
    String? status,
    CancelToken? cancelToken,
  }) async {
    final r = await _guard(
      () => _dio.get<dynamic>(
        AdminApiPaths.unblockRequests,
        queryParameters: {'status': ?status},
        cancelToken: cancelToken,
      ),
    );
    final data = r.data;
    final items = data is List
        ? data
        : (data as Map<String, dynamic>?)?['items'] as List? ?? const [];
    return items
        .whereType<Map<String, dynamic>>()
        .map(UnblockRequest.fromJson)
        .toList();
  }

  /// Counts pending unblock requests via
  /// GET /api/v1/admin/unblock-requests/count (`{"count": n}`).
  Future<int> fetchPendingUnblockCount({CancelToken? cancelToken}) async {
    final r = await _guard(
      () => _dio.get<dynamic>(
        '${AdminApiPaths.unblockRequests}/count',
        cancelToken: cancelToken,
      ),
    );
    final data = r.data;
    final count = data is Map<String, dynamic> ? data['count'] : null;
    return count is num ? count.toInt() : 0;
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
        : (data as Map<String, dynamic>?)?['items'] as List? ?? const [];
    return items
        .whereType<Map<String, dynamic>>()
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

  /// Fetches every user with their subscription (null when none) from
  /// GET /api/v1/admin/subscription/users. The backend returns a plain,
  /// unpaginated list.
  Future<List<UserSubscription>> fetchUserSubscriptions({
    CancelToken? cancelToken,
  }) async {
    final r = await _guard(
      () => _dio.get<dynamic>(
        AdminApiPaths.subscriptionUsers,
        cancelToken: cancelToken,
      ),
    );
    final data = r.data;
    final items = data is List
        ? data
        : (data is Map<String, dynamic> ? data['items'] as List? : null) ??
              const [];
    return items
        .whereType<Map<String, dynamic>>()
        .map(UserSubscription.fromJson)
        .toList();
  }

  /// Assigns a subscription tier to a user via
  /// PUT /api/v1/admin/subscription/users/{userId}. The backend decodes
  /// snake_case keys (`tier_id`, `expires_at`, `notes`). A null [expiresAt]
  /// or [notes] leaves an existing subscription's value unchanged (a new one
  /// gets none); an empty [notes] clears them.
  Future<void> assignUserTier(
    String userId,
    String tierId, {
    DateTime? expiresAt,
    String? notes,
    CancelToken? cancelToken,
  }) async {
    await _guard(
      () => _dio.put<void>(
        AdminApiPaths.subscriptionUser(userId),
        data: {
          'tier_id': tierId,
          'expires_at': expiresAt?.toUtc().toIso8601String(),
          if (notes != null) 'notes': notes.trim(),
        },
        cancelToken: cancelToken,
      ),
    );
  }

  /// Assigns [tierId] to each user in turn and returns the ids that failed.
  /// The backend's only bulk route (`/admin/subscription/bulk-assign`)
  /// ignores the body and gives every user the default tier, so it is not
  /// used. A cancel stops the loop and is rethrown.
  // ponytail: sequential per-user PUTs; fine for an admin selection.
  Future<List<String>> bulkAssignTier(
    List<String> userIds,
    String tierId, {
    CancelToken? cancelToken,
  }) async {
    final failed = <String>[];
    for (final userId in userIds) {
      try {
        await assignUserTier(userId, tierId, cancelToken: cancelToken);
      } on DioException catch (e) {
        if (e.type == DioExceptionType.cancel) rethrow;
        failed.add(userId);
      } catch (_) {
        failed.add(userId);
      }
    }
    return failed;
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
        : (data as Map<String, dynamic>?)?['items'] as List? ?? const [];
    return items
        .whereType<Map<String, dynamic>>()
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
        : (data as Map<String, dynamic>?)?['items'] as List? ?? const [];
    return items
        .whereType<Map<String, dynamic>>()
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
  /// PUT /api/v1/admin/collections/{id}/members/{userId}/role.
  /// The backend decodes `{"roleId": uuid}` (`AssignRoleBody`).
  Future<void> updateCollectionMemberRole(
    String collectionId,
    String userId,
    String roleId, {
    CancelToken? cancelToken,
  }) async {
    await _guard(
      () => _dio.put<void>(
        AdminCollectionsApiPaths.memberRole(collectionId, userId),
        data: {'roleId': roleId},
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
        : (data as Map<String, dynamic>?)?['items'] as List? ?? const [];
    // Go encodes an empty permissions slice as null.
    return items
        .whereType<Map<String, dynamic>>()
        .map(
          (m) => GroupRole.fromJson({
            ...m,
            'description': m['description'] ?? '',
            'permissions': m['permissions'] ?? const <String>[],
          }),
        )
        .toList();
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

  /// Saves the app name via PUT /api/v1/branding (`{"appName": ...}`).
  /// Returns the updated branding.
  Future<BrandingSettings> saveBranding(
    BrandingInput input, {
    CancelToken? cancelToken,
  }) async {
    final r = await _guard(
      () => _dio.put<Map<String, dynamic>>(
        AdminApiPaths.branding,
        data: input.toJson(),
        cancelToken: cancelToken,
      ),
    );
    return BrandingSettings.fromJson(r.data ?? {});
  }

  /// Uploads a logo via POST /api/v1/branding/logo (multipart field `file`).
  /// Bytes keep this working on web, where picked files have no path. The
  /// backend accepts PNG, JPEG or WebP with a matching extension.
  Future<BrandingSettings> uploadLogo(
    List<int> bytes,
    String filename, {
    CancelToken? cancelToken,
  }) async {
    final r = await _guard(
      () => _dio.post<Map<String, dynamic>>(
        AdminApiPaths.brandingLogo,
        data: FormData.fromMap({
          'file': MultipartFile.fromBytes(bytes, filename: filename),
        }),
        cancelToken: cancelToken,
      ),
    );
    return BrandingSettings.fromJson(r.data ?? {});
  }

  /// Fetches the custom logo bytes from GET /api/v1/branding/logo.
  /// Returns null when no custom logo is set (404).
  Future<List<int>?> fetchLogoBytes({CancelToken? cancelToken}) async {
    try {
      final r = await _guard(
        () => _dio.get<List<int>>(
          AdminApiPaths.brandingLogo,
          options: Options(responseType: ResponseType.bytes),
          cancelToken: cancelToken,
        ),
      );
      return r.data;
    } on DioException {
      rethrow;
    } catch (_) {
      return null;
    }
  }

  /// Deletes the logo via DELETE /api/v1/branding/logo.
  Future<BrandingSettings> deleteLogo({CancelToken? cancelToken}) async {
    final r = await _guard(
      () => _dio.delete<Map<String, dynamic>>(
        AdminApiPaths.brandingLogo,
        cancelToken: cancelToken,
      ),
    );
    return BrandingSettings.fromJson(r.data ?? {});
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
    final data = r.data ?? const <String, dynamic>{};
    return LandingPageContent.fromJson(data).copyWith(source: data);
  }

  /// Saves landing page content via PUT /api/v1/admin/landing-page.
  ///
  /// The backend replaces the whole document, so the hero / features /
  /// testimonials / CTA blocks from the last GET ([LandingPageContent.source])
  /// are sent back unchanged with the new `mode` and `customHtml`. The
  /// response echoes the stored (sanitized) document.
  Future<LandingPageContent> saveLandingPage(
    LandingPageContent content, {
    CancelToken? cancelToken,
  }) async {
    final body = <String, dynamic>{
      ...content.source,
      'mode': content.mode,
      'customHtml': content.customHtml,
    };
    final r = await _guard(
      () => _dio.put<Map<String, dynamic>>(
        AdminApiPaths.landingPage,
        data: body,
        cancelToken: cancelToken,
      ),
    );
    final data = r.data ?? body;
    return LandingPageContent.fromJson(data).copyWith(source: data);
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
  /// The response is wrapped: `{"item": AuthProviderOut}`.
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
    return AuthProvider.fromJson(_unwrapItem(r.data));
  }

  /// Updates an auth provider via PUT /api/v1/admin/auth/providers/{slug}.
  /// PUT replaces every field; an empty `clientSecret` keeps the stored one.
  Future<AuthProvider> updateAuthProvider(
    String slug,
    AuthProviderInput input, {
    CancelToken? cancelToken,
  }) async {
    final r = await _guard(
      () => _dio.put<Map<String, dynamic>>(
        AdminApiPaths.authProvider(slug),
        data: input.toJson(),
        cancelToken: cancelToken,
      ),
    );
    return AuthProvider.fromJson(_unwrapItem(r.data));
  }

  /// Deletes an auth provider via DELETE /api/v1/admin/auth/providers/{slug}.
  /// The backend answers 409 while users are linked; [force] disables the
  /// provider instead of deleting it.
  Future<void> deleteAuthProvider(
    String slug, {
    bool force = false,
    CancelToken? cancelToken,
  }) async {
    await _guard(
      () => _dio.delete<void>(
        AdminApiPaths.authProvider(slug),
        queryParameters: force ? const {'force': 'true'} : null,
        cancelToken: cancelToken,
      ),
    );
  }

  static Map<String, dynamic> _unwrapItem(Map<String, dynamic>? data) {
    final item = data?['item'];
    if (item is Map<String, dynamic>) return item;
    return data ?? const {};
  }

  // --- AI / MCP Config ---

  /// Fetches the active group's MCP configuration from GET /api/v1/mcp/config.
  Future<McpConfig> fetchMcpConfig({CancelToken? cancelToken}) async {
    final r = await _guard(
      () => _dio.get<Map<String, dynamic>>(
        AdminApiPaths.mcpConfig,
        cancelToken: cancelToken,
      ),
    );
    return McpConfig.fromJson(r.data ?? {});
  }

  /// Saves MCP configuration via PUT /api/v1/mcp/config (superuser + group
  /// owner). Returns the stored config.
  Future<McpConfig> saveMcpConfig(
    McpConfig config, {
    CancelToken? cancelToken,
  }) async {
    final r = await _guard(
      () => _dio.put<Map<String, dynamic>>(
        AdminApiPaths.mcpConfig,
        data: config.toJson(),
        cancelToken: cancelToken,
      ),
    );
    final data = r.data;
    return data == null ? config : McpConfig.fromJson(data);
  }

  // --- Backups ---

  /// Fetches completed exports from GET /api/v1/backups/files
  /// (a bare `repo.BackupJobOut` array).
  Future<List<BackupFile>> fetchBackups({CancelToken? cancelToken}) async {
    final r = await _guard(
      () => _dio.get<dynamic>(BackupsApiPaths.files, cancelToken: cancelToken),
    );
    final data = r.data;
    final items = data is List
        ? data
        : (data as Map<String, dynamic>?)?['items'] as List? ?? const [];
    return items
        .whereType<Map<String, dynamic>>()
        .map(BackupFile.fromJson)
        .toList();
  }

  /// Streams the ZIP archive from GET /api/v1/backups/files/{id} into
  /// [savePath]. The endpoint is authenticated, so the file is fetched
  /// through Dio rather than handed to the OS as a URL.
  Future<void> downloadBackup(
    String id,
    String savePath, {
    ProgressCallback? onReceiveProgress,
    CancelToken? cancelToken,
  }) async {
    await _guard(
      () => _dio.download(
        BackupsApiPaths.file(id),
        savePath,
        onReceiveProgress: onReceiveProgress,
        cancelToken: cancelToken,
      ),
    );
  }

  /// Fetches the ZIP archive bytes (web, where there is no file system).
  Future<List<int>> downloadBackupBytes(
    String id, {
    CancelToken? cancelToken,
  }) async {
    final r = await _guard(
      () => _dio.get<List<int>>(
        BackupsApiPaths.file(id),
        options: Options(responseType: ResponseType.bytes),
        cancelToken: cancelToken,
      ),
    );
    return r.data ?? const [];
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

  /// Starts an export via POST /api/v1/backups/export and returns the job id
  /// (`{"job_id": ...}`). An empty [modules] list means a full backup — the
  /// backend treats any non-empty list as a selective export. 409 while
  /// another job is running.
  Future<String> startExport(
    List<String> modules, {
    bool includeAttachments = true,
    CancelToken? cancelToken,
  }) async {
    final r = await _guard(
      () => _dio.post<Map<String, dynamic>>(
        BackupsApiPaths.export,
        data: {'modules': modules, 'include_attachments': includeAttachments},
        cancelToken: cancelToken,
      ),
    );
    return _jobId(r.data);
  }

  /// Validates an archive via POST /api/v1/backups/validate and returns its
  /// manifest. Pass [bytes] on web, where picked files have no path.
  Future<Map<String, dynamic>> validateBackup({
    String? filePath,
    List<int>? bytes,
    required String filename,
    CancelToken? cancelToken,
  }) async {
    final file = await _backupPart(filePath, bytes, filename);
    final r = await _guard(
      () => _dio.post<dynamic>(
        BackupsApiPaths.validate,
        data: FormData.fromMap({'file': file}),
        cancelToken: cancelToken,
      ),
    );
    final data = r.data;
    return data is Map<String, dynamic> ? data : const {};
  }

  /// Starts a restore via POST /api/v1/backups/import (multipart) and returns
  /// the job id. [strategy] is `merge` or `clean_restore` (destructive).
  Future<String> importBackup({
    String? filePath,
    List<int>? bytes,
    required String filename,
    required String strategy,
    CancelToken? cancelToken,
  }) async {
    final file = await _backupPart(filePath, bytes, filename);
    final r = await _guard(
      () => _dio.post<Map<String, dynamic>>(
        BackupsApiPaths.import_,
        data: FormData.fromMap({'file': file, 'strategy': strategy}),
        cancelToken: cancelToken,
      ),
    );
    return _jobId(r.data);
  }

  /// Lists module ids that support backup via GET /api/v1/backups/modules
  /// (a bare string array).
  Future<List<String>> fetchBackupModules({CancelToken? cancelToken}) async {
    final r = await _guard(
      () =>
          _dio.get<dynamic>(BackupsApiPaths.modules, cancelToken: cancelToken),
    );
    final data = r.data;
    return data is List ? data.whereType<String>().toList() : const [];
  }

  static Future<MultipartFile> _backupPart(
    String? filePath,
    List<int>? bytes,
    String filename,
  ) async {
    if (bytes != null) {
      return MultipartFile.fromBytes(bytes, filename: filename);
    }
    if (filePath != null) {
      return MultipartFile.fromFile(filePath, filename: filename);
    }
    throw ArgumentError('filePath or bytes is required');
  }

  static String _jobId(Map<String, dynamic>? data) {
    final id = data?['job_id'] ?? data?['id'];
    if (id is String && id.isNotEmpty) return id;
    throw const FormatException('Backup job response has no job_id');
  }

  // --- Backup Schedules ---

  /// Fetches scheduled backups from GET /api/v1/backups/schedules
  /// (a bare `kernel.BackupScheduleOut` array).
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
        : (data as Map<String, dynamic>?)?['items'] as List? ?? const [];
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
  /// Returns one status string per destination label.
  Future<Map<String, dynamic>> testScheduleDestinations(
    String id, {
    CancelToken? cancelToken,
  }) async {
    final r = await _guard(
      () => _dio.post<dynamic>(
        BackupsApiPaths.scheduleDestinations(id),
        cancelToken: cancelToken,
      ),
    );
    final data = r.data;
    return data is Map<String, dynamic> ? data : const {};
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

  /// Replaces the support links via PUT /api/v1/branding/support-links.
  /// Drops entries with an empty label or url and trims both: Go's
  /// `url.Parse` rejects a leading space, which would 400 the whole list.
  Future<void> updateSupportLinks(
    List<SupportLink> links, {
    CancelToken? cancelToken,
  }) async {
    final filtered = links
        .map(
          (l) => SupportLink(
            label: l.label.trim(),
            url: l.url.trim(),
            icon: l.icon,
          ),
        )
        .where((l) => l.label.isNotEmpty && l.url.isNotEmpty)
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
          'documentation': links.documentation.trim(),
          'reportBug': links.reportBug.trim(),
          'requestFeature': links.requestFeature.trim(),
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
