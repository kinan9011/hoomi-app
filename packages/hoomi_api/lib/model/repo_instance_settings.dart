//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of openapi.api;

class RepoInstanceSettings {
  /// Returns a new [RepoInstanceSettings] instance.
  RepoInstanceSettings({
    this.defaultCurrency,
    this.defaultStorageLimit,
    this.defaultTimezone,
    this.inviteOnly,
    this.landingPageEnabled,
    this.maxCollectionsPerUser,
    this.maxMembersPerCollection,
    this.ownerRoleManagementEnabled,
    this.registrationEnabled,
    this.require2fa,
    this.selfSelectFreeTierEnabled,
    this.subscriptionGracePeriodHours,
    this.subscriptionsEnabled,
  });

  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  String? defaultCurrency;

  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  int? defaultStorageLimit;

  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  String? defaultTimezone;

  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  bool? inviteOnly;

  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  bool? landingPageEnabled;

  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  int? maxCollectionsPerUser;

  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  int? maxMembersPerCollection;

  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  bool? ownerRoleManagementEnabled;

  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  bool? registrationEnabled;

  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  bool? require2fa;

  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  bool? selfSelectFreeTierEnabled;

  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  int? subscriptionGracePeriodHours;

  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  bool? subscriptionsEnabled;

  @override
  bool operator ==(Object other) => identical(this, other) || other is RepoInstanceSettings &&
    other.defaultCurrency == defaultCurrency &&
    other.defaultStorageLimit == defaultStorageLimit &&
    other.defaultTimezone == defaultTimezone &&
    other.inviteOnly == inviteOnly &&
    other.landingPageEnabled == landingPageEnabled &&
    other.maxCollectionsPerUser == maxCollectionsPerUser &&
    other.maxMembersPerCollection == maxMembersPerCollection &&
    other.ownerRoleManagementEnabled == ownerRoleManagementEnabled &&
    other.registrationEnabled == registrationEnabled &&
    other.require2fa == require2fa &&
    other.selfSelectFreeTierEnabled == selfSelectFreeTierEnabled &&
    other.subscriptionGracePeriodHours == subscriptionGracePeriodHours &&
    other.subscriptionsEnabled == subscriptionsEnabled;

  @override
  int get hashCode =>
    // ignore: unnecessary_parenthesis
    (defaultCurrency == null ? 0 : defaultCurrency!.hashCode) +
    (defaultStorageLimit == null ? 0 : defaultStorageLimit!.hashCode) +
    (defaultTimezone == null ? 0 : defaultTimezone!.hashCode) +
    (inviteOnly == null ? 0 : inviteOnly!.hashCode) +
    (landingPageEnabled == null ? 0 : landingPageEnabled!.hashCode) +
    (maxCollectionsPerUser == null ? 0 : maxCollectionsPerUser!.hashCode) +
    (maxMembersPerCollection == null ? 0 : maxMembersPerCollection!.hashCode) +
    (ownerRoleManagementEnabled == null ? 0 : ownerRoleManagementEnabled!.hashCode) +
    (registrationEnabled == null ? 0 : registrationEnabled!.hashCode) +
    (require2fa == null ? 0 : require2fa!.hashCode) +
    (selfSelectFreeTierEnabled == null ? 0 : selfSelectFreeTierEnabled!.hashCode) +
    (subscriptionGracePeriodHours == null ? 0 : subscriptionGracePeriodHours!.hashCode) +
    (subscriptionsEnabled == null ? 0 : subscriptionsEnabled!.hashCode);

  @override
  String toString() => 'RepoInstanceSettings[defaultCurrency=$defaultCurrency, defaultStorageLimit=$defaultStorageLimit, defaultTimezone=$defaultTimezone, inviteOnly=$inviteOnly, landingPageEnabled=$landingPageEnabled, maxCollectionsPerUser=$maxCollectionsPerUser, maxMembersPerCollection=$maxMembersPerCollection, ownerRoleManagementEnabled=$ownerRoleManagementEnabled, registrationEnabled=$registrationEnabled, require2fa=$require2fa, selfSelectFreeTierEnabled=$selfSelectFreeTierEnabled, subscriptionGracePeriodHours=$subscriptionGracePeriodHours, subscriptionsEnabled=$subscriptionsEnabled]';

