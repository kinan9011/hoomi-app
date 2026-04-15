//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of openapi.api;

class V1APISummary {
  /// Returns a new [V1APISummary] instance.
  V1APISummary({
    this.allowRegistration,
    this.authProviders = const [],
    this.branding,
    this.build,
    this.demo,
    this.health,
    this.labelPrinting,
    this.landingPageEnabled,
    this.latest,
    this.message,
    this.oidc,
    this.selfSelectFreeTierEnabled,
    this.subscriptionsEnabled,
    this.telemetry,
    this.title,
    this.versions = const [],
  });

  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  bool? allowRegistration;

  List<ServicesAuthProviderInfo> authProviders;

  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  V1BrandingInfo? branding;

  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  V1Build? build;

  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  bool? demo;

  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  bool? health;

  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  bool? labelPrinting;

  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  bool? landingPageEnabled;

  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  ServicesLatest? latest;

  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  String? message;

  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  V1OIDCStatus? oidc;

  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  bool? selfSelectFreeTierEnabled;

  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  bool? subscriptionsEnabled;

  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  V1TelemetryStatus? telemetry;

  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  String? title;

  List<String> versions;

  @override
  bool operator ==(Object other) => identical(this, other) || other is V1APISummary &&
    other.allowRegistration == allowRegistration &&
    _deepEquality.equals(other.authProviders, authProviders) &&
    other.branding == branding &&
    other.build == build &&
    other.demo == demo &&
    other.health == health &&
    other.labelPrinting == labelPrinting &&
    other.landingPageEnabled == landingPageEnabled &&
    other.latest == latest &&
    other.message == message &&
    other.oidc == oidc &&
    other.selfSelectFreeTierEnabled == selfSelectFreeTierEnabled &&
    other.subscriptionsEnabled == subscriptionsEnabled &&
    other.telemetry == telemetry &&
    other.title == title &&
    _deepEquality.equals(other.versions, versions);

  @override
  int get hashCode =>
    // ignore: unnecessary_parenthesis
    (allowRegistration == null ? 0 : allowRegistration!.hashCode) +
    (authProviders.hashCode) +
    (branding == null ? 0 : branding!.hashCode) +
    (build == null ? 0 : build!.hashCode) +
    (demo == null ? 0 : demo!.hashCode) +
    (health == null ? 0 : health!.hashCode) +
    (labelPrinting == null ? 0 : labelPrinting!.hashCode) +
    (landingPageEnabled == null ? 0 : landingPageEnabled!.hashCode) +
    (latest == null ? 0 : latest!.hashCode) +
    (message == null ? 0 : message!.hashCode) +
    (oidc == null ? 0 : oidc!.hashCode) +
    (selfSelectFreeTierEnabled == null ? 0 : selfSelectFreeTierEnabled!.hashCode) +
    (subscriptionsEnabled == null ? 0 : subscriptionsEnabled!.hashCode) +
    (telemetry == null ? 0 : telemetry!.hashCode) +
    (title == null ? 0 : title!.hashCode) +
    (versions.hashCode);

  @override
  String toString() => 'V1APISummary[allowRegistration=$allowRegistration, authProviders=$authProviders, branding=$branding, build=$build, demo=$demo, health=$health, labelPrinting=$labelPrinting, landingPageEnabled=$landingPageEnabled, latest=$latest, message=$message, oidc=$oidc, selfSelectFreeTierEnabled=$selfSelectFreeTierEnabled, subscriptionsEnabled=$subscriptionsEnabled, telemetry=$telemetry, title=$title, versions=$versions]';

