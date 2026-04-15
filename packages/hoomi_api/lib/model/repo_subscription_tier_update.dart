//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of openapi.api;

class RepoSubscriptionTierUpdate {
  /// Returns a new [RepoSubscriptionTierUpdate] instance.
  RepoSubscriptionTierUpdate({
    this.aiCallsPerMonth,
    this.allowedModules = const [],
    this.apiRequestsPerHour,
    this.apiRequestsPerMinute,
    this.billingInterval,
    this.currency,
    this.description,
    this.isActive,
    this.isDefault,
    this.isTrial,
    this.maxCollections,
    this.maxGuestsPerCollection,
    this.maxMembersPerCollection,
    this.name,
    this.priceCents,
    this.priceDisplay,
    this.slug,
    this.sortOrder,
    this.storageLimitMb,
    this.stripeLink,
    this.stripePriceIds = const {},
    this.trialDurationDays,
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
  SubscriptiontierBillingInterval? billingInterval;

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
  bool? isActive;

  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  bool? isDefault;

  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  bool? isTrial;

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
  String? slug;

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

  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  String? stripeLink;

  Map<String, String> stripePriceIds;

  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  int? trialDurationDays;

  @override
  bool operator ==(Object other) => identical(this, other) || other is RepoSubscriptionTierUpdate &&
    other.aiCallsPerMonth == aiCallsPerMonth &&
    _deepEquality.equals(other.allowedModules, allowedModules) &&
    other.apiRequestsPerHour == apiRequestsPerHour &&
    other.apiRequestsPerMinute == apiRequestsPerMinute &&
    other.billingInterval == billingInterval &&
    other.currency == currency &&
    other.description == description &&
    other.isActive == isActive &&
    other.isDefault == isDefault &&
    other.isTrial == isTrial &&
    other.maxCollections == maxCollections &&
    other.maxGuestsPerCollection == maxGuestsPerCollection &&
    other.maxMembersPerCollection == maxMembersPerCollection &&
    other.name == name &&
    other.priceCents == priceCents &&
    other.priceDisplay == priceDisplay &&
    other.slug == slug &&
    other.sortOrder == sortOrder &&
    other.storageLimitMb == storageLimitMb &&
    other.stripeLink == stripeLink &&
    _deepEquality.equals(other.stripePriceIds, stripePriceIds) &&
    other.trialDurationDays == trialDurationDays;

  @override
  int get hashCode =>
    // ignore: unnecessary_parenthesis
    (aiCallsPerMonth == null ? 0 : aiCallsPerMonth!.hashCode) +
    (allowedModules.hashCode) +
    (apiRequestsPerHour == null ? 0 : apiRequestsPerHour!.hashCode) +
    (apiRequestsPerMinute == null ? 0 : apiRequestsPerMinute!.hashCode) +
    (billingInterval == null ? 0 : billingInterval!.hashCode) +
    (currency == null ? 0 : currency!.hashCode) +
    (description == null ? 0 : description!.hashCode) +
    (isActive == null ? 0 : isActive!.hashCode) +
    (isDefault == null ? 0 : isDefault!.hashCode) +
    (isTrial == null ? 0 : isTrial!.hashCode) +
    (maxCollections == null ? 0 : maxCollections!.hashCode) +
    (maxGuestsPerCollection == null ? 0 : maxGuestsPerCollection!.hashCode) +
    (maxMembersPerCollection == null ? 0 : maxMembersPerCollection!.hashCode) +
    (name == null ? 0 : name!.hashCode) +
    (priceCents == null ? 0 : priceCents!.hashCode) +
    (priceDisplay == null ? 0 : priceDisplay!.hashCode) +
    (slug == null ? 0 : slug!.hashCode) +
    (sortOrder == null ? 0 : sortOrder!.hashCode) +
    (storageLimitMb == null ? 0 : storageLimitMb!.hashCode) +
    (stripeLink == null ? 0 : stripeLink!.hashCode) +
    (stripePriceIds.hashCode) +
    (trialDurationDays == null ? 0 : trialDurationDays!.hashCode);

  @override
  String toString() => 'RepoSubscriptionTierUpdate[aiCallsPerMonth=$aiCallsPerMonth, allowedModules=$allowedModules, apiRequestsPerHour=$apiRequestsPerHour, apiRequestsPerMinute=$apiRequestsPerMinute, billingInterval=$billingInterval, currency=$currency, description=$description, isActive=$isActive, isDefault=$isDefault, isTrial=$isTrial, maxCollections=$maxCollections, maxGuestsPerCollection=$maxGuestsPerCollection, maxMembersPerCollection=$maxMembersPerCollection, name=$name, priceCents=$priceCents, priceDisplay=$priceDisplay, slug=$slug, sortOrder=$sortOrder, storageLimitMb=$storageLimitMb, stripeLink=$stripeLink, stripePriceIds=$stripePriceIds, trialDurationDays=$trialDurationDays]';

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
    if (this.isActive != null) {
      json[r'isActive'] = this.isActive;
    } else {
      json[r'isActive'] = null;
    }
    if (this.isDefault != null) {
      json[r'isDefault'] = this.isDefault;
    } else {
      json[r'isDefault'] = null;
    }
    if (this.isTrial != null) {
      json[r'isTrial'] = this.isTrial;
    } else {
      json[r'isTrial'] = null;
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
    if (this.slug != null) {
      json[r'slug'] = this.slug;
    } else {
      json[r'slug'] = null;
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
    if (this.stripeLink != null) {
      json[r'stripeLink'] = this.stripeLink;
    } else {
      json[r'stripeLink'] = null;
    }
      json[r'stripePriceIds'] = this.stripePriceIds;
    if (this.trialDurationDays != null) {
      json[r'trialDurationDays'] = this.trialDurationDays;
    } else {
      json[r'trialDurationDays'] = null;
    }
    return json;
  }

  /// Returns a new [RepoSubscriptionTierUpdate] instance and imports its values from
  /// [value] if it's a [Map], null otherwise.
  // ignore: prefer_constructors_over_static_methods
  static RepoSubscriptionTierUpdate? fromJson(dynamic value) {
    if (value is Map) {
      final json = value.cast<String, dynamic>();

      // Ensure that the map contains the required keys.
      // Note 1: the values aren't checked for validity beyond being non-null.
      // Note 2: this code is stripped in release mode!
      assert(() {
        requiredKeys.forEach((key) {
          assert(json.containsKey(key), 'Required key "RepoSubscriptionTierUpdate[$key]" is missing from JSON.');
          assert(json[key] != null, 'Required key "RepoSubscriptionTierUpdate[$key]" has a null value in JSON.');
        });
        return true;
      }());

      return RepoSubscriptionTierUpdate(
        aiCallsPerMonth: mapValueOfType<int>(json, r'aiCallsPerMonth'),
        allowedModules: json[r'allowedModules'] is Iterable
            ? (json[r'allowedModules'] as Iterable).cast<String>().toList(growable: false)
            : const [],
        apiRequestsPerHour: mapValueOfType<int>(json, r'apiRequestsPerHour'),
        apiRequestsPerMinute: mapValueOfType<int>(json, r'apiRequestsPerMinute'),
        billingInterval: SubscriptiontierBillingInterval.fromJson(json[r'billingInterval']),
        currency: mapValueOfType<String>(json, r'currency'),
        description: mapValueOfType<String>(json, r'description'),
        isActive: mapValueOfType<bool>(json, r'isActive'),
        isDefault: mapValueOfType<bool>(json, r'isDefault'),
        isTrial: mapValueOfType<bool>(json, r'isTrial'),
        maxCollections: mapValueOfType<int>(json, r'maxCollections'),
        maxGuestsPerCollection: mapValueOfType<int>(json, r'maxGuestsPerCollection'),
        maxMembersPerCollection: mapValueOfType<int>(json, r'maxMembersPerCollection'),
        name: mapValueOfType<String>(json, r'name'),
        priceCents: mapValueOfType<int>(json, r'priceCents'),
        priceDisplay: mapValueOfType<String>(json, r'priceDisplay'),
        slug: mapValueOfType<String>(json, r'slug'),
        sortOrder: mapValueOfType<int>(json, r'sortOrder'),
        storageLimitMb: mapValueOfType<int>(json, r'storageLimitMb'),
        stripeLink: mapValueOfType<String>(json, r'stripeLink'),
        stripePriceIds: mapCastOfType<String, String>(json, r'stripePriceIds') ?? const {},
        trialDurationDays: mapValueOfType<int>(json, r'trialDurationDays'),
      );
    }
    return null;
  }

  static List<RepoSubscriptionTierUpdate> listFromJson(dynamic json, {bool growable = false,}) {
    final result = <RepoSubscriptionTierUpdate>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = RepoSubscriptionTierUpdate.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }

  static Map<String, RepoSubscriptionTierUpdate> mapFromJson(dynamic json) {
    final map = <String, RepoSubscriptionTierUpdate>{};
    if (json is Map && json.isNotEmpty) {
      json = json.cast<String, dynamic>(); // ignore: parameter_assignments
      for (final entry in json.entries) {
        final value = RepoSubscriptionTierUpdate.fromJson(entry.value);
        if (value != null) {
          map[entry.key] = value;
        }
      }
    }
    return map;
  }

  // maps a json object with a list of RepoSubscriptionTierUpdate-objects as value to a dart map
  static Map<String, List<RepoSubscriptionTierUpdate>> mapListFromJson(dynamic json, {bool growable = false,}) {
    final map = <String, List<RepoSubscriptionTierUpdate>>{};
    if (json is Map && json.isNotEmpty) {
      // ignore: parameter_assignments
      json = json.cast<String, dynamic>();
      for (final entry in json.entries) {
        map[entry.key] = RepoSubscriptionTierUpdate.listFromJson(entry.value, growable: growable,);
      }
    }
    return map;
  }

  /// The list of required keys that must be present in a JSON.
  static const requiredKeys = <String>{
  };
}

