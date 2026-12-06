// Run: flutter pub run build_runner build --delete-conflicting-outputs
// ignore_for_file: invalid_annotation_target
import 'package:freezed_annotation/freezed_annotation.dart';

part 'shared_item.freezed.dart';
part 'shared_item.g.dart';

/// One row of `GET /api/v1/shared/{token}`: the server's redacted public
/// item (SH1), no prices, insurance or warranty data.
@freezed
abstract class SharedItem with _$SharedItem {
  const factory SharedItem({
    required String id,
    required String name,
    @Default('') String description,
    @Default(1) int quantity,
    // Backend sends "" when the item has no asset id.
    String? assetId,

    /// Public, token-scoped thumbnail (SH3); null without a photo. The
    /// server sends it relative to its origin; the repository resolves it.
    String? thumbnailUrl,
    @JsonKey(readValue: _readLocationName) String? locationName,
    @JsonKey(readValue: _readTagNames) @Default(<String>[]) List<String> tags,
  }) = _SharedItem;

  factory SharedItem.fromJson(Map<String, dynamic> json) =>
      _$SharedItemFromJson(json);
}

Object? _readLocationName(Map<dynamic, dynamic> json, String _) {
  final location = json['location'];
  return location is Map ? location['name'] : null;
}

Object? _readTagNames(Map<dynamic, dynamic> json, String _) {
  final tags = json['tags'];
  if (tags is! List) return null;
  return [
    for (final t in tags)
      if (t is Map && t['name'] is String) t['name'],
  ];
}

/// Who shared the link and until when (`share` in the response).
@freezed
abstract class SharedInfo with _$SharedInfo {
  const factory SharedInfo({
    DateTime? expiresAt,
    @Default('') String collectionName,
    @Default('') String ownerName,
  }) = _SharedInfo;

  factory SharedInfo.fromJson(Map<String, dynamic> json) =>
      _$SharedInfoFromJson(json);
}

/// One page of `GET /api/v1/shared/{token}?page=&pageSize=&q=` (SH4).
@freezed
abstract class SharedPage with _$SharedPage {
  const factory SharedPage({
    @Default(<SharedItem>[]) List<SharedItem> items,
    @Default(1) int page,
    @Default(0) int total,
    SharedInfo? share,
  }) = _SharedPage;

  factory SharedPage.fromJson(Map<String, dynamic> json) =>
      _$SharedPageFromJson(json);
}