  Map<String, dynamic> toJson() {
    final json = <String, dynamic>{};
    if (this.allowRegistration != null) {
      json[r'allowRegistration'] = this.allowRegistration;
    } else {
      json[r'allowRegistration'] = null;
    }
      json[r'authProviders'] = this.authProviders;
    if (this.branding != null) {
      json[r'branding'] = this.branding;
    } else {
      json[r'branding'] = null;
    }
    if (this.build != null) {
      json[r'build'] = this.build;
    } else {
      json[r'build'] = null;
    }
    if (this.demo != null) {
      json[r'demo'] = this.demo;
    } else {
      json[r'demo'] = null;
    }
    if (this.health != null) {
      json[r'health'] = this.health;
    } else {
      json[r'health'] = null;
    }
    if (this.labelPrinting != null) {
      json[r'labelPrinting'] = this.labelPrinting;
    } else {
      json[r'labelPrinting'] = null;
    }
    if (this.landingPageEnabled != null) {
      json[r'landingPageEnabled'] = this.landingPageEnabled;
    } else {
      json[r'landingPageEnabled'] = null;
    }
    if (this.latest != null) {
      json[r'latest'] = this.latest;
    } else {
      json[r'latest'] = null;
    }
    if (this.message != null) {
      json[r'message'] = this.message;
    } else {
      json[r'message'] = null;
    }
    if (this.oidc != null) {
      json[r'oidc'] = this.oidc;
    } else {
      json[r'oidc'] = null;
    }
    if (this.selfSelectFreeTierEnabled != null) {
      json[r'selfSelectFreeTierEnabled'] = this.selfSelectFreeTierEnabled;
    } else {
      json[r'selfSelectFreeTierEnabled'] = null;
    }
    if (this.subscriptionsEnabled != null) {
      json[r'subscriptionsEnabled'] = this.subscriptionsEnabled;
    } else {
      json[r'subscriptionsEnabled'] = null;
    }
    if (this.telemetry != null) {
      json[r'telemetry'] = this.telemetry;
    } else {
      json[r'telemetry'] = null;
    }
    if (this.title != null) {
      json[r'title'] = this.title;
    } else {
      json[r'title'] = null;
    }
      json[r'versions'] = this.versions;
    return json;
  }

  /// Returns a new [V1APISummary] instance and imports its values from
  /// [value] if it's a [Map], null otherwise.
  // ignore: prefer_constructors_over_static_methods
  static V1APISummary? fromJson(dynamic value) {
    if (value is Map) {
      final json = value.cast<String, dynamic>();

      // Ensure that the map contains the required keys.
      // Note 1: the values aren't checked for validity beyond being non-null.
      // Note 2: this code is stripped in release mode!
      assert(() {
        requiredKeys.forEach((key) {
          assert(json.containsKey(key), 'Required key "V1APISummary[$key]" is missing from JSON.');
          assert(json[key] != null, 'Required key "V1APISummary[$key]" has a null value in JSON.');
        });
        return true;
      }());

      return V1APISummary(
        allowRegistration: mapValueOfType<bool>(json, r'allowRegistration'),
        authProviders: ServicesAuthProviderInfo.listFromJson(json[r'authProviders']),
        branding: V1BrandingInfo.fromJson(json[r'branding']),
        build: V1Build.fromJson(json[r'build']),
        demo: mapValueOfType<bool>(json, r'demo'),
        health: mapValueOfType<bool>(json, r'health'),
        labelPrinting: mapValueOfType<bool>(json, r'labelPrinting'),
        landingPageEnabled: mapValueOfType<bool>(json, r'landingPageEnabled'),
        latest: ServicesLatest.fromJson(json[r'latest']),
        message: mapValueOfType<String>(json, r'message'),
        oidc: V1OIDCStatus.fromJson(json[r'oidc']),
        selfSelectFreeTierEnabled: mapValueOfType<bool>(json, r'selfSelectFreeTierEnabled'),
        subscriptionsEnabled: mapValueOfType<bool>(json, r'subscriptionsEnabled'),
        telemetry: V1TelemetryStatus.fromJson(json[r'telemetry']),
        title: mapValueOfType<String>(json, r'title'),
        versions: json[r'versions'] is Iterable
            ? (json[r'versions'] as Iterable).cast<String>().toList(growable: false)
            : const [],
      );
    }
    return null;
  }

  static List<V1APISummary> listFromJson(dynamic json, {bool growable = false,}) {
    final result = <V1APISummary>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = V1APISummary.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }

  static Map<String, V1APISummary> mapFromJson(dynamic json) {
    final map = <String, V1APISummary>{};
    if (json is Map && json.isNotEmpty) {
      json = json.cast<String, dynamic>(); // ignore: parameter_assignments
      for (final entry in json.entries) {
        final value = V1APISummary.fromJson(entry.value);
        if (value != null) {
          map[entry.key] = value;
        }
      }
    }
    return map;
  }

  // maps a json object with a list of V1APISummary-objects as value to a dart map
  static Map<String, List<V1APISummary>> mapListFromJson(dynamic json, {bool growable = false,}) {
    final map = <String, List<V1APISummary>>{};
    if (json is Map && json.isNotEmpty) {
      // ignore: parameter_assignments
      json = json.cast<String, dynamic>();
      for (final entry in json.entries) {
        map[entry.key] = V1APISummary.listFromJson(entry.value, growable: growable,);
      }
    }
    return map;
  }

  /// The list of required keys that must be present in a JSON.
  static const requiredKeys = <String>{
  };
}

