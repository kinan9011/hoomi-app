//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//
// @dart=2.18

// ignore_for_file: unused_element, unused_import
// ignore_for_file: always_put_required_named_parameters_first
// ignore_for_file: constant_identifier_names
// ignore_for_file: lines_longer_than_80_chars

part of openapi.api;

class RepoSpendingOverview {
  /// Returns a new [RepoSpendingOverview] instance.
  RepoSpendingOverview({
    this.byStore = const [],
    this.topItems = const [],
    this.totals = const [],
  });

  List<RepoStoreSpending> byStore;

  List<RepoTopItem> topItems;

  List<RepoSpendingPeriod> totals;

  @override
  bool operator ==(Object other) => identical(this, other) || other is RepoSpendingOverview &&
    _deepEquality.equals(other.byStore, byStore) &&
    _deepEquality.equals(other.topItems, topItems) &&
    _deepEquality.equals(other.totals, totals);

  @override
  int get hashCode =>
    // ignore: unnecessary_parenthesis
    (byStore.hashCode) +
    (topItems.hashCode) +
    (totals.hashCode);

  @override
  String toString() => 'RepoSpendingOverview[byStore=$byStore, topItems=$topItems, totals=$totals]';

  Map<String, dynamic> toJson() {
    final json = <String, dynamic>{};
      json[r'byStore'] = this.byStore;
      json[r'topItems'] = this.topItems;
      json[r'totals'] = this.totals;
    return json;
  }

  /// Returns a new [RepoSpendingOverview] instance and imports its values from
  /// [value] if it's a [Map], null otherwise.
  // ignore: prefer_constructors_over_static_methods
  static RepoSpendingOverview? fromJson(dynamic value) {
    if (value is Map) {
      final json = value.cast<String, dynamic>();

      // Ensure that the map contains the required keys.
      // Note 1: the values aren't checked for validity beyond being non-null.
      // Note 2: this code is stripped in release mode!
      assert(() {
        requiredKeys.forEach((key) {
          assert(json.containsKey(key), 'Required key "RepoSpendingOverview[$key]" is missing from JSON.');
          assert(json[key] != null, 'Required key "RepoSpendingOverview[$key]" has a null value in JSON.');
        });
        return true;
      }());

      return RepoSpendingOverview(
        byStore: RepoStoreSpending.listFromJson(json[r'byStore']),
        topItems: RepoTopItem.listFromJson(json[r'topItems']),
        totals: RepoSpendingPeriod.listFromJson(json[r'totals']),
      );
    }
    return null;
  }

  static List<RepoSpendingOverview> listFromJson(dynamic json, {bool growable = false,}) {
    final result = <RepoSpendingOverview>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = RepoSpendingOverview.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }

  static Map<String, RepoSpendingOverview> mapFromJson(dynamic json) {
    final map = <String, RepoSpendingOverview>{};
    if (json is Map && json.isNotEmpty) {
      json = json.cast<String, dynamic>(); // ignore: parameter_assignments
      for (final entry in json.entries) {
        final value = RepoSpendingOverview.fromJson(entry.value);
        if (value != null) {
          map[entry.key] = value;
        }
      }
    }
    return map;
  }

  // maps a json object with a list of RepoSpendingOverview-objects as value to a dart map
  static Map<String, List<RepoSpendingOverview>> mapListFromJson(dynamic json, {bool growable = false,}) {
    final map = <String, List<RepoSpendingOverview>>{};
    if (json is Map && json.isNotEmpty) {
      // ignore: parameter_assignments
      json = json.cast<String, dynamic>();
      for (final entry in json.entries) {
        map[entry.key] = RepoSpendingOverview.listFromJson(entry.value, growable: growable,);
      }
    }
    return map;
  }

  /// The list of required keys that must be present in a JSON.
  static const requiredKeys = <String>{
  };
}

