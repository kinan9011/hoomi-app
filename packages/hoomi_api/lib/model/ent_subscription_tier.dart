//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of openapi.api;

class EntSubscriptionTier {
  /// Returns a new [EntSubscriptionTier] instance.
  EntSubscriptionTier({
    this.aiCallsPerMonth,
    this.allowedModules = const [],
    this.apiRequestsPerHour,
    this.apiRequestsPerMinute,
    this.billingInterval,
    this.createdAt,
    this.currency,
    this.description,
    this.edges,
    this.id,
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
    this.updatedAt,
  });

  /// AiCallsPerMonth holds the value of the \"ai_calls_per_month\" field.
  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  int? aiCallsPerMonth;

  /// AllowedModules holds the value of the \"allowed_modules\" field.
  List<String> allowedModules;

  /// APIRequestsPerHour holds the value of the \"api_requests_per_hour\" field.
  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  int? apiRequestsPerHour;

  /// APIRequestsPerMinute holds the value of the \"api_requests_per_minute\" field.
  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  int? apiRequestsPerMinute;

  /// BillingInterval holds the value of the \"billing_interval\" field.
  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  SubscriptiontierBillingInterval? billingInterval;

  /// CreatedAt holds the value of the \"created_at\" field.
  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  String? createdAt;

  /// Currency holds the value of the \"currency\" field.
  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  String? currency;

  /// Description holds the value of the \"description\" field.
  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  String? description;

  /// Edges holds the relations/edges for other nodes in the graph. The values are being populated by the SubscriptionTierQuery when eager-loading is set.
  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  EntSubscriptionTierEdges? edges;

  /// ID of the ent.
  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  String? id;

  /// IsActive holds the value of the \"is_active\" field.
  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  bool? isActive;

  /// IsDefault holds the value of the \"is_default\" field.
  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  bool? isDefault;

  /// IsTrial holds the value of the \"is_trial\" field.
  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  bool? isTrial;

  /// MaxCollections holds the value of the \"max_collections\" field.
  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  int? maxCollections;

  /// MaxGuestsPerCollection holds the value of the \"max_guests_per_collection\" field.
  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  int? maxGuestsPerCollection;

  /// MaxMembersPerCollection holds the value of the \"max_members_per_collection\" field.
  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  int? maxMembersPerCollection;

  /// Name holds the value of the \"name\" field.
  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  String? name;

  /// PriceCents holds the value of the \"price_cents\" field.
  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  int? priceCents;

  /// PriceDisplay holds the value of the \"price_display\" field.
  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  String? priceDisplay;

  /// Slug holds the value of the \"slug\" field.
  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  String? slug;

  /// SortOrder holds the value of the \"sort_order\" field.
  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  int? sortOrder;

  /// StorageLimitMB holds the value of the \"storage_limit_mb\" field.
  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  int? storageLimitMb;

  /// StripeLink holds the value of the \"stripe_link\" field.
  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  String? stripeLink;

  /// StripePriceIds holds the value of the \"stripe_price_ids\" field.
  Map<String, String> stripePriceIds;

  /// TrialDurationDays holds the value of the \"trial_duration_days\" field.
  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  int? trialDurationDays;

  /// UpdatedAt holds the value of the \"updated_at\" field.
  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  String? updatedAt;

  @override
  bool operator ==(Object other) => identical(this, other) || other is EntSubscriptionTier &&
    other.aiCallsPerMonth == aiCallsPerMonth &&
    _deepEquality.equals(other.allowedModules, allowedModules) &&
    other.apiRequestsPerHour == apiRequestsPerHour &&
    other.apiRequestsPerMinute == apiRequestsPerMinute &&
    other.billingInterval == billingInterval &&
    other.createdAt == createdAt &&
    other.currency == currency &&
    other.description == description &&
    other.edges == edges &&
    other.id == id &&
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
    other.trialDurationDays == trialDurationDays &&
    other.updatedAt == updatedAt;

  @override
  int get hashCode =>
    // ignore: unnecessary_parenthesis
    (aiCallsPerMonth == null ? 0 : aiCallsPerMonth!.hashCode) +
    (allowedModules.hashCode) +
    (apiRequestsPerHour == null ? 0 : apiRequestsPerHour!.hashCode) +
    (apiRequestsPerMinute == null ? 0 : apiRequestsPerMinute!.hashCode) +
    (billingInterval == null ? 0 : billingInterval!.hashCode) +
    (createdAt == null ? 0 : createdAt!.hashCode) +
    (currency == null ? 0 : currency!.hashCode) +
    (description == null ? 0 : description!.hashCode) +
    (edges == null ? 0 : edges!.hashCode) +
    (id == null ? 0 : id!.hashCode) +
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
    (trialDurationDays == null ? 0 : trialDurationDays!.hashCode) +
    (updatedAt == null ? 0 : updatedAt!.hashCode);

