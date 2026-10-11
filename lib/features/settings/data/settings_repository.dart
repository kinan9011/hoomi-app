import 'dart:io';
import 'dart:typed_data';

import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/api/actions_api_paths.dart';
import '../../../core/api/api_error_mapper.dart';
import '../../../core/api/dio_provider.dart';
import '../../../core/api/mcp_api_paths.dart';
import '../../../core/api/settings_api_paths.dart';
import '../../../core/api/notifications_api_paths.dart';
import '../../../core/logging/logs.dart';
import '../../../core/offline/last_known_cache.dart';
import '../../auth/models/auth_models.dart';
import '../../_shared/currencies/currencies_models.dart';
import '../models/mcp_models.dart';
import '../models/settings_models.dart';

final settingsRepositoryProvider = Provider<SettingsRepository>((ref) {
  return SettingsRepository(ref.watch(dioProvider));
});

class SettingsRepository {
  const SettingsRepository(this._dio);

  final Dio _dio;

  /// Fetches the current user's full profile from GET /api/v1/users/self.
  Future<AuthUser> fetchProfile({CancelToken? cancelToken}) async {
    final response = await _guard(
      () => _dio.get<Map<String, dynamic>>(
        SettingsApiPaths.usersSelf,
        cancelToken: cancelToken,
      ),
    );
    return WrappedAuthUser.fromJson(response.data ?? const {}).item;
  }

  /// Updates the user's profile via PUT /api/v1/users/self.
  /// The PUT response returns a partial UserUpdate shape, not a full AuthUser.
  /// This method re-fetches via GET after a successful PUT (Pitfall 1 in RESEARCH.md).
  Future<AuthUser> updateProfile(
    UserUpdateRequest request, {
    CancelToken? cancelToken,
  }) async {
    await _guard(
      () => _dio.put<Map<String, dynamic>>(
        SettingsApiPaths.usersSelf,
        data: request.toJson(),
        cancelToken: cancelToken,
      ),
    );
    // Re-fetch full AuthUser — do NOT parse the PUT response body.
    return fetchProfile();
  }

  /// Changes the user's password via PUT /api/v1/users/change-password.
  /// Uses put(void) to avoid Dio parsing the HTTP 204 empty body (Pitfall 6).
  Future<void> changePassword({
    required String current,
    required String newPassword,
    CancelToken? cancelToken,
  }) async {
    await _guard(
      () => _dio.put<void>(
        SettingsApiPaths.usersChangePassword,
        data: {'current': current, 'new': newPassword},
        cancelToken: cancelToken,
      ),
    );
    // Returns 204 No Content — no body to parse.
  }

  /// Fetches the group info from GET /api/v1/groups.
  /// Falls back to the last fetched group when offline so the home screen
  /// and AppBar still render (see [fetchWithLastKnown]).
  Future<GroupInfo> fetchGroup({CancelToken? cancelToken}) {
    return fetchWithLastKnown(
      key: 'group',
      fetch: () async {
        final r = await _guard(
          () => _dio.get<Map<String, dynamic>>(
            SettingsApiPaths.groups,
            cancelToken: cancelToken,
          ),
        );
        return GroupInfo.fromJson(r.data ?? {});
      },
      toJson: (g) => g.toJson(),
      fromJson: GroupInfo.fromJson,
    );
  }

  /// Fetches all groups the user belongs to from GET /api/v1/groups/all.
  Future<List<GroupInfo>> fetchAllGroups({CancelToken? cancelToken}) async {
    final r = await _guard(
      () => _dio.get<dynamic>(
        SettingsApiPaths.groupsAll,
        cancelToken: cancelToken,
      ),
    );
    final data = r.data;
    final items = data is List
        ? data
        : (data as Map<String, dynamic>)['items'] as List? ?? [];
    return items.cast<Map<String, dynamic>>().map(GroupInfo.fromJson).toList();
  }

