//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of openapi.api;

class V1BrandingInfo {
  /// Returns a new [V1BrandingInfo] instance.
  V1BrandingInfo({
    this.appName,
    this.hasCustomLogo,
    this.helpLinks,
    this.logoUrl,
    this.supportLinks = const [],
  });

  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  String? appName;

  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  bool? hasCustomLogo;

  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  V1HelpLinks? helpLinks;

  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  String? logoUrl;

  List<V1SupportLink> supportLinks;

  @override
  bool operator ==(Object other) => identical(this, other) || other is V1BrandingInfo &&
    other.appName == appName &&
    other.hasCustomLogo == hasCustomLogo &&
    other.helpLinks == helpLinks &&
    other.logoUrl == logoUrl &&
    _deepEquality.equals(other.supportLinks, supportLinks);

  @override
  int get hashCode =>
    // ignore: unnecessary_parenthesis
    (appName == null ? 0 : appName!.hashCode) +
    (hasCustomLogo == null ? 0 : hasCustomLogo!.hashCode) +
    (helpLinks == null ? 0 : helpLinks!.hashCode) +
    (logoUrl == null ? 0 : logoUrl!.hashCode) +
    (supportLinks.hashCode);

  @override
  String toString() => 'V1BrandingInfo[appName=$appName, hasCustomLogo=$hasCustomLogo, helpLinks=$helpLinks, logoUrl=$logoUrl, supportLinks=$supportLinks]';

  Map<String, dynamic> toJson() {
    final json = <String, dynamic>{};
    if (this.appName != null) {
      json[r'appName'] = this.appName;
    } else {
      json[r'appName'] = null;
    }
    if (this.hasCustomLogo != null) {
      json[r'hasCustomLogo'] = this.hasCustomLogo;
    } else {
      json[r'hasCustomLogo'] = null;
    }
    if (this.helpLinks != null) {
      json[r'helpLinks'] = this.helpLinks;
    } else {
      json[r'helpLinks'] = null;
    }
    if (this.logoUrl != null) {
      json[r'logoUrl'] = this.logoUrl;
    } else {
      json[r'logoUrl'] = null;
    }
      json[r'supportLinks'] = this.supportLinks;
    return json;
  }

  /// Returns a new [V1BrandingInfo] instance and imports its values from
  /// [value] if it's a [Map], null otherwise.
  // ignore: prefer_constructors_over_static_methods
  static V1BrandingInfo? fromJson(dynamic value) {
    if (value is Map) {
      final json = value.cast<String, dynamic>();

      // Ensure that the map contains the required keys.
      // Note 1: the values aren't checked for validity beyond being non-null.
      // Note 2: this code is stripped in release mode!
      assert(() {
        requiredKeys.forEach((key) {
          assert(json.containsKey(key), 'Required key "V1BrandingInfo[$key]" is missing from JSON.');
          assert(json[key] != null, 'Required key "V1BrandingInfo[$key]" has a null value in JSON.');
        });
        return true;
      }());

      return V1BrandingInfo(
        appName: mapValueOfType<String>(json, r'appName'),
        hasCustomLogo: mapValueOfType<bool>(json, r'hasCustomLogo'),
        helpLinks: V1HelpLinks.fromJson(json[r'helpLinks']),
        logoUrl: mapValueOfType<String>(json, r'logoUrl'),
        supportLinks: V1SupportLink.listFromJson(json[r'supportLinks']),
      );
    }
    return null;
  }

  static List<V1BrandingInfo> listFromJson(dynamic json, {bool growable = false,}) {
    final result = <V1BrandingInfo>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = V1BrandingInfo.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }

  static Map<String, V1BrandingInfo> mapFromJson(dynamic json) {
    final map = <String, V1BrandingInfo>{};
    if (json is Map && json.isNotEmpty) {
      json = json.cast<String, dynamic>(); // ignore: parameter_assignments
      for (final entry in json.entries) {
        final value = V1BrandingInfo.fromJson(entry.value);
        if (value != null) {
          map[entry.key] = value;
        }
      }
    }
    return map;
  }

  // maps a json object with a list of V1BrandingInfo-objects as value to a dart map
  static Map<String, List<V1BrandingInfo>> mapListFromJson(dynamic json, {bool growable = false,}) {
    final map = <String, List<V1BrandingInfo>>{};
    if (json is Map && json.isNotEmpty) {
      // ignore: parameter_assignments
      json = json.cast<String, dynamic>();
      for (final entry in json.entries) {
        map[entry.key] = V1BrandingInfo.listFromJson(entry.value, growable: growable,);
      }
    }
    return map;
  }

  /// The list of required keys that must be present in a JSON.
  static const requiredKeys = <String>{
  };
}

