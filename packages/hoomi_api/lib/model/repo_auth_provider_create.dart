//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of openapi.api;

class RepoAuthProviderCreate {
  /// Returns a new [RepoAuthProviderCreate] instance.
  RepoAuthProviderCreate({
    this.allowedDomains = const [],
    this.allowedGroups = const [],
    this.authUrl,
    this.autoRedirect,
    this.autoRegister,
    this.buttonText,
    this.clientId,
    this.clientSecret,
    this.displayName,
    this.emailClaim,
    this.enabled,
    this.groupClaim,
    this.issuerUrl,
    this.nameClaim,
    this.preset,
    this.scopes = const [],
    this.slug,
    this.tokenUrl,
    this.type,
    this.userinfoUrl,
  });

  List<String> allowedDomains;

  List<String> allowedGroups;

  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  String? authUrl;

  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  bool? autoRedirect;

  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  bool? autoRegister;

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
  String? clientId;

  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  String? clientSecret;

  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  String? displayName;

  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  String? emailClaim;

  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  bool? enabled;

  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  String? groupClaim;

  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  String? issuerUrl;

  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  String? nameClaim;

  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  String? preset;

  List<String> scopes;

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
  String? tokenUrl;

  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  String? type;

  ///
  /// Please note: This property should have been non-nullable! Since the specification file
  /// does not include a default value (using the "default:" property), however, the generated
  /// source code must fall back to having a nullable type.
  /// Consider adding a "default:" property in the specification file to hide this note.
  ///
  String? userinfoUrl;

  @override
  bool operator ==(Object other) => identical(this, other) || other is RepoAuthProviderCreate &&
    _deepEquality.equals(other.allowedDomains, allowedDomains) &&
    _deepEquality.equals(other.allowedGroups, allowedGroups) &&
    other.authUrl == authUrl &&
    other.autoRedirect == autoRedirect &&
    other.autoRegister == autoRegister &&
    other.buttonText == buttonText &&
    other.clientId == clientId &&
    other.clientSecret == clientSecret &&
    other.displayName == displayName &&
    other.emailClaim == emailClaim &&
    other.enabled == enabled &&
    other.groupClaim == groupClaim &&
    other.issuerUrl == issuerUrl &&
    other.nameClaim == nameClaim &&
    other.preset == preset &&
    _deepEquality.equals(other.scopes, scopes) &&
    other.slug == slug &&
    other.tokenUrl == tokenUrl &&
    other.type == type &&
    other.userinfoUrl == userinfoUrl;

  @override
  int get hashCode =>
    // ignore: unnecessary_parenthesis
    (allowedDomains.hashCode) +
    (allowedGroups.hashCode) +
    (authUrl == null ? 0 : authUrl!.hashCode) +
    (autoRedirect == null ? 0 : autoRedirect!.hashCode) +
    (autoRegister == null ? 0 : autoRegister!.hashCode) +
    (buttonText == null ? 0 : buttonText!.hashCode) +
    (clientId == null ? 0 : clientId!.hashCode) +
    (clientSecret == null ? 0 : clientSecret!.hashCode) +
    (displayName == null ? 0 : displayName!.hashCode) +
    (emailClaim == null ? 0 : emailClaim!.hashCode) +
    (enabled == null ? 0 : enabled!.hashCode) +
    (groupClaim == null ? 0 : groupClaim!.hashCode) +
    (issuerUrl == null ? 0 : issuerUrl!.hashCode) +
    (nameClaim == null ? 0 : nameClaim!.hashCode) +
    (preset == null ? 0 : preset!.hashCode) +
    (scopes.hashCode) +
    (slug == null ? 0 : slug!.hashCode) +
    (tokenUrl == null ? 0 : tokenUrl!.hashCode) +
    (type == null ? 0 : type!.hashCode) +
    (userinfoUrl == null ? 0 : userinfoUrl!.hashCode);

  @override
  String toString() => 'RepoAuthProviderCreate[allowedDomains=$allowedDomains, allowedGroups=$allowedGroups, authUrl=$authUrl, autoRedirect=$autoRedirect, autoRegister=$autoRegister, buttonText=$buttonText, clientId=$clientId, clientSecret=$clientSecret, displayName=$displayName, emailClaim=$emailClaim, enabled=$enabled, groupClaim=$groupClaim, issuerUrl=$issuerUrl, nameClaim=$nameClaim, preset=$preset, scopes=$scopes, slug=$slug, tokenUrl=$tokenUrl, type=$type, userinfoUrl=$userinfoUrl]';

