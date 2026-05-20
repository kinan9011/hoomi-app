// Run: flutter pub run build_runner build --delete-conflicting-outputs
import 'package:freezed_annotation/freezed_annotation.dart';

part 'shared_item.freezed.dart';
part 'shared_item.g.dart';

@freezed
class SharedItem with _$SharedItem {
  const factory SharedItem({
    required String id,
    required String name,
    String? assetId,
    String? locationName,
    String? primaryPhotoUrl,
  }) = _SharedItem;

  factory SharedItem.fromJson(Map<String, dynamic> json) =>
      _$SharedItemFromJson(json);
}
