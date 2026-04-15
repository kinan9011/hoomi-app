//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of openapi.api;

class RepoRecipePhotoOut {
  /// Returns a new [RepoRecipePhotoOut] instance.
  RepoRecipePhotoOut({
    this.caption,
    this.createdAt,
    this.filePath,
    this.fileUrl,
    this.id,
    this.isCover,
    this.position,
  });

  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  String? caption;

  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  String? createdAt;

  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  String? filePath;

  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  String? fileUrl;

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
  bool? isCover;

  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  int? position;

  @override
  bool operator ==(Object other) => identical(this, other) || other is RepoRecipePhotoOut &&
    other.caption == caption &&
    other.createdAt == createdAt &&
    other.filePath == filePath &&
    other.fileUrl == fileUrl &&
    other.id == id &&
    other.isCover == isCover &&
    other.position == position;

  @override
  int get hashCode =>
    // ignore: unnecessary_parenthesis
    (caption == null ? 0 : caption!.hashCode) +
    (createdAt == null ? 0 : createdAt!.hashCode) +
    (filePath == null ? 0 : filePath!.hashCode) +
    (fileUrl == null ? 0 : fileUrl!.hashCode) +
    (id == null ? 0 : id!.hashCode) +
    (isCover == null ? 0 : isCover!.hashCode) +
    (position == null ? 0 : position!.hashCode);

  @override
  String toString() => 'RepoRecipePhotoOut[caption=$caption, createdAt=$createdAt, filePath=$filePath, fileUrl=$fileUrl, id=$id, isCover=$isCover, position=$position]';

  Map<String, dynamic> toJson() {
    final json = <String, dynamic>{};
    if (this.caption != null) {
      json[r'caption'] = this.caption;
    } else {
      json[r'caption'] = null;
    }
    if (this.createdAt != null) {
      json[r'createdAt'] = this.createdAt;
    } else {
      json[r'createdAt'] = null;
    }
    if (this.filePath != null) {
      json[r'filePath'] = this.filePath;
    } else {
      json[r'filePath'] = null;
    }
    if (this.fileUrl != null) {
      json[r'fileUrl'] = this.fileUrl;
    } else {
      json[r'fileUrl'] = null;
    }
    if (this.id != null) {
      json[r'id'] = this.id;
    } else {
      json[r'id'] = null;
    }
    if (this.isCover != null) {
      json[r'isCover'] = this.isCover;
    } else {
      json[r'isCover'] = null;
    }
    if (this.position != null) {
      json[r'position'] = this.position;
    } else {
      json[r'position'] = null;
    }
    return json;
  }

  /// Returns a new [RepoRecipePhotoOut] instance and imports its values from
  /// [value] if it's a [Map], null otherwise.
  // ignore: prefer_constructors_over_static_methods
  static RepoRecipePhotoOut? fromJson(dynamic value) {
    if (value is Map) {
      final json = value.cast<String, dynamic>();

      // Ensure that the map contains the required keys.
      // Note 1: the values aren't checked for validity beyond being non-null.
      // Note 2: this code is stripped in release mode!
      assert(() {
        requiredKeys.forEach((key) {
          assert(json.containsKey(key), 'Required key "RepoRecipePhotoOut[$key]" is missing from JSON.');
          assert(json[key] != null, 'Required key "RepoRecipePhotoOut[$key]" has a null value in JSON.');
        });
        return true;
      }());

      return RepoRecipePhotoOut(
        caption: mapValueOfType<String>(json, r'caption'),
        createdAt: mapValueOfType<String>(json, r'createdAt'),
        filePath: mapValueOfType<String>(json, r'filePath'),
        fileUrl: mapValueOfType<String>(json, r'fileUrl'),
        id: mapValueOfType<String>(json, r'id'),
        isCover: mapValueOfType<bool>(json, r'isCover'),
        position: mapValueOfType<int>(json, r'position'),
      );
    }
    return null;
  }

  static List<RepoRecipePhotoOut> listFromJson(dynamic json, {bool growable = false,}) {
    final result = <RepoRecipePhotoOut>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = RepoRecipePhotoOut.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }

  static Map<String, RepoRecipePhotoOut> mapFromJson(dynamic json) {
    final map = <String, RepoRecipePhotoOut>{};
    if (json is Map && json.isNotEmpty) {
      json = json.cast<String, dynamic>(); // ignore: parameter_assignments
      for (final entry in json.entries) {
        final value = RepoRecipePhotoOut.fromJson(entry.value);
        if (value != null) {
          map[entry.key] = value;
        }
      }
    }
    return map;
  }

  // maps a json object with a list of RepoRecipePhotoOut-objects as value to a dart map
  static Map<String, List<RepoRecipePhotoOut>> mapListFromJson(dynamic json, {bool growable = false,}) {
    final map = <String, List<RepoRecipePhotoOut>>{};
    if (json is Map && json.isNotEmpty) {
      // ignore: parameter_assignments
      json = json.cast<String, dynamic>();
      for (final entry in json.entries) {
        map[entry.key] = RepoRecipePhotoOut.listFromJson(entry.value, growable: growable,);
      }
    }
    return map;
  }

  /// The list of required keys that must be present in a JSON.
  static const requiredKeys = <String>{
  };
}

