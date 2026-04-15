//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of openapi.api;

class RepoNotificationPreferenceIn {
  /// Returns a new [RepoNotificationPreferenceIn] instance.
  RepoNotificationPreferenceIn({
    this.enabled,
    this.eventTopic,
    this.externalEnabled,
    this.inAppEnabled,
  });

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
  bool? inAppEnabled;

  @override
  bool operator ==(Object other) => identical(this, other) || other is RepoNotificationPreferenceIn &&
    other.enabled == enabled &&
    other.eventTopic == eventTopic &&
    other.externalEnabled == externalEnabled &&
    other.inAppEnabled == inAppEnabled;

  @override
  int get hashCode =>
    // ignore: unnecessary_parenthesis
    (enabled == null ? 0 : enabled!.hashCode) +
    (eventTopic == null ? 0 : eventTopic!.hashCode) +
    (externalEnabled == null ? 0 : externalEnabled!.hashCode) +
    (inAppEnabled == null ? 0 : inAppEnabled!.hashCode);

  @override
  String toString() => 'RepoNotificationPreferenceIn[enabled=$enabled, eventTopic=$eventTopic, externalEnabled=$externalEnabled, inAppEnabled=$inAppEnabled]';

  Map<String, dynamic> toJson() {
    final json = <String, dynamic>{};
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
    if (this.inAppEnabled != null) {
      json[r'inAppEnabled'] = this.inAppEnabled;
    } else {
      json[r'inAppEnabled'] = null;
    }
    return json;
  }

  /// Returns a new [RepoNotificationPreferenceIn] instance and imports its values from
  /// [value] if it's a [Map], null otherwise.
  // ignore: prefer_constructors_over_static_methods
  static RepoNotificationPreferenceIn? fromJson(dynamic value) {
    if (value is Map) {
      final json = value.cast<String, dynamic>();

      // Ensure that the map contains the required keys.
      // Note 1: the values aren't checked for validity beyond being non-null.
      // Note 2: this code is stripped in release mode!
      assert(() {
        requiredKeys.forEach((key) {
          assert(json.containsKey(key), 'Required key "RepoNotificationPreferenceIn[$key]" is missing from JSON.');
          assert(json[key] != null, 'Required key "RepoNotificationPreferenceIn[$key]" has a null value in JSON.');
        });
        return true;
      }());

      return RepoNotificationPreferenceIn(
        enabled: mapValueOfType<bool>(json, r'enabled'),
        eventTopic: mapValueOfType<String>(json, r'eventTopic'),
        externalEnabled: mapValueOfType<bool>(json, r'externalEnabled'),
        inAppEnabled: mapValueOfType<bool>(json, r'inAppEnabled'),
      );
    }
    return null;
  }

  static List<RepoNotificationPreferenceIn> listFromJson(dynamic json, {bool growable = false,}) {
    final result = <RepoNotificationPreferenceIn>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = RepoNotificationPreferenceIn.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }

  static Map<String, RepoNotificationPreferenceIn> mapFromJson(dynamic json) {
    final map = <String, RepoNotificationPreferenceIn>{};
    if (json is Map && json.isNotEmpty) {
      json = json.cast<String, dynamic>(); // ignore: parameter_assignments
      for (final entry in json.entries) {
        final value = RepoNotificationPreferenceIn.fromJson(entry.value);
        if (value != null) {
          map[entry.key] = value;
        }
      }
    }
    return map;
  }

  // maps a json object with a list of RepoNotificationPreferenceIn-objects as value to a dart map
  static Map<String, List<RepoNotificationPreferenceIn>> mapListFromJson(dynamic json, {bool growable = false,}) {
    final map = <String, List<RepoNotificationPreferenceIn>>{};
    if (json is Map && json.isNotEmpty) {
      // ignore: parameter_assignments
      json = json.cast<String, dynamic>();
      for (final entry in json.entries) {
        map[entry.key] = RepoNotificationPreferenceIn.listFromJson(entry.value, growable: growable,);
      }
    }
    return map;
  }

  /// The list of required keys that must be present in a JSON.
  static const requiredKeys = <String>{
  };
}

