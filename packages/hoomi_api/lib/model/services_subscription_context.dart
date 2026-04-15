//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of openapi.api;

class ServicesSubscriptionContext {
  /// Returns a new [ServicesSubscriptionContext] instance.
  ServicesSubscriptionContext({
    this.aiCallsPerMonth,
    this.allowedModules = const [],
    this.apiRequestsPerHour,
    this.apiRequestsPerMinute,
    this.assignedBy,
    this.currentPeriodEnd,
    this.expiresAt,
    this.gracePeriodHours,
    this.isInGracePeriod,
    this.maxCollections,
    this.maxGuestsPerCollection,
    this.maxMembersPerCollection,
    this.paymentStatus,
    this.status,
    this.storageLimitMb,
    this.tierId,
    this.tierSlug,
  });

  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  int? aiCallsPerMonth;

  List<String> allowedModules;

  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  int? apiRequestsPerHour;

  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  int? apiRequestsPerMinute;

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
  int? gracePeriodHours;

  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  bool? isInGracePeriod;

  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  int? maxCollections;

  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  int? maxGuestsPerCollection;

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
  UsersubscriptionPaymentStatus? paymentStatus;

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
  int? storageLimitMb;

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
  String? tierSlug;

  @override
  bool operator ==(Object other) => identical(this, other) || other is ServicesSubscriptionContext &&
    other.aiCallsPerMonth == aiCallsPerMonth &&
    _deepEquality.equals(other.allowedModules, allowedModules) &&
    other.apiRequestsPerHour == apiRequestsPerHour &&
    other.apiRequestsPerMinute == apiRequestsPerMinute &&
    other.assignedBy == assignedBy &&
    other.currentPeriodEnd == currentPeriodEnd &&
    other.expiresAt == expiresAt &&
    other.gracePeriodHours == gracePeriodHours &&
    other.isInGracePeriod == isInGracePeriod &&
    other.maxCollections == maxCollections &&
    other.maxGuestsPerCollection == maxGuestsPerCollection &&
    other.maxMembersPerCollection == maxMembersPerCollection &&
    other.paymentStatus == paymentStatus &&
    other.status == status &&
    other.storageLimitMb == storageLimitMb &&
    other.tierId == tierId &&
    other.tierSlug == tierSlug;

  @override
  int get hashCode =>
    // ignore: unnecessary_parenthesis
    (aiCallsPerMonth == null ? 0 : aiCallsPerMonth!.hashCode) +
    (allowedModules.hashCode) +
    (apiRequestsPerHour == null ? 0 : apiRequestsPerHour!.hashCode) +
    (apiRequestsPerMinute == null ? 0 : apiRequestsPerMinute!.hashCode) +
    (assignedBy == null ? 0 : assignedBy!.hashCode) +
    (currentPeriodEnd == null ? 0 : currentPeriodEnd!.hashCode) +
    (expiresAt == null ? 0 : expiresAt!.hashCode) +
    (gracePeriodHours == null ? 0 : gracePeriodHours!.hashCode) +
    (isInGracePeriod == null ? 0 : isInGracePeriod!.hashCode) +
    (maxCollections == null ? 0 : maxCollections!.hashCode) +
    (maxGuestsPerCollection == null ? 0 : maxGuestsPerCollection!.hashCode) +
    (maxMembersPerCollection == null ? 0 : maxMembersPerCollection!.hashCode) +
    (paymentStatus == null ? 0 : paymentStatus!.hashCode) +
    (status == null ? 0 : status!.hashCode) +
    (storageLimitMb == null ? 0 : storageLimitMb!.hashCode) +
    (tierId == null ? 0 : tierId!.hashCode) +
    (tierSlug == null ? 0 : tierSlug!.hashCode);

  @override
  String toString() => 'ServicesSubscriptionContext[aiCallsPerMonth=$aiCallsPerMonth, allowedModules=$allowedModules, apiRequestsPerHour=$apiRequestsPerHour, apiRequestsPerMinute=$apiRequestsPerMinute, assignedBy=$assignedBy, currentPeriodEnd=$currentPeriodEnd, expiresAt=$expiresAt, gracePeriodHours=$gracePeriodHours, isInGracePeriod=$isInGracePeriod, maxCollections=$maxCollections, maxGuestsPerCollection=$maxGuestsPerCollection, maxMembersPerCollection=$maxMembersPerCollection, paymentStatus=$paymentStatus, status=$status, storageLimitMb=$storageLimitMb, tierId=$tierId, tierSlug=$tierSlug]';

