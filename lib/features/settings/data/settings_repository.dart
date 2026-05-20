import 'dart:io';
import 'dart:typed_data';

import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/api/api_error_mapper.dart';
import '../../../core/api/dio_provider.dart';
import '../../auth/models/auth_models.dart';
import '../../notifications/models/notification_models.dart';
import '../models/settings_models.dart';

final settingsRepositoryProvider = Provider<SettingsRepository>((ref) {
  return SettingsRepository(ref.read(dioProvider));
});

class SettingsRepository {
  const SettingsRepository(this._dio);

  final Dio _dio;

  /// Fetches the current user's full profile from GET /api/v1/users/self.
  Future<AuthUser> fetchProfile() async {
    final response = await _guard(
      () => _dio.get<Map<String, dynamic>>('/api/v1/users/self'),
    );
    return WrappedAuthUser.fromJson(response.data ?? const {}).item;
  }

  /// Updates the user's profile via PUT /api/v1/users/self.
  /// The PUT response returns a partial UserUpdate shape, not a full AuthUser.
  /// This method re-fetches via GET after a successful PUT (Pitfall 1 in RESEARCH.md).
  Future<AuthUser> updateProfile(UserUpdateRequest request) async {
    await _guard(
      () => _dio.put<Map<String, dynamic>>(
        '/api/v1/users/self',
        data: request.toJson(),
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
  }) async {
    await _guard(
      () => _dio.put<void>(
        '/api/v1/users/change-password',
        data: {'current': current, 'new': newPassword},
      ),
    );
    // Returns 204 No Content — no body to parse.
  }

  /// Fetches the group info from GET /api/v1/groups.
  Future<GroupInfo> fetchGroup() async {
    final r = await _guard(
      () => _dio.get<Map<String, dynamic>>('/api/v1/groups'),
    );
    return GroupInfo.fromJson(r.data ?? {});
  }

  /// Fetches all groups the user belongs to from GET /api/v1/groups/all.
  Future<List<GroupInfo>> fetchAllGroups() async {
    final r = await _guard(
      () => _dio.get<dynamic>('/api/v1/groups/all'),
    );
    final data = r.data;
    final items = data is List ? data : (data as Map<String, dynamic>)['items'] as List? ?? [];
    return items.cast<Map<String, dynamic>>().map(GroupInfo.fromJson).toList();
  }

  /// Updates the group via PUT /api/v1/groups (204 No Content).
  /// Sends all three fields always (per RESEARCH.md A3).
  Future<void> updateGroup({
    required String name,
    required String currency,
    required int warrantyAlertDays,
  }) async {
    await _guard(
      () => _dio.put<void>(
        '/api/v1/groups',
        data: {
          'name': name,
          'currency': currency,
          'warrantyAlertDays': warrantyAlertDays,
        },
      ),
    );
  }

  /// Fetches all group members from GET /api/v1/groups/members/details (includes role + joinedAt).
  Future<List<GroupMember>> fetchMembers() async {
    final r = await _guard(
      () => _dio.get<dynamic>('/api/v1/groups/members/details'),
    );
    final data = r.data;
    final items =
        data is List ? data : (data as Map<String, dynamic>)['items'] as List? ?? [];
    return items
        .cast<Map<String, dynamic>>()
        .map(GroupMember.fromJson)
        .toList();
  }

  /// Removes a member via DELETE /api/v1/groups/members/{id} (204 No Content).
  Future<void> removeMember(String id) async {
    await _guard(
      () => _dio.delete<void>('/api/v1/groups/members/$id'),
    );
  }

  /// Updates a member's role via PUT /api/v1/groups/members/{id}/role (204 No Content).
  Future<void> updateMemberRole(String id, String role) async {
    await _guard(
      () => _dio.put<void>(
        '/api/v1/groups/members/$id/role',
        data: {'role': role},
      ),
    );
  }

  /// Fetches all group invitations from GET /api/v1/groups/invitations.
  Future<List<GroupInvitation>> fetchInvitations() async {
    final r = await _guard(
      () => _dio.get<dynamic>('/api/v1/groups/invitations'),
    );
    final data = r.data;
    final items =
        data is List ? data : (data as Map<String, dynamic>)['items'] as List? ?? [];
    return items
        .cast<Map<String, dynamic>>()
        .map(GroupInvitation.fromJson)
        .toList();
  }

  /// Creates an invitation via POST /api/v1/groups/invitations.
  Future<GroupInvitation> createInvitation({String? role}) async {
    final r = await _guard(
      () => _dio.post<Map<String, dynamic>>(
        '/api/v1/groups/invitations',
        data: role != null ? {'role': role} : {},
      ),
    );
    return GroupInvitation.fromJson(r.data ?? {});
  }

  /// Deletes an invitation via DELETE /api/v1/groups/invitations/{id} (204 No Content).
  Future<void> deleteInvitation(String id) async {
    await _guard(
      () => _dio.delete<void>('/api/v1/groups/invitations/$id'),
    );
  }

  // --- Roles ---

  /// Fetches all custom roles from GET /api/v1/roles.
  Future<List<GroupRole>> fetchRoles() async {
    final r = await _guard(() => _dio.get<dynamic>('/api/v1/roles'));
    final data = r.data;
    final items =
        data is List ? data : (data as Map<String, dynamic>)['items'] as List? ?? [];
    return items.cast<Map<String, dynamic>>().map(GroupRole.fromJson).toList();
  }

  /// Fetches permission categories from GET /api/v1/permissions.
  Future<List<RolePermissionCategory>> fetchPermissions() async {
    final r = await _guard(() => _dio.get<dynamic>('/api/v1/permissions'));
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
    List<String> permissions,
  ) async {
    final r = await _guard(
      () => _dio.post<Map<String, dynamic>>(
        '/api/v1/roles',
        data: {'name': name, 'description': description, 'permissions': permissions},
      ),
    );
    return GroupRole.fromJson(r.data ?? {});
  }

  /// Updates a role via PUT /api/v1/roles/{id} (204 No Content).
  Future<void> updateRole(
    String id,
    String name,
    String description,
    List<String> permissions,
  ) async {
    await _guard(
      () => _dio.put<void>(
        '/api/v1/roles/$id',
        data: {'name': name, 'description': description, 'permissions': permissions},
      ),
    );
  }

  /// Deletes a role via DELETE /api/v1/roles/{id} (204 No Content).
  Future<void> deleteRole(String id) async {
    await _guard(() => _dio.delete<void>('/api/v1/roles/$id'));
  }

  // --- Notifiers ---

  /// Fetches all notifiers from GET /api/v1/notifiers.
  Future<List<GroupNotifier>> fetchNotifiers() async {
    final r = await _guard(() => _dio.get<dynamic>('/api/v1/notifiers'));
    final data = r.data;
    final items =
        data is List ? data : (data as Map<String, dynamic>)['items'] as List? ?? [];
    return items
        .cast<Map<String, dynamic>>()
        .map(GroupNotifier.fromJson)
        .toList();
  }

  /// Creates a notifier via POST /api/v1/notifiers.
  Future<GroupNotifier> createNotifier(
    String name,
    String url,
    bool isActive,
  ) async {
    final r = await _guard(
      () => _dio.post<Map<String, dynamic>>(
        '/api/v1/notifiers',
        data: {'name': name, 'url': url, 'isActive': isActive},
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
  }) async {
    await _guard(
      () => _dio.put<void>(
        '/api/v1/notifiers/$id',
        data: {'name': name, 'url': url, 'isActive': isActive},
      ),
    );
  }

  /// Deletes a notifier via DELETE /api/v1/notifiers/{id} (204 No Content).
  Future<void> deleteNotifier(String id) async {
    await _guard(() => _dio.delete<void>('/api/v1/notifiers/$id'));
  }

  /// Sends a test notification via POST /api/v1/notifiers/test.
  Future<void> testNotifier(String id) async {
    await _guard(
      () => _dio.post<void>('/api/v1/notifiers/test', data: {'id': id}),
    );
  }

  // --- Shares ---

  /// Fetches all share links from GET /api/v1/shares.
  Future<List<GroupShare>> fetchShares() async {
    final r = await _guard(() => _dio.get<dynamic>('/api/v1/shares'));
    final data = r.data;
    final items =
        data is List ? data : (data as Map<String, dynamic>)['items'] as List? ?? [];
    return items
        .cast<Map<String, dynamic>>()
        .map(GroupShare.fromJson)
        .toList();
  }

  /// Creates a share link via POST /api/v1/shares with optional expiry and scope.
  Future<GroupShare> createShare(CreateShareRequest request) async {
    final r = await _guard(
      () => _dio.post<Map<String, dynamic>>(
        '/api/v1/shares',
        data: {
          for (final e in request.toJson().entries)
            if (e.value != null) e.key: e.value,
        },
      ),
    );
    return GroupShare.fromJson(r.data ?? {});
  }

  /// Deletes a share link via DELETE /api/v1/shares/{id} (204 No Content).
  Future<void> deleteShare(String id) async {
    await _guard(() => _dio.delete<void>('/api/v1/shares/$id'));
  }

  // --- Subscription ---

  /// Returns subscription tier/status from GET /api/v1/users/self/subscription.
  Future<UserSubscriptionDetail> fetchSubscriptionDetail() async {
    final r = await _guard(
      () => _dio.get<Map<String, dynamic>>('/api/v1/users/self/subscription'),
    );
    return UserSubscriptionDetail.fromJson(r.data ?? {});
  }

  /// Returns usage quotas from GET /api/v1/users/self/usage.
  Future<UserUsage> fetchUsage() async {
    final r = await _guard(
      () => _dio.get<Map<String, dynamic>>('/api/v1/users/self/usage'),
    );
    return UserUsage.fromJson(r.data ?? {});
  }

  /// Returns last 5 payment entries from GET /api/v1/users/self/payments.
  Future<List<PaymentEntry>> fetchPayments() async {
    final r = await _guard(
      () => _dio.get<dynamic>('/api/v1/users/self/payments'),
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
  Future<void> cancelSubscription() async {
    await _guard(
      () => _dio.post<void>('/api/v1/subscription/cancel', data: {}),
    );
  }

  // --- Backup ---

  /// Exports a backup archive via POST /api/v1/backups/export.
  /// [modules] filters which data is included (empty = all).
  Future<Uint8List> exportBackup(List<String> modules) async {
    final r = await _guard(
      () => _dio.post<List<int>>(
        '/api/v1/backups/export',
        data: {'modules': modules},
        options: Options(responseType: ResponseType.bytes),
      ),
    );
    return Uint8List.fromList(r.data ?? []);
  }

  /// Imports a backup archive via POST /api/v1/backups/import (204).
  /// [strategy] is one of 'merge' or 'replace'.
  Future<void> importBackup(File file, String strategy) async {
    final formData = FormData.fromMap({
      'file': await MultipartFile.fromFile(file.path, filename: 'backup.zip'),
      'strategy': strategy,
    });
    await _guard(
      () => _dio.post<void>('/api/v1/backups/import', data: formData),
    );
  }

  // --- Trash ---

  /// Returns all soft-deleted items from GET /api/v1/trash.
  Future<List<TrashItem>> fetchTrash() async {
    final r = await _guard(
      () => _dio.get<dynamic>('/api/v1/trash'),
    );
    final data = r.data;
    final items = data is List
        ? data
        : (data as Map<String, dynamic>)['items'] as List? ?? [];
    return items
        .cast<Map<String, dynamic>>()
        .map(TrashItem.fromJson)
        .toList();
  }

  /// Restores a trashed item via POST /api/v1/trash/{id}/restore (204).
  Future<void> restoreTrashItem(String id) async {
    await _guard(
      () => _dio.post<void>('/api/v1/trash/$id/restore'),
    );
  }

  // --- Utilities ---

  /// Runs a server-side maintenance utility via POST /api/v1/utils/{action} (204).
  /// Valid actions: 'ensure-asset-ids', 'set-primary-photos',
  ///                'create-thumbnails', 'zero-datetimes'.
  Future<void> runUtility(String action) async {
    await _guard(
      () => _dio.post<void>('/api/v1/utils/$action', data: {}),
    );
  }

  /// Permanently deletes all inventory items via DELETE /api/v1/items (204).
  /// Requires confirmation payload to prevent accidental invocation.
  Future<void> wipeInventory() async {
    await _guard(
      () => _dio.delete<void>('/api/v1/items', data: {'confirm': 'DELETE'}),
    );
  }

  // ─── Notification Preferences ───────────────────────────────────────────────

  /// Fetches notification preferences from GET /api/v1/notifications/preferences.
  Future<NotificationPreferences> fetchNotificationPreferences() async {
    final r = await _guard(
      () => _dio.get<Map<String, dynamic>>('/api/v1/notifications/preferences'),
    );
    return NotificationPreferences.fromJson(r.data ?? {});
  }

  /// Updates notification preferences via PUT /api/v1/notifications/preferences.
  Future<void> updateNotificationPreferences(
    NotificationPreferences prefs,
  ) async {
    await _guard(
      () => _dio.put<void>(
        '/api/v1/notifications/preferences',
        data: prefs.toJson(),
      ),
    );
  }

  // ─── API Keys ────────────────────────────────────────────────────────────────

  /// Fetches all API keys from GET /api/v1/api-keys.
  Future<List<ApiKey>> fetchApiKeys() async {
    final r = await _guard(
      () => _dio.get<List<dynamic>>('/api/v1/api-keys'),
    );
    return (r.data ?? [])
        .cast<Map<String, dynamic>>()
        .map(ApiKey.fromJson)
        .toList();
  }

  /// Creates an API key via POST /api/v1/api-keys.
  Future<ApiKey> createApiKey(String name) async {
    final r = await _guard(
      () => _dio.post<Map<String, dynamic>>(
        '/api/v1/api-keys',
        data: {'name': name},
      ),
    );
    return ApiKey.fromJson(r.data ?? {});
  }

  /// Deletes an API key via DELETE /api/v1/api-keys/{id} (204 No Content).
  Future<void> deleteApiKey(String id) async {
    await _guard(
      () => _dio.delete<void>('/api/v1/api-keys/$id'),
    );
  }

  // ─── Notification Log ────────────────────────────────────────────────────────

  /// Fetches notification log entries from GET /api/v1/notifications/log.
  /// All parameters are optional query filters.
  Future<List<NotificationLogEntry>> fetchNotificationLog({
    String? topic,
    String? status,
    int? limit,
  }) async {
    final r = await _guard(
      () => _dio.get<dynamic>(
        '/api/v1/notifications/log',
        queryParameters: {
          if (topic != null) 'topic': topic,
          if (status != null) 'status': status,
          if (limit != null) 'limit': limit,
        },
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
  Future<void> clearNotificationLog() async {
    await _guard(() => _dio.delete<void>('/api/v1/notifications/log'));
  }

  Future<Response<T>> _guard<T>(Future<Response<T>> Function() request) async {
    try {
      return await request();
    } on DioException catch (de) {
      // If an interceptor already mapped the error to a typed exception, re-throw it.
      final inner = de.error;
      if (inner is Exception) throw inner;
      // Otherwise map from the raw DioException so the original is never swallowed.
      throw ApiErrorMapper.map(de);
    }
  }
}
