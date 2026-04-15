//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of openapi.api;

class RepoUserSubscriptionOut {
  /// Returns a new [RepoUserSubscriptionOut] instance.
  RepoUserSubscriptionOut({
    this.assignedBy,
    this.cancelledAt,
    this.createdAt,
    this.currentPeriodEnd,
    this.expiresAt,
    this.id,
    this.notes,
    this.paymentStatus,
    this.startedAt,
    this.status,
    this.stripeCustomerId,
    this.stripeSubscriptionId,
    this.suspendedAt,
    this.tier,
    this.tierId,
    this.updatedAt,
    this.userId,
  });

  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  String? assignedBy;

  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  String? cancelledAt;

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
  String? currentPeriodEnd;

  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  String? expiresAt;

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
  String? notes;

  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  UsersubscriptionPaymentStatus? paymentStatus;

  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  String? startedAt;

  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  UsersubscriptionStatus? status;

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
  String? stripeSubscriptionId;

  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  String? suspendedAt;

  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  RepoSubscriptionTierOut? tier;

  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  String? tierId;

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
  bool operator ==(Object other) => identical(this, other) || other is RepoUserSubscriptionOut &&
    other.assignedBy == assignedBy &&
    other.cancelledAt == cancelledAt &&
    other.createdAt == createdAt &&
    other.currentPeriodEnd == currentPeriodEnd &&
    other.expiresAt == expiresAt &&
    other.id == id &&
    other.notes == notes &&
    other.paymentStatus == paymentStatus &&
    other.startedAt == startedAt &&
    other.status == status &&
    other.stripeCustomerId == stripeCustomerId &&
    other.stripeSubscriptionId == stripeSubscriptionId &&
    other.suspendedAt == suspendedAt &&
    other.tier == tier &&
    other.tierId == tierId &&
    other.updatedAt == updatedAt &&
    other.userId == userId;

  @override
  int get hashCode =>
    // ignore: unnecessary_parenthesis
    (assignedBy == null ? 0 : assignedBy!.hashCode) +
    (cancelledAt == null ? 0 : cancelledAt!.hashCode) +
    (createdAt == null ? 0 : createdAt!.hashCode) +
    (currentPeriodEnd == null ? 0 : currentPeriodEnd!.hashCode) +
    (expiresAt == null ? 0 : expiresAt!.hashCode) +
    (id == null ? 0 : id!.hashCode) +
    (notes == null ? 0 : notes!.hashCode) +
    (paymentStatus == null ? 0 : paymentStatus!.hashCode) +
    (startedAt == null ? 0 : startedAt!.hashCode) +
    (status == null ? 0 : status!.hashCode) +
    (stripeCustomerId == null ? 0 : stripeCustomerId!.hashCode) +
    (stripeSubscriptionId == null ? 0 : stripeSubscriptionId!.hashCode) +
    (suspendedAt == null ? 0 : suspendedAt!.hashCode) +
    (tier == null ? 0 : tier!.hashCode) +
    (tierId == null ? 0 : tierId!.hashCode) +
    (updatedAt == null ? 0 : updatedAt!.hashCode) +
    (userId == null ? 0 : userId!.hashCode);

  @override
  String toString() => 'RepoUserSubscriptionOut[assignedBy=$assignedBy, cancelledAt=$cancelledAt, createdAt=$createdAt, currentPeriodEnd=$currentPeriodEnd, expiresAt=$expiresAt, id=$id, notes=$notes, paymentStatus=$paymentStatus, startedAt=$startedAt, status=$status, stripeCustomerId=$stripeCustomerId, stripeSubscriptionId=$stripeSubscriptionId, suspendedAt=$suspendedAt, tier=$tier, tierId=$tierId, updatedAt=$updatedAt, userId=$userId]';

