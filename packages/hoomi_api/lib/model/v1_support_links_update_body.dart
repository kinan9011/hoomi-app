//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of openapi.api;

class V1SupportLinksUpdateBody {
  /// Returns a new [V1SupportLinksUpdateBody] instance.
  V1SupportLinksUpdateBody({
    this.links = const [],
  });

  List<V1SupportLink> links;

  @override
  bool operator ==(Object other) => identical(this, other) || other is V1SupportLinksUpdateBody &&
    _deepEquality.equals(other.links, links);

  @override
  int get hashCode =>
    // ignore: unnecessary_parenthesis
    (links.hashCode);

  @override
  String toString() => 'V1SupportLinksUpdateBody[links=$links]';

  Map<String, dynamic> toJson() {
    final json = <String, dynamic>{};
      json[r'links'] = this.links;
    return json;
  }

  /// Returns a new [V1SupportLinksUpdateBody] instance and imports its values from
  /// [value] if it's a [Map], null otherwise.
  // ignore: prefer_constructors_over_static_methods
  static V1SupportLinksUpdateBody? fromJson(dynamic value) {
    if (value is Map) {
      final json = value.cast<String, dynamic>();

      // Ensure that the map contains the required keys.
      // Note 1: the values aren't checked for validity beyond being non-null.
      // Note 2: this code is stripped in release mode!
      assert(() {
        requiredKeys.forEach((key) {
          assert(json.containsKey(key), 'Required key "V1SupportLinksUpdateBody[$key]" is missing from JSON.');
          assert(json[key] != null, 'Required key "V1SupportLinksUpdateBody[$key]" has a null value in JSON.');
        });
        return true;
      }());

      return V1SupportLinksUpdateBody(
        links: V1SupportLink.listFromJson(json[r'links']),
      );
    }
    return null;
  }

  static List<V1SupportLinksUpdateBody> listFromJson(dynamic json, {bool growable = false,}) {
    final result = <V1SupportLinksUpdateBody>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = V1SupportLinksUpdateBody.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }

  static Map<String, V1SupportLinksUpdateBody> mapFromJson(dynamic json) {
    final map = <String, V1SupportLinksUpdateBody>{};
    if (json is Map && json.isNotEmpty) {
      json = json.cast<String, dynamic>(); // ignore: parameter_assignments
      for (final entry in json.entries) {
        final value = V1SupportLinksUpdateBody.fromJson(entry.value);
        if (value != null) {
          map[entry.key] = value;
        }
      }
    }
    return map;
  }

  // maps a json object with a list of V1SupportLinksUpdateBody-objects as value to a dart map
  static Map<String, List<V1SupportLinksUpdateBody>> mapListFromJson(dynamic json, {bool growable = false,}) {
    final map = <String, List<V1SupportLinksUpdateBody>>{};
    if (json is Map && json.isNotEmpty) {
      // ignore: parameter_assignments
      json = json.cast<String, dynamic>();
      for (final entry in json.entries) {
        map[entry.key] = V1SupportLinksUpdateBody.listFromJson(entry.value, growable: growable,);
      }
    }
    return map;
  }

  /// The list of required keys that must be present in a JSON.
  static const requiredKeys = <String>{
  };
}

