//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of openapi.api;

class EntTemplateFieldEdges {
  /// Returns a new [EntTemplateFieldEdges] instance.
  EntTemplateFieldEdges({
    this.itemTemplate,
  });

  /// ItemTemplate holds the value of the item_template edge.
  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  EntItemTemplate? itemTemplate;

  @override
  bool operator ==(Object other) => identical(this, other) || other is EntTemplateFieldEdges &&
    other.itemTemplate == itemTemplate;

  @override
  int get hashCode =>
    // ignore: unnecessary_parenthesis
    (itemTemplate == null ? 0 : itemTemplate!.hashCode);

  @override
  String toString() => 'EntTemplateFieldEdges[itemTemplate=$itemTemplate]';

  Map<String, dynamic> toJson() {
    final json = <String, dynamic>{};
    if (this.itemTemplate != null) {
      json[r'item_template'] = this.itemTemplate;
    } else {
      json[r'item_template'] = null;
    }
    return json;
  }

  /// Returns a new [EntTemplateFieldEdges] instance and imports its values from
  /// [value] if it's a [Map], null otherwise.
  // ignore: prefer_constructors_over_static_methods
  static EntTemplateFieldEdges? fromJson(dynamic value) {
    if (value is Map) {
      final json = value.cast<String, dynamic>();

      // Ensure that the map contains the required keys.
      // Note 1: the values aren't checked for validity beyond being non-null.
      // Note 2: this code is stripped in release mode!
      assert(() {
        requiredKeys.forEach((key) {
          assert(json.containsKey(key), 'Required key "EntTemplateFieldEdges[$key]" is missing from JSON.');
          assert(json[key] != null, 'Required key "EntTemplateFieldEdges[$key]" has a null value in JSON.');
        });
        return true;
      }());

      return EntTemplateFieldEdges(
        itemTemplate: EntItemTemplate.fromJson(json[r'item_template']),
      );
    }
    return null;
  }

  static List<EntTemplateFieldEdges> listFromJson(dynamic json, {bool growable = false,}) {
    final result = <EntTemplateFieldEdges>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = EntTemplateFieldEdges.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }

  static Map<String, EntTemplateFieldEdges> mapFromJson(dynamic json) {
    final map = <String, EntTemplateFieldEdges>{};
    if (json is Map && json.isNotEmpty) {
      json = json.cast<String, dynamic>(); // ignore: parameter_assignments
      for (final entry in json.entries) {
        final value = EntTemplateFieldEdges.fromJson(entry.value);
        if (value != null) {
          map[entry.key] = value;
        }
      }
    }
    return map;
  }

  // maps a json object with a list of EntTemplateFieldEdges-objects as value to a dart map
  static Map<String, List<EntTemplateFieldEdges>> mapListFromJson(dynamic json, {bool growable = false,}) {
    final map = <String, List<EntTemplateFieldEdges>>{};
    if (json is Map && json.isNotEmpty) {
      // ignore: parameter_assignments
      json = json.cast<String, dynamic>();
      for (final entry in json.entries) {
        map[entry.key] = EntTemplateFieldEdges.listFromJson(entry.value, growable: growable,);
      }
    }
    return map;
  }

  /// The list of required keys that must be present in a JSON.
  static const requiredKeys = <String>{
  };
}