  Map<String, dynamic> toJson() {
    final json = <String, dynamic>{};
      json[r'allowedDomains'] = this.allowedDomains;
      json[r'allowedGroups'] = this.allowedGroups;
    if (this.authUrl != null) {
      json[r'authUrl'] = this.authUrl;
    } else {
      json[r'authUrl'] = null;
    }
    if (this.autoRedirect != null) {
      json[r'autoRedirect'] = this.autoRedirect;
    } else {
      json[r'autoRedirect'] = null;
    }
    if (this.autoRegister != null) {
      json[r'autoRegister'] = this.autoRegister;
    } else {
      json[r'autoRegister'] = null;
    }
    if (this.buttonText != null) {
      json[r'buttonText'] = this.buttonText;
    } else {
      json[r'buttonText'] = null;
    }
    if (this.clientId != null) {
      json[r'clientId'] = this.clientId;
    } else {
      json[r'clientId'] = null;
    }
    if (this.clientSecret != null) {
      json[r'clientSecret'] = this.clientSecret;
    } else {
      json[r'clientSecret'] = null;
    }
    if (this.displayName != null) {
      json[r'displayName'] = this.displayName;
    } else {
      json[r'displayName'] = null;
    }
    if (this.emailClaim != null) {
      json[r'emailClaim'] = this.emailClaim;
    } else {
      json[r'emailClaim'] = null;
    }
    if (this.enabled != null) {
      json[r'enabled'] = this.enabled;
    } else {
      json[r'enabled'] = null;
    }
    if (this.groupClaim != null) {
      json[r'groupClaim'] = this.groupClaim;
    } else {
      json[r'groupClaim'] = null;
    }
    if (this.issuerUrl != null) {
      json[r'issuerUrl'] = this.issuerUrl;
    } else {
      json[r'issuerUrl'] = null;
    }
    if (this.nameClaim != null) {
      json[r'nameClaim'] = this.nameClaim;
    } else {
      json[r'nameClaim'] = null;
    }
    if (this.preset != null) {
      json[r'preset'] = this.preset;
    } else {
      json[r'preset'] = null;
    }
      json[r'scopes'] = this.scopes;
    if (this.slug != null) {
      json[r'slug'] = this.slug;
    } else {
      json[r'slug'] = null;
    }
    if (this.tokenUrl != null) {
      json[r'tokenUrl'] = this.tokenUrl;
    } else {
      json[r'tokenUrl'] = null;
    }
    if (this.type != null) {
      json[r'type'] = this.type;
    } else {
      json[r'type'] = null;
    }
    if (this.userinfoUrl != null) {
      json[r'userinfoUrl'] = this.userinfoUrl;
    } else {
      json[r'userinfoUrl'] = null;
    }
    return json;
  }

  /// Returns a new [RepoAuthProviderCreate] instance and imports its values from
  /// [value] if it's a [Map], null otherwise.
  // ignore: prefer_constructors_over_static_methods
  static RepoAuthProviderCreate? fromJson(dynamic value) {
    if (value is Map) {
      final json = value.cast<String, dynamic>();

      // Ensure that the map contains the required keys.
      // Note 1: the values aren't checked for validity beyond being non-null.
      // Note 2: this code is stripped in release mode!
      assert(() {
        requiredKeys.forEach((key) {
          assert(json.containsKey(key), 'Required key "RepoAuthProviderCreate[$key]" is missing from JSON.');
          assert(json[key] != null, 'Required key "RepoAuthProviderCreate[$key]" has a null value in JSON.');
        });
        return true;
      }());

      return RepoAuthProviderCreate(
        allowedDomains: json[r'allowedDomains'] is Iterable
            ? (json[r'allowedDomains'] as Iterable).cast<String>().toList(growable: false)
            : const [],
        allowedGroups: json[r'allowedGroups'] is Iterable
            ? (json[r'allowedGroups'] as Iterable).cast<String>().toList(growable: false)
            : const [],
        authUrl: mapValueOfType<String>(json, r'authUrl'),
        autoRedirect: mapValueOfType<bool>(json, r'autoRedirect'),
        autoRegister: mapValueOfType<bool>(json, r'autoRegister'),
        buttonText: mapValueOfType<String>(json, r'buttonText'),
        clientId: mapValueOfType<String>(json, r'clientId'),
        clientSecret: mapValueOfType<String>(json, r'clientSecret'),
        displayName: mapValueOfType<String>(json, r'displayName'),
        emailClaim: mapValueOfType<String>(json, r'emailClaim'),
        enabled: mapValueOfType<bool>(json, r'enabled'),
        groupClaim: mapValueOfType<String>(json, r'groupClaim'),
        issuerUrl: mapValueOfType<String>(json, r'issuerUrl'),
        nameClaim: mapValueOfType<String>(json, r'nameClaim'),
        preset: mapValueOfType<String>(json, r'preset'),
        scopes: json[r'scopes'] is Iterable
            ? (json[r'scopes'] as Iterable).cast<String>().toList(growable: false)
            : const [],
        slug: mapValueOfType<String>(json, r'slug'),
        tokenUrl: mapValueOfType<String>(json, r'tokenUrl'),
        type: mapValueOfType<String>(json, r'type'),
        userinfoUrl: mapValueOfType<String>(json, r'userinfoUrl'),
      );
    }
    return null;
  }

  static List<RepoAuthProviderCreate> listFromJson(dynamic json, {bool growable = false,}) {
    final result = <RepoAuthProviderCreate>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = RepoAuthProviderCreate.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }

  static Map<String, RepoAuthProviderCreate> mapFromJson(dynamic json) {
    final map = <String, RepoAuthProviderCreate>{};
    if (json is Map && json.isNotEmpty) {
      json = json.cast<String, dynamic>(); // ignore: parameter_assignments
      for (final entry in json.entries) {
        final value = RepoAuthProviderCreate.fromJson(entry.value);
        if (value != null) {
          map[entry.key] = value;
        }
      }
    }
    return map;
  }

  // maps a json object with a list of RepoAuthProviderCreate-objects as value to a dart map
  static Map<String, List<RepoAuthProviderCreate>> mapListFromJson(dynamic json, {bool growable = false,}) {
    final map = <String, List<RepoAuthProviderCreate>>{};
    if (json is Map && json.isNotEmpty) {
      // ignore: parameter_assignments
      json = json.cast<String, dynamic>();
      for (final entry in json.entries) {
        map[entry.key] = RepoAuthProviderCreate.listFromJson(entry.value, growable: growable,);
      }
    }
    return map;
  }

  /// The list of required keys that must be present in a JSON.
  static const requiredKeys = <String>{
  };
}

