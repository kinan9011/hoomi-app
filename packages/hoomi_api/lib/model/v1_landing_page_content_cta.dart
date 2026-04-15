//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of openapi.api;

class V1LandingPageContentCta {
  /// Returns a new [V1LandingPageContentCta] instance.
  V1LandingPageContentCta({
    this.buttonLink,
    this.buttonText,
    this.heading,
    this.subheading,
  });

  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  String? buttonLink;

  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  String? buttonText;

  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  String? heading;

  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  String? subheading;

  @override
  bool operator ==(Object other) => identical(this, other) || other is V1LandingPageContentCta &&
    other.buttonLink == buttonLink &&
    other.buttonText == buttonText &&
    other.heading == heading &&
    other.subheading == subheading;

  @override
  int get hashCode =>
    // ignore: unnecessary_parenthesis
    (buttonLink == null ? 0 : buttonLink!.hashCode) +
    (buttonText == null ? 0 : buttonText!.hashCode) +
    (heading == null ? 0 : heading!.hashCode) +
    (subheading == null ? 0 : subheading!.hashCode);

  @override
  String toString() => 'V1LandingPageContentCta[buttonLink=$buttonLink, buttonText=$buttonText, heading=$heading, subheading=$subheading]';

  Map<String, dynamic> toJson() {
    final json = <String, dynamic>{};
    if (this.buttonLink != null) {
      json[r'buttonLink'] = this.buttonLink;
    } else {
      json[r'buttonLink'] = null;
    }
    if (this.buttonText != null) {
      json[r'buttonText'] = this.buttonText;
    } else {
      json[r'buttonText'] = null;
    }
    if (this.heading != null) {
      json[r'heading'] = this.heading;
    } else {
      json[r'heading'] = null;
    }
    if (this.subheading != null) {
      json[r'subheading'] = this.subheading;
    } else {
      json[r'subheading'] = null;
    }
    return json;
  }

  /// Returns a new [V1LandingPageContentCta] instance and imports its values from
  /// [value] if it's a [Map], null otherwise.
  // ignore: prefer_constructors_over_static_methods
  static V1LandingPageContentCta? fromJson(dynamic value) {
    if (value is Map) {
      final json = value.cast<String, dynamic>();

      // Ensure that the map contains the required keys.
      // Note 1: the values aren't checked for validity beyond being non-null.
      // Note 2: this code is stripped in release mode!
      assert(() {
        requiredKeys.forEach((key) {
          assert(json.containsKey(key), 'Required key "V1LandingPageContentCta[$key]" is missing from JSON.');
          assert(json[key] != null, 'Required key "V1LandingPageContentCta[$key]" has a null value in JSON.');
        });
        return true;
      }());

      return V1LandingPageContentCta(
        buttonLink: mapValueOfType<String>(json, r'buttonLink'),
        buttonText: mapValueOfType<String>(json, r'buttonText'),
        heading: mapValueOfType<String>(json, r'heading'),
        subheading: mapValueOfType<String>(json, r'subheading'),
      );
    }
    return null;
  }

  static List<V1LandingPageContentCta> listFromJson(dynamic json, {bool growable = false,}) {
    final result = <V1LandingPageContentCta>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = V1LandingPageContentCta.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }

  static Map<String, V1LandingPageContentCta> mapFromJson(dynamic json) {
    final map = <String, V1LandingPageContentCta>{};
    if (json is Map && json.isNotEmpty) {
      json = json.cast<String, dynamic>(); // ignore: parameter_assignments
      for (final entry in json.entries) {
        final value = V1LandingPageContentCta.fromJson(entry.value);
        if (value != null) {
          map[entry.key] = value;
        }
      }
    }
    return map;
  }

  // maps a json object with a list of V1LandingPageContentCta-objects as value to a dart map
  static Map<String, List<V1LandingPageContentCta>> mapListFromJson(dynamic json, {bool growable = false,}) {
    final map = <String, List<V1LandingPageContentCta>>{};
    if (json is Map && json.isNotEmpty) {
      // ignore: parameter_assignments
      json = json.cast<String, dynamic>();
      for (final entry in json.entries) {
        map[entry.key] = V1LandingPageContentCta.listFromJson(entry.value, growable: growable,);
      }
    }
    return map;
  }

  /// The list of required keys that must be present in a JSON.
  static const requiredKeys = <String>{
  };
}

