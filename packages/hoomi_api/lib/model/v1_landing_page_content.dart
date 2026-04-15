//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of openapi.api;

class V1LandingPageContent {
  /// Returns a new [V1LandingPageContent] instance.
  V1LandingPageContent({
    this.cta,
    this.customHtml,
    this.features,
    this.hero,
    this.mode,
    this.testimonials,
  });

  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  V1LandingPageContentCta? cta;

  /// raw HTML content for code mode
  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  String? customHtml;

  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  V1LandingPageContentFeatures? features;

  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  V1LandingPageContentHero? hero;

  /// \"visual\" or \"code\"; defaults to \"visual\"
  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  String? mode;

  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  V1LandingPageContentTestimonials? testimonials;

  @override
  bool operator ==(Object other) => identical(this, other) || other is V1LandingPageContent &&
    other.cta == cta &&
    other.customHtml == customHtml &&
    other.features == features &&
    other.hero == hero &&
    other.mode == mode &&
    other.testimonials == testimonials;

  @override
  int get hashCode =>
    // ignore: unnecessary_parenthesis
    (cta == null ? 0 : cta!.hashCode) +
    (customHtml == null ? 0 : customHtml!.hashCode) +
    (features == null ? 0 : features!.hashCode) +
    (hero == null ? 0 : hero!.hashCode) +
    (mode == null ? 0 : mode!.hashCode) +
    (testimonials == null ? 0 : testimonials!.hashCode);

  @override
  String toString() => 'V1LandingPageContent[cta=$cta, customHtml=$customHtml, features=$features, hero=$hero, mode=$mode, testimonials=$testimonials]';

  Map<String, dynamic> toJson() {
    final json = <String, dynamic>{};
    if (this.cta != null) {
      json[r'cta'] = this.cta;
    } else {
      json[r'cta'] = null;
    }
    if (this.customHtml != null) {
      json[r'customHtml'] = this.customHtml;
    } else {
      json[r'customHtml'] = null;
    }
    if (this.features != null) {
      json[r'features'] = this.features;
    } else {
      json[r'features'] = null;
    }
    if (this.hero != null) {
      json[r'hero'] = this.hero;
    } else {
      json[r'hero'] = null;
    }
    if (this.mode != null) {
      json[r'mode'] = this.mode;
    } else {
      json[r'mode'] = null;
    }
    if (this.testimonials != null) {
      json[r'testimonials'] = this.testimonials;
    } else {
      json[r'testimonials'] = null;
    }
    return json;
  }

  /// Returns a new [V1LandingPageContent] instance and imports its values from
  /// [value] if it's a [Map], null otherwise.
  // ignore: prefer_constructors_over_static_methods
  static V1LandingPageContent? fromJson(dynamic value) {
    if (value is Map) {
      final json = value.cast<String, dynamic>();

      // Ensure that the map contains the required keys.
      // Note 1: the values aren't checked for validity beyond being non-null.
      // Note 2: this code is stripped in release mode!
      assert(() {
        requiredKeys.forEach((key) {
          assert(json.containsKey(key), 'Required key "V1LandingPageContent[$key]" is missing from JSON.');
          assert(json[key] != null, 'Required key "V1LandingPageContent[$key]" has a null value in JSON.');
        });
        return true;
      }());

      return V1LandingPageContent(
        cta: V1LandingPageContentCta.fromJson(json[r'cta']),
        customHtml: mapValueOfType<String>(json, r'customHtml'),
        features: V1LandingPageContentFeatures.fromJson(json[r'features']),
        hero: V1LandingPageContentHero.fromJson(json[r'hero']),
        mode: mapValueOfType<String>(json, r'mode'),
        testimonials: V1LandingPageContentTestimonials.fromJson(json[r'testimonials']),
      );
    }
    return null;
  }

  static List<V1LandingPageContent> listFromJson(dynamic json, {bool growable = false,}) {
    final result = <V1LandingPageContent>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = V1LandingPageContent.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }

  static Map<String, V1LandingPageContent> mapFromJson(dynamic json) {
    final map = <String, V1LandingPageContent>{};
    if (json is Map && json.isNotEmpty) {
      json = json.cast<String, dynamic>(); // ignore: parameter_assignments
      for (final entry in json.entries) {
        final value = V1LandingPageContent.fromJson(entry.value);
        if (value != null) {
          map[entry.key] = value;
        }
      }
    }
    return map;
  }

  // maps a json object with a list of V1LandingPageContent-objects as value to a dart map
  static Map<String, List<V1LandingPageContent>> mapListFromJson(dynamic json, {bool growable = false,}) {
    final map = <String, List<V1LandingPageContent>>{};
    if (json is Map && json.isNotEmpty) {
      // ignore: parameter_assignments
      json = json.cast<String, dynamic>();
      for (final entry in json.entries) {
        map[entry.key] = V1LandingPageContent.listFromJson(entry.value, growable: growable,);
      }
    }
    return map;
  }

  /// The list of required keys that must be present in a JSON.
  static const requiredKeys = <String>{
  };
}