  @override
  String toString() => 'EntSubscriptionTier[aiCallsPerMonth=$aiCallsPerMonth, allowedModules=$allowedModules, apiRequestsPerHour=$apiRequestsPerHour, apiRequestsPerMinute=$apiRequestsPerMinute, billingInterval=$billingInterval, createdAt=$createdAt, currency=$currency, description=$description, edges=$edges, id=$id, isActive=$isActive, isDefault=$isDefault, isTrial=$isTrial, maxCollections=$maxCollections, maxGuestsPerCollection=$maxGuestsPerCollection, maxMembersPerCollection=$maxMembersPerCollection, name=$name, priceCents=$priceCents, priceDisplay=$priceDisplay, slug=$slug, sortOrder=$sortOrder, storageLimitMb=$storageLimitMb, stripeLink=$stripeLink, stripePriceIds=$stripePriceIds, trialDurationDays=$trialDurationDays, updatedAt=$updatedAt]';

  Map<String, dynamic> toJson() {
    final json = <String, dynamic>{};
    if (this.aiCallsPerMonth != null) {
      json[r'ai_calls_per_month'] = this.aiCallsPerMonth;
    } else {
      json[r'ai_calls_per_month'] = null;
    }
      json[r'allowed_modules'] = this.allowedModules;
    if (this.apiRequestsPerHour != null) {
      json[r'api_requests_per_hour'] = this.apiRequestsPerHour;
    } else {
      json[r'api_requests_per_hour'] = null;
    }
    if (this.apiRequestsPerMinute != null) {
      json[r'api_requests_per_minute'] = this.apiRequestsPerMinute;
    } else {
      json[r'api_requests_per_minute'] = null;
    }
    if (this.billingInterval != null) {
      json[r'billing_interval'] = this.billingInterval;
    } else {
      json[r'billing_interval'] = null;
    }
    if (this.createdAt != null) {
      json[r'created_at'] = this.createdAt;
    } else {
      json[r'created_at'] = null;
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
    if (this.edges != null) {
      json[r'edges'] = this.edges;
    } else {
      json[r'edges'] = null;
    }
    if (this.id != null) {
      json[r'id'] = this.id;
    } else {
      json[r'id'] = null;
    }
    if (this.isActive != null) {
      json[r'is_active'] = this.isActive;
    } else {
      json[r'is_active'] = null;
    }
    if (this.isDefault != null) {
      json[r'is_default'] = this.isDefault;
    } else {
      json[r'is_default'] = null;
    }
    if (this.isTrial != null) {
      json[r'is_trial'] = this.isTrial;
    } else {
      json[r'is_trial'] = null;
    }
    if (this.maxCollections != null) {
      json[r'max_collections'] = this.maxCollections;
    } else {
      json[r'max_collections'] = null;
    }
    if (this.maxGuestsPerCollection != null) {
      json[r'max_guests_per_collection'] = this.maxGuestsPerCollection;
    } else {
      json[r'max_guests_per_collection'] = null;
    }
    if (this.maxMembersPerCollection != null) {
      json[r'max_members_per_collection'] = this.maxMembersPerCollection;
    } else {
      json[r'max_members_per_collection'] = null;
    }
    if (this.name != null) {
      json[r'name'] = this.name;
    } else {
      json[r'name'] = null;
    }
    if (this.priceCents != null) {
      json[r'price_cents'] = this.priceCents;
    } else {
      json[r'price_cents'] = null;
    }
    if (this.priceDisplay != null) {
      json[r'price_display'] = this.priceDisplay;
    } else {
      json[r'price_display'] = null;
    }
    if (this.slug != null) {
      json[r'slug'] = this.slug;
    } else {
      json[r'slug'] = null;
    }
    if (this.sortOrder != null) {
      json[r'sort_order'] = this.sortOrder;
    } else {
      json[r'sort_order'] = null;
    }
    if (this.storageLimitMb != null) {
      json[r'storage_limit_mb'] = this.storageLimitMb;
    } else {
      json[r'storage_limit_mb'] = null;
    }
    if (this.stripeLink != null) {
      json[r'stripe_link'] = this.stripeLink;
    } else {
      json[r'stripe_link'] = null;
    }
      json[r'stripe_price_ids'] = this.stripePriceIds;
    if (this.trialDurationDays != null) {
      json[r'trial_duration_days'] = this.trialDurationDays;
    } else {
      json[r'trial_duration_days'] = null;
    }
    if (this.updatedAt != null) {
      json[r'updated_at'] = this.updatedAt;
    } else {
      json[r'updated_at'] = null;
    }
    return json;
  }

  /// Returns a new [EntSubscriptionTier] instance and imports its values from
  /// [value] if it's a [Map], null otherwise.
  // ignore: prefer_constructors_over_static_methods
  static EntSubscriptionTier? fromJson(dynamic value) {
    if (value is Map) {
      final json = value.cast<String, dynamic>();

      // Ensure that the map contains the required keys.
      // Note 1: the values aren't checked for validity beyond being non-null.
      // Note 2: this code is stripped in release mode!
      assert(() {
        requiredKeys.forEach((key) {
          assert(json.containsKey(key), 'Required key "EntSubscriptionTier[$key]" is missing from JSON.');
          assert(json[key] != null, 'Required key "EntSubscriptionTier[$key]" has a null value in JSON.');
        });
        return true;
      }());

      return EntSubscriptionTier(
        aiCallsPerMonth: mapValueOfType<int>(json, r'ai_calls_per_month'),
        allowedModules: json[r'allowed_modules'] is Iterable
            ? (json[r'allowed_modules'] as Iterable).cast<String>().toList(growable: false)
            : const [],
        apiRequestsPerHour: mapValueOfType<int>(json, r'api_requests_per_hour'),
        apiRequestsPerMinute: mapValueOfType<int>(json, r'api_requests_per_minute'),
        billingInterval: SubscriptiontierBillingInterval.fromJson(json[r'billing_interval']),
        createdAt: mapValueOfType<String>(json, r'created_at'),
        currency: mapValueOfType<String>(json, r'currency'),
        description: mapValueOfType<String>(json, r'description'),
        edges: EntSubscriptionTierEdges.fromJson(json[r'edges']),
        id: mapValueOfType<String>(json, r'id'),
        isActive: mapValueOfType<bool>(json, r'is_active'),
        isDefault: mapValueOfType<bool>(json, r'is_default'),
        isTrial: mapValueOfType<bool>(json, r'is_trial'),
        maxCollections: mapValueOfType<int>(json, r'max_collections'),
        maxGuestsPerCollection: mapValueOfType<int>(json, r'max_guests_per_collection'),
        maxMembersPerCollection: mapValueOfType<int>(json, r'max_members_per_collection'),
        name: mapValueOfType<String>(json, r'name'),
        priceCents: mapValueOfType<int>(json, r'price_cents'),
        priceDisplay: mapValueOfType<String>(json, r'price_display'),
        slug: mapValueOfType<String>(json, r'slug'),
        sortOrder: mapValueOfType<int>(json, r'sort_order'),
        storageLimitMb: mapValueOfType<int>(json, r'storage_limit_mb'),
        stripeLink: mapValueOfType<String>(json, r'stripe_link'),
        stripePriceIds: mapCastOfType<String, String>(json, r'stripe_price_ids') ?? const {},
        trialDurationDays: mapValueOfType<int>(json, r'trial_duration_days'),
        updatedAt: mapValueOfType<String>(json, r'updated_at'),
      );
    }
    return null;
  }

  static List<EntSubscriptionTier> listFromJson(dynamic json, {bool growable = false,}) {
    final result = <EntSubscriptionTier>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = EntSubscriptionTier.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }

  static Map<String, EntSubscriptionTier> mapFromJson(dynamic json) {
    final map = <String, EntSubscriptionTier>{};
    if (json is Map && json.isNotEmpty) {
      json = json.cast<String, dynamic>(); // ignore: parameter_assignments
      for (final entry in json.entries) {
        final value = EntSubscriptionTier.fromJson(entry.value);
        if (value != null) {
          map[entry.key] = value;
        }
      }
    }
    return map;
  }

  // maps a json object with a list of EntSubscriptionTier-objects as value to a dart map
  static Map<String, List<EntSubscriptionTier>> mapListFromJson(dynamic json, {bool growable = false,}) {
    final map = <String, List<EntSubscriptionTier>>{};
    if (json is Map && json.isNotEmpty) {
      // ignore: parameter_assignments
      json = json.cast<String, dynamic>();
      for (final entry in json.entries) {
        map[entry.key] = EntSubscriptionTier.listFromJson(entry.value, growable: growable,);
      }
    }
    return map;
  }

  /// The list of required keys that must be present in a JSON.
  static const requiredKeys = <String>{
  };
}