  Map<String, dynamic> toJson() {
    final json = <String, dynamic>{};
    if (this.aiCallsPerMonth != null) {
      json[r'aiCallsPerMonth'] = this.aiCallsPerMonth;
    } else {
      json[r'aiCallsPerMonth'] = null;
    }
      json[r'allowedModules'] = this.allowedModules;
    if (this.apiRequestsPerHour != null) {
      json[r'apiRequestsPerHour'] = this.apiRequestsPerHour;
    } else {
      json[r'apiRequestsPerHour'] = null;
    }
    if (this.apiRequestsPerMinute != null) {
      json[r'apiRequestsPerMinute'] = this.apiRequestsPerMinute;
    } else {
      json[r'apiRequestsPerMinute'] = null;
    }
    if (this.assignedBy != null) {
      json[r'assignedBy'] = this.assignedBy;
    } else {
      json[r'assignedBy'] = null;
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
    if (this.gracePeriodHours != null) {
      json[r'gracePeriodHours'] = this.gracePeriodHours;
    } else {
      json[r'gracePeriodHours'] = null;
    }
    if (this.isInGracePeriod != null) {
      json[r'isInGracePeriod'] = this.isInGracePeriod;
    } else {
      json[r'isInGracePeriod'] = null;
    }
    if (this.maxCollections != null) {
      json[r'maxCollections'] = this.maxCollections;
    } else {
      json[r'maxCollections'] = null;
    }
    if (this.maxGuestsPerCollection != null) {
      json[r'maxGuestsPerCollection'] = this.maxGuestsPerCollection;
    } else {
      json[r'maxGuestsPerCollection'] = null;
    }
    if (this.maxMembersPerCollection != null) {
      json[r'maxMembersPerCollection'] = this.maxMembersPerCollection;
    } else {
      json[r'maxMembersPerCollection'] = null;
    }
    if (this.paymentStatus != null) {
      json[r'paymentStatus'] = this.paymentStatus;
    } else {
      json[r'paymentStatus'] = null;
    }
    if (this.status != null) {
      json[r'status'] = this.status;
    } else {
      json[r'status'] = null;
    }
    if (this.storageLimitMb != null) {
      json[r'storageLimitMb'] = this.storageLimitMb;
    } else {
      json[r'storageLimitMb'] = null;
    }
    if (this.tierId != null) {
      json[r'tierId'] = this.tierId;
    } else {
      json[r'tierId'] = null;
    }
    if (this.tierSlug != null) {
      json[r'tierSlug'] = this.tierSlug;
    } else {
      json[r'tierSlug'] = null;
    }
    return json;
  }

  /// Returns a new [ServicesSubscriptionContext] instance and imports its values from
  /// [value] if it's a [Map], null otherwise.
  // ignore: prefer_constructors_over_static_methods
  static ServicesSubscriptionContext? fromJson(dynamic value) {
    if (value is Map) {
      final json = value.cast<String, dynamic>();

      // Ensure that the map contains the required keys.
      // Note 1: the values aren't checked for validity beyond being non-null.
      // Note 2: this code is stripped in release mode!
      assert(() {
        requiredKeys.forEach((key) {
          assert(json.containsKey(key), 'Required key "ServicesSubscriptionContext[$key]" is missing from JSON.');
          assert(json[key] != null, 'Required key "ServicesSubscriptionContext[$key]" has a null value in JSON.');
        });
        return true;
      }());

      return ServicesSubscriptionContext(
        aiCallsPerMonth: mapValueOfType<int>(json, r'aiCallsPerMonth'),
        allowedModules: json[r'allowedModules'] is Iterable
            ? (json[r'allowedModules'] as Iterable).cast<String>().toList(growable: false)
            : const [],
        apiRequestsPerHour: mapValueOfType<int>(json, r'apiRequestsPerHour'),
        apiRequestsPerMinute: mapValueOfType<int>(json, r'apiRequestsPerMinute'),
        assignedBy: mapValueOfType<String>(json, r'assignedBy'),
        currentPeriodEnd: mapValueOfType<String>(json, r'currentPeriodEnd'),
        expiresAt: mapValueOfType<String>(json, r'expiresAt'),
        gracePeriodHours: mapValueOfType<int>(json, r'gracePeriodHours'),
        isInGracePeriod: mapValueOfType<bool>(json, r'isInGracePeriod'),
        maxCollections: mapValueOfType<int>(json, r'maxCollections'),
        maxGuestsPerCollection: mapValueOfType<int>(json, r'maxGuestsPerCollection'),
        maxMembersPerCollection: mapValueOfType<int>(json, r'maxMembersPerCollection'),
        paymentStatus: UsersubscriptionPaymentStatus.fromJson(json[r'paymentStatus']),
        status: UsersubscriptionStatus.fromJson(json[r'status']),
        storageLimitMb: mapValueOfType<int>(json, r'storageLimitMb'),
        tierId: mapValueOfType<String>(json, r'tierId'),
        tierSlug: mapValueOfType<String>(json, r'tierSlug'),
      );
    }
    return null;
  }

  static List<ServicesSubscriptionContext> listFromJson(dynamic json, {bool growable = false,}) {
    final result = <ServicesSubscriptionContext>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = ServicesSubscriptionContext.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }

  static Map<String, ServicesSubscriptionContext> mapFromJson(dynamic json) {
    final map = <String, ServicesSubscriptionContext>{};
    if (json is Map && json.isNotEmpty) {
      json = json.cast<String, dynamic>(); // ignore: parameter_assignments
      for (final entry in json.entries) {
        final value = ServicesSubscriptionContext.fromJson(entry.value);
        if (value != null) {
          map[entry.key] = value;
        }
      }
    }
    return map;
  }

  // maps a json object with a list of ServicesSubscriptionContext-objects as value to a dart map
  static Map<String, List<ServicesSubscriptionContext>> mapListFromJson(dynamic json, {bool growable = false,}) {
    final map = <String, List<ServicesSubscriptionContext>>{};
    if (json is Map && json.isNotEmpty) {
      // ignore: parameter_assignments
      json = json.cast<String, dynamic>();
      for (final entry in json.entries) {
        map[entry.key] = ServicesSubscriptionContext.listFromJson(entry.value, growable: growable,);
      }
    }
    return map;
  }

  /// The list of required keys that must be present in a JSON.
  static const requiredKeys = <String>{
  };
}