  Map<String, dynamic> toJson() {
    final json = <String, dynamic>{};
    if (this.assignedBy != null) {
      json[r'assignedBy'] = this.assignedBy;
    } else {
      json[r'assignedBy'] = null;
    }
    if (this.cancelledAt != null) {
      json[r'cancelledAt'] = this.cancelledAt;
    } else {
      json[r'cancelledAt'] = null;
    }
    if (this.createdAt != null) {
      json[r'createdAt'] = this.createdAt;
    } else {
      json[r'createdAt'] = null;
    }
    if (this.currentPeriodEnd != null) {
      json[r'currentPeriodEnd'] = this.currentPeriodEnd;
    } else {
      json[r'currentPeriodEnd'] = null;
    }
    if (this.expiresAt != null) {
      json[r'expiresAt'] = this.expiresAt;
    } else {
      json[r'expiresAt'] = null;
    }
    if (this.id != null) {
      json[r'id'] = this.id;
    } else {
      json[r'id'] = null;
    }
    if (this.notes != null) {
      json[r'notes'] = this.notes;
    } else {
      json[r'notes'] = null;
    }
    if (this.paymentStatus != null) {
      json[r'paymentStatus'] = this.paymentStatus;
    } else {
      json[r'paymentStatus'] = null;
    }
    if (this.startedAt != null) {
      json[r'startedAt'] = this.startedAt;
    } else {
      json[r'startedAt'] = null;
    }
    if (this.status != null) {
      json[r'status'] = this.status;
    } else {
      json[r'status'] = null;
    }
    if (this.stripeCustomerId != null) {
      json[r'stripeCustomerId'] = this.stripeCustomerId;
    } else {
      json[r'stripeCustomerId'] = null;
    }
    if (this.stripeSubscriptionId != null) {
      json[r'stripeSubscriptionId'] = this.stripeSubscriptionId;
    } else {
      json[r'stripeSubscriptionId'] = null;
    }
    if (this.suspendedAt != null) {
      json[r'suspendedAt'] = this.suspendedAt;
    } else {
      json[r'suspendedAt'] = null;
    }
    if (this.tier != null) {
      json[r'tier'] = this.tier;
    } else {
      json[r'tier'] = null;
    }
    if (this.tierId != null) {
      json[r'tierId'] = this.tierId;
    } else {
      json[r'tierId'] = null;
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

  /// Returns a new [RepoUserSubscriptionOut] instance and imports its values from
  /// [value] if it's a [Map], null otherwise.
  // ignore: prefer_constructors_over_static_methods
  static RepoUserSubscriptionOut? fromJson(dynamic value) {
    if (value is Map) {
      final json = value.cast<String, dynamic>();

      // Ensure that the map contains the required keys.
      // Note 1: the values aren't checked for validity beyond being non-null.
      // Note 2: this code is stripped in release mode!
      assert(() {
        requiredKeys.forEach((key) {
          assert(json.containsKey(key), 'Required key "RepoUserSubscriptionOut[$key]" is missing from JSON.');
          assert(json[key] != null, 'Required key "RepoUserSubscriptionOut[$key]" has a null value in JSON.');
        });
        return true;
      }());

      return RepoUserSubscriptionOut(
        assignedBy: mapValueOfType<String>(json, r'assignedBy'),
        cancelledAt: mapValueOfType<String>(json, r'cancelledAt'),
        createdAt: mapValueOfType<String>(json, r'createdAt'),
        currentPeriodEnd: mapValueOfType<String>(json, r'currentPeriodEnd'),
        expiresAt: mapValueOfType<String>(json, r'expiresAt'),
        id: mapValueOfType<String>(json, r'id'),
        notes: mapValueOfType<String>(json, r'notes'),
        paymentStatus: UsersubscriptionPaymentStatus.fromJson(json[r'paymentStatus']),
        startedAt: mapValueOfType<String>(json, r'startedAt'),
        status: UsersubscriptionStatus.fromJson(json[r'status']),
        stripeCustomerId: mapValueOfType<String>(json, r'stripeCustomerId'),
        stripeSubscriptionId: mapValueOfType<String>(json, r'stripeSubscriptionId'),
        suspendedAt: mapValueOfType<String>(json, r'suspendedAt'),
        tier: RepoSubscriptionTierOut.fromJson(json[r'tier']),
        tierId: mapValueOfType<String>(json, r'tierId'),
        updatedAt: mapValueOfType<String>(json, r'updatedAt'),
        userId: mapValueOfType<String>(json, r'userId'),
      );
    }
    return null;
  }

  static List<RepoUserSubscriptionOut> listFromJson(dynamic json, {bool growable = false,}) {
    final result = <RepoUserSubscriptionOut>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = RepoUserSubscriptionOut.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }

  static Map<String, RepoUserSubscriptionOut> mapFromJson(dynamic json) {
    final map = <String, RepoUserSubscriptionOut>{};
    if (json is Map && json.isNotEmpty) {
      json = json.cast<String, dynamic>(); // ignore: parameter_assignments
      for (final entry in json.entries) {
        final value = RepoUserSubscriptionOut.fromJson(entry.value);
        if (value != null) {
          map[entry.key] = value;
        }
      }
    }
    return map;
  }

  // maps a json object with a list of RepoUserSubscriptionOut-objects as value to a dart map
  static Map<String, List<RepoUserSubscriptionOut>> mapListFromJson(dynamic json, {bool growable = false,}) {
    final map = <String, List<RepoUserSubscriptionOut>>{};
    if (json is Map && json.isNotEmpty) {
      // ignore: parameter_assignments
      json = json.cast<String, dynamic>();
      for (final entry in json.entries) {
        map[entry.key] = RepoUserSubscriptionOut.listFromJson(entry.value, growable: growable,);
      }
    }
    return map;
  }

  /// The list of required keys that must be present in a JSON.
  static const requiredKeys = <String>{
  };
}

