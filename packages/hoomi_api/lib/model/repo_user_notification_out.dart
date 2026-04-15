//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of openapi.api;

class RepoUserNotificationOut {
  /// Returns a new [RepoUserNotificationOut] instance.
  RepoUserNotificationOut({
    this.body,
    this.createdAt,
    this.eventTopic,
    this.id,
    this.payload = const {},
    this.read,
    this.title,
  });

  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  String? body;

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
  String? eventTopic;

  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  String? id;

  Map<String, Object> payload;

  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  bool? read;

  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  String? title;

  @override
  bool operator ==(Object other) => identical(this, other) || other is RepoUserNotificationOut &&
    other.body == body &&
    other.createdAt == createdAt &&
    other.eventTopic == eventTopic &&
    other.id == id &&
    _deepEquality.equals(other.payload, payload) &&
    other.read == read &&
    other.title == title;

  @override
  int get hashCode =>
    // ignore: unnecessary_parenthesis
    (body == null ? 0 : body!.hashCode) +
    (createdAt == null ? 0 : createdAt!.hashCode) +
    (eventTopic == null ? 0 : eventTopic!.hashCode) +
    (id == null ? 0 : id!.hashCode) +
    (payload.hashCode) +
    (read == null ? 0 : read!.hashCode) +
    (title == null ? 0 : title!.hashCode);

  @override
  String toString() => 'RepoUserNotificationOut[body=$body, createdAt=$createdAt, eventTopic=$eventTopic, id=$id, payload=$payload, read=$read, title=$title]';

  Map<String, dynamic> toJson() {
    final json = <String, dynamic>{};
    if (this.body != null) {
      json[r'body'] = this.body;
    } else {
      json[r'body'] = null;
    }
    if (this.createdAt != null) {
      json[r'createdAt'] = this.createdAt;
    } else {
      json[r'createdAt'] = null;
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
      json[r'payload'] = this.payload;
    if (this.read != null) {
      json[r'read'] = this.read;
    } else {
      json[r'read'] = null;
    }
    if (this.title != null) {
      json[r'title'] = this.title;
    } else {
      json[r'title'] = null;
    }
    return json;
  }

  /// Returns a new [RepoUserNotificationOut] instance and imports its values from
  /// [value] if it's a [Map], null otherwise.
  // ignore: prefer_constructors_over_static_methods
  static RepoUserNotificationOut? fromJson(dynamic value) {
    if (value is Map) {
      final json = value.cast<String, dynamic>();

      // Ensure that the map contains the required keys.
      // Note 1: the values aren't checked for validity beyond being non-null.
      // Note 2: this code is stripped in release mode!
      assert(() {
        requiredKeys.forEach((key) {
          assert(json.containsKey(key), 'Required key "RepoUserNotificationOut[$key]" is missing from JSON.');
          assert(json[key] != null, 'Required key "RepoUserNotificationOut[$key]" has a null value in JSON.');
        });
        return true;
      }());

      return RepoUserNotificationOut(
        body: mapValueOfType<String>(json, r'body'),
        createdAt: mapValueOfType<String>(json, r'createdAt'),
        eventTopic: mapValueOfType<String>(json, r'eventTopic'),
        id: mapValueOfType<String>(json, r'id'),
        payload: mapCastOfType<String, Object>(json, r'payload') ?? const {},
        read: mapValueOfType<bool>(json, r'read'),
        title: mapValueOfType<String>(json, r'title'),
      );
    }
    return null;
  }

  static List<RepoUserNotificationOut> listFromJson(dynamic json, {bool growable = false,}) {
    final result = <RepoUserNotificationOut>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = RepoUserNotificationOut.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }

  static Map<String, RepoUserNotificationOut> mapFromJson(dynamic json) {
    final map = <String, RepoUserNotificationOut>{};
    if (json is Map && json.isNotEmpty) {
      json = json.cast<String, dynamic>(); // ignore: parameter_assignments
      for (final entry in json.entries) {
        final value = RepoUserNotificationOut.fromJson(entry.value);
        if (value != null) {
          map[entry.key] = value;
        }
      }
    }
    return map;
  }

  // maps a json object with a list of RepoUserNotificationOut-objects as value to a dart map
  static Map<String, List<RepoUserNotificationOut>> mapListFromJson(dynamic json, {bool growable = false,}) {
    final map = <String, List<RepoUserNotificationOut>>{};
    if (json is Map && json.isNotEmpty) {
      // ignore: parameter_assignments
      json = json.cast<String, dynamic>();
      for (final entry in json.entries) {
        map[entry.key] = RepoUserNotificationOut.listFromJson(entry.value, growable: growable,);
      }
    }
    return map;
  }

  /// The list of required keys that must be present in a JSON.
  static const requiredKeys = <String>{
  };
}

