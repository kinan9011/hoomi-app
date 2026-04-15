//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of openapi.api;

class V1LandingPageContentHero {
  /// Returns a new [V1LandingPageContentHero] instance.
  V1LandingPageContentHero({
    this.backgroundStyle,
    this.ctaLink,
    this.ctaText,
    this.subtitle,
    this.title,
  });

  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  String? backgroundStyle;

  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  String? ctaLink;

  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  String? ctaText;

  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  String? subtitle;

  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  String? title;

  @override
  bool operator ==(Object other) => identical(this, other) || other is V1LandingPageContentHero &&
    other.backgroundStyle == backgroundStyle &&
    other.ctaLink == ctaLink &&
    other.ctaText == ctaText &&
    other.subtitle == subtitle &&
    other.title == title;

  @override
  int get hashCode =>
    // ignore: unnecessary_parenthesis
    (backgroundStyle == null ? 0 : backgroundStyle!.hashCode) +
    (ctaLink == null ? 0 : ctaLink!.hashCode) +
    (ctaText == null ? 0 : ctaText!.hashCode) +
    (subtitle == null ? 0 : subtitle!.hashCode) +
    (title == null ? 0 : title!.hashCode);

  @override
  String toString() => 'V1LandingPageContentHero[backgroundStyle=$backgroundStyle, ctaLink=$ctaLink, ctaText=$ctaText, subtitle=$subtitle, title=$title]';

  Map<String, dynamic> toJson() {
    final json = <String, dynamic>{};
    if (this.backgroundStyle != null) {
      json[r'backgroundStyle'] = this.backgroundStyle;
    } else {
      json[r'backgroundStyle'] = null;
    }
    if (this.ctaLink != null) {
      json[r'ctaLink'] = this.ctaLink;
    } else {
      json[r'ctaLink'] = null;
    }
    if (this.ctaText != null) {
      json[r'ctaText'] = this.ctaText;
    } else {
      json[r'ctaText'] = null;
    }
    if (this.subtitle != null) {
      json[r'subtitle'] = this.subtitle;
    } else {
      json[r'subtitle'] = null;
    }
    if (this.title != null) {
      json[r'title'] = this.title;
    } else {
      json[r'title'] = null;
    }
    return json;
  }

  /// Returns a new [V1LandingPageContentHero] instance and imports its values from
  /// [value] if it's a [Map], null otherwise.
  // ignore: prefer_constructors_over_static_methods
  static V1LandingPageContentHero? fromJson(dynamic value) {
    if (value is Map) {
      final json = value.cast<String, dynamic>();

      // Ensure that the map contains the required keys.
      // Note 1: the values aren't checked for validity beyond being non-null.
      // Note 2: this code is stripped in release mode!
      assert(() {
        requiredKeys.forEach((key) {
          assert(json.containsKey(key), 'Required key "V1LandingPageContentHero[$key]" is missing from JSON.');
          assert(json[key] != null, 'Required key "V1LandingPageContentHero[$key]" has a null value in JSON.');
        });
        return true;
      }());

      return V1LandingPageContentHero(
        backgroundStyle: mapValueOfType<String>(json, r'backgroundStyle'),
        ctaLink: mapValueOfType<String>(json, r'ctaLink'),
        ctaText: mapValueOfType<String>(json, r'ctaText'),
        subtitle: mapValueOfType<String>(json, r'subtitle'),
        title: mapValueOfType<String>(json, r'title'),
      );
    }
    return null;
  }

  static List<V1LandingPageContentHero> listFromJson(dynamic json, {bool growable = false,}) {
    final result = <V1LandingPageContentHero>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = V1LandingPageContentHero.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }

  static Map<String, V1LandingPageContentHero> mapFromJson(dynamic json) {
    final map = <String, V1LandingPageContentHero>{};
    if (json is Map && json.isNotEmpty) {
      json = json.cast<String, dynamic>(); // ignore: parameter_assignments
      for (final entry in json.entries) {
        final value = V1LandingPageContentHero.fromJson(entry.value);
        if (value != null) {
          map[entry.key] = value;
        }
      }
    }
    return map;
  }

  // maps a json object with a list of V1LandingPageContentHero-objects as value to a dart map
  static Map<String, List<V1LandingPageContentHero>> mapListFromJson(dynamic json, {bool growable = false,}) {
    final map = <String, List<V1LandingPageContentHero>>{};
    if (json is Map && json.isNotEmpty) {
      // ignore: parameter_assignments
      json = json.cast<String, dynamic>();
      for (final entry in json.entries) {
        map[entry.key] = V1LandingPageContentHero.listFromJson(entry.value, growable: growable,);
      }
    }
    return map;
  }

  /// The list of required keys that must be present in a JSON.
  static const requiredKeys = <String>{
  };
}

