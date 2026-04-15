//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of openapi.api;

class RepoNotificationTriggerIn {
  /// Returns a new [RepoNotificationTriggerIn] instance.
  RepoNotificationTriggerIn({
    this.enabled,
    this.eventTopic,
    this.notifierId,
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
  String? notifierId;

  @override
  bool operator ==(Object other) => identical(this, other) || other is RepoNotificationTriggerIn &&
    other.enabled == enabled &&
    other.eventTopic == eventTopic &&
    other.notifierId == notifierId;

  @override
  int get hashCode =>
    // ignore: unnecessary_parenthesis
    (enabled == null ? 0 : enabled!.hashCode) +
    (eventTopic == null ? 0 : eventTopic!.hashCode) +
    (notifierId == null ? 0 : notifierId!.hashCode);

  @override
  String toString() => 'RepoNotificationTriggerIn[enabled=$enabled, eventTopic=$eventTopic, notifierId=$notifierId]';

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
    if (this.notifierId != null) {
      json[r'notifierId'] = this.notifierId;
    } else {
      json[r'notifierId'] = null;
    }
    return json;
  }

  /// Returns a new [RepoNotificationTriggerIn] instance and imports its values from
  /// [value] if it's a [Map], null otherwise.
  // ignore: prefer_constructors_over_static_methods
  static RepoNotificationTriggerIn? fromJson(dynamic value) {
    if (value is Map) {
      final json = value.cast<String, dynamic>();

      // Ensure that the map contains the required keys.
      // Note 1: the values aren't checked for validity beyond being non-null.
      // Note 2: this code is stripped in release mode!
      assert(() {
        requiredKeys.forEach((key) {
          assert(json.containsKey(key), 'Required key "RepoNotificationTriggerIn[$key]" is missing from JSON.');
          assert(json[key] != null, 'Required key "RepoNotificationTriggerIn[$key]" has a null value in JSON.');
        });
        return true;
      }());

      return RepoNotificationTriggerIn(
        enabled: mapValueOfType<bool>(json, r'enabled'),
        eventTopic: mapValueOfType<String>(json, r'eventTopic'),
        notifierId: mapValueOfType<String>(json, r'notifierId'),
      );
    }
    return null;
  }

  static List<RepoNotificationTriggerIn> listFromJson(dynamic json, {bool growable = false,}) {
    final result = <RepoNotificationTriggerIn>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = RepoNotificationTriggerIn.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }

  static Map<String, RepoNotificationTriggerIn> mapFromJson(dynamic json) {
    final map = <String, RepoNotificationTriggerIn>{};
    if (json is Map && json.isNotEmpty) {
      json = json.cast<String, dynamic>(); // ignore: parameter_assignments
      for (final entry in json.entries) {
        final value = RepoNotificationTriggerIn.fromJson(entry.value);
        if (value != null) {
          map[entry.key] = value;
        }
      }
    }
    return map;
  }

  // maps a json object with a list of RepoNotificationTriggerIn-objects as value to a dart map
  static Map<String, List<RepoNotificationTriggerIn>> mapListFromJson(dynamic json, {bool growable = false,}) {
    final map = <String, List<RepoNotificationTriggerIn>>{};
    if (json is Map && json.isNotEmpty) {
      // ignore: parameter_assignments
      json = json.cast<String, dynamic>();
      for (final entry in json.entries) {
        map[entry.key] = RepoNotificationTriggerIn.listFromJson(entry.value, growable: growable,);
      }
    }
    return map;
  }

  /// The list of required keys that must be present in a JSON.
  static const requiredKeys = <String>{
  };
}

