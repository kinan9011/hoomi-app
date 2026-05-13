// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'tag_models.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
  'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models',
);

InventoryTag _$InventoryTagFromJson(Map<String, dynamic> json) {
  return _InventoryTag.fromJson(json);
}

/// @nodoc
mixin _$InventoryTag {
  String get id => throw _privateConstructorUsedError;
  String get name => throw _privateConstructorUsedError;
  String get description => throw _privateConstructorUsedError;
  String get color => throw _privateConstructorUsedError;
  DateTime get createdAt => throw _privateConstructorUsedError;
  DateTime get updatedAt => throw _privateConstructorUsedError;
  int? get itemCount => throw _privateConstructorUsedError;

  /// Serializes this InventoryTag to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of InventoryTag
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $InventoryTagCopyWith<InventoryTag> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $InventoryTagCopyWith<$Res> {
  factory $InventoryTagCopyWith(
    InventoryTag value,
    $Res Function(InventoryTag) then,
  ) = _$InventoryTagCopyWithImpl<$Res, InventoryTag>;
  @useResult
  $Res call({
    String id,
    String name,
    String description,
    String color,
    DateTime createdAt,
    DateTime updatedAt,
    int? itemCount,
  });
}

/// @nodoc
class _$InventoryTagCopyWithImpl<$Res, $Val extends InventoryTag>
    implements $InventoryTagCopyWith<$Res> {
  _$InventoryTagCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of InventoryTag
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? name = null,
    Object? description = null,
    Object? color = null,
    Object? createdAt = null,
    Object? updatedAt = null,
    Object? itemCount = freezed,
  }) {
    return _then(
      _value.copyWith(
            id: null == id
                ? _value.id
                : id // ignore: cast_nullable_to_non_nullable
                      as String,
            name: null == name
                ? _value.name
                : name // ignore: cast_nullable_to_non_nullable
                      as String,
            description: null == description
                ? _value.description
                : description // ignore: cast_nullable_to_non_nullable
                      as String,
            color: null == color
                ? _value.color
                : color // ignore: cast_nullable_to_non_nullable
                      as String,
            createdAt: null == createdAt
                ? _value.createdAt
                : createdAt // ignore: cast_nullable_to_non_nullable
                      as DateTime,
            updatedAt: null == updatedAt
                ? _value.updatedAt
                : updatedAt // ignore: cast_nullable_to_non_nullable
                      as DateTime,
            itemCount: freezed == itemCount
                ? _value.itemCount
                : itemCount // ignore: cast_nullable_to_non_nullable
                      as int?,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$InventoryTagImplCopyWith<$Res>
    implements $InventoryTagCopyWith<$Res> {
  factory _$$InventoryTagImplCopyWith(
    _$InventoryTagImpl value,
    $Res Function(_$InventoryTagImpl) then,
  ) = __$$InventoryTagImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    String id,
    String name,
    String description,
    String color,
    DateTime createdAt,
    DateTime updatedAt,
    int? itemCount,
  });
}

/// @nodoc
class __$$InventoryTagImplCopyWithImpl<$Res>
    extends _$InventoryTagCopyWithImpl<$Res, _$InventoryTagImpl>
    implements _$$InventoryTagImplCopyWith<$Res> {
  __$$InventoryTagImplCopyWithImpl(
    _$InventoryTagImpl _value,
    $Res Function(_$InventoryTagImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of InventoryTag
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? name = null,
    Object? description = null,
    Object? color = null,
    Object? createdAt = null,
    Object? updatedAt = null,
    Object? itemCount = freezed,
  }) {
    return _then(
      _$InventoryTagImpl(
        id: null == id
            ? _value.id
            : id // ignore: cast_nullable_to_non_nullable
                  as String,
        name: null == name
            ? _value.name
            : name // ignore: cast_nullable_to_non_nullable
                  as String,
        description: null == description
            ? _value.description
            : description // ignore: cast_nullable_to_non_nullable
                  as String,
        color: null == color
            ? _value.color
            : color // ignore: cast_nullable_to_non_nullable
                  as String,
        createdAt: null == createdAt
            ? _value.createdAt
            : createdAt // ignore: cast_nullable_to_non_nullable
                  as DateTime,
        updatedAt: null == updatedAt
            ? _value.updatedAt
            : updatedAt // ignore: cast_nullable_to_non_nullable
                  as DateTime,
        itemCount: freezed == itemCount
            ? _value.itemCount
            : itemCount // ignore: cast_nullable_to_non_nullable
                  as int?,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$InventoryTagImpl implements _InventoryTag {
  const _$InventoryTagImpl({
    required this.id,
    required this.name,
    this.description = '',
    this.color = '',
    required this.createdAt,
    required this.updatedAt,
    this.itemCount,
  });

  factory _$InventoryTagImpl.fromJson(Map<String, dynamic> json) =>
      _$$InventoryTagImplFromJson(json);

  @override
  final String id;
  @override
  final String name;
  @override
  @JsonKey()
  final String description;
  @override
  @JsonKey()
  final String color;
  @override
  final DateTime createdAt;
  @override
  final DateTime updatedAt;
  @override
  final int? itemCount;

  @override
  String toString() {
    return 'InventoryTag(id: $id, name: $name, description: $description, color: $color, createdAt: $createdAt, updatedAt: $updatedAt, itemCount: $itemCount)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$InventoryTagImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.description, description) ||
                other.description == description) &&
            (identical(other.color, color) || other.color == color) &&
            (identical(other.createdAt, createdAt) ||
                other.createdAt == createdAt) &&
            (identical(other.updatedAt, updatedAt) ||
                other.updatedAt == updatedAt) &&
            (identical(other.itemCount, itemCount) ||
                other.itemCount == itemCount));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    id,
    name,
    description,
    color,
    createdAt,
    updatedAt,
    itemCount,
  );

  /// Create a copy of InventoryTag
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$InventoryTagImplCopyWith<_$InventoryTagImpl> get copyWith =>
      __$$InventoryTagImplCopyWithImpl<_$InventoryTagImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$InventoryTagImplToJson(this);
  }
}

abstract class _InventoryTag implements InventoryTag {
  const factory _InventoryTag({
    required final String id,
    required final String name,
    final String description,
    final String color,
    required final DateTime createdAt,
    required final DateTime updatedAt,
    final int? itemCount,
  }) = _$InventoryTagImpl;

  factory _InventoryTag.fromJson(Map<String, dynamic> json) =
      _$InventoryTagImpl.fromJson;

  @override
  String get id;
  @override
  String get name;
  @override
  String get description;
  @override
  String get color;
  @override
  DateTime get createdAt;
  @override
  DateTime get updatedAt;
  @override
  int? get itemCount;

  /// Create a copy of InventoryTag
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$InventoryTagImplCopyWith<_$InventoryTagImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

TagCreateInput _$TagCreateInputFromJson(Map<String, dynamic> json) {
  return _TagCreateInput.fromJson(json);
}

/// @nodoc
mixin _$TagCreateInput {
  String get name => throw _privateConstructorUsedError;
  String get description => throw _privateConstructorUsedError;
  String get color => throw _privateConstructorUsedError;

  /// Serializes this TagCreateInput to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of TagCreateInput
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $TagCreateInputCopyWith<TagCreateInput> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $TagCreateInputCopyWith<$Res> {
  factory $TagCreateInputCopyWith(
    TagCreateInput value,
    $Res Function(TagCreateInput) then,
  ) = _$TagCreateInputCopyWithImpl<$Res, TagCreateInput>;
  @useResult
  $Res call({String name, String description, String color});
}

/// @nodoc
class _$TagCreateInputCopyWithImpl<$Res, $Val extends TagCreateInput>
    implements $TagCreateInputCopyWith<$Res> {
  _$TagCreateInputCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of TagCreateInput
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? name = null,
    Object? description = null,
    Object? color = null,
  }) {
    return _then(
      _value.copyWith(
            name: null == name
                ? _value.name
                : name // ignore: cast_nullable_to_non_nullable
                      as String,
            description: null == description
                ? _value.description
                : description // ignore: cast_nullable_to_non_nullable
                      as String,
            color: null == color
                ? _value.color
                : color // ignore: cast_nullable_to_non_nullable
                      as String,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$TagCreateInputImplCopyWith<$Res>
    implements $TagCreateInputCopyWith<$Res> {
  factory _$$TagCreateInputImplCopyWith(
    _$TagCreateInputImpl value,
    $Res Function(_$TagCreateInputImpl) then,
  ) = __$$TagCreateInputImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({String name, String description, String color});
}

/// @nodoc
class __$$TagCreateInputImplCopyWithImpl<$Res>
    extends _$TagCreateInputCopyWithImpl<$Res, _$TagCreateInputImpl>
    implements _$$TagCreateInputImplCopyWith<$Res> {
  __$$TagCreateInputImplCopyWithImpl(
    _$TagCreateInputImpl _value,
    $Res Function(_$TagCreateInputImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of TagCreateInput
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? name = null,
    Object? description = null,
    Object? color = null,
  }) {
    return _then(
      _$TagCreateInputImpl(
        name: null == name
            ? _value.name
            : name // ignore: cast_nullable_to_non_nullable
                  as String,
        description: null == description
            ? _value.description
            : description // ignore: cast_nullable_to_non_nullable
                  as String,
        color: null == color
            ? _value.color
            : color // ignore: cast_nullable_to_non_nullable
                  as String,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$TagCreateInputImpl implements _TagCreateInput {
  const _$TagCreateInputImpl({
    required this.name,
    this.description = '',
    this.color = '',
  });

  factory _$TagCreateInputImpl.fromJson(Map<String, dynamic> json) =>
      _$$TagCreateInputImplFromJson(json);

  @override
  final String name;
  @override
  @JsonKey()
  final String description;
  @override
  @JsonKey()
  final String color;

  @override
  String toString() {
    return 'TagCreateInput(name: $name, description: $description, color: $color)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$TagCreateInputImpl &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.description, description) ||
                other.description == description) &&
            (identical(other.color, color) || other.color == color));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, name, description, color);

  /// Create a copy of TagCreateInput
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$TagCreateInputImplCopyWith<_$TagCreateInputImpl> get copyWith =>
      __$$TagCreateInputImplCopyWithImpl<_$TagCreateInputImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$TagCreateInputImplToJson(this);
  }
}

abstract class _TagCreateInput implements TagCreateInput {
  const factory _TagCreateInput({
    required final String name,
    final String description,
    final String color,
  }) = _$TagCreateInputImpl;

  factory _TagCreateInput.fromJson(Map<String, dynamic> json) =
      _$TagCreateInputImpl.fromJson;

  @override
  String get name;
  @override
  String get description;
  @override
  String get color;

  /// Create a copy of TagCreateInput
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$TagCreateInputImplCopyWith<_$TagCreateInputImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

TagUpdateInput _$TagUpdateInputFromJson(Map<String, dynamic> json) {
  return _TagUpdateInput.fromJson(json);
}

/// @nodoc
mixin _$TagUpdateInput {
  String get name => throw _privateConstructorUsedError;
  String get description => throw _privateConstructorUsedError;
  String get color => throw _privateConstructorUsedError;

  /// Serializes this TagUpdateInput to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of TagUpdateInput
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $TagUpdateInputCopyWith<TagUpdateInput> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $TagUpdateInputCopyWith<$Res> {
  factory $TagUpdateInputCopyWith(
    TagUpdateInput value,
    $Res Function(TagUpdateInput) then,
  ) = _$TagUpdateInputCopyWithImpl<$Res, TagUpdateInput>;
  @useResult
  $Res call({String name, String description, String color});
}

/// @nodoc
class _$TagUpdateInputCopyWithImpl<$Res, $Val extends TagUpdateInput>
    implements $TagUpdateInputCopyWith<$Res> {
  _$TagUpdateInputCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of TagUpdateInput
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? name = null,
    Object? description = null,
    Object? color = null,
  }) {
    return _then(
      _value.copyWith(
            name: null == name
                ? _value.name
                : name // ignore: cast_nullable_to_non_nullable
                      as String,
            description: null == description
                ? _value.description
                : description // ignore: cast_nullable_to_non_nullable
                      as String,
            color: null == color
                ? _value.color
                : color // ignore: cast_nullable_to_non_nullable
                      as String,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$TagUpdateInputImplCopyWith<$Res>
    implements $TagUpdateInputCopyWith<$Res> {
  factory _$$TagUpdateInputImplCopyWith(
    _$TagUpdateInputImpl value,
    $Res Function(_$TagUpdateInputImpl) then,
  ) = __$$TagUpdateInputImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({String name, String description, String color});
}

/// @nodoc
class __$$TagUpdateInputImplCopyWithImpl<$Res>
    extends _$TagUpdateInputCopyWithImpl<$Res, _$TagUpdateInputImpl>
    implements _$$TagUpdateInputImplCopyWith<$Res> {
  __$$TagUpdateInputImplCopyWithImpl(
    _$TagUpdateInputImpl _value,
    $Res Function(_$TagUpdateInputImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of TagUpdateInput
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? name = null,
    Object? description = null,
    Object? color = null,
  }) {
    return _then(
      _$TagUpdateInputImpl(
        name: null == name
            ? _value.name
            : name // ignore: cast_nullable_to_non_nullable
                  as String,
        description: null == description
            ? _value.description
            : description // ignore: cast_nullable_to_non_nullable
                  as String,
        color: null == color
            ? _value.color
            : color // ignore: cast_nullable_to_non_nullable
                  as String,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$TagUpdateInputImpl implements _TagUpdateInput {
  const _$TagUpdateInputImpl({
    required this.name,
    this.description = '',
    this.color = '',
  });

  factory _$TagUpdateInputImpl.fromJson(Map<String, dynamic> json) =>
      _$$TagUpdateInputImplFromJson(json);

  @override
  final String name;
  @override
  @JsonKey()
  final String description;
  @override
  @JsonKey()
  final String color;

  @override
  String toString() {
    return 'TagUpdateInput(name: $name, description: $description, color: $color)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$TagUpdateInputImpl &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.description, description) ||
                other.description == description) &&
            (identical(other.color, color) || other.color == color));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, name, description, color);

  /// Create a copy of TagUpdateInput
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$TagUpdateInputImplCopyWith<_$TagUpdateInputImpl> get copyWith =>
      __$$TagUpdateInputImplCopyWithImpl<_$TagUpdateInputImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$TagUpdateInputImplToJson(this);
  }
}

abstract class _TagUpdateInput implements TagUpdateInput {
  const factory _TagUpdateInput({
    required final String name,
    final String description,
    final String color,
  }) = _$TagUpdateInputImpl;

  factory _TagUpdateInput.fromJson(Map<String, dynamic> json) =
      _$TagUpdateInputImpl.fromJson;

  @override
  String get name;
  @override
  String get description;
  @override
  String get color;

  /// Create a copy of TagUpdateInput
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$TagUpdateInputImplCopyWith<_$TagUpdateInputImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
