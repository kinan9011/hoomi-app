//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of openapi.api;

class EntUserSubscription {
  /// Returns a new [EntUserSubscription] instance.
  EntUserSubscription({
    this.assignedBy,
    this.cancelledAt,
    this.createdAt,
    this.currentPeriodEnd,
    this.edges,
    this.expiresAt,
    this.id,
    this.notes,
    this.paymentStatus,
    this.startedAt,
    this.status,
    this.stripeCustomerId,
    this.stripeSubscriptionId,
    this.suspendedAt,
    this.tierId,
    this.updatedAt,
    this.userId,
  });

  /// AssignedBy holds the value of the \"assigned_by\" field.
  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  String? assignedBy;

  /// CancelledAt holds the value of the \"cancelled_at\" field.
  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  String? cancelledAt;

  /// CreatedAt holds the value of the \"created_at\" field.
  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  String? createdAt;

  /// CurrentPeriodEnd holds the value of the \"current_period_end\" field.
  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  String? currentPeriodEnd;

  /// Edges holds the relations/edges for other nodes in the graph. The values are being populated by the UserSubscriptionQuery when eager-loading is set.
  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  EntUserSubscriptionEdges? edges;

  /// ExpiresAt holds the value of the \"expires_at\" field.
  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  String? expiresAt;

  /// ID of the ent.
  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  String? id;

  /// Notes holds the value of the \"notes\" field.
  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  String? notes;

  /// PaymentStatus holds the value of the \"payment_status\" field.
  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  UsersubscriptionPaymentStatus? paymentStatus;

  /// StartedAt holds the value of the \"started_at\" field.
  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  String? startedAt;

  /// Status holds the value of the \"status\" field.
  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  UsersubscriptionStatus? status;

  /// StripeCustomerID holds the value of the \"stripe_customer_id\" field.
  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  String? stripeCustomerId;

  /// StripeSubscriptionID holds the value of the \"stripe_subscription_id\" field.
  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  String? stripeSubscriptionId;

  /// SuspendedAt holds the value of the \"suspended_at\" field.
  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  String? suspendedAt;

  /// TierID holds the value of the \"tier_id\" field.
  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  String? tierId;

  /// UpdatedAt holds the value of the \"updated_at\" field.
  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  String? updatedAt;

  /// UserID holds the value of the \"user_id\" field.
  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  String? userId;

  @override
  bool operator ==(Object other) => identical(this, other) || other is EntUserSubscription &&
    other.assignedBy == assignedBy &&
    other.cancelledAt == cancelledAt &&
    other.createdAt == createdAt &&
    other.currentPeriodEnd == currentPeriodEnd &&
    other.edges == edges &&
    other.expiresAt == expiresAt &&
    other.id == id &&
    other.notes == notes &&
    other.paymentStatus == paymentStatus &&
    other.startedAt == startedAt &&
    other.status == status &&
    other.stripeCustomerId == stripeCustomerId &&
    other.stripeSubscriptionId == stripeSubscriptionId &&
    other.suspendedAt == suspendedAt &&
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
    (edges == null ? 0 : edges!.hashCode) +
    (expiresAt == null ? 0 : expiresAt!.hashCode) +
    (id == null ? 0 : id!.hashCode) +
    (notes == null ? 0 : notes!.hashCode) +
    (paymentStatus == null ? 0 : paymentStatus!.hashCode) +
    (startedAt == null ? 0 : startedAt!.hashCode) +
    (status == null ? 0 : status!.hashCode) +
    (stripeCustomerId == null ? 0 : stripeCustomerId!.hashCode) +
    (stripeSubscriptionId == null ? 0 : stripeSubscriptionId!.hashCode) +
    (suspendedAt == null ? 0 : suspendedAt!.hashCode) +
    (tierId == null ? 0 : tierId!.hashCode) +
    (updatedAt == null ? 0 : updatedAt!.hashCode) +
    (userId == null ? 0 : userId!.hashCode);

  @override
  String toString() => 'EntUserSubscription[assignedBy=$assignedBy, cancelledAt=$cancelledAt, createdAt=$createdAt, currentPeriodEnd=$currentPeriodEnd, edges=$edges, expiresAt=$expiresAt, id=$id, notes=$notes, paymentStatus=$paymentStatus, startedAt=$startedAt, status=$status, stripeCustomerId=$stripeCustomerId, stripeSubscriptionId=$stripeSubscriptionId, suspendedAt=$suspendedAt, tierId=$tierId, updatedAt=$updatedAt, userId=$userId]';

