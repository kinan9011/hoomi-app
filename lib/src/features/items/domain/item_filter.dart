import 'package:flutter/foundation.dart';

/// Domain model representing filters applied to an items query.
@immutable
class ItemFilter {
  final String? searchQuery;
  final List<String>? locationIds;
  final List<String>? tagIds;
  final String? status;

  const ItemFilter({
    this.searchQuery,
    this.locationIds,
    this.tagIds,
    this.status,
  });

  /// Default initial state for item filters.
  factory ItemFilter.initial() => const ItemFilter();

  /// Returns a new instance with updated fields.
  ItemFilter copyWith({
    String? searchQuery,
    List<String>? locationIds,
    List<String>? tagIds,
    String? status,
  }) {
    return ItemFilter(
      searchQuery: searchQuery ?? this.searchQuery,
      locationIds: locationIds ?? this.locationIds,
      tagIds: tagIds ?? this.tagIds,
      status: status ?? this.status,
    );
  }

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is ItemFilter &&
          runtimeType == other.runtimeType &&
          searchQuery == other.searchQuery &&
          listEquals(locationIds, other.locationIds) &&
          listEquals(tagIds, other.tagIds) &&
          status == other.status;

  @override
  int get hashCode =>
      searchQuery.hashCode ^
      locationIds.hashCode ^
      tagIds.hashCode ^
      status.hashCode;

  @override
  String toString() {
    return 'ItemFilter(searchQuery: $searchQuery, locationIds: $locationIds, tagIds: $tagIds, status: $status)';
  }
}
