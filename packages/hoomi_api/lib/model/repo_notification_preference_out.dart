//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of openapi.api;

class RepoNotificationPreferenceOut {
  /// Returns a new [RepoNotificationPreferenceOut] instance.
  RepoNotificationPreferenceOut({
    this.createdAt,
    this.enabled,
    this.eventTopic,
    this.externalEnabled,
    this.id,
    this.inAppEnabled,
    this.updatedAt,
  });

  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  String? createdAt;

  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  bool? enabled;

  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  String? eventTopic;

  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  bool? externalEnabled;

  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  String? id;

  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  bool? inAppEnabled;

  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  String? updatedAt;

  @override
  bool operator ==(Object other) => identical(this, other) || other is RepoNotificationPreferenceOut &&
    other.createdAt == createdAt &&
    other.enabled == enabled &&
    other.eventTopic == eventTopic &&
    other.externalEnabled == externalEnabled &&
    other.id == id &&
    other.inAppEnabled == inAppEnabled &&
    other.updatedAt == updatedAt;

  @override
  int get hashCode =>
    // ignore: unnecessary_parenthesis
    (createdAt == null ? 0 : createdAt!.hashCode) +
    (enabled == null ? 0 : enabled!.hashCode) +
    (eventTopic == null ? 0 : eventTopic!.hashCode) +
    (externalEnabled == null ? 0 : externalEnabled!.hashCode) +
    (id == null ? 0 : id!.hashCode) +
    (inAppEnabled == null ? 0 : inAppEnabled!.hashCode) +
    (updatedAt == null ? 0 : updatedAt!.hashCode);

  @override
  String toString() => 'RepoNotificationPreferenceOut[createdAt=$createdAt, enabled=$enabled, eventTopic=$eventTopic, externalEnabled=$externalEnabled, id=$id, inAppEnabled=$inAppEnabled, updatedAt=$updatedAt]';

  Map<String, dynamic> toJson() {
    final json = <String, dynamic>{};
    if (this.createdAt != null) {
      json[r'createdAt'] = this.createdAt;
    } else {
      json[r'createdAt'] = null;
    }
    if (this.enabled != null) {
      json[r'enabled'] = this.enabled;
    } else {
      json[r'enabled'] = null;
    }
    if (this.eventTopic != null) {
      json[r'eventTopic'] = this.eventTopic;
    } else {
      json[r'eventTopic'] = null;
    }
    if (this.externalEnabled != null) {
      json[r'externalEnabled'] = this.externalEnabled;
    } else {
      json[r'externalEnabled'] = null;
    }
    if (this.id != null) {
      json[r'id'] = this.id;
    } else {
      json[r'id'] = null;
    }
    if (this.inAppEnabled != null) {
      json[r'inAppEnabled'] = this.inAppEnabled;
    } else {
      json[r'inAppEnabled'] = null;
    }
    if (this.updatedAt != null) {
      json[r'updatedAt'] = this.updatedAt;
    } else {
      json[r'updatedAt'] = null;
    }
    return json;
  }

  /// Returns a new [RepoNotificationPreferenceOut] instance and imports its values from
  /// [value] if it's a [Map], null otherwise.
  // ignore: prefer_constructors_over_static_methods
  static RepoNotificationPreferenceOut? fromJson(dynamic value) {
    if (value is Map) {
      final json = value.cast<String, dynamic>();

      // Ensure that the map contains the required keys.
      // Note 1: the values aren't checked for validity beyond being non-null.
      // Note 2: this code is stripped in release mode!
      assert(() {
        requiredKeys.forEach((key) {
          assert(json.containsKey(key), 'Required key "RepoNotificationPreferenceOut[$key]" is missing from JSON.');
          assert(json[key] != null, 'Required key "RepoNotificationPreferenceOut[$key]" has a null value in JSON.');
        });
        return true;
      }());

      return RepoNotificationPreferenceOut(
        createdAt: mapValueOfType<String>(json, r'createdAt'),
        enabled: mapValueOfType<bool>(json, r'enabled'),
        eventTopic: mapValueOfType<String>(json, r'eventTopic'),
        externalEnabled: mapValueOfType<bool>(json, r'externalEnabled'),
        id: mapValueOfType<String>(json, r'id'),
        inAppEnabled: mapValueOfType<bool>(json, r'inAppEnabled'),
        updatedAt: mapValueOfType<String>(json, r'updatedAt'),
      );
    }
    return null;
  }

  static List<RepoNotificationPreferenceOut> listFromJson(dynamic json, {bool growable = false,}) {
    final result = <RepoNotificationPreferenceOut>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = RepoNotificationPreferenceOut.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }

  static Map<String, RepoNotificationPreferenceOut> mapFromJson(dynamic json) {
    final map = <String, RepoNotificationPreferenceOut>{};
    if (json is Map && json.isNotEmpty) {
      json = json.cast<String, dynamic>(); // ignore: parameter_assignments
      for (final entry in json.entries) {
        final value = RepoNotificationPreferenceOut.fromJson(entry.value);
        if (value != null) {
          map[entry.key] = value;
        }
      }
    }
    return map;
  }

  // maps a json object with a list of RepoNotificationPreferenceOut-objects as value to a dart map
  static Map<String, List<RepoNotificationPreferenceOut>> mapListFromJson(dynamic json, {bool growable = false,}) {
    final map = <String, List<RepoNotificationPreferenceOut>>{};
    if (json is Map && json.isNotEmpty) {
      // ignore: parameter_assignments
      json = json.cast<String, dynamic>();
      for (final entry in json.entries) {
        map[entry.key] = RepoNotificationPreferenceOut.listFromJson(entry.value, growable: growable,);
      }
    }
    return map;
  }

  /// The list of required keys that must be present in a JSON.
  static const requiredKeys = <String>{
  };
}

