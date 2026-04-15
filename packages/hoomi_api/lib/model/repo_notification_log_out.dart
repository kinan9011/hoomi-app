//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of openapi.api;

class RepoNotificationLogOut {
  /// Returns a new [RepoNotificationLogOut] instance.
  RepoNotificationLogOut({
    this.errorMessage,
    this.eventTopic,
    this.id,
    this.moduleId,
    this.notifierId,
    this.payload = const {},
    this.sentAt,
    this.status,
  });

  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  String? errorMessage;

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
  String? id;

  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  String? moduleId;

  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  String? notifierId;

  Map<String, Object> payload;

  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  String? sentAt;

  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  String? status;

  @override
  bool operator ==(Object other) => identical(this, other) || other is RepoNotificationLogOut &&
    other.errorMessage == errorMessage &&
    other.eventTopic == eventTopic &&
    other.id == id &&
    other.moduleId == moduleId &&
    other.notifierId == notifierId &&
    _deepEquality.equals(other.payload, payload) &&
    other.sentAt == sentAt &&
    other.status == status;

  @override
  int get hashCode =>
    // ignore: unnecessary_parenthesis
    (errorMessage == null ? 0 : errorMessage!.hashCode) +
    (eventTopic == null ? 0 : eventTopic!.hashCode) +
    (id == null ? 0 : id!.hashCode) +
    (moduleId == null ? 0 : moduleId!.hashCode) +
    (notifierId == null ? 0 : notifierId!.hashCode) +
    (payload.hashCode) +
    (sentAt == null ? 0 : sentAt!.hashCode) +
    (status == null ? 0 : status!.hashCode);

  @override
  String toString() => 'RepoNotificationLogOut[errorMessage=$errorMessage, eventTopic=$eventTopic, id=$id, moduleId=$moduleId, notifierId=$notifierId, payload=$payload, sentAt=$sentAt, status=$status]';

  Map<String, dynamic> toJson() {
    final json = <String, dynamic>{};
    if (this.errorMessage != null) {
      json[r'errorMessage'] = this.errorMessage;
    } else {
      json[r'errorMessage'] = null;
    }
    if (this.eventTopic != null) {
      json[r'eventTopic'] = this.eventTopic;
    } else {
      json[r'eventTopic'] = null;
    }
    if (this.id != null) {
      json[r'id'] = this.id;
    } else {
      json[r'id'] = null;
    }
    if (this.moduleId != null) {
      json[r'moduleId'] = this.moduleId;
    } else {
      json[r'moduleId'] = null;
    }
    if (this.notifierId != null) {
      json[r'notifierId'] = this.notifierId;
    } else {
      json[r'notifierId'] = null;
    }
      json[r'payload'] = this.payload;
    if (this.sentAt != null) {
      json[r'sentAt'] = this.sentAt;
    } else {
      json[r'sentAt'] = null;
    }
    if (this.status != null) {
      json[r'status'] = this.status;
    } else {
      json[r'status'] = null;
    }
    return json;
  }

  /// Returns a new [RepoNotificationLogOut] instance and imports its values from
  /// [value] if it's a [Map], null otherwise.
  // ignore: prefer_constructors_over_static_methods
  static RepoNotificationLogOut? fromJson(dynamic value) {
    if (value is Map) {
      final json = value.cast<String, dynamic>();

      // Ensure that the map contains the required keys.
      // Note 1: the values aren't checked for validity beyond being non-null.
      // Note 2: this code is stripped in release mode!
      assert(() {
        requiredKeys.forEach((key) {
          assert(json.containsKey(key), 'Required key "RepoNotificationLogOut[$key]" is missing from JSON.');
          assert(json[key] != null, 'Required key "RepoNotificationLogOut[$key]" has a null value in JSON.');
        });
        return true;
      }());

      return RepoNotificationLogOut(
        errorMessage: mapValueOfType<String>(json, r'errorMessage'),
        eventTopic: mapValueOfType<String>(json, r'eventTopic'),
        id: mapValueOfType<String>(json, r'id'),
        moduleId: mapValueOfType<String>(json, r'moduleId'),
        notifierId: mapValueOfType<String>(json, r'notifierId'),
        payload: mapCastOfType<String, Object>(json, r'payload') ?? const {},
        sentAt: mapValueOfType<String>(json, r'sentAt'),
        status: mapValueOfType<String>(json, r'status'),
      );
    }
    return null;
  }

  static List<RepoNotificationLogOut> listFromJson(dynamic json, {bool growable = false,}) {
    final result = <RepoNotificationLogOut>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = RepoNotificationLogOut.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }

  static Map<String, RepoNotificationLogOut> mapFromJson(dynamic json) {
    final map = <String, RepoNotificationLogOut>{};
    if (json is Map && json.isNotEmpty) {
      json = json.cast<String, dynamic>(); // ignore: parameter_assignments
      for (final entry in json.entries) {
        final value = RepoNotificationLogOut.fromJson(entry.value);
        if (value != null) {
          map[entry.key] = value;
        }
      }
    }
    return map;
  }

  // maps a json object with a list of RepoNotificationLogOut-objects as value to a dart map
  static Map<String, List<RepoNotificationLogOut>> mapListFromJson(dynamic json, {bool growable = false,}) {
    final map = <String, List<RepoNotificationLogOut>>{};
    if (json is Map && json.isNotEmpty) {
      // ignore: parameter_assignments
      json = json.cast<String, dynamic>();
      for (final entry in json.entries) {
        map[entry.key] = RepoNotificationLogOut.listFromJson(entry.value, growable: growable,);
      }
    }
    return map;
  }

  /// The list of required keys that must be present in a JSON.
  static const requiredKeys = <String>{
  };
}