  /// Fetches the supported currencies list from GET /api/v1/currencies.
  /// Wire shape: `[{ code, name, symbol }, ...]`.
  Future<List<CurrencyDto>> fetchCurrencies({CancelToken? cancelToken}) async {
    final r = await _guard(
      () => _dio.get<dynamic>(
        CurrenciesApiPaths.currencies,
        cancelToken: cancelToken,
      ),
    );
    final data = r.data;
    final items = data is List
        ? data
        : (data as Map<String, dynamic>)['items'] as List? ?? [];
    return items
        .cast<Map<String, dynamic>>()
        .map(CurrencyDto.fromJson)
        .toList(growable: false);
  }

  /// Updates the group via PUT /api/v1/groups (204 No Content).
  /// Sends all three fields always (per RESEARCH.md A3).
  Future<void> updateGroup({
    required String name,
    required String currency,
    required int warrantyAlertDays,
    CancelToken? cancelToken,
  }) async {
    await _guard(
      () => _dio.put<void>(
        SettingsApiPaths.groups,
        data: {
          'name': name,
          'currency': currency,
          'warrantyAlertDays': warrantyAlertDays,
        },
        cancelToken: cancelToken,
      ),
    );
  }

  /// Fetches all group members from GET /api/v1/groups/members.
  Future<List<GroupMember>> fetchMembers({CancelToken? cancelToken}) async {
    final r = await _guard(
      () => _dio.get<dynamic>(
        SettingsApiPaths.groupsMembers,
        cancelToken: cancelToken,
      ),
    );
    final data = r.data;
    final items = data is List
        ? data
        : (data as Map<String, dynamic>)['items'] as List? ?? [];
    return items
        .cast<Map<String, dynamic>>()
        .map(GroupMember.fromJson)
        .toList();
  }

  /// Adds a member by userId via POST /api/v1/groups/members (204 No Content).
  Future<void> addMember(String userId, {CancelToken? cancelToken}) async {
    await _guard(
      () => _dio.post<void>(
        SettingsApiPaths.groupsMembers,
        data: {'userId': userId},
        cancelToken: cancelToken,
      ),
    );
  }

  /// Removes a member via DELETE /api/v1/groups/members/{id} (204 No Content).
  Future<void> removeMember(String id, {CancelToken? cancelToken}) async {
    await _guard(
      () => _dio.delete<void>(
        SettingsApiPaths.groupsMember(id),
        cancelToken: cancelToken,
      ),
    );
  }

  /// Updates a member's role via PUT /api/v1/groups/members/{id}/role (204 No Content).
  Future<void> updateMemberRole(
    String id,
    String role, {
    CancelToken? cancelToken,
  }) async {
    await _guard(
      () => _dio.put<void>(
        SettingsApiPaths.groupsMemberRole(id),
        data: {'role': role},
        cancelToken: cancelToken,
      ),
    );
  }

  /// Fetches group storage quota from GET /api/v1/groups/storage.
  Future<GroupStorageInfo> fetchGroupStorage({CancelToken? cancelToken}) async {
    final r = await _guard(
      () => _dio.get<Map<String, dynamic>>(
        SettingsApiPaths.groupsStorage,
        cancelToken: cancelToken,
      ),
    );
    return GroupStorageInfo.fromJson(r.data ?? {});
  }

  /// Updates group storage limit via PUT /api/v1/groups/storage.
  /// Owner/admin only — enforcement is server-side.
  Future<GroupStorageInfo> updateGroupStorage(
    int limitBytes, {
    CancelToken? cancelToken,
  }) async {
    final r = await _guard(
      () => _dio.put<Map<String, dynamic>>(
        SettingsApiPaths.groupsStorage,
        data: {'limitBytes': limitBytes},
        cancelToken: cancelToken,
      ),
    );
    return GroupStorageInfo.fromJson(r.data ?? {});
  }

  /// Fetches all group invitations from GET /api/v1/groups/invitations.
  Future<List<GroupInvitation>> fetchInvitations({
    CancelToken? cancelToken,
  }) async {
    final r = await _guard(
      () => _dio.get<dynamic>(
        SettingsApiPaths.groupsInvitations,
        cancelToken: cancelToken,
      ),
    );
    final data = r.data;
    final items = data is List
        ? data
        : (data as Map<String, dynamic>)['items'] as List? ?? [];
    return items
        .cast<Map<String, dynamic>>()
        .map(GroupInvitation.fromJson)
        .toList();
  }

