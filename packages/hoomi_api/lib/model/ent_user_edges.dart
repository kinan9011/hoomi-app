//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of openapi.api;

class EntUserEdges {
  /// Returns a new [EntUserEdges] instance.
  EntUserEdges({
    this.apiKeys = const [],
    this.authLinks = const [],
    this.authTokens = const [],
    this.groupMemberships = const [],
    this.notificationPreferences = const [],
    this.notificationTriggers = const [],
    this.notifiers = const [],
    this.ownedGroups = const [],
    this.recoveryCodes = const [],
    this.subscription,
    this.totp,
    this.unblockRequests = const [],
    this.usageRecords = const [],
    this.userNotifications = const [],
    this.webauthnCredentials = const [],
  });

  /// APIKeys holds the value of the api_keys edge.
  List<EntApiKey> apiKeys;

  /// AuthLinks holds the value of the auth_links edge.
  List<EntUserAuthLink> authLinks;

  /// AuthTokens holds the value of the auth_tokens edge.
  List<EntAuthTokens> authTokens;

  /// GroupMemberships holds the value of the group_memberships edge.
  List<EntGroupMember> groupMemberships;

  /// NotificationPreferences holds the value of the notification_preferences edge.
  List<EntNotificationPreference> notificationPreferences;

  /// NotificationTriggers holds the value of the notification_triggers edge.
  List<EntNotificationTrigger> notificationTriggers;

  /// Notifiers holds the value of the notifiers edge.
  List<EntNotifier> notifiers;

  /// OwnedGroups holds the value of the owned_groups edge.
  List<EntGroup> ownedGroups;

  /// RecoveryCodes holds the value of the recovery_codes edge.
  List<EntUserRecoveryCode> recoveryCodes;

  /// Subscription holds the value of the subscription edge.
  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  EntUserSubscription? subscription;

  /// Totp holds the value of the totp edge.
  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  EntUserTOTP? totp;

  /// UnblockRequests holds the value of the unblock_requests edge.
  List<EntUnblockRequest> unblockRequests;

  /// UsageRecords holds the value of the usage_records edge.
  List<EntUsageRecord> usageRecords;

  /// UserNotifications holds the value of the user_notifications edge.
  List<EntUserNotification> userNotifications;

  /// WebauthnCredentials holds the value of the webauthn_credentials edge.
  List<EntUserWebauthnCredential> webauthnCredentials;

  @override
  bool operator ==(Object other) => identical(this, other) || other is EntUserEdges &&
    _deepEquality.equals(other.apiKeys, apiKeys) &&
    _deepEquality.equals(other.authLinks, authLinks) &&
    _deepEquality.equals(other.authTokens, authTokens) &&
    _deepEquality.equals(other.groupMemberships, groupMemberships) &&
    _deepEquality.equals(other.notificationPreferences, notificationPreferences) &&
    _deepEquality.equals(other.notificationTriggers, notificationTriggers) &&
    _deepEquality.equals(other.notifiers, notifiers) &&
    _deepEquality.equals(other.ownedGroups, ownedGroups) &&
    _deepEquality.equals(other.recoveryCodes, recoveryCodes) &&
    other.subscription == subscription &&
    other.totp == totp &&
    _deepEquality.equals(other.unblockRequests, unblockRequests) &&
    _deepEquality.equals(other.usageRecords, usageRecords) &&
    _deepEquality.equals(other.userNotifications, userNotifications) &&
    _deepEquality.equals(other.webauthnCredentials, webauthnCredentials);

  @override
  int get hashCode =>
    // ignore: unnecessary_parenthesis
    (apiKeys.hashCode) +
    (authLinks.hashCode) +
    (authTokens.hashCode) +
    (groupMemberships.hashCode) +
    (notificationPreferences.hashCode) +
    (notificationTriggers.hashCode) +
    (notifiers.hashCode) +
    (ownedGroups.hashCode) +
    (recoveryCodes.hashCode) +
    (subscription == null ? 0 : subscription!.hashCode) +
    (totp == null ? 0 : totp!.hashCode) +
    (unblockRequests.hashCode) +
    (usageRecords.hashCode) +
    (userNotifications.hashCode) +
    (webauthnCredentials.hashCode);

  @override
  String toString() => 'EntUserEdges[apiKeys=$apiKeys, authLinks=$authLinks, authTokens=$authTokens, groupMemberships=$groupMemberships, notificationPreferences=$notificationPreferences, notificationTriggers=$notificationTriggers, notifiers=$notifiers, ownedGroups=$ownedGroups, recoveryCodes=$recoveryCodes, subscription=$subscription, totp=$totp, unblockRequests=$unblockRequests, usageRecords=$usageRecords, userNotifications=$userNotifications, webauthnCredentials=$webauthnCredentials]';