  Map<String, dynamic> toJson() {
    final json = <String, dynamic>{};
    if (this.assignedBy != null) {
      json[r'assigned_by'] = this.assignedBy;
    } else {
      json[r'assigned_by'] = null;
    }
    if (this.cancelledAt != null) {
      json[r'cancelled_at'] = this.cancelledAt;
    } else {
      json[r'cancelled_at'] = null;
    }
    if (this.createdAt != null) {
      json[r'created_at'] = this.createdAt;
    } else {
      json[r'created_at'] = null;
    }
    if (this.currentPeriodEnd != null) {
      json[r'current_period_end'] = this.currentPeriodEnd;
    } else {
      json[r'current_period_end'] = null;
    }
    if (this.edges != null) {
      json[r'edges'] = this.edges;
    } else {
      json[r'edges'] = null;
    }
    if (this.expiresAt != null) {
      json[r'expires_at'] = this.expiresAt;
    } else {
      json[r'expires_at'] = null;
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
      json[r'payment_status'] = this.paymentStatus;
    } else {
      json[r'payment_status'] = null;
    }
    if (this.startedAt != null) {
      json[r'started_at'] = this.startedAt;
    } else {
      json[r'started_at'] = null;
    }
    if (this.status != null) {
      json[r'status'] = this.status;
    } else {
      json[r'status'] = null;
    }
    if (this.stripeCustomerId != null) {
      json[r'stripe_customer_id'] = this.stripeCustomerId;
    } else {
      json[r'stripe_customer_id'] = null;
    }
    if (this.stripeSubscriptionId != null) {
      json[r'stripe_subscription_id'] = this.stripeSubscriptionId;
    } else {
      json[r'stripe_subscription_id'] = null;
    }
    if (this.suspendedAt != null) {
      json[r'suspended_at'] = this.suspendedAt;
    } else {
      json[r'suspended_at'] = null;
    }
    if (this.tierId != null) {
      json[r'tier_id'] = this.tierId;
    } else {
      json[r'tier_id'] = null;
    }
    if (this.updatedAt != null) {
      json[r'updated_at'] = this.updatedAt;
    } else {
      json[r'updated_at'] = null;
    }
    if (this.userId != null) {
      json[r'user_id'] = this.userId;
    } else {
      json[r'user_id'] = null;
    }
    return json;
  }

  /// Returns a new [EntUserSubscription] instance and imports its values from
  /// [value] if it's a [Map], null otherwise.
  // ignore: prefer_constructors_over_static_methods
  static EntUserSubscription? fromJson(dynamic value) {
    if (value is Map) {
      final json = value.cast<String, dynamic>();

      // Ensure that the map contains the required keys.
      // Note 1: the values aren't checked for validity beyond being non-null.
      // Note 2: this code is stripped in release mode!
      assert(() {
        requiredKeys.forEach((key) {
          assert(json.containsKey(key), 'Required key "EntUserSubscription[$key]" is missing from JSON.');
          assert(json[key] != null, 'Required key "EntUserSubscription[$key]" has a null value in JSON.');
        });
        return true;
      }());

      return EntUserSubscription(
        assignedBy: mapValueOfType<String>(json, r'assigned_by'),
        cancelledAt: mapValueOfType<String>(json, r'cancelled_at'),
        createdAt: mapValueOfType<String>(json, r'created_at'),
        currentPeriodEnd: mapValueOfType<String>(json, r'current_period_end'),
        edges: EntUserSubscriptionEdges.fromJson(json[r'edges']),
        expiresAt: mapValueOfType<String>(json, r'expires_at'),
        id: mapValueOfType<String>(json, r'id'),
        notes: mapValueOfType<String>(json, r'notes'),
        paymentStatus: UsersubscriptionPaymentStatus.fromJson(json[r'payment_status']),
        startedAt: mapValueOfType<String>(json, r'started_at'),
        status: UsersubscriptionStatus.fromJson(json[r'status']),
        stripeCustomerId: mapValueOfType<String>(json, r'stripe_customer_id'),
        stripeSubscriptionId: mapValueOfType<String>(json, r'stripe_subscription_id'),
        suspendedAt: mapValueOfType<String>(json, r'suspended_at'),
        tierId: mapValueOfType<String>(json, r'tier_id'),
        updatedAt: mapValueOfType<String>(json, r'updated_at'),
        userId: mapValueOfType<String>(json, r'user_id'),
      );
    }
    return null;
  }

  static List<EntUserSubscription> listFromJson(dynamic json, {bool growable = false,}) {
    final result = <EntUserSubscription>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = EntUserSubscription.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }

  static Map<String, EntUserSubscription> mapFromJson(dynamic json) {
    final map = <String, EntUserSubscription>{};
    if (json is Map && json.isNotEmpty) {
      json = json.cast<String, dynamic>(); // ignore: parameter_assignments
      for (final entry in json.entries) {
        final value = EntUserSubscription.fromJson(entry.value);
        if (value != null) {
          map[entry.key] = value;
        }
      }
    }
    return map;
  }

  // maps a json object with a list of EntUserSubscription-objects as value to a dart map
  static Map<String, List<EntUserSubscription>> mapListFromJson(dynamic json, {bool growable = false,}) {
    final map = <String, List<EntUserSubscription>>{};
    if (json is Map && json.isNotEmpty) {
      // ignore: parameter_assignments
      json = json.cast<String, dynamic>();
      for (final entry in json.entries) {
        map[entry.key] = EntUserSubscription.listFromJson(entry.value, growable: growable,);
      }
    }
    return map;
  }

  /// The list of required keys that must be present in a JSON.
  static const requiredKeys = <String>{
  };
}

