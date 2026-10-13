import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/api/actions_api_paths.dart';
import '../../../core/api/api_error_mapper.dart';
import '../../../core/api/app_exception.dart';
import '../../../core/api/dio_provider.dart';
import '../../../core/api/interceptors/group_header_interceptor.dart';
import '../../../core/api/settings_api_paths.dart';
import '../../../core/api/notifications_api_paths.dart';
import '../../../core/logging/logs.dart';
import '../../../core/offline/last_known_cache.dart';
import '../../auth/models/auth_models.dart';
import '../../_shared/currencies/currencies_models.dart';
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

  /// `PUT /users/self/default-group` (SS2): the collection a new device or
  /// a fresh login opens. 204, or 403 when the user isn't a member.
  Future<void> setDefaultGroup(String groupId) async {
    await _guard(
      () => _dio.put<void>(
        '${SettingsApiPaths.usersSelf}/default-group',
        data: {'groupId': groupId},
      ),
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

  /// Creates a home via POST /api/v1/groups `{name}` (201 + full group).
  ///
  /// The caller becomes its Owner; the backend does NOT change the user's
  /// default group, so make it active client-side. Errors: 403 when a
  /// subscription tier's home limit is reached; the instance-wide limit
  /// comes back as a 500 "Unknown Error" (backend gap).
  ///
  /// [skipTenant] sends the request without `X-Tenant` (see
  /// [GroupHeaderInterceptor.skipTenantKey]), for when the active group is
  /// the reason the user has no usable home.
  Future<GroupInfo> createGroup(
    String name, {
    bool skipTenant = false,
    CancelToken? cancelToken,
  }) async {
    final r = await _guard(
      () => _dio.post<Map<String, dynamic>>(
        SettingsApiPaths.groups,
        data: {'name': name.trim()},
        options: _tenantOptions(skipTenant),
        cancelToken: cancelToken,
      ),
    );
    final data = r.data ?? const {};
    return GroupInfo(
      id: _requireId(data),
      name: data['name'] as String? ?? name.trim(),
      // `omitempty` on the backend: missing when unset.
      currency: data['currency'] as String? ?? '',
      warrantyAlertDays: (data['warrantyAlertDays'] as num?)?.toInt() ?? 0,
    );
  }

  /// Joins a home via POST /api/v1/groups/invitations/{token}.
  ///
  /// Returns only `{id, name}` (no currency); fetch the full group once it is
  /// active. An unknown token is a 404 ([NotFoundException]); expired,
  /// used-up and already-a-member all come back as a 500 "Unknown Error"
  /// (backend gap); a full home on a paid tier is a 403.
  Future<GroupInfo> acceptInvitation(
    String token, {
    bool skipTenant = false,
    CancelToken? cancelToken,
  }) async {
    final r = await _guard(
      () => _dio.post<Map<String, dynamic>>(
        SettingsApiPaths.groupsInvitation(Uri.encodeComponent(token.trim())),
        options: _tenantOptions(skipTenant),
        cancelToken: cancelToken,
      ),
    );
    final data = r.data ?? const {};
    return GroupInfo(
      id: _requireId(data),
      name: data['name'] as String? ?? '',
      currency: '',
    );
  }

  /// A group without an id can't be made active (it would send an empty
  /// `X-Tenant`), so treat it as a server error.
  static String _requireId(Map<String, dynamic> data) {
    final id = data['id'];
    if (id is String && id.isNotEmpty) return id;
    throw const ServerException(message: defaultServerErrorMessage);
  }

  Options? _tenantOptions(bool skipTenant) => skipTenant
      ? Options(extra: {GroupHeaderInterceptor.skipTenantKey: true})
      : null;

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

  /// Fetches the group members from GET /api/v1/groups/members (name and
  /// email) and merges in each member's role from
  /// GET /api/v1/groups/members/roles. Both need `users:view`.
  Future<List<GroupMember>> fetchMembers({CancelToken? cancelToken}) async {
    final results = await Future.wait([
      _guard(
        () => _dio.get<dynamic>(
          SettingsApiPaths.groupsMembers,
          cancelToken: cancelToken,
        ),
      ),
      _guard(
        () => _dio.get<dynamic>(
          SettingsApiPaths.groupsMembersRoles,
          cancelToken: cancelToken,
        ),
      ),
    ]);
    final roles = {
      for (final m in _list(results[1].data))
        if (m['userId'] is String) m['userId'] as String: m,
    };
    return _list(results[0].data).map((json) {
      final role = roles[json['id']];
      return GroupMember.fromJson(json).copyWith(
        role: role?['roleName'] as String?,
        roleId: role?['roleId'] as String? ?? '',
      );
    }).toList();
  }

  /// Adds a member by userId via POST /api/v1/groups/members (204 No Content).
  /// Instance superusers only (403 otherwise); the app uses invitations.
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

  /// Assigns one of the collection's roles to a member via
  /// PUT /api/v1/groups/members/{userId}/role `{roleId}`.
  Future<void> updateMemberRole(
    String id,
    String roleId, {
    CancelToken? cancelToken,
  }) async {
    await _guard(
      () => _dio.put<dynamic>(
        SettingsApiPaths.groupsMemberRole(id),
        data: {'roleId': roleId},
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
  ///
  /// The backend requires `uses` (1–100); joiners always get the Member
  /// role. Defaults: one use, 7 days. The response carries the one-time
  /// `token`.
  Future<GroupInvitation> createInvitation({
    int uses = 1,
    Duration validFor = const Duration(days: 7),
    CancelToken? cancelToken,
  }) async {
    final r = await _guard(
      () => _dio.post<Map<String, dynamic>>(
        SettingsApiPaths.groupsInvitations,
        data: {
          'uses': uses,
          'expiresAt': DateTime.now().add(validFor).toUtc().toIso8601String(),
        },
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

  /// Sends a test message to a notifier URL via POST /api/v1/notifiers/test
  /// `{url}` (the backend tests a URL, not a saved notifier).
  Future<void> testNotifier(String url, {CancelToken? cancelToken}) async {
    await _guard(
      () => _dio.post<dynamic>(
        SettingsApiPaths.notifierTest,
        data: {'url': url},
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

  /// Creates a share link via POST /api/v1/shares.
  ///
  /// A request without a location or tag filter shares the whole collection,
  /// which the backend only accepts with an explicit `scope: "all"`.
  Future<GroupShare> createShare(
    CreateShareRequest request, {
    CancelToken? cancelToken,
  }) async {
    final hasFilter =
        request.locationId != null || (request.tagIds?.isNotEmpty ?? false);
    final body = request.copyWith(scope: hasFilter ? null : 'all').toJson();
    final r = await _guard(
      () => _dio.post<Map<String, dynamic>>(
        SettingsApiPaths.shares,
        data: {
          for (final e in body.entries)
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

  /// Returns the subscription from GET /api/v1/users/self/subscription, or
  /// null when the user has none (404).
  Future<UserSubscriptionDetail?> fetchSubscriptionDetail({
    CancelToken? cancelToken,
  }) async {
    try {
      final r = await _guard(
        () => _dio.get<Map<String, dynamic>>(
          SettingsApiPaths.usersSelfSubscription,
          cancelToken: cancelToken,
        ),
      );
      return UserSubscriptionDetail.fromJson(r.data ?? {});
    } on NotFoundException {
      return null;
    }
  }

  /// Returns usage counters from GET /api/v1/users/self/usage.
  Future<UserUsage> fetchUsage({CancelToken? cancelToken}) async {
    final r = await _guard(
      () => _dio.get<Map<String, dynamic>>(
        SettingsApiPaths.usersSelfUsage,
        cancelToken: cancelToken,
      ),
    );
    return UserUsage.fromJson(r.data ?? {});
  }

  /// The user's billing history, newest first, from
  /// GET /api/v1/users/self/payments.
  Future<List<BillingEntry>> fetchBillingHistory({
    CancelToken? cancelToken,
  }) async {
    final r = await _guard(
      () => _dio.get<dynamic>(
        SettingsApiPaths.usersSelfPayments,
        cancelToken: cancelToken,
      ),
    );
    return _list(r.data).map(BillingEntry.fromJson).toList();
  }

  /// Cancels the active subscription via POST /api/v1/subscription/cancel
  /// (200 `{status}`; 422 for Stripe-billed, 403 for admin-assigned plans).
  Future<void> cancelSubscription({CancelToken? cancelToken}) async {
    await _guard(
      () => _dio.post<dynamic>(
        SettingsApiPaths.subscriptionCancel,
        data: {},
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

  /// Empties the trash via DELETE /api/v1/trash/items → `{deleted}`.
  Future<int> emptyTrash({CancelToken? cancelToken}) async {
    final r = await _guard(
      () => _dio.delete<dynamic>(
        SettingsApiPaths.trash,
        cancelToken: cancelToken,
      ),
    );
    final data = r.data;
    return data is Map ? (data['deleted'] as num?)?.toInt() ?? 0 : 0;
  }

  /// Restores a trashed item via POST /api/v1/trash/items/{id}/restore (204).
  Future<void> restoreTrashItem(String id, {CancelToken? cancelToken}) async {
    await _guard(
      () => _dio.post<void>(
        SettingsApiPaths.trashRestore(id),
        cancelToken: cancelToken,
      ),
    );
  }

  /// Deletes a trashed item for good via
  /// DELETE /api/v1/trash/items/{id}/permanent (204).
  Future<void> deleteTrashItemPermanently(
    String id, {
    CancelToken? cancelToken,
  }) async {
    await _guard(
      () => _dio.delete<void>(
        SettingsApiPaths.trashPermanent(id),
        cancelToken: cancelToken,
      ),
    );
  }

  // --- Utilities ---

  /// POST /api/v1/actions/ensure-asset-ids — backfill missing asset IDs.
  Future<int> runEnsureAssetIds({CancelToken? cancelToken}) =>
      _runAction(ActionsApiPaths.ensureAssetIds, cancelToken: cancelToken);

  /// POST /api/v1/actions/set-primary-photos — promote one photo per item.
  Future<int> runSetPrimaryPhotos({CancelToken? cancelToken}) =>
      _runAction(ActionsApiPaths.setPrimaryPhotos, cancelToken: cancelToken);

  /// POST /api/v1/actions/create-missing-thumbnails — generate thumbnails.
  Future<int> runCreateMissingThumbnails({CancelToken? cancelToken}) =>
      _runAction(
        ActionsApiPaths.createMissingThumbnails,
        cancelToken: cancelToken,
      );

  /// POST /api/v1/actions/zero-item-time-fields — zero out invalid timestamps.
  Future<int> runZeroItemTimeFields({CancelToken? cancelToken}) =>
      _runAction(ActionsApiPaths.zeroItemTimeFields, cancelToken: cancelToken);

  /// POST /api/v1/actions/ensure-import-refs — backfill missing import refs.
  Future<int> runEnsureImportRefs({CancelToken? cancelToken}) =>
      _runAction(ActionsApiPaths.ensureImportRefs, cancelToken: cancelToken);

  /// POST /api/v1/actions/wipe-inventory — permanently deletes every item
  /// (and optionally tags, locations and maintenance). Collection Owner
  /// only (403 `owner_required`); the typed confirmation is client-side.
  Future<int> wipeInventory({
    bool wipeTags = false,
    bool wipeLocations = false,
    bool wipeMaintenance = false,
    CancelToken? cancelToken,
  }) => _runAction(
    ActionsApiPaths.wipeInventory,
    body: {
      'wipeTags': wipeTags,
      'wipeLocations': wipeLocations,
      'wipeMaintenance': wipeMaintenance,
    },
    cancelToken: cancelToken,
  );

  /// Runs an action endpoint; they all answer `{completed: n}`.
  Future<int> _runAction(
    String path, {
    Map<String, dynamic> body = const {},
    CancelToken? cancelToken,
  }) async {
    final r = await _guard(
      () => _dio.post<dynamic>(path, data: body, cancelToken: cancelToken),
    );
    final data = r.data;
    return data is Map ? (data['completed'] as num?)?.toInt() ?? 0 : 0;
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
  ///
  /// [permissions] maps a module (`inventory`, `notifications`) to
  /// `read_only` or `read_write`. It must not be empty: the backend stores an
  /// empty set as an invalid value and every later key list fails.
  Future<ApiKey> createApiKey(
    String name, {
    required Map<String, String> permissions,
    DateTime? expiresAt,
    CancelToken? cancelToken,
  }) async {
    assert(permissions.isNotEmpty, 'an API key needs at least one module');
    final r = await _guard(
      () => _dio.post<Map<String, dynamic>>(
        SettingsApiPaths.apiKeys,
        data: {
          'name': name,
          'permissions': {
            for (final e in permissions.entries) e.key: {'access': e.value},
          },
          if (expiresAt != null)
            'expires_at': expiresAt.toUtc().toIso8601String(),
        },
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

  /// Fetches notification log entries from GET /api/v1/notifications/log,
  /// newest first. All parameters are optional query filters; [before] is
  /// the cursor (the last loaded entry's `sentAt`), [limit] is capped at 200.
  Future<List<NotificationLogEntry>> fetchNotificationLog({
    String? topic,
    String? status,
    int? limit,
    String? before,
    CancelToken? cancelToken,
  }) async {
    final r = await _guard(
      () => _dio.get<dynamic>(
        NotificationsApiPaths.log,
        queryParameters: {
          'topic': ?topic,
          'status': ?status,
          'limit': ?limit,
          'before': ?before,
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

  /// Every event topic in this collection's log, sorted, from
  /// GET /api/v1/notifications/topics.
  Future<List<String>> fetchNotificationLogTopics({
    CancelToken? cancelToken,
  }) async {
    final r = await _guard(
      () => _dio.get<List<dynamic>>(
        NotificationsApiPaths.logTopics,
        cancelToken: cancelToken,
      ),
    );
    return (r.data ?? const []).whereType<String>().toList();
  }

  /// Re-sends the failed entries via POST /api/v1/notifications/log/retry.
  Future<({int retried, int succeeded})> retryNotificationLog({
    CancelToken? cancelToken,
  }) async {
    final r = await _guard(
      () => _dio.post<Map<String, dynamic>>(
        NotificationsApiPaths.logRetry,
        cancelToken: cancelToken,
      ),
    );
    return (
      retried: (r.data?['retried'] as num?)?.toInt() ?? 0,
      succeeded: (r.data?['succeeded'] as num?)?.toInt() ?? 0,
    );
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

  /// A bare JSON array, or `{items: [...]}`.
  static List<Map<String, dynamic>> _list(Object? data) {
    final items = data is List
        ? data
        : (data is Map ? data['items'] as List? : null) ?? const [];
    return items.cast<Map<String, dynamic>>();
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