  Map<String, dynamic> toJson() {
    final json = <String, dynamic>{};
      json[r'api_keys'] = this.apiKeys;
      json[r'auth_links'] = this.authLinks;
      json[r'auth_tokens'] = this.authTokens;
      json[r'group_memberships'] = this.groupMemberships;
      json[r'notification_preferences'] = this.notificationPreferences;
      json[r'notification_triggers'] = this.notificationTriggers;
      json[r'notifiers'] = this.notifiers;
      json[r'owned_groups'] = this.ownedGroups;
      json[r'recovery_codes'] = this.recoveryCodes;
    if (this.subscription != null) {
      json[r'subscription'] = this.subscription;
    } else {
      json[r'subscription'] = null;
    }
    if (this.totp != null) {
      json[r'totp'] = this.totp;
    } else {
      json[r'totp'] = null;
    }
      json[r'unblock_requests'] = this.unblockRequests;
      json[r'usage_records'] = this.usageRecords;
      json[r'user_notifications'] = this.userNotifications;
      json[r'webauthn_credentials'] = this.webauthnCredentials;
    return json;
  }

  /// Returns a new [EntUserEdges] instance and imports its values from
  /// [value] if it's a [Map], null otherwise.
  // ignore: prefer_constructors_over_static_methods
  static EntUserEdges? fromJson(dynamic value) {
    if (value is Map) {
      final json = value.cast<String, dynamic>();

      // Ensure that the map contains the required keys.
      // Note 1: the values aren't checked for validity beyond being non-null.
      // Note 2: this code is stripped in release mode!
      assert(() {
        requiredKeys.forEach((key) {
          assert(json.containsKey(key), 'Required key "EntUserEdges[$key]" is missing from JSON.');
          assert(json[key] != null, 'Required key "EntUserEdges[$key]" has a null value in JSON.');
        });
        return true;
      }());

      return EntUserEdges(
        apiKeys: EntApiKey.listFromJson(json[r'api_keys']),
        authLinks: EntUserAuthLink.listFromJson(json[r'auth_links']),
        authTokens: EntAuthTokens.listFromJson(json[r'auth_tokens']),
        groupMemberships: EntGroupMember.listFromJson(json[r'group_memberships']),
        notificationPreferences: EntNotificationPreference.listFromJson(json[r'notification_preferences']),
        notificationTriggers: EntNotificationTrigger.listFromJson(json[r'notification_triggers']),
        notifiers: EntNotifier.listFromJson(json[r'notifiers']),
        ownedGroups: EntGroup.listFromJson(json[r'owned_groups']),
        recoveryCodes: EntUserRecoveryCode.listFromJson(json[r'recovery_codes']),
        subscription: EntUserSubscription.fromJson(json[r'subscription']),
        totp: EntUserTOTP.fromJson(json[r'totp']),
        unblockRequests: EntUnblockRequest.listFromJson(json[r'unblock_requests']),
        usageRecords: EntUsageRecord.listFromJson(json[r'usage_records']),
        userNotifications: EntUserNotification.listFromJson(json[r'user_notifications']),
        webauthnCredentials: EntUserWebauthnCredential.listFromJson(json[r'webauthn_credentials']),
      );
    }
    return null;
  }

  static List<EntUserEdges> listFromJson(dynamic json, {bool growable = false,}) {
    final result = <EntUserEdges>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = EntUserEdges.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }

  static Map<String, EntUserEdges> mapFromJson(dynamic json) {
    final map = <String, EntUserEdges>{};
    if (json is Map && json.isNotEmpty) {
      json = json.cast<String, dynamic>(); // ignore: parameter_assignments
      for (final entry in json.entries) {
        final value = EntUserEdges.fromJson(entry.value);
        if (value != null) {
          map[entry.key] = value;
        }
      }
    }
    return map;
  }

  // maps a json object with a list of EntUserEdges-objects as value to a dart map
  static Map<String, List<EntUserEdges>> mapListFromJson(dynamic json, {bool growable = false,}) {
    final map = <String, List<EntUserEdges>>{};
    if (json is Map && json.isNotEmpty) {
      // ignore: parameter_assignments
      json = json.cast<String, dynamic>();
      for (final entry in json.entries) {
        map[entry.key] = EntUserEdges.listFromJson(entry.value, growable: growable,);
      }
    }
    return map;
  }

  /// The list of required keys that must be present in a JSON.
  static const requiredKeys = <String>{
  };
}