  /// Creates an invitation via POST /api/v1/groups/invitations.
  Future<GroupInvitation> createInvitation({
    String? role,
    CancelToken? cancelToken,
  }) async {
    final r = await _guard(
      () => _dio.post<Map<String, dynamic>>(
        SettingsApiPaths.groupsInvitations,
        data: role != null ? {'role': role} : {},
        cancelToken: cancelToken,
      ),
    );
    return GroupInvitation.fromJson(r.data ?? {});
  }

  /// Deletes an invitation via DELETE /api/v1/groups/invitations/{id} (204 No Content).
  Future<void> deleteInvitation(String id, {CancelToken? cancelToken}) async {
    await _guard(
      () => _dio.delete<void>(
        SettingsApiPaths.groupsInvitation(id),
        cancelToken: cancelToken,
      ),
    );
  }

  // --- Roles ---

  /// Fetches all custom roles from GET /api/v1/roles.
  Future<List<GroupRole>> fetchRoles({CancelToken? cancelToken}) async {
    final r = await _guard(
      () => _dio.get<dynamic>(SettingsApiPaths.roles, cancelToken: cancelToken),
    );
    final data = r.data;
    final items = data is List
        ? data
        : (data as Map<String, dynamic>)['items'] as List? ?? [];
    return items.cast<Map<String, dynamic>>().map(GroupRole.fromJson).toList();
  }

  /// Fetches permission categories from GET /api/v1/permissions.
  Future<List<RolePermissionCategory>> fetchPermissions({
    CancelToken? cancelToken,
  }) async {
    final r = await _guard(
      () => _dio.get<dynamic>(
        SettingsApiPaths.permissions,
        cancelToken: cancelToken,
      ),
    );
    final list = r.data as List;
    return list
        .cast<Map<String, dynamic>>()
        .map(RolePermissionCategory.fromJson)
        .toList();
  }

  /// Creates a custom role via POST /api/v1/roles.
  Future<GroupRole> createRole(
    String name,
    String description,
    List<String> permissions, {
    CancelToken? cancelToken,
  }) async {
    final r = await _guard(
      () => _dio.post<Map<String, dynamic>>(
        SettingsApiPaths.roles,
        data: {
          'name': name,
          'description': description,
          'permissions': permissions,
        },
        cancelToken: cancelToken,
      ),
    );
    return GroupRole.fromJson(r.data ?? {});
  }

  /// Updates a role via PUT /api/v1/roles/{id} (204 No Content).
  Future<void> updateRole(
    String id,
    String name,
    String description,
    List<String> permissions, {
    CancelToken? cancelToken,
  }) async {
    await _guard(
      () => _dio.put<void>(
        SettingsApiPaths.role(id),
        data: {
          'name': name,
          'description': description,
          'permissions': permissions,
        },
        cancelToken: cancelToken,
      ),
    );
  }

  /// Deletes a role via DELETE /api/v1/roles/{id} (204 No Content).
  Future<void> deleteRole(String id, {CancelToken? cancelToken}) async {
    await _guard(
      () => _dio.delete<void>(
        SettingsApiPaths.role(id),
        cancelToken: cancelToken,
      ),
    );
  }

  // --- Notifiers ---

  /// Fetches all notifiers from GET /api/v1/notifiers.
  Future<List<GroupNotifier>> fetchNotifiers({CancelToken? cancelToken}) async {
    final r = await _guard(
      () => _dio.get<dynamic>(
        SettingsApiPaths.notifiers,
        cancelToken: cancelToken,
      ),
    );
    final data = r.data;
    final items = data is List
        ? data
        : (data as Map<String, dynamic>)['items'] as List? ?? [];
    return items
        .cast<Map<String, dynamic>>()
        .map(GroupNotifier.fromJson)
        .toList();
  }

  /// Creates a notifier via POST /api/v1/notifiers.
  Future<GroupNotifier> createNotifier(
    String name,
    String url,
    bool isActive, {
    CancelToken? cancelToken,
  }) async {
    final r = await _guard(
      () => _dio.post<Map<String, dynamic>>(
        SettingsApiPaths.notifiers,
        data: {'name': name, 'url': url, 'isActive': isActive},
        cancelToken: cancelToken,
      ),
    );
    return GroupNotifier.fromJson(r.data ?? {});
  }