  Map<String, dynamic> toJson() {
    final json = <String, dynamic>{};
    if (this.defaultCurrency != null) {
      json[r'defaultCurrency'] = this.defaultCurrency;
    } else {
      json[r'defaultCurrency'] = null;
    }
    if (this.defaultStorageLimit != null) {
      json[r'defaultStorageLimit'] = this.defaultStorageLimit;
    } else {
      json[r'defaultStorageLimit'] = null;
    }
    if (this.defaultTimezone != null) {
      json[r'defaultTimezone'] = this.defaultTimezone;
    } else {
      json[r'defaultTimezone'] = null;
    }
    if (this.inviteOnly != null) {
      json[r'inviteOnly'] = this.inviteOnly;
    } else {
      json[r'inviteOnly'] = null;
    }
    if (this.landingPageEnabled != null) {
      json[r'landingPageEnabled'] = this.landingPageEnabled;
    } else {
      json[r'landingPageEnabled'] = null;
    }
    if (this.maxCollectionsPerUser != null) {
      json[r'maxCollectionsPerUser'] = this.maxCollectionsPerUser;
    } else {
      json[r'maxCollectionsPerUser'] = null;
    }
    if (this.maxMembersPerCollection != null) {
      json[r'maxMembersPerCollection'] = this.maxMembersPerCollection;
    } else {
      json[r'maxMembersPerCollection'] = null;
    }
    if (this.ownerRoleManagementEnabled != null) {
      json[r'ownerRoleManagementEnabled'] = this.ownerRoleManagementEnabled;
    } else {
      json[r'ownerRoleManagementEnabled'] = null;
    }
    if (this.registrationEnabled != null) {
      json[r'registrationEnabled'] = this.registrationEnabled;
    } else {
      json[r'registrationEnabled'] = null;
    }
    if (this.require2fa != null) {
      json[r'require2fa'] = this.require2fa;
    } else {
      json[r'require2fa'] = null;
    }
    if (this.selfSelectFreeTierEnabled != null) {
      json[r'selfSelectFreeTierEnabled'] = this.selfSelectFreeTierEnabled;
    } else {
      json[r'selfSelectFreeTierEnabled'] = null;
    }
    if (this.subscriptionGracePeriodHours != null) {
      json[r'subscriptionGracePeriodHours'] = this.subscriptionGracePeriodHours;
    } else {
      json[r'subscriptionGracePeriodHours'] = null;
    }
    if (this.subscriptionsEnabled != null) {
      json[r'subscriptionsEnabled'] = this.subscriptionsEnabled;
    } else {
      json[r'subscriptionsEnabled'] = null;
    }
    return json;
  }

  /// Returns a new [RepoInstanceSettings] instance and imports its values from
  /// [value] if it's a [Map], null otherwise.
  // ignore: prefer_constructors_over_static_methods
  static RepoInstanceSettings? fromJson(dynamic value) {
    if (value is Map) {
      final json = value.cast<String, dynamic>();

      // Ensure that the map contains the required keys.
      // Note 1: the values aren't checked for validity beyond being non-null.
      // Note 2: this code is stripped in release mode!
      assert(() {
        requiredKeys.forEach((key) {
          assert(json.containsKey(key), 'Required key "RepoInstanceSettings[$key]" is missing from JSON.');
          assert(json[key] != null, 'Required key "RepoInstanceSettings[$key]" has a null value in JSON.');
        });
        return true;
      }());

      return RepoInstanceSettings(
        defaultCurrency: mapValueOfType<String>(json, r'defaultCurrency'),
        defaultStorageLimit: mapValueOfType<int>(json, r'defaultStorageLimit'),
        defaultTimezone: mapValueOfType<String>(json, r'defaultTimezone'),
        inviteOnly: mapValueOfType<bool>(json, r'inviteOnly'),
        landingPageEnabled: mapValueOfType<bool>(json, r'landingPageEnabled'),
        maxCollectionsPerUser: mapValueOfType<int>(json, r'maxCollectionsPerUser'),
        maxMembersPerCollection: mapValueOfType<int>(json, r'maxMembersPerCollection'),
        ownerRoleManagementEnabled: mapValueOfType<bool>(json, r'ownerRoleManagementEnabled'),
        registrationEnabled: mapValueOfType<bool>(json, r'registrationEnabled'),
        require2fa: mapValueOfType<bool>(json, r'require2fa'),
        selfSelectFreeTierEnabled: mapValueOfType<bool>(json, r'selfSelectFreeTierEnabled'),
        subscriptionGracePeriodHours: mapValueOfType<int>(json, r'subscriptionGracePeriodHours'),
        subscriptionsEnabled: mapValueOfType<bool>(json, r'subscriptionsEnabled'),
      );
    }
    return null;
  }

  static List<RepoInstanceSettings> listFromJson(dynamic json, {bool growable = false,}) {
    final result = <RepoInstanceSettings>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = RepoInstanceSettings.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }

  static Map<String, RepoInstanceSettings> mapFromJson(dynamic json) {
    final map = <String, RepoInstanceSettings>{};
    if (json is Map && json.isNotEmpty) {
      json = json.cast<String, dynamic>(); // ignore: parameter_assignments
      for (final entry in json.entries) {
        final value = RepoInstanceSettings.fromJson(entry.value);
        if (value != null) {
          map[entry.key] = value;
        }
      }
    }
    return map;
  }

  // maps a json object with a list of RepoInstanceSettings-objects as value to a dart map
  static Map<String, List<RepoInstanceSettings>> mapListFromJson(dynamic json, {bool growable = false,}) {
    final map = <String, List<RepoInstanceSettings>>{};
    if (json is Map && json.isNotEmpty) {
      // ignore: parameter_assignments
      json = json.cast<String, dynamic>();
      for (final entry in json.entries) {
        map[entry.key] = RepoInstanceSettings.listFromJson(entry.value, growable: growable,);
      }
    }
    return map;
  }

  /// The list of required keys that must be present in a JSON.
  static const requiredKeys = <String>{
  };
}

