// ignore_for_file: invalid_annotation_target

import 'package:freezed_annotation/freezed_annotation.dart';

part 'tag_models.freezed.dart';
part 'tag_models.g.dart';

@freezed
class InventoryTag with _$InventoryTag {
  const factory InventoryTag({
    required String id,
    required String name,
    @Default('') String description,
    @Default('') String color,
    required DateTime createdAt,
    required DateTime updatedAt,
    int? itemCount,
  }) = _InventoryTag;

  factory InventoryTag.fromJson(Map<String, dynamic> json) =>
      _$InventoryTagFromJson(json);
}

@freezed
class TagCreateInput with _$TagCreateInput {
  const factory TagCreateInput({
    required String name,
    @Default('') String description,
    @Default('') String color,
  }) = _TagCreateInput;

  factory TagCreateInput.fromJson(Map<String, dynamic> json) =>
      _$TagCreateInputFromJson(json);
}

@freezed
class TagUpdateInput with _$TagUpdateInput {
  const factory TagUpdateInput({
    required String name,
    @Default('') String description,
    @Default('') String color,
  }) = _TagUpdateInput;

  factory TagUpdateInput.fromJson(Map<String, dynamic> json) =>
      _$TagUpdateInputFromJson(json);
}

final _tagHexColorPattern = RegExp(r'^#[0-9A-Fa-f]{6}$');

bool isValidTagHexColor(String value) {
  return _tagHexColorPattern.hasMatch(value.trim());
}