  /// Updates a notifier via PUT /api/v1/notifiers/{id} (204 No Content).
  /// [url] is optional — only sent when non-null.
  Future<void> updateNotifier(
    String id, {
    required String name,
    String? url,
    required bool isActive,
    CancelToken? cancelToken,
  }) async {
    await _guard(
      () => _dio.put<void>(
        SettingsApiPaths.notifier(id),
        data: {'name': name, 'url': url, 'isActive': isActive},
        cancelToken: cancelToken,
      ),
    );
  }

  /// Deletes a notifier via DELETE /api/v1/notifiers/{id} (204 No Content).
  Future<void> deleteNotifier(String id, {CancelToken? cancelToken}) async {
    await _guard(
      () => _dio.delete<void>(
        SettingsApiPaths.notifier(id),
        cancelToken: cancelToken,
      ),
    );
  }

  /// Sends a test notification via POST /api/v1/notifiers/test.
  Future<void> testNotifier(String id, {CancelToken? cancelToken}) async {
    await _guard(
      () => _dio.post<void>(
        SettingsApiPaths.notifierTest,
        data: {'id': id},
        cancelToken: cancelToken,
      ),
    );
  }

  // --- Shares ---

  /// Fetches all share links from GET /api/v1/shares.
  Future<List<GroupShare>> fetchShares({CancelToken? cancelToken}) async {
    final r = await _guard(
      () =>
          _dio.get<dynamic>(SettingsApiPaths.shares, cancelToken: cancelToken),
    );
    final data = r.data;
    final items = data is List
        ? data
        : (data as Map<String, dynamic>)['items'] as List? ?? [];
    return items.cast<Map<String, dynamic>>().map(GroupShare.fromJson).toList();
  }

  /// Creates a share link via POST /api/v1/shares with optional expiry and scope.
  Future<GroupShare> createShare(
    CreateShareRequest request, {
    CancelToken? cancelToken,
  }) async {
    final r = await _guard(
      () => _dio.post<Map<String, dynamic>>(
        SettingsApiPaths.shares,
        data: {
          for (final e in request.toJson().entries)
            if (e.value != null) e.key: e.value,
        },
        cancelToken: cancelToken,
      ),
    );
    return GroupShare.fromJson(r.data ?? {});
  }

  /// Deletes a share link via DELETE /api/v1/shares/{id} (204 No Content).
  Future<void> deleteShare(String id, {CancelToken? cancelToken}) async {
    await _guard(
      () => _dio.delete<void>(
        SettingsApiPaths.share(id),
        cancelToken: cancelToken,
      ),
    );
  }

  // --- Subscription ---

  /// Returns subscription tier/status from GET /api/v1/users/self/subscription.
  Future<UserSubscriptionDetail> fetchSubscriptionDetail({
    CancelToken? cancelToken,
  }) async {
    final r = await _guard(
      () => _dio.get<Map<String, dynamic>>(
        SettingsApiPaths.usersSelfSubscription,
        cancelToken: cancelToken,
      ),
    );
    return UserSubscriptionDetail.fromJson(r.data ?? {});
  }

  /// Returns usage quotas from GET /api/v1/users/self/usage.
  Future<UserUsage> fetchUsage({CancelToken? cancelToken}) async {
    final r = await _guard(
      () => _dio.get<Map<String, dynamic>>(
        SettingsApiPaths.usersSelfUsage,
        cancelToken: cancelToken,
      ),
    );
    return UserUsage.fromJson(r.data ?? {});
  }

  /// Returns last 5 payment entries from GET /api/v1/users/self/payments.
  Future<List<PaymentEntry>> fetchPayments({CancelToken? cancelToken}) async {
    final r = await _guard(
      () => _dio.get<dynamic>(
        SettingsApiPaths.usersSelfPayments,
        cancelToken: cancelToken,
      ),
    );
    final data = r.data;
    final items = data is List
        ? data
        : (data as Map<String, dynamic>)['items'] as List? ?? [];
    return items
        .cast<Map<String, dynamic>>()
        .map(PaymentEntry.fromJson)
        .take(5)
        .toList();
  }

