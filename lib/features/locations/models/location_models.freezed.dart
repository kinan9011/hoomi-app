// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'location_models.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
  'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models',
);

LocationRelationSummary _$LocationRelationSummaryFromJson(
  Map<String, dynamic> json,
) {
  return _LocationRelationSummary.fromJson(json);
}

/// @nodoc
mixin _$LocationRelationSummary {
  String get id => throw _privateConstructorUsedError;
  String get name => throw _privateConstructorUsedError;

  /// Serializes this LocationRelationSummary to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of LocationRelationSummary
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $LocationRelationSummaryCopyWith<LocationRelationSummary> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $LocationRelationSummaryCopyWith<$Res> {
  factory $LocationRelationSummaryCopyWith(
    LocationRelationSummary value,
    $Res Function(LocationRelationSummary) then,
  ) = _$LocationRelationSummaryCopyWithImpl<$Res, LocationRelationSummary>;
  @useResult
  $Res call({String id, String name});
}

/// @nodoc
class _$LocationRelationSummaryCopyWithImpl<
  $Res,
  $Val extends LocationRelationSummary
>
    implements $LocationRelationSummaryCopyWith<$Res> {
  _$LocationRelationSummaryCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of LocationRelationSummary
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? id = null, Object? name = null}) {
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
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$LocationRelationSummaryImplCopyWith<$Res>
    implements $LocationRelationSummaryCopyWith<$Res> {
  factory _$$LocationRelationSummaryImplCopyWith(
    _$LocationRelationSummaryImpl value,
    $Res Function(_$LocationRelationSummaryImpl) then,
  ) = __$$LocationRelationSummaryImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({String id, String name});
}

/// @nodoc
class __$$LocationRelationSummaryImplCopyWithImpl<$Res>
    extends
        _$LocationRelationSummaryCopyWithImpl<
          $Res,
          _$LocationRelationSummaryImpl
        >
    implements _$$LocationRelationSummaryImplCopyWith<$Res> {
  __$$LocationRelationSummaryImplCopyWithImpl(
    _$LocationRelationSummaryImpl _value,
    $Res Function(_$LocationRelationSummaryImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of LocationRelationSummary
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? id = null, Object? name = null}) {
    return _then(
      _$LocationRelationSummaryImpl(
        id: null == id
            ? _value.id
            : id // ignore: cast_nullable_to_non_nullable
                  as String,
        name: null == name
            ? _value.name
            : name // ignore: cast_nullable_to_non_nullable
                  as String,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$LocationRelationSummaryImpl implements _LocationRelationSummary {
  const _$LocationRelationSummaryImpl({required this.id, required this.name});

  factory _$LocationRelationSummaryImpl.fromJson(Map<String, dynamic> json) =>
      _$$LocationRelationSummaryImplFromJson(json);

  @override
  final String id;
  @override
  final String name;

  @override
  String toString() {
    return 'LocationRelationSummary(id: $id, name: $name)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$LocationRelationSummaryImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.name, name) || other.name == name));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, id, name);

  /// Create a copy of LocationRelationSummary
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$LocationRelationSummaryImplCopyWith<_$LocationRelationSummaryImpl>
  get copyWith =>
      __$$LocationRelationSummaryImplCopyWithImpl<
        _$LocationRelationSummaryImpl
      >(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$LocationRelationSummaryImplToJson(this);
  }
}

abstract class _LocationRelationSummary implements LocationRelationSummary {
  const factory _LocationRelationSummary({
    required final String id,
    required final String name,
  }) = _$LocationRelationSummaryImpl;

  factory _LocationRelationSummary.fromJson(Map<String, dynamic> json) =
      _$LocationRelationSummaryImpl.fromJson;

  @override
  String get id;
  @override
  String get name;

  /// Create a copy of LocationRelationSummary
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$LocationRelationSummaryImplCopyWith<_$LocationRelationSummaryImpl>
  get copyWith => throw _privateConstructorUsedError;
}

LocationSummary _$LocationSummaryFromJson(Map<String, dynamic> json) {
  return _LocationSummary.fromJson(json);
}

/// @nodoc
mixin _$LocationSummary {
  String get id => throw _privateConstructorUsedError;
  String get name => throw _privateConstructorUsedError;
  String? get description => throw _privateConstructorUsedError;
  DateTime get createdAt => throw _privateConstructorUsedError;
  DateTime get updatedAt => throw _privateConstructorUsedError;
  LocationRelationSummary? get parent => throw _privateConstructorUsedError;
  List<LocationRelationSummary> get children =>
      throw _privateConstructorUsedError;
  int get itemCount => throw _privateConstructorUsedError;
  num? get totalPrice => throw _privateConstructorUsedError;

  /// Serializes this LocationSummary to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of LocationSummary
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $LocationSummaryCopyWith<LocationSummary> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $LocationSummaryCopyWith<$Res> {
  factory $LocationSummaryCopyWith(
    LocationSummary value,
    $Res Function(LocationSummary) then,
  ) = _$LocationSummaryCopyWithImpl<$Res, LocationSummary>;
  @useResult
  $Res call({
    String id,
    String name,
    String? description,
    DateTime createdAt,
    DateTime updatedAt,
    LocationRelationSummary? parent,
    List<LocationRelationSummary> children,
    int itemCount,
    num? totalPrice,
  });

  $LocationRelationSummaryCopyWith<$Res>? get parent;
}

/// @nodoc
class _$LocationSummaryCopyWithImpl<$Res, $Val extends LocationSummary>
    implements $LocationSummaryCopyWith<$Res> {
  _$LocationSummaryCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of LocationSummary
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? name = null,
    Object? description = freezed,
    Object? createdAt = null,
    Object? updatedAt = null,
    Object? parent = freezed,
    Object? children = null,
    Object? itemCount = null,
    Object? totalPrice = freezed,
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
            description: freezed == description
                ? _value.description
                : description // ignore: cast_nullable_to_non_nullable
                      as String?,
            createdAt: null == createdAt
                ? _value.createdAt
                : createdAt // ignore: cast_nullable_to_non_nullable
                      as DateTime,
            updatedAt: null == updatedAt
                ? _value.updatedAt
                : updatedAt // ignore: cast_nullable_to_non_nullable
                      as DateTime,
            parent: freezed == parent
                ? _value.parent
                : parent // ignore: cast_nullable_to_non_nullable
                      as LocationRelationSummary?,
            children: null == children
                ? _value.children
                : children // ignore: cast_nullable_to_non_nullable
                      as List<LocationRelationSummary>,
            itemCount: null == itemCount
                ? _value.itemCount
                : itemCount // ignore: cast_nullable_to_non_nullable
                      as int,
            totalPrice: freezed == totalPrice
                ? _value.totalPrice
                : totalPrice // ignore: cast_nullable_to_non_nullable
                      as num?,
          )
          as $Val,
    );
  }

  /// Create a copy of LocationSummary
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $LocationRelationSummaryCopyWith<$Res>? get parent {
    if (_value.parent == null) {
      return null;
    }

    return $LocationRelationSummaryCopyWith<$Res>(_value.parent!, (value) {
      return _then(_value.copyWith(parent: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$LocationSummaryImplCopyWith<$Res>
    implements $LocationSummaryCopyWith<$Res> {
  factory _$$LocationSummaryImplCopyWith(
    _$LocationSummaryImpl value,
    $Res Function(_$LocationSummaryImpl) then,
  ) = __$$LocationSummaryImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    String id,
    String name,
    String? description,
    DateTime createdAt,
    DateTime updatedAt,
    LocationRelationSummary? parent,
    List<LocationRelationSummary> children,
    int itemCount,
    num? totalPrice,
  });

  @override
  $LocationRelationSummaryCopyWith<$Res>? get parent;
}

/// @nodoc
class __$$LocationSummaryImplCopyWithImpl<$Res>
    extends _$LocationSummaryCopyWithImpl<$Res, _$LocationSummaryImpl>
    implements _$$LocationSummaryImplCopyWith<$Res> {
  __$$LocationSummaryImplCopyWithImpl(
    _$LocationSummaryImpl _value,
    $Res Function(_$LocationSummaryImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of LocationSummary
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? name = null,
    Object? description = freezed,
    Object? createdAt = null,
    Object? updatedAt = null,
    Object? parent = freezed,
    Object? children = null,
    Object? itemCount = null,
    Object? totalPrice = freezed,
  }) {
    return _then(
      _$LocationSummaryImpl(
        id: null == id
            ? _value.id
            : id // ignore: cast_nullable_to_non_nullable
                  as String,
        name: null == name
            ? _value.name
            : name // ignore: cast_nullable_to_non_nullable
                  as String,
        description: freezed == description
            ? _value.description
            : description // ignore: cast_nullable_to_non_nullable
                  as String?,
        createdAt: null == createdAt
            ? _value.createdAt
            : createdAt // ignore: cast_nullable_to_non_nullable
                  as DateTime,
        updatedAt: null == updatedAt
            ? _value.updatedAt
            : updatedAt // ignore: cast_nullable_to_non_nullable
                  as DateTime,
        parent: freezed == parent
            ? _value.parent
            : parent // ignore: cast_nullable_to_non_nullable
                  as LocationRelationSummary?,
        children: null == children
            ? _value._children
            : children // ignore: cast_nullable_to_non_nullable
                  as List<LocationRelationSummary>,
        itemCount: null == itemCount
            ? _value.itemCount
            : itemCount // ignore: cast_nullable_to_non_nullable
                  as int,
        totalPrice: freezed == totalPrice
            ? _value.totalPrice
            : totalPrice // ignore: cast_nullable_to_non_nullable
                  as num?,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$LocationSummaryImpl implements _LocationSummary {
  const _$LocationSummaryImpl({
    required this.id,
    required this.name,
    this.description,
    required this.createdAt,
    required this.updatedAt,
    this.parent,
    final List<LocationRelationSummary> children =
        const <LocationRelationSummary>[],
    this.itemCount = 0,
    this.totalPrice,
  }) : _children = children;

  factory _$LocationSummaryImpl.fromJson(Map<String, dynamic> json) =>
      _$$LocationSummaryImplFromJson(json);

  @override
  final String id;
  @override
  final String name;
  @override
  final String? description;
  @override
  final DateTime createdAt;
  @override
  final DateTime updatedAt;
  @override
  final LocationRelationSummary? parent;
  final List<LocationRelationSummary> _children;
  @override
  @JsonKey()
  List<LocationRelationSummary> get children {
    if (_children is EqualUnmodifiableListView) return _children;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_children);
  }

  @override
  @JsonKey()
  final int itemCount;
  @override
  final num? totalPrice;

  @override
  String toString() {
    return 'LocationSummary(id: $id, name: $name, description: $description, createdAt: $createdAt, updatedAt: $updatedAt, parent: $parent, children: $children, itemCount: $itemCount, totalPrice: $totalPrice)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$LocationSummaryImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.description, description) ||
                other.description == description) &&
            (identical(other.createdAt, createdAt) ||
                other.createdAt == createdAt) &&
            (identical(other.updatedAt, updatedAt) ||
                other.updatedAt == updatedAt) &&
            (identical(other.parent, parent) || other.parent == parent) &&
            const DeepCollectionEquality().equals(other._children, _children) &&
            (identical(other.itemCount, itemCount) ||
                other.itemCount == itemCount) &&
            (identical(other.totalPrice, totalPrice) ||
                other.totalPrice == totalPrice));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    id,
    name,
    description,
    createdAt,
    updatedAt,
    parent,
    const DeepCollectionEquality().hash(_children),
    itemCount,
    totalPrice,
  );

  /// Create a copy of LocationSummary
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$LocationSummaryImplCopyWith<_$LocationSummaryImpl> get copyWith =>
      __$$LocationSummaryImplCopyWithImpl<_$LocationSummaryImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$LocationSummaryImplToJson(this);
  }
}

abstract class _LocationSummary implements LocationSummary {
  const factory _LocationSummary({
    required final String id,
    required final String name,
    final String? description,
    required final DateTime createdAt,
    required final DateTime updatedAt,
    final LocationRelationSummary? parent,
    final List<LocationRelationSummary> children,
    final int itemCount,
    final num? totalPrice,
  }) = _$LocationSummaryImpl;

  factory _LocationSummary.fromJson(Map<String, dynamic> json) =
      _$LocationSummaryImpl.fromJson;

  @override
  String get id;
  @override
  String get name;
  @override
  String? get description;
  @override
  DateTime get createdAt;
  @override
  DateTime get updatedAt;
  @override
  LocationRelationSummary? get parent;
  @override
  List<LocationRelationSummary> get children;
  @override
  int get itemCount;
  @override
  num? get totalPrice;

  /// Create a copy of LocationSummary
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$LocationSummaryImplCopyWith<_$LocationSummaryImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

LocationTreeApiNode _$LocationTreeApiNodeFromJson(Map<String, dynamic> json) {
  return _LocationTreeApiNode.fromJson(json);
}

/// @nodoc
mixin _$LocationTreeApiNode {
  String get id => throw _privateConstructorUsedError;
  String get name => throw _privateConstructorUsedError;
  String? get description => throw _privateConstructorUsedError;
  String get type => throw _privateConstructorUsedError;
  List<LocationTreeApiNode> get children => throw _privateConstructorUsedError;

  /// Serializes this LocationTreeApiNode to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of LocationTreeApiNode
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $LocationTreeApiNodeCopyWith<LocationTreeApiNode> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $LocationTreeApiNodeCopyWith<$Res> {
  factory $LocationTreeApiNodeCopyWith(
    LocationTreeApiNode value,
    $Res Function(LocationTreeApiNode) then,
  ) = _$LocationTreeApiNodeCopyWithImpl<$Res, LocationTreeApiNode>;
  @useResult
  $Res call({
    String id,
    String name,
    String? description,
    String type,
    List<LocationTreeApiNode> children,
  });
}

/// @nodoc
class _$LocationTreeApiNodeCopyWithImpl<$Res, $Val extends LocationTreeApiNode>
    implements $LocationTreeApiNodeCopyWith<$Res> {
  _$LocationTreeApiNodeCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of LocationTreeApiNode
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? name = null,
    Object? description = freezed,
    Object? type = null,
    Object? children = null,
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
            description: freezed == description
                ? _value.description
                : description // ignore: cast_nullable_to_non_nullable
                      as String?,
            type: null == type
                ? _value.type
                : type // ignore: cast_nullable_to_non_nullable
                      as String,
            children: null == children
                ? _value.children
                : children // ignore: cast_nullable_to_non_nullable
                      as List<LocationTreeApiNode>,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$LocationTreeApiNodeImplCopyWith<$Res>
    implements $LocationTreeApiNodeCopyWith<$Res> {
  factory _$$LocationTreeApiNodeImplCopyWith(
    _$LocationTreeApiNodeImpl value,
    $Res Function(_$LocationTreeApiNodeImpl) then,
  ) = __$$LocationTreeApiNodeImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    String id,
    String name,
    String? description,
    String type,
    List<LocationTreeApiNode> children,
  });
}

/// @nodoc
class __$$LocationTreeApiNodeImplCopyWithImpl<$Res>
    extends _$LocationTreeApiNodeCopyWithImpl<$Res, _$LocationTreeApiNodeImpl>
    implements _$$LocationTreeApiNodeImplCopyWith<$Res> {
  __$$LocationTreeApiNodeImplCopyWithImpl(
    _$LocationTreeApiNodeImpl _value,
    $Res Function(_$LocationTreeApiNodeImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of LocationTreeApiNode
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? name = null,
    Object? description = freezed,
    Object? type = null,
    Object? children = null,
  }) {
    return _then(
      _$LocationTreeApiNodeImpl(
        id: null == id
            ? _value.id
            : id // ignore: cast_nullable_to_non_nullable
                  as String,
        name: null == name
            ? _value.name
            : name // ignore: cast_nullable_to_non_nullable
                  as String,
        description: freezed == description
            ? _value.description
            : description // ignore: cast_nullable_to_non_nullable
                  as String?,
        type: null == type
            ? _value.type
            : type // ignore: cast_nullable_to_non_nullable
                  as String,
        children: null == children
            ? _value._children
            : children // ignore: cast_nullable_to_non_nullable
                  as List<LocationTreeApiNode>,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$LocationTreeApiNodeImpl implements _LocationTreeApiNode {
  const _$LocationTreeApiNodeImpl({
    required this.id,
    required this.name,
    this.description,
    required this.type,
    final List<LocationTreeApiNode> children = const <LocationTreeApiNode>[],
  }) : _children = children;

  factory _$LocationTreeApiNodeImpl.fromJson(Map<String, dynamic> json) =>
      _$$LocationTreeApiNodeImplFromJson(json);

  @override
  final String id;
  @override
  final String name;
  @override
  final String? description;
  @override
  final String type;
  final List<LocationTreeApiNode> _children;
  @override
  @JsonKey()
  List<LocationTreeApiNode> get children {
    if (_children is EqualUnmodifiableListView) return _children;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_children);
  }

  @override
  String toString() {
    return 'LocationTreeApiNode(id: $id, name: $name, description: $description, type: $type, children: $children)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$LocationTreeApiNodeImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.description, description) ||
                other.description == description) &&
            (identical(other.type, type) || other.type == type) &&
            const DeepCollectionEquality().equals(other._children, _children));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    id,
    name,
    description,
    type,
    const DeepCollectionEquality().hash(_children),
  );

  /// Create a copy of LocationTreeApiNode
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$LocationTreeApiNodeImplCopyWith<_$LocationTreeApiNodeImpl> get copyWith =>
      __$$LocationTreeApiNodeImplCopyWithImpl<_$LocationTreeApiNodeImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$LocationTreeApiNodeImplToJson(this);
  }
}

abstract class _LocationTreeApiNode implements LocationTreeApiNode {
  const factory _LocationTreeApiNode({
    required final String id,
    required final String name,
    final String? description,
    required final String type,
    final List<LocationTreeApiNode> children,
  }) = _$LocationTreeApiNodeImpl;

  factory _LocationTreeApiNode.fromJson(Map<String, dynamic> json) =
      _$LocationTreeApiNodeImpl.fromJson;

  @override
  String get id;
  @override
  String get name;
  @override
  String? get description;
  @override
  String get type;
  @override
  List<LocationTreeApiNode> get children;

  /// Create a copy of LocationTreeApiNode
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$LocationTreeApiNodeImplCopyWith<_$LocationTreeApiNodeImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

LocationTreeNode _$LocationTreeNodeFromJson(Map<String, dynamic> json) {
  return _LocationTreeNode.fromJson(json);
}

/// @nodoc
mixin _$LocationTreeNode {
  String get id => throw _privateConstructorUsedError;
  String get name => throw _privateConstructorUsedError;
  String? get description => throw _privateConstructorUsedError;
  List<LocationTreeNode> get children => throw _privateConstructorUsedError;
  List<ItemTreeNode> get items => throw _privateConstructorUsedError;
  int get directItemCount => throw _privateConstructorUsedError;
  int get recursiveItemCount => throw _privateConstructorUsedError;

  /// Serializes this LocationTreeNode to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of LocationTreeNode
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $LocationTreeNodeCopyWith<LocationTreeNode> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $LocationTreeNodeCopyWith<$Res> {
  factory $LocationTreeNodeCopyWith(
    LocationTreeNode value,
    $Res Function(LocationTreeNode) then,
  ) = _$LocationTreeNodeCopyWithImpl<$Res, LocationTreeNode>;
  @useResult
  $Res call({
    String id,
    String name,
    String? description,
    List<LocationTreeNode> children,
    List<ItemTreeNode> items,
    int directItemCount,
    int recursiveItemCount,
  });
}

/// @nodoc
class _$LocationTreeNodeCopyWithImpl<$Res, $Val extends LocationTreeNode>
    implements $LocationTreeNodeCopyWith<$Res> {
  _$LocationTreeNodeCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of LocationTreeNode
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? name = null,
    Object? description = freezed,
    Object? children = null,
    Object? items = null,
    Object? directItemCount = null,
    Object? recursiveItemCount = null,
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
            description: freezed == description
                ? _value.description
                : description // ignore: cast_nullable_to_non_nullable
                      as String?,
            children: null == children
                ? _value.children
                : children // ignore: cast_nullable_to_non_nullable
                      as List<LocationTreeNode>,
            items: null == items
                ? _value.items
                : items // ignore: cast_nullable_to_non_nullable
                      as List<ItemTreeNode>,
            directItemCount: null == directItemCount
                ? _value.directItemCount
                : directItemCount // ignore: cast_nullable_to_non_nullable
                      as int,
            recursiveItemCount: null == recursiveItemCount
                ? _value.recursiveItemCount
                : recursiveItemCount // ignore: cast_nullable_to_non_nullable
                      as int,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$LocationTreeNodeImplCopyWith<$Res>
    implements $LocationTreeNodeCopyWith<$Res> {
  factory _$$LocationTreeNodeImplCopyWith(
    _$LocationTreeNodeImpl value,
    $Res Function(_$LocationTreeNodeImpl) then,
  ) = __$$LocationTreeNodeImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    String id,
    String name,
    String? description,
    List<LocationTreeNode> children,
    List<ItemTreeNode> items,
    int directItemCount,
    int recursiveItemCount,
  });
}

/// @nodoc
class __$$LocationTreeNodeImplCopyWithImpl<$Res>
    extends _$LocationTreeNodeCopyWithImpl<$Res, _$LocationTreeNodeImpl>
    implements _$$LocationTreeNodeImplCopyWith<$Res> {
  __$$LocationTreeNodeImplCopyWithImpl(
    _$LocationTreeNodeImpl _value,
    $Res Function(_$LocationTreeNodeImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of LocationTreeNode
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? name = null,
    Object? description = freezed,
    Object? children = null,
    Object? items = null,
    Object? directItemCount = null,
    Object? recursiveItemCount = null,
  }) {
    return _then(
      _$LocationTreeNodeImpl(
        id: null == id
            ? _value.id
            : id // ignore: cast_nullable_to_non_nullable
                  as String,
        name: null == name
            ? _value.name
            : name // ignore: cast_nullable_to_non_nullable
                  as String,
        description: freezed == description
            ? _value.description
            : description // ignore: cast_nullable_to_non_nullable
                  as String?,
        children: null == children
            ? _value._children
            : children // ignore: cast_nullable_to_non_nullable
                  as List<LocationTreeNode>,
        items: null == items
            ? _value._items
            : items // ignore: cast_nullable_to_non_nullable
                  as List<ItemTreeNode>,
        directItemCount: null == directItemCount
            ? _value.directItemCount
            : directItemCount // ignore: cast_nullable_to_non_nullable
                  as int,
        recursiveItemCount: null == recursiveItemCount
            ? _value.recursiveItemCount
            : recursiveItemCount // ignore: cast_nullable_to_non_nullable
                  as int,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$LocationTreeNodeImpl implements _LocationTreeNode {
  const _$LocationTreeNodeImpl({
    required this.id,
    required this.name,
    this.description,
    final List<LocationTreeNode> children = const <LocationTreeNode>[],
    final List<ItemTreeNode> items = const <ItemTreeNode>[],
    this.directItemCount = 0,
    this.recursiveItemCount = 0,
  }) : _children = children,
       _items = items;

  factory _$LocationTreeNodeImpl.fromJson(Map<String, dynamic> json) =>
      _$$LocationTreeNodeImplFromJson(json);

  @override
  final String id;
  @override
  final String name;
  @override
  final String? description;
  final List<LocationTreeNode> _children;
  @override
  @JsonKey()
  List<LocationTreeNode> get children {
    if (_children is EqualUnmodifiableListView) return _children;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_children);
  }

  final List<ItemTreeNode> _items;
  @override
  @JsonKey()
  List<ItemTreeNode> get items {
    if (_items is EqualUnmodifiableListView) return _items;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_items);
  }

  @override
  @JsonKey()
  final int directItemCount;
  @override
  @JsonKey()
  final int recursiveItemCount;

  @override
  String toString() {
    return 'LocationTreeNode(id: $id, name: $name, description: $description, children: $children, items: $items, directItemCount: $directItemCount, recursiveItemCount: $recursiveItemCount)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$LocationTreeNodeImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.description, description) ||
                other.description == description) &&
            const DeepCollectionEquality().equals(other._children, _children) &&
            const DeepCollectionEquality().equals(other._items, _items) &&
            (identical(other.directItemCount, directItemCount) ||
                other.directItemCount == directItemCount) &&
            (identical(other.recursiveItemCount, recursiveItemCount) ||
                other.recursiveItemCount == recursiveItemCount));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    id,
    name,
    description,
    const DeepCollectionEquality().hash(_children),
    const DeepCollectionEquality().hash(_items),
    directItemCount,
    recursiveItemCount,
  );

  /// Create a copy of LocationTreeNode
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$LocationTreeNodeImplCopyWith<_$LocationTreeNodeImpl> get copyWith =>
      __$$LocationTreeNodeImplCopyWithImpl<_$LocationTreeNodeImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$LocationTreeNodeImplToJson(this);
  }
}

abstract class _LocationTreeNode implements LocationTreeNode {
  const factory _LocationTreeNode({
    required final String id,
    required final String name,
    final String? description,
    final List<LocationTreeNode> children,
    final List<ItemTreeNode> items,
    final int directItemCount,
    final int recursiveItemCount,
  }) = _$LocationTreeNodeImpl;

  factory _LocationTreeNode.fromJson(Map<String, dynamic> json) =
      _$LocationTreeNodeImpl.fromJson;

  @override
  String get id;
  @override
  String get name;
  @override
  String? get description;
  @override
  List<LocationTreeNode> get children;
  @override
  List<ItemTreeNode> get items;
  @override
  int get directItemCount;
  @override
  int get recursiveItemCount;

  /// Create a copy of LocationTreeNode
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$LocationTreeNodeImplCopyWith<_$LocationTreeNodeImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

LocationCreateInput _$LocationCreateInputFromJson(Map<String, dynamic> json) {
  return _LocationCreateInput.fromJson(json);
}

/// @nodoc
mixin _$LocationCreateInput {
  String get name => throw _privateConstructorUsedError;
  String get description => throw _privateConstructorUsedError;
  String? get parentId => throw _privateConstructorUsedError;

  /// Serializes this LocationCreateInput to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of LocationCreateInput
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $LocationCreateInputCopyWith<LocationCreateInput> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $LocationCreateInputCopyWith<$Res> {
  factory $LocationCreateInputCopyWith(
    LocationCreateInput value,
    $Res Function(LocationCreateInput) then,
  ) = _$LocationCreateInputCopyWithImpl<$Res, LocationCreateInput>;
  @useResult
  $Res call({String name, String description, String? parentId});
}

/// @nodoc
class _$LocationCreateInputCopyWithImpl<$Res, $Val extends LocationCreateInput>
    implements $LocationCreateInputCopyWith<$Res> {
  _$LocationCreateInputCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of LocationCreateInput
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? name = null,
    Object? description = null,
    Object? parentId = freezed,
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
            parentId: freezed == parentId
                ? _value.parentId
                : parentId // ignore: cast_nullable_to_non_nullable
                      as String?,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$LocationCreateInputImplCopyWith<$Res>
    implements $LocationCreateInputCopyWith<$Res> {
  factory _$$LocationCreateInputImplCopyWith(
    _$LocationCreateInputImpl value,
    $Res Function(_$LocationCreateInputImpl) then,
  ) = __$$LocationCreateInputImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({String name, String description, String? parentId});
}

/// @nodoc
class __$$LocationCreateInputImplCopyWithImpl<$Res>
    extends _$LocationCreateInputCopyWithImpl<$Res, _$LocationCreateInputImpl>
    implements _$$LocationCreateInputImplCopyWith<$Res> {
  __$$LocationCreateInputImplCopyWithImpl(
    _$LocationCreateInputImpl _value,
    $Res Function(_$LocationCreateInputImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of LocationCreateInput
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? name = null,
    Object? description = null,
    Object? parentId = freezed,
  }) {
    return _then(
      _$LocationCreateInputImpl(
        name: null == name
            ? _value.name
            : name // ignore: cast_nullable_to_non_nullable
                  as String,
        description: null == description
            ? _value.description
            : description // ignore: cast_nullable_to_non_nullable
                  as String,
        parentId: freezed == parentId
            ? _value.parentId
            : parentId // ignore: cast_nullable_to_non_nullable
                  as String?,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$LocationCreateInputImpl implements _LocationCreateInput {
  const _$LocationCreateInputImpl({
    required this.name,
    this.description = '',
    this.parentId,
  });

  factory _$LocationCreateInputImpl.fromJson(Map<String, dynamic> json) =>
      _$$LocationCreateInputImplFromJson(json);

  @override
  final String name;
  @override
  @JsonKey()
  final String description;
  @override
  final String? parentId;

  @override
  String toString() {
    return 'LocationCreateInput(name: $name, description: $description, parentId: $parentId)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$LocationCreateInputImpl &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.description, description) ||
                other.description == description) &&
            (identical(other.parentId, parentId) ||
                other.parentId == parentId));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, name, description, parentId);

  /// Create a copy of LocationCreateInput
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$LocationCreateInputImplCopyWith<_$LocationCreateInputImpl> get copyWith =>
      __$$LocationCreateInputImplCopyWithImpl<_$LocationCreateInputImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$LocationCreateInputImplToJson(this);
  }
}

abstract class _LocationCreateInput implements LocationCreateInput {
  const factory _LocationCreateInput({
    required final String name,
    final String description,
    final String? parentId,
  }) = _$LocationCreateInputImpl;

  factory _LocationCreateInput.fromJson(Map<String, dynamic> json) =
      _$LocationCreateInputImpl.fromJson;

  @override
  String get name;
  @override
  String get description;
  @override
  String? get parentId;

  /// Create a copy of LocationCreateInput
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$LocationCreateInputImplCopyWith<_$LocationCreateInputImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

LocationUpdateInput _$LocationUpdateInputFromJson(Map<String, dynamic> json) {
  return _LocationUpdateInput.fromJson(json);
}

/// @nodoc
mixin _$LocationUpdateInput {
  String get name => throw _privateConstructorUsedError;
  String get description => throw _privateConstructorUsedError;
  String? get parentId => throw _privateConstructorUsedError;

  /// Serializes this LocationUpdateInput to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of LocationUpdateInput
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $LocationUpdateInputCopyWith<LocationUpdateInput> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $LocationUpdateInputCopyWith<$Res> {
  factory $LocationUpdateInputCopyWith(
    LocationUpdateInput value,
    $Res Function(LocationUpdateInput) then,
  ) = _$LocationUpdateInputCopyWithImpl<$Res, LocationUpdateInput>;
  @useResult
  $Res call({String name, String description, String? parentId});
}

/// @nodoc
class _$LocationUpdateInputCopyWithImpl<$Res, $Val extends LocationUpdateInput>
    implements $LocationUpdateInputCopyWith<$Res> {
  _$LocationUpdateInputCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of LocationUpdateInput
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? name = null,
    Object? description = null,
    Object? parentId = freezed,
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
            parentId: freezed == parentId
                ? _value.parentId
                : parentId // ignore: cast_nullable_to_non_nullable
                      as String?,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$LocationUpdateInputImplCopyWith<$Res>
    implements $LocationUpdateInputCopyWith<$Res> {
  factory _$$LocationUpdateInputImplCopyWith(
    _$LocationUpdateInputImpl value,
    $Res Function(_$LocationUpdateInputImpl) then,
  ) = __$$LocationUpdateInputImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({String name, String description, String? parentId});
}

/// @nodoc
class __$$LocationUpdateInputImplCopyWithImpl<$Res>
    extends _$LocationUpdateInputCopyWithImpl<$Res, _$LocationUpdateInputImpl>
    implements _$$LocationUpdateInputImplCopyWith<$Res> {
  __$$LocationUpdateInputImplCopyWithImpl(
    _$LocationUpdateInputImpl _value,
    $Res Function(_$LocationUpdateInputImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of LocationUpdateInput
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? name = null,
    Object? description = null,
    Object? parentId = freezed,
  }) {
    return _then(
      _$LocationUpdateInputImpl(
        name: null == name
            ? _value.name
            : name // ignore: cast_nullable_to_non_nullable
                  as String,
        description: null == description
            ? _value.description
            : description // ignore: cast_nullable_to_non_nullable
                  as String,
        parentId: freezed == parentId
            ? _value.parentId
            : parentId // ignore: cast_nullable_to_non_nullable
                  as String?,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$LocationUpdateInputImpl implements _LocationUpdateInput {
  const _$LocationUpdateInputImpl({
    required this.name,
    this.description = '',
    this.parentId,
  });

  factory _$LocationUpdateInputImpl.fromJson(Map<String, dynamic> json) =>
      _$$LocationUpdateInputImplFromJson(json);

  @override
  final String name;
  @override
  @JsonKey()
  final String description;
  @override
  final String? parentId;

  @override
  String toString() {
    return 'LocationUpdateInput(name: $name, description: $description, parentId: $parentId)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$LocationUpdateInputImpl &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.description, description) ||
                other.description == description) &&
            (identical(other.parentId, parentId) ||
                other.parentId == parentId));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, name, description, parentId);

  /// Create a copy of LocationUpdateInput
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$LocationUpdateInputImplCopyWith<_$LocationUpdateInputImpl> get copyWith =>
      __$$LocationUpdateInputImplCopyWithImpl<_$LocationUpdateInputImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$LocationUpdateInputImplToJson(this);
  }
}

abstract class _LocationUpdateInput implements LocationUpdateInput {
  const factory _LocationUpdateInput({
    required final String name,
    final String description,
    final String? parentId,
  }) = _$LocationUpdateInputImpl;

  factory _LocationUpdateInput.fromJson(Map<String, dynamic> json) =
      _$LocationUpdateInputImpl.fromJson;

  @override
  String get name;
  @override
  String get description;
  @override
  String? get parentId;

  /// Create a copy of LocationUpdateInput
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$LocationUpdateInputImplCopyWith<_$LocationUpdateInputImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

ItemTreeNode _$ItemTreeNodeFromJson(Map<String, dynamic> json) {
  return _ItemTreeNode.fromJson(json);
}

/// @nodoc
mixin _$ItemTreeNode {
  String get id => throw _privateConstructorUsedError;
  String get name => throw _privateConstructorUsedError;

  /// Serializes this ItemTreeNode to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of ItemTreeNode
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $ItemTreeNodeCopyWith<ItemTreeNode> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $ItemTreeNodeCopyWith<$Res> {
  factory $ItemTreeNodeCopyWith(
    ItemTreeNode value,
    $Res Function(ItemTreeNode) then,
  ) = _$ItemTreeNodeCopyWithImpl<$Res, ItemTreeNode>;
  @useResult
  $Res call({String id, String name});
}

/// @nodoc
class _$ItemTreeNodeCopyWithImpl<$Res, $Val extends ItemTreeNode>
    implements $ItemTreeNodeCopyWith<$Res> {
  _$ItemTreeNodeCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of ItemTreeNode
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? id = null, Object? name = null}) {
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
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$ItemTreeNodeImplCopyWith<$Res>
    implements $ItemTreeNodeCopyWith<$Res> {
  factory _$$ItemTreeNodeImplCopyWith(
    _$ItemTreeNodeImpl value,
    $Res Function(_$ItemTreeNodeImpl) then,
  ) = __$$ItemTreeNodeImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({String id, String name});
}

/// @nodoc
class __$$ItemTreeNodeImplCopyWithImpl<$Res>
    extends _$ItemTreeNodeCopyWithImpl<$Res, _$ItemTreeNodeImpl>
    implements _$$ItemTreeNodeImplCopyWith<$Res> {
  __$$ItemTreeNodeImplCopyWithImpl(
    _$ItemTreeNodeImpl _value,
    $Res Function(_$ItemTreeNodeImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of ItemTreeNode
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? id = null, Object? name = null}) {
    return _then(
      _$ItemTreeNodeImpl(
        id: null == id
            ? _value.id
            : id // ignore: cast_nullable_to_non_nullable
                  as String,
        name: null == name
            ? _value.name
            : name // ignore: cast_nullable_to_non_nullable
                  as String,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$ItemTreeNodeImpl implements _ItemTreeNode {
  const _$ItemTreeNodeImpl({required this.id, required this.name});

  factory _$ItemTreeNodeImpl.fromJson(Map<String, dynamic> json) =>
      _$$ItemTreeNodeImplFromJson(json);

  @override
  final String id;
  @override
  final String name;

  @override
  String toString() {
    return 'ItemTreeNode(id: $id, name: $name)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ItemTreeNodeImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.name, name) || other.name == name));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, id, name);

  /// Create a copy of ItemTreeNode
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$ItemTreeNodeImplCopyWith<_$ItemTreeNodeImpl> get copyWith =>
      __$$ItemTreeNodeImplCopyWithImpl<_$ItemTreeNodeImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$ItemTreeNodeImplToJson(this);
  }
}

abstract class _ItemTreeNode implements ItemTreeNode {
  const factory _ItemTreeNode({
    required final String id,
    required final String name,
  }) = _$ItemTreeNodeImpl;

  factory _ItemTreeNode.fromJson(Map<String, dynamic> json) =
      _$ItemTreeNodeImpl.fromJson;

  @override
  String get id;
  @override
  String get name;

  /// Create a copy of ItemTreeNode
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$ItemTreeNodeImplCopyWith<_$ItemTreeNodeImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

FloorPlanMarker _$FloorPlanMarkerFromJson(Map<String, dynamic> json) {
  return _FloorPlanMarker.fromJson(json);
}

/// @nodoc
mixin _$FloorPlanMarker {
  String get id => throw _privateConstructorUsedError;
  double get x => throw _privateConstructorUsedError;
  double get y => throw _privateConstructorUsedError;
  String get itemId => throw _privateConstructorUsedError;
  String? get itemName => throw _privateConstructorUsedError;

  /// Serializes this FloorPlanMarker to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of FloorPlanMarker
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $FloorPlanMarkerCopyWith<FloorPlanMarker> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $FloorPlanMarkerCopyWith<$Res> {
  factory $FloorPlanMarkerCopyWith(
    FloorPlanMarker value,
    $Res Function(FloorPlanMarker) then,
  ) = _$FloorPlanMarkerCopyWithImpl<$Res, FloorPlanMarker>;
  @useResult
  $Res call({String id, double x, double y, String itemId, String? itemName});
}

/// @nodoc
class _$FloorPlanMarkerCopyWithImpl<$Res, $Val extends FloorPlanMarker>
    implements $FloorPlanMarkerCopyWith<$Res> {
  _$FloorPlanMarkerCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of FloorPlanMarker
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? x = null,
    Object? y = null,
    Object? itemId = null,
    Object? itemName = freezed,
  }) {
    return _then(
      _value.copyWith(
            id: null == id
                ? _value.id
                : id // ignore: cast_nullable_to_non_nullable
                      as String,
            x: null == x
                ? _value.x
                : x // ignore: cast_nullable_to_non_nullable
                      as double,
            y: null == y
                ? _value.y
                : y // ignore: cast_nullable_to_non_nullable
                      as double,
            itemId: null == itemId
                ? _value.itemId
                : itemId // ignore: cast_nullable_to_non_nullable
                      as String,
            itemName: freezed == itemName
                ? _value.itemName
                : itemName // ignore: cast_nullable_to_non_nullable
                      as String?,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$FloorPlanMarkerImplCopyWith<$Res>
    implements $FloorPlanMarkerCopyWith<$Res> {
  factory _$$FloorPlanMarkerImplCopyWith(
    _$FloorPlanMarkerImpl value,
    $Res Function(_$FloorPlanMarkerImpl) then,
  ) = __$$FloorPlanMarkerImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({String id, double x, double y, String itemId, String? itemName});
}

/// @nodoc
class __$$FloorPlanMarkerImplCopyWithImpl<$Res>
    extends _$FloorPlanMarkerCopyWithImpl<$Res, _$FloorPlanMarkerImpl>
    implements _$$FloorPlanMarkerImplCopyWith<$Res> {
  __$$FloorPlanMarkerImplCopyWithImpl(
    _$FloorPlanMarkerImpl _value,
    $Res Function(_$FloorPlanMarkerImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of FloorPlanMarker
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? x = null,
    Object? y = null,
    Object? itemId = null,
    Object? itemName = freezed,
  }) {
    return _then(
      _$FloorPlanMarkerImpl(
        id: null == id
            ? _value.id
            : id // ignore: cast_nullable_to_non_nullable
                  as String,
        x: null == x
            ? _value.x
            : x // ignore: cast_nullable_to_non_nullable
                  as double,
        y: null == y
            ? _value.y
            : y // ignore: cast_nullable_to_non_nullable
                  as double,
        itemId: null == itemId
            ? _value.itemId
            : itemId // ignore: cast_nullable_to_non_nullable
                  as String,
        itemName: freezed == itemName
            ? _value.itemName
            : itemName // ignore: cast_nullable_to_non_nullable
                  as String?,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$FloorPlanMarkerImpl implements _FloorPlanMarker {
  const _$FloorPlanMarkerImpl({
    required this.id,
    required this.x,
    required this.y,
    required this.itemId,
    this.itemName,
  });

  factory _$FloorPlanMarkerImpl.fromJson(Map<String, dynamic> json) =>
      _$$FloorPlanMarkerImplFromJson(json);

  @override
  final String id;
  @override
  final double x;
  @override
  final double y;
  @override
  final String itemId;
  @override
  final String? itemName;

  @override
  String toString() {
    return 'FloorPlanMarker(id: $id, x: $x, y: $y, itemId: $itemId, itemName: $itemName)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$FloorPlanMarkerImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.x, x) || other.x == x) &&
            (identical(other.y, y) || other.y == y) &&
            (identical(other.itemId, itemId) || other.itemId == itemId) &&
            (identical(other.itemName, itemName) ||
                other.itemName == itemName));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, id, x, y, itemId, itemName);

  /// Create a copy of FloorPlanMarker
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$FloorPlanMarkerImplCopyWith<_$FloorPlanMarkerImpl> get copyWith =>
      __$$FloorPlanMarkerImplCopyWithImpl<_$FloorPlanMarkerImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$FloorPlanMarkerImplToJson(this);
  }
}

abstract class _FloorPlanMarker implements FloorPlanMarker {
  const factory _FloorPlanMarker({
    required final String id,
    required final double x,
    required final double y,
    required final String itemId,
    final String? itemName,
  }) = _$FloorPlanMarkerImpl;

  factory _FloorPlanMarker.fromJson(Map<String, dynamic> json) =
      _$FloorPlanMarkerImpl.fromJson;

  @override
  String get id;
  @override
  double get x;
  @override
  double get y;
  @override
  String get itemId;
  @override
  String? get itemName;

  /// Create a copy of FloorPlanMarker
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$FloorPlanMarkerImplCopyWith<_$FloorPlanMarkerImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

FloorPlan _$FloorPlanFromJson(Map<String, dynamic> json) {
  return _FloorPlan.fromJson(json);
}

/// @nodoc
mixin _$FloorPlan {
  String? get id => throw _privateConstructorUsedError;
  String? get locationId =>
      throw _privateConstructorUsedError; // ponytail: server field is `imagePath`, Flutter field renamed/stayed `imageUrl`
  @JsonKey(name: 'imagePath')
  String? get imageUrl => throw _privateConstructorUsedError; // ponytail: server stores `markers` as a JSON-encoded string ("[]"),
  // not a JSON array — custom decoder handles both shapes.
  @JsonKey(fromJson: _markersFromJson)
  List<FloorPlanMarker> get markers => throw _privateConstructorUsedError;

  /// Serializes this FloorPlan to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of FloorPlan
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $FloorPlanCopyWith<FloorPlan> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $FloorPlanCopyWith<$Res> {
  factory $FloorPlanCopyWith(FloorPlan value, $Res Function(FloorPlan) then) =
      _$FloorPlanCopyWithImpl<$Res, FloorPlan>;
  @useResult
  $Res call({
    String? id,
    String? locationId,
    @JsonKey(name: 'imagePath') String? imageUrl,
    @JsonKey(fromJson: _markersFromJson) List<FloorPlanMarker> markers,
  });
}

/// @nodoc
class _$FloorPlanCopyWithImpl<$Res, $Val extends FloorPlan>
    implements $FloorPlanCopyWith<$Res> {
  _$FloorPlanCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of FloorPlan
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = freezed,
    Object? locationId = freezed,
    Object? imageUrl = freezed,
    Object? markers = null,
  }) {
    return _then(
      _value.copyWith(
            id: freezed == id
                ? _value.id
                : id // ignore: cast_nullable_to_non_nullable
                      as String?,
            locationId: freezed == locationId
                ? _value.locationId
                : locationId // ignore: cast_nullable_to_non_nullable
                      as String?,
            imageUrl: freezed == imageUrl
                ? _value.imageUrl
                : imageUrl // ignore: cast_nullable_to_non_nullable
                      as String?,
            markers: null == markers
                ? _value.markers
                : markers // ignore: cast_nullable_to_non_nullable
                      as List<FloorPlanMarker>,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$FloorPlanImplCopyWith<$Res>
    implements $FloorPlanCopyWith<$Res> {
  factory _$$FloorPlanImplCopyWith(
    _$FloorPlanImpl value,
    $Res Function(_$FloorPlanImpl) then,
  ) = __$$FloorPlanImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    String? id,
    String? locationId,
    @JsonKey(name: 'imagePath') String? imageUrl,
    @JsonKey(fromJson: _markersFromJson) List<FloorPlanMarker> markers,
  });
}

/// @nodoc
class __$$FloorPlanImplCopyWithImpl<$Res>
    extends _$FloorPlanCopyWithImpl<$Res, _$FloorPlanImpl>
    implements _$$FloorPlanImplCopyWith<$Res> {
  __$$FloorPlanImplCopyWithImpl(
    _$FloorPlanImpl _value,
    $Res Function(_$FloorPlanImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of FloorPlan
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = freezed,
    Object? locationId = freezed,
    Object? imageUrl = freezed,
    Object? markers = null,
  }) {
    return _then(
      _$FloorPlanImpl(
        id: freezed == id
            ? _value.id
            : id // ignore: cast_nullable_to_non_nullable
                  as String?,
        locationId: freezed == locationId
            ? _value.locationId
            : locationId // ignore: cast_nullable_to_non_nullable
                  as String?,
        imageUrl: freezed == imageUrl
            ? _value.imageUrl
            : imageUrl // ignore: cast_nullable_to_non_nullable
                  as String?,
        markers: null == markers
            ? _value._markers
            : markers // ignore: cast_nullable_to_non_nullable
                  as List<FloorPlanMarker>,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$FloorPlanImpl implements _FloorPlan {
  const _$FloorPlanImpl({
    this.id,
    this.locationId,
    @JsonKey(name: 'imagePath') this.imageUrl,
    @JsonKey(fromJson: _markersFromJson)
    final List<FloorPlanMarker> markers = const <FloorPlanMarker>[],
  }) : _markers = markers;

  factory _$FloorPlanImpl.fromJson(Map<String, dynamic> json) =>
      _$$FloorPlanImplFromJson(json);

  @override
  final String? id;
  @override
  final String? locationId;
  // ponytail: server field is `imagePath`, Flutter field renamed/stayed `imageUrl`
  @override
  @JsonKey(name: 'imagePath')
  final String? imageUrl;
  // ponytail: server stores `markers` as a JSON-encoded string ("[]"),
  // not a JSON array — custom decoder handles both shapes.
  final List<FloorPlanMarker> _markers;
  // ponytail: server stores `markers` as a JSON-encoded string ("[]"),
  // not a JSON array — custom decoder handles both shapes.
  @override
  @JsonKey(fromJson: _markersFromJson)
  List<FloorPlanMarker> get markers {
    if (_markers is EqualUnmodifiableListView) return _markers;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_markers);
  }

  @override
  String toString() {
    return 'FloorPlan(id: $id, locationId: $locationId, imageUrl: $imageUrl, markers: $markers)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$FloorPlanImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.locationId, locationId) ||
                other.locationId == locationId) &&
            (identical(other.imageUrl, imageUrl) ||
                other.imageUrl == imageUrl) &&
            const DeepCollectionEquality().equals(other._markers, _markers));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    id,
    locationId,
    imageUrl,
    const DeepCollectionEquality().hash(_markers),
  );

  /// Create a copy of FloorPlan
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$FloorPlanImplCopyWith<_$FloorPlanImpl> get copyWith =>
      __$$FloorPlanImplCopyWithImpl<_$FloorPlanImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$FloorPlanImplToJson(this);
  }
}

abstract class _FloorPlan implements FloorPlan {
  const factory _FloorPlan({
    final String? id,
    final String? locationId,
    @JsonKey(name: 'imagePath') final String? imageUrl,
    @JsonKey(fromJson: _markersFromJson) final List<FloorPlanMarker> markers,
  }) = _$FloorPlanImpl;

  factory _FloorPlan.fromJson(Map<String, dynamic> json) =
      _$FloorPlanImpl.fromJson;

  @override
  String? get id;
  @override
  String? get locationId; // ponytail: server field is `imagePath`, Flutter field renamed/stayed `imageUrl`
  @override
  @JsonKey(name: 'imagePath')
  String? get imageUrl; // ponytail: server stores `markers` as a JSON-encoded string ("[]"),
  // not a JSON array — custom decoder handles both shapes.
  @override
  @JsonKey(fromJson: _markersFromJson)
  List<FloorPlanMarker> get markers;

  /// Create a copy of FloorPlan
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$FloorPlanImplCopyWith<_$FloorPlanImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
