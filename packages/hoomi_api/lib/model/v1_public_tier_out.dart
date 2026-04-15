//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of openapi.api;

class V1PublicTierOut {
  /// Returns a new [V1PublicTierOut] instance.
  V1PublicTierOut({
    this.aiCallsPerMonth,
    this.allowedModules = const [],
    this.billingInterval,
    this.currency,
    this.description,
    this.id,
    this.isActive,
    this.maxCollections,
    this.maxMembersPerCollection,
    this.name,
    this.priceCents,
    this.priceDisplay,
    this.sortOrder,
    this.storageLimitMb,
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
  String? billingInterval;

  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  String? currency;

  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  String? description;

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
  bool? isActive;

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
  int? maxMembersPerCollection;

  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  String? name;

  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  int? priceCents;

  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  String? priceDisplay;

  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  int? sortOrder;

  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  int? storageLimitMb;

  @override
  bool operator ==(Object other) => identical(this, other) || other is V1PublicTierOut &&
    other.aiCallsPerMonth == aiCallsPerMonth &&
    _deepEquality.equals(other.allowedModules, allowedModules) &&
    other.billingInterval == billingInterval &&
    other.currency == currency &&
    other.description == description &&
    other.id == id &&
    other.isActive == isActive &&
    other.maxCollections == maxCollections &&
    other.maxMembersPerCollection == maxMembersPerCollection &&
    other.name == name &&
    other.priceCents == priceCents &&
    other.priceDisplay == priceDisplay &&
    other.sortOrder == sortOrder &&
    other.storageLimitMb == storageLimitMb;

  @override
  int get hashCode =>
    // ignore: unnecessary_parenthesis
    (aiCallsPerMonth == null ? 0 : aiCallsPerMonth!.hashCode) +
    (allowedModules.hashCode) +
    (billingInterval == null ? 0 : billingInterval!.hashCode) +
    (currency == null ? 0 : currency!.hashCode) +
    (description == null ? 0 : description!.hashCode) +
    (id == null ? 0 : id!.hashCode) +
    (isActive == null ? 0 : isActive!.hashCode) +
    (maxCollections == null ? 0 : maxCollections!.hashCode) +
    (maxMembersPerCollection == null ? 0 : maxMembersPerCollection!.hashCode) +
    (name == null ? 0 : name!.hashCode) +
    (priceCents == null ? 0 : priceCents!.hashCode) +
    (priceDisplay == null ? 0 : priceDisplay!.hashCode) +
    (sortOrder == null ? 0 : sortOrder!.hashCode) +
    (storageLimitMb == null ? 0 : storageLimitMb!.hashCode);

  @override
  String toString() => 'V1PublicTierOut[aiCallsPerMonth=$aiCallsPerMonth, allowedModules=$allowedModules, billingInterval=$billingInterval, currency=$currency, description=$description, id=$id, isActive=$isActive, maxCollections=$maxCollections, maxMembersPerCollection=$maxMembersPerCollection, name=$name, priceCents=$priceCents, priceDisplay=$priceDisplay, sortOrder=$sortOrder, storageLimitMb=$storageLimitMb]';

  Map<String, dynamic> toJson() {
    final json = <String, dynamic>{};
    if (this.aiCallsPerMonth != null) {
      json[r'aiCallsPerMonth'] = this.aiCallsPerMonth;
    } else {
      json[r'aiCallsPerMonth'] = null;
    }
      json[r'allowedModules'] = this.allowedModules;
    if (this.billingInterval != null) {
      json[r'billingInterval'] = this.billingInterval;
    } else {
      json[r'billingInterval'] = null;
    }
    if (this.currency != null) {
      json[r'currency'] = this.currency;
    } else {
      json[r'currency'] = null;
    }
    if (this.description != null) {
      json[r'description'] = this.description;
    } else {
      json[r'description'] = null;
    }
    if (this.id != null) {
      json[r'id'] = this.id;
    } else {
      json[r'id'] = null;
    }
    if (this.isActive != null) {
      json[r'isActive'] = this.isActive;
    } else {
      json[r'isActive'] = null;
    }
    if (this.maxCollections != null) {
      json[r'maxCollections'] = this.maxCollections;
    } else {
      json[r'maxCollections'] = null;
    }
    if (this.maxMembersPerCollection != null) {
      json[r'maxMembersPerCollection'] = this.maxMembersPerCollection;
    } else {
      json[r'maxMembersPerCollection'] = null;
    }
    if (this.name != null) {
      json[r'name'] = this.name;
    } else {
      json[r'name'] = null;
    }
    if (this.priceCents != null) {
      json[r'priceCents'] = this.priceCents;
    } else {
      json[r'priceCents'] = null;
    }
    if (this.priceDisplay != null) {
      json[r'priceDisplay'] = this.priceDisplay;
    } else {
      json[r'priceDisplay'] = null;
    }
    if (this.sortOrder != null) {
      json[r'sortOrder'] = this.sortOrder;
    } else {
      json[r'sortOrder'] = null;
    }
    if (this.storageLimitMb != null) {
      json[r'storageLimitMb'] = this.storageLimitMb;
    } else {
      json[r'storageLimitMb'] = null;
    }
    return json;
  }

  /// Returns a new [V1PublicTierOut] instance and imports its values from
  /// [value] if it's a [Map], null otherwise.
  // ignore: prefer_constructors_over_static_methods
  static V1PublicTierOut? fromJson(dynamic value) {
    if (value is Map) {
      final json = value.cast<String, dynamic>();

      // Ensure that the map contains the required keys.
      // Note 1: the values aren't checked for validity beyond being non-null.
      // Note 2: this code is stripped in release mode!
      assert(() {
        requiredKeys.forEach((key) {
          assert(json.containsKey(key), 'Required key "V1PublicTierOut[$key]" is missing from JSON.');
          assert(json[key] != null, 'Required key "V1PublicTierOut[$key]" has a null value in JSON.');
        });
        return true;
      }());

      return V1PublicTierOut(
        aiCallsPerMonth: mapValueOfType<int>(json, r'aiCallsPerMonth'),
        allowedModules: json[r'allowedModules'] is Iterable
            ? (json[r'allowedModules'] as Iterable).cast<String>().toList(growable: false)
            : const [],
        billingInterval: mapValueOfType<String>(json, r'billingInterval'),
        currency: mapValueOfType<String>(json, r'currency'),
        description: mapValueOfType<String>(json, r'description'),
        id: mapValueOfType<String>(json, r'id'),
        isActive: mapValueOfType<bool>(json, r'isActive'),
        maxCollections: mapValueOfType<int>(json, r'maxCollections'),
        maxMembersPerCollection: mapValueOfType<int>(json, r'maxMembersPerCollection'),
        name: mapValueOfType<String>(json, r'name'),
        priceCents: mapValueOfType<int>(json, r'priceCents'),
        priceDisplay: mapValueOfType<String>(json, r'priceDisplay'),
        sortOrder: mapValueOfType<int>(json, r'sortOrder'),
        storageLimitMb: mapValueOfType<int>(json, r'storageLimitMb'),
      );
    }
    return null;
  }

  static List<V1PublicTierOut> listFromJson(dynamic json, {bool growable = false,}) {
    final result = <V1PublicTierOut>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = V1PublicTierOut.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }

  static Map<String, V1PublicTierOut> mapFromJson(dynamic json) {
    final map = <String, V1PublicTierOut>{};
    if (json is Map && json.isNotEmpty) {
      json = json.cast<String, dynamic>(); // ignore: parameter_assignments
      for (final entry in json.entries) {
        final value = V1PublicTierOut.fromJson(entry.value);
        if (value != null) {
          map[entry.key] = value;
        }
      }
    }
    return map;
  }

  // maps a json object with a list of V1PublicTierOut-objects as value to a dart map
  static Map<String, List<V1PublicTierOut>> mapListFromJson(dynamic json, {bool growable = false,}) {
    final map = <String, List<V1PublicTierOut>>{};
    if (json is Map && json.isNotEmpty) {
      // ignore: parameter_assignments
      json = json.cast<String, dynamic>();
      for (final entry in json.entries) {
        map[entry.key] = V1PublicTierOut.listFromJson(entry.value, growable: growable,);
      }
    }
    return map;
  }

  /// The list of required keys that must be present in a JSON.
  static const requiredKeys = <String>{
  };
}