  /// Cancels the active subscription via POST /api/v1/subscription/cancel (204).
  Future<void> cancelSubscription({CancelToken? cancelToken}) async {
    await _guard(
      () => _dio.post<void>(
        SettingsApiPaths.subscriptionCancel,
        data: {},
        cancelToken: cancelToken,
      ),
    );
  }

  // --- Backup ---

  /// Exports a backup archive via POST /api/v1/backups/export.
  /// [modules] filters which data is included (empty = all).
  Future<Uint8List> exportBackup(
    List<String> modules, {
    CancelToken? cancelToken,
  }) async {
    final r = await _guard(
      () => _dio.post<List<int>>(
        SettingsApiPaths.backupsExport,
        data: {'modules': modules},
        options: Options(responseType: ResponseType.bytes),
        cancelToken: cancelToken,
      ),
    );
    return Uint8List.fromList(r.data ?? []);
  }

  /// Imports a backup archive via POST /api/v1/backups/import (204).
  /// [strategy] is one of 'merge' or 'replace'.
  Future<void> importBackup(
    File file,
    String strategy, {
    CancelToken? cancelToken,
  }) async {
    final formData = FormData.fromMap({
      'file': await MultipartFile.fromFile(file.path, filename: 'backup.zip'),
      'strategy': strategy,
    });
    await _guard(
      () => _dio.post<void>(
        SettingsApiPaths.backupsImport,
        data: formData,
        cancelToken: cancelToken,
      ),
    );
  }

  // --- Trash ---

  /// Returns all soft-deleted items from GET /api/v1/trash.
  Future<List<TrashItem>> fetchTrash({CancelToken? cancelToken}) async {
    final r = await _guard(
      () => _dio.get<dynamic>(SettingsApiPaths.trash, cancelToken: cancelToken),
    );
    final data = r.data;
    final items = data is List
        ? data
        : (data as Map<String, dynamic>)['items'] as List? ?? [];
    return items.cast<Map<String, dynamic>>().map(TrashItem.fromJson).toList();
  }

  /// Restores a trashed item via POST /api/v1/trash/{id}/restore (204).
  Future<void> restoreTrashItem(String id, {CancelToken? cancelToken}) async {
    await _guard(
      () => _dio.post<void>(
        SettingsApiPaths.trashRestore(id),
        cancelToken: cancelToken,
      ),
    );
  }

  // --- Utilities ---

  /// POST /api/v1/actions/ensure-asset-ids — backfill missing asset IDs.
  Future<void> runEnsureAssetIds({CancelToken? cancelToken}) async {
    await _guard(
      () => _dio.post<void>(
        ActionsApiPaths.ensureAssetIds,
        data: {},
        cancelToken: cancelToken,
      ),
    );
  }

  /// POST /api/v1/actions/set-primary-photos — promote one photo per item.
  Future<void> runSetPrimaryPhotos({CancelToken? cancelToken}) async {
    await _guard(
      () => _dio.post<void>(
        ActionsApiPaths.setPrimaryPhotos,
        data: {},
        cancelToken: cancelToken,
      ),
    );
  }

  /// POST /api/v1/actions/create-missing-thumbnails — generate thumbnails.
  Future<void> runCreateMissingThumbnails({CancelToken? cancelToken}) async {
    await _guard(
      () => _dio.post<void>(
        ActionsApiPaths.createMissingThumbnails,
        data: {},
        cancelToken: cancelToken,
      ),
    );
  }

  /// POST /api/v1/actions/zero-item-time-fields — zero out invalid timestamps.
  Future<void> runZeroItemTimeFields({CancelToken? cancelToken}) async {
    await _guard(
      () => _dio.post<void>(
        ActionsApiPaths.zeroItemTimeFields,
        data: {},
        cancelToken: cancelToken,
      ),
    );
  }

  /// POST /api/v1/actions/ensure-import-refs — backfill missing import source IDs.
  Future<void> runEnsureImportRefs({CancelToken? cancelToken}) async {
    await _guard(
      () => _dio.post<void>(
        ActionsApiPaths.ensureImportRefs,
        data: {},
        cancelToken: cancelToken,
      ),
    );
  }

