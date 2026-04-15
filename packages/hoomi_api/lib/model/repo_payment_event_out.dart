//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of openapi.api;

class RepoPaymentEventOut {
  /// Returns a new [RepoPaymentEventOut] instance.
  RepoPaymentEventOut({
    this.createdAt,
    this.eventType,
    this.id,
    this.payload = const {},
    this.processedAt,
    this.resolutionError,
    this.stripeCustomerId,
    this.stripeEventId,
    this.stripeSubscriptionId,
    this.updatedAt,
    this.userId,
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
  String? eventType;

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
  String? processedAt;

  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  String? resolutionError;

  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  String? stripeCustomerId;

  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  String? stripeEventId;

  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  String? stripeSubscriptionId;

  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  String? updatedAt;

  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  String? userId;

  @override
  bool operator ==(Object other) => identical(this, other) || other is RepoPaymentEventOut &&
    other.createdAt == createdAt &&
    other.eventType == eventType &&
    other.id == id &&
    _deepEquality.equals(other.payload, payload) &&
    other.processedAt == processedAt &&
    other.resolutionError == resolutionError &&
    other.stripeCustomerId == stripeCustomerId &&
    other.stripeEventId == stripeEventId &&
    other.stripeSubscriptionId == stripeSubscriptionId &&
    other.updatedAt == updatedAt &&
    other.userId == userId;

  @override
  int get hashCode =>
    // ignore: unnecessary_parenthesis
    (createdAt == null ? 0 : createdAt!.hashCode) +
    (eventType == null ? 0 : eventType!.hashCode) +
    (id == null ? 0 : id!.hashCode) +
    (payload.hashCode) +
    (processedAt == null ? 0 : processedAt!.hashCode) +
    (resolutionError == null ? 0 : resolutionError!.hashCode) +
    (stripeCustomerId == null ? 0 : stripeCustomerId!.hashCode) +
    (stripeEventId == null ? 0 : stripeEventId!.hashCode) +
    (stripeSubscriptionId == null ? 0 : stripeSubscriptionId!.hashCode) +
    (updatedAt == null ? 0 : updatedAt!.hashCode) +
    (userId == null ? 0 : userId!.hashCode);

  @override
  String toString() => 'RepoPaymentEventOut[createdAt=$createdAt, eventType=$eventType, id=$id, payload=$payload, processedAt=$processedAt, resolutionError=$resolutionError, stripeCustomerId=$stripeCustomerId, stripeEventId=$stripeEventId, stripeSubscriptionId=$stripeSubscriptionId, updatedAt=$updatedAt, userId=$userId]';

  Map<String, dynamic> toJson() {
    final json = <String, dynamic>{};
    if (this.createdAt != null) {
      json[r'createdAt'] = this.createdAt;
    } else {
      json[r'createdAt'] = null;
    }
    if (this.eventType != null) {
      json[r'eventType'] = this.eventType;
    } else {
      json[r'eventType'] = null;
    }
    if (this.id != null) {
      json[r'id'] = this.id;
    } else {
      json[r'id'] = null;
    }
      json[r'payload'] = this.payload;
    if (this.processedAt != null) {
      json[r'processedAt'] = this.processedAt;
    } else {
      json[r'processedAt'] = null;
    }
    if (this.resolutionError != null) {
      json[r'resolutionError'] = this.resolutionError;
    } else {
      json[r'resolutionError'] = null;
    }
    if (this.stripeCustomerId != null) {
      json[r'stripeCustomerId'] = this.stripeCustomerId;
    } else {
      json[r'stripeCustomerId'] = null;
    }
    if (this.stripeEventId != null) {
      json[r'stripeEventId'] = this.stripeEventId;
    } else {
      json[r'stripeEventId'] = null;
    }
    if (this.stripeSubscriptionId != null) {
      json[r'stripeSubscriptionId'] = this.stripeSubscriptionId;
    } else {
      json[r'stripeSubscriptionId'] = null;
    }
    if (this.updatedAt != null) {
      json[r'updatedAt'] = this.updatedAt;
    } else {
      json[r'updatedAt'] = null;
    }
    if (this.userId != null) {
      json[r'userId'] = this.userId;
    } else {
      json[r'userId'] = null;
    }
    return json;
  }

  /// Returns a new [RepoPaymentEventOut] instance and imports its values from
  /// [value] if it's a [Map], null otherwise.
  // ignore: prefer_constructors_over_static_methods
  static RepoPaymentEventOut? fromJson(dynamic value) {
    if (value is Map) {
      final json = value.cast<String, dynamic>();

      // Ensure that the map contains the required keys.
      // Note 1: the values aren't checked for validity beyond being non-null.
      // Note 2: this code is stripped in release mode!
      assert(() {
        requiredKeys.forEach((key) {
          assert(json.containsKey(key), 'Required key "RepoPaymentEventOut[$key]" is missing from JSON.');
          assert(json[key] != null, 'Required key "RepoPaymentEventOut[$key]" has a null value in JSON.');
        });
        return true;
      }());

      return RepoPaymentEventOut(
        createdAt: mapValueOfType<String>(json, r'createdAt'),
        eventType: mapValueOfType<String>(json, r'eventType'),
        id: mapValueOfType<String>(json, r'id'),
        payload: mapCastOfType<String, Object>(json, r'payload') ?? const {},
        processedAt: mapValueOfType<String>(json, r'processedAt'),
        resolutionError: mapValueOfType<String>(json, r'resolutionError'),
        stripeCustomerId: mapValueOfType<String>(json, r'stripeCustomerId'),
        stripeEventId: mapValueOfType<String>(json, r'stripeEventId'),
        stripeSubscriptionId: mapValueOfType<String>(json, r'stripeSubscriptionId'),
        updatedAt: mapValueOfType<String>(json, r'updatedAt'),
        userId: mapValueOfType<String>(json, r'userId'),
      );
    }
    return null;
  }

  static List<RepoPaymentEventOut> listFromJson(dynamic json, {bool growable = false,}) {
    final result = <RepoPaymentEventOut>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = RepoPaymentEventOut.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }

  static Map<String, RepoPaymentEventOut> mapFromJson(dynamic json) {
    final map = <String, RepoPaymentEventOut>{};
    if (json is Map && json.isNotEmpty) {
      json = json.cast<String, dynamic>(); // ignore: parameter_assignments
      for (final entry in json.entries) {
        final value = RepoPaymentEventOut.fromJson(entry.value);
        if (value != null) {
          map[entry.key] = value;
        }
      }
    }
    return map;
  }

  // maps a json object with a list of RepoPaymentEventOut-objects as value to a dart map
  static Map<String, List<RepoPaymentEventOut>> mapListFromJson(dynamic json, {bool growable = false,}) {
    final map = <String, List<RepoPaymentEventOut>>{};
    if (json is Map && json.isNotEmpty) {
      // ignore: parameter_assignments
      json = json.cast<String, dynamic>();
      for (final entry in json.entries) {
        map[entry.key] = RepoPaymentEventOut.listFromJson(entry.value, growable: growable,);
      }
    }
    return map;
  }

  /// The list of required keys that must be present in a JSON.
  static const requiredKeys = <String>{
  };
}