  /// POST /api/v1/actions/wipe-inventory — permanently deletes all items.
  /// Server enforces its own confirmation gate; the client-side
  /// 'DELETE' confirmation is performed by the ToolsController.
  Future<void> wipeInventory({CancelToken? cancelToken}) async {
    await _guard(
      () => _dio.post<void>(
        ActionsApiPaths.wipeInventory,
        cancelToken: cancelToken,
      ),
    );
  }

  // ─── API Keys ────────────────────────────────────────────────────────────────

  /// Fetches all API keys from GET /api/v1/api-keys.
  Future<List<ApiKey>> fetchApiKeys({CancelToken? cancelToken}) async {
    final r = await _guard(
      () => _dio.get<List<dynamic>>(
        SettingsApiPaths.apiKeys,
        cancelToken: cancelToken,
      ),
    );
    return (r.data ?? [])
        .cast<Map<String, dynamic>>()
        .map(ApiKey.fromJson)
        .toList();
  }

  /// Creates an API key via POST /api/v1/api-keys.
  Future<ApiKey> createApiKey(String name, {CancelToken? cancelToken}) async {
    final r = await _guard(
      () => _dio.post<Map<String, dynamic>>(
        SettingsApiPaths.apiKeys,
        data: {'name': name},
        cancelToken: cancelToken,
      ),
    );
    return ApiKey.fromJson(r.data ?? {});
  }

  /// Deletes an API key via DELETE /api/v1/api-keys/{id} (204 No Content).
  Future<void> deleteApiKey(String id, {CancelToken? cancelToken}) async {
    await _guard(
      () => _dio.delete<void>(
        SettingsApiPaths.apiKey(id),
        cancelToken: cancelToken,
      ),
    );
  }

  // ─── Notification Log ────────────────────────────────────────────────────────

  /// Fetches notification log entries from GET /api/v1/notifications/log.
  /// All parameters are optional query filters.
  Future<List<NotificationLogEntry>> fetchNotificationLog({
    String? topic,
    String? status,
    int? limit,
    CancelToken? cancelToken,
  }) async {
    final r = await _guard(
      () => _dio.get<dynamic>(
        NotificationsApiPaths.log,
        queryParameters: {
          if (topic != null) 'topic': topic,
          if (status != null) 'status': status,
          if (limit != null) 'limit': limit,
        },
        cancelToken: cancelToken,
      ),
    );
    final data = r.data;
    final items = data is List
        ? data
        : (data as Map<String, dynamic>)['items'] as List? ?? [];
    return items
        .cast<Map<String, dynamic>>()
        .map(NotificationLogEntry.fromJson)
        .toList();
  }

  /// Clears all notification log entries via DELETE /api/v1/notifications/log.
  Future<void> clearNotificationLog({CancelToken? cancelToken}) async {
    await _guard(
      () => _dio.delete<void>(
        NotificationsApiPaths.log,
        cancelToken: cancelToken,
      ),
    );
  }

  // ─── MCP (Model Context Protocol) ────────────────────────────────────────────

  /// GET /api/v1/mcp/config.
  Future<McpConfig> getMcpConfig({CancelToken? cancelToken}) async {
    final response = await _guard(
      () => _dio.get<Map<String, dynamic>>(
        McpApiPaths.mcpConfig,
        cancelToken: cancelToken,
      ),
    );
    return McpConfig.fromJson(response.data!);
  }

  /// PUT /api/v1/mcp/config.
  Future<McpConfig> updateMcpConfig(
    McpConfig config, {
    CancelToken? cancelToken,
  }) async {
    final response = await _guard(
      () => _dio.put<Map<String, dynamic>>(
        McpApiPaths.mcpConfig,
        data: config.toJson(),
        cancelToken: cancelToken,
      ),
    );
    return McpConfig.fromJson(response.data!);
  }

  Future<Response<T>> _guard<T>(Future<Response<T>> Function() request) async {
    try {
      return await request();
    } on DioException catch (de) {
      if (de.type == DioExceptionType.cancel) rethrow;
      printError(de, de.stackTrace, '[SettingsRepository] request failed');
      // If an interceptor already mapped the error to a typed exception, re-throw it.
      final inner = de.error;
      if (inner is Exception) throw inner;
      // Otherwise map from the raw DioException so the original is never swallowed.
      throw ApiErrorMapper.map(de);
    }
  }
}
