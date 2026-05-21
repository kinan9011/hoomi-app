// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'dashboard_models.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
  'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models',
);

GroupStatistics _$GroupStatisticsFromJson(Map<String, dynamic> json) {
  return _GroupStatistics.fromJson(json);
}

/// @nodoc
mixin _$GroupStatistics {
  int get totalUsers => throw _privateConstructorUsedError;
  int get totalItems => throw _privateConstructorUsedError;
  int get totalLocations => throw _privateConstructorUsedError;
  int get totalTags => throw _privateConstructorUsedError;
  num get totalItemPrice => throw _privateConstructorUsedError;
  int get totalWithWarranty => throw _privateConstructorUsedError;

  /// Serializes this GroupStatistics to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of GroupStatistics
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $GroupStatisticsCopyWith<GroupStatistics> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $GroupStatisticsCopyWith<$Res> {
  factory $GroupStatisticsCopyWith(
    GroupStatistics value,
    $Res Function(GroupStatistics) then,
  ) = _$GroupStatisticsCopyWithImpl<$Res, GroupStatistics>;
  @useResult
  $Res call({
    int totalUsers,
    int totalItems,
    int totalLocations,
    int totalTags,
    num totalItemPrice,
    int totalWithWarranty,
  });
}

/// @nodoc
class _$GroupStatisticsCopyWithImpl<$Res, $Val extends GroupStatistics>
    implements $GroupStatisticsCopyWith<$Res> {
  _$GroupStatisticsCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of GroupStatistics
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? totalUsers = null,
    Object? totalItems = null,
    Object? totalLocations = null,
    Object? totalTags = null,
    Object? totalItemPrice = null,
    Object? totalWithWarranty = null,
  }) {
    return _then(
      _value.copyWith(
            totalUsers: null == totalUsers
                ? _value.totalUsers
                : totalUsers // ignore: cast_nullable_to_non_nullable
                      as int,
            totalItems: null == totalItems
                ? _value.totalItems
                : totalItems // ignore: cast_nullable_to_non_nullable
                      as int,
            totalLocations: null == totalLocations
                ? _value.totalLocations
                : totalLocations // ignore: cast_nullable_to_non_nullable
                      as int,
            totalTags: null == totalTags
                ? _value.totalTags
                : totalTags // ignore: cast_nullable_to_non_nullable
                      as int,
            totalItemPrice: null == totalItemPrice
                ? _value.totalItemPrice
                : totalItemPrice // ignore: cast_nullable_to_non_nullable
                      as num,
            totalWithWarranty: null == totalWithWarranty
                ? _value.totalWithWarranty
                : totalWithWarranty // ignore: cast_nullable_to_non_nullable
                      as int,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$GroupStatisticsImplCopyWith<$Res>
    implements $GroupStatisticsCopyWith<$Res> {
  factory _$$GroupStatisticsImplCopyWith(
    _$GroupStatisticsImpl value,
    $Res Function(_$GroupStatisticsImpl) then,
  ) = __$$GroupStatisticsImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    int totalUsers,
    int totalItems,
    int totalLocations,
    int totalTags,
    num totalItemPrice,
    int totalWithWarranty,
  });
}

/// @nodoc
class __$$GroupStatisticsImplCopyWithImpl<$Res>
    extends _$GroupStatisticsCopyWithImpl<$Res, _$GroupStatisticsImpl>
    implements _$$GroupStatisticsImplCopyWith<$Res> {
  __$$GroupStatisticsImplCopyWithImpl(
    _$GroupStatisticsImpl _value,
    $Res Function(_$GroupStatisticsImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of GroupStatistics
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? totalUsers = null,
    Object? totalItems = null,
    Object? totalLocations = null,
    Object? totalTags = null,
    Object? totalItemPrice = null,
    Object? totalWithWarranty = null,
  }) {
    return _then(
      _$GroupStatisticsImpl(
        totalUsers: null == totalUsers
            ? _value.totalUsers
            : totalUsers // ignore: cast_nullable_to_non_nullable
                  as int,
        totalItems: null == totalItems
            ? _value.totalItems
            : totalItems // ignore: cast_nullable_to_non_nullable
                  as int,
        totalLocations: null == totalLocations
            ? _value.totalLocations
            : totalLocations // ignore: cast_nullable_to_non_nullable
                  as int,
        totalTags: null == totalTags
            ? _value.totalTags
            : totalTags // ignore: cast_nullable_to_non_nullable
                  as int,
        totalItemPrice: null == totalItemPrice
            ? _value.totalItemPrice
            : totalItemPrice // ignore: cast_nullable_to_non_nullable
                  as num,
        totalWithWarranty: null == totalWithWarranty
            ? _value.totalWithWarranty
            : totalWithWarranty // ignore: cast_nullable_to_non_nullable
                  as int,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$GroupStatisticsImpl implements _GroupStatistics {
  const _$GroupStatisticsImpl({
    required this.totalUsers,
    required this.totalItems,
    required this.totalLocations,
    required this.totalTags,
    required this.totalItemPrice,
    required this.totalWithWarranty,
  });

  factory _$GroupStatisticsImpl.fromJson(Map<String, dynamic> json) =>
      _$$GroupStatisticsImplFromJson(json);

  @override
  final int totalUsers;
  @override
  final int totalItems;
  @override
  final int totalLocations;
  @override
  final int totalTags;
  @override
  final num totalItemPrice;
  @override
  final int totalWithWarranty;

  @override
  String toString() {
    return 'GroupStatistics(totalUsers: $totalUsers, totalItems: $totalItems, totalLocations: $totalLocations, totalTags: $totalTags, totalItemPrice: $totalItemPrice, totalWithWarranty: $totalWithWarranty)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$GroupStatisticsImpl &&
            (identical(other.totalUsers, totalUsers) ||
                other.totalUsers == totalUsers) &&
            (identical(other.totalItems, totalItems) ||
                other.totalItems == totalItems) &&
            (identical(other.totalLocations, totalLocations) ||
                other.totalLocations == totalLocations) &&
            (identical(other.totalTags, totalTags) ||
                other.totalTags == totalTags) &&
            (identical(other.totalItemPrice, totalItemPrice) ||
                other.totalItemPrice == totalItemPrice) &&
            (identical(other.totalWithWarranty, totalWithWarranty) ||
                other.totalWithWarranty == totalWithWarranty));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    totalUsers,
    totalItems,
    totalLocations,
    totalTags,
    totalItemPrice,
    totalWithWarranty,
  );

  /// Create a copy of GroupStatistics
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$GroupStatisticsImplCopyWith<_$GroupStatisticsImpl> get copyWith =>
      __$$GroupStatisticsImplCopyWithImpl<_$GroupStatisticsImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$GroupStatisticsImplToJson(this);
  }
}

abstract class _GroupStatistics implements GroupStatistics {
  const factory _GroupStatistics({
    required final int totalUsers,
    required final int totalItems,
    required final int totalLocations,
    required final int totalTags,
    required final num totalItemPrice,
    required final int totalWithWarranty,
  }) = _$GroupStatisticsImpl;

  factory _GroupStatistics.fromJson(Map<String, dynamic> json) =
      _$GroupStatisticsImpl.fromJson;

  @override
  int get totalUsers;
  @override
  int get totalItems;
  @override
  int get totalLocations;
  @override
  int get totalTags;
  @override
  num get totalItemPrice;
  @override
  int get totalWithWarranty;

  /// Create a copy of GroupStatistics
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$GroupStatisticsImplCopyWith<_$GroupStatisticsImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

DashboardLocationSummary _$DashboardLocationSummaryFromJson(
  Map<String, dynamic> json,
) {
  return _DashboardLocationSummary.fromJson(json);
}

/// @nodoc
mixin _$DashboardLocationSummary {
  String get id => throw _privateConstructorUsedError;
  String get name => throw _privateConstructorUsedError;

  /// Serializes this DashboardLocationSummary to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of DashboardLocationSummary
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $DashboardLocationSummaryCopyWith<DashboardLocationSummary> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $DashboardLocationSummaryCopyWith<$Res> {
  factory $DashboardLocationSummaryCopyWith(
    DashboardLocationSummary value,
    $Res Function(DashboardLocationSummary) then,
  ) = _$DashboardLocationSummaryCopyWithImpl<$Res, DashboardLocationSummary>;
  @useResult
  $Res call({String id, String name});
}

/// @nodoc
class _$DashboardLocationSummaryCopyWithImpl<
  $Res,
  $Val extends DashboardLocationSummary
>
    implements $DashboardLocationSummaryCopyWith<$Res> {
  _$DashboardLocationSummaryCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of DashboardLocationSummary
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
abstract class _$$DashboardLocationSummaryImplCopyWith<$Res>
    implements $DashboardLocationSummaryCopyWith<$Res> {
  factory _$$DashboardLocationSummaryImplCopyWith(
    _$DashboardLocationSummaryImpl value,
    $Res Function(_$DashboardLocationSummaryImpl) then,
  ) = __$$DashboardLocationSummaryImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({String id, String name});
}

/// @nodoc
class __$$DashboardLocationSummaryImplCopyWithImpl<$Res>
    extends
        _$DashboardLocationSummaryCopyWithImpl<
          $Res,
          _$DashboardLocationSummaryImpl
        >
    implements _$$DashboardLocationSummaryImplCopyWith<$Res> {
  __$$DashboardLocationSummaryImplCopyWithImpl(
    _$DashboardLocationSummaryImpl _value,
    $Res Function(_$DashboardLocationSummaryImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of DashboardLocationSummary
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? id = null, Object? name = null}) {
    return _then(
      _$DashboardLocationSummaryImpl(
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
class _$DashboardLocationSummaryImpl implements _DashboardLocationSummary {
  const _$DashboardLocationSummaryImpl({required this.id, required this.name});

  factory _$DashboardLocationSummaryImpl.fromJson(Map<String, dynamic> json) =>
      _$$DashboardLocationSummaryImplFromJson(json);

  @override
  final String id;
  @override
  final String name;

  @override
  String toString() {
    return 'DashboardLocationSummary(id: $id, name: $name)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$DashboardLocationSummaryImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.name, name) || other.name == name));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, id, name);

  /// Create a copy of DashboardLocationSummary
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$DashboardLocationSummaryImplCopyWith<_$DashboardLocationSummaryImpl>
  get copyWith =>
      __$$DashboardLocationSummaryImplCopyWithImpl<
        _$DashboardLocationSummaryImpl
      >(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$DashboardLocationSummaryImplToJson(this);
  }
}

abstract class _DashboardLocationSummary implements DashboardLocationSummary {
  const factory _DashboardLocationSummary({
    required final String id,
    required final String name,
  }) = _$DashboardLocationSummaryImpl;

  factory _DashboardLocationSummary.fromJson(Map<String, dynamic> json) =
      _$DashboardLocationSummaryImpl.fromJson;

  @override
  String get id;
  @override
  String get name;

  /// Create a copy of DashboardLocationSummary
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$DashboardLocationSummaryImplCopyWith<_$DashboardLocationSummaryImpl>
  get copyWith => throw _privateConstructorUsedError;
}

RecentDashboardItem _$RecentDashboardItemFromJson(Map<String, dynamic> json) {
  return _RecentDashboardItem.fromJson(json);
}

/// @nodoc
mixin _$RecentDashboardItem {
  String get id => throw _privateConstructorUsedError;
  String get assetId => throw _privateConstructorUsedError;
  String get name => throw _privateConstructorUsedError;
  String? get description => throw _privateConstructorUsedError;
  int get quantity => throw _privateConstructorUsedError;
  num? get purchasePrice => throw _privateConstructorUsedError;
  num? get insuranceValue => throw _privateConstructorUsedError;
  DateTime get createdAt => throw _privateConstructorUsedError;
  DateTime get updatedAt => throw _privateConstructorUsedError;
  DashboardLocationSummary? get location => throw _privateConstructorUsedError;
  String? get thumbnailId => throw _privateConstructorUsedError;
  String? get imageId => throw _privateConstructorUsedError;

  /// Serializes this RecentDashboardItem to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of RecentDashboardItem
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $RecentDashboardItemCopyWith<RecentDashboardItem> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $RecentDashboardItemCopyWith<$Res> {
  factory $RecentDashboardItemCopyWith(
    RecentDashboardItem value,
    $Res Function(RecentDashboardItem) then,
  ) = _$RecentDashboardItemCopyWithImpl<$Res, RecentDashboardItem>;
  @useResult
  $Res call({
    String id,
    String assetId,
    String name,
    String? description,
    int quantity,
    num? purchasePrice,
    num? insuranceValue,
    DateTime createdAt,
    DateTime updatedAt,
    DashboardLocationSummary? location,
    String? thumbnailId,
    String? imageId,
  });

  $DashboardLocationSummaryCopyWith<$Res>? get location;
}

/// @nodoc
class _$RecentDashboardItemCopyWithImpl<$Res, $Val extends RecentDashboardItem>
    implements $RecentDashboardItemCopyWith<$Res> {
  _$RecentDashboardItemCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of RecentDashboardItem
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? assetId = null,
    Object? name = null,
    Object? description = freezed,
    Object? quantity = null,
    Object? purchasePrice = freezed,
    Object? insuranceValue = freezed,
    Object? createdAt = null,
    Object? updatedAt = null,
    Object? location = freezed,
    Object? thumbnailId = freezed,
    Object? imageId = freezed,
  }) {
    return _then(
      _value.copyWith(
            id: null == id
                ? _value.id
                : id // ignore: cast_nullable_to_non_nullable
                      as String,
            assetId: null == assetId
                ? _value.assetId
                : assetId // ignore: cast_nullable_to_non_nullable
                      as String,
            name: null == name
                ? _value.name
                : name // ignore: cast_nullable_to_non_nullable
                      as String,
            description: freezed == description
                ? _value.description
                : description // ignore: cast_nullable_to_non_nullable
                      as String?,
            quantity: null == quantity
                ? _value.quantity
                : quantity // ignore: cast_nullable_to_non_nullable
                      as int,
            purchasePrice: freezed == purchasePrice
                ? _value.purchasePrice
                : purchasePrice // ignore: cast_nullable_to_non_nullable
                      as num?,
            insuranceValue: freezed == insuranceValue
                ? _value.insuranceValue
                : insuranceValue // ignore: cast_nullable_to_non_nullable
                      as num?,
            createdAt: null == createdAt
                ? _value.createdAt
                : createdAt // ignore: cast_nullable_to_non_nullable
                      as DateTime,
            updatedAt: null == updatedAt
                ? _value.updatedAt
                : updatedAt // ignore: cast_nullable_to_non_nullable
                      as DateTime,
            location: freezed == location
                ? _value.location
                : location // ignore: cast_nullable_to_non_nullable
                      as DashboardLocationSummary?,
            thumbnailId: freezed == thumbnailId
                ? _value.thumbnailId
                : thumbnailId // ignore: cast_nullable_to_non_nullable
                      as String?,
            imageId: freezed == imageId
                ? _value.imageId
                : imageId // ignore: cast_nullable_to_non_nullable
                      as String?,
          )
          as $Val,
    );
  }

  /// Create a copy of RecentDashboardItem
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $DashboardLocationSummaryCopyWith<$Res>? get location {
    if (_value.location == null) {
      return null;
    }

    return $DashboardLocationSummaryCopyWith<$Res>(_value.location!, (value) {
      return _then(_value.copyWith(location: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$RecentDashboardItemImplCopyWith<$Res>
    implements $RecentDashboardItemCopyWith<$Res> {
  factory _$$RecentDashboardItemImplCopyWith(
    _$RecentDashboardItemImpl value,
    $Res Function(_$RecentDashboardItemImpl) then,
  ) = __$$RecentDashboardItemImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    String id,
    String assetId,
    String name,
    String? description,
    int quantity,
    num? purchasePrice,
    num? insuranceValue,
    DateTime createdAt,
    DateTime updatedAt,
    DashboardLocationSummary? location,
    String? thumbnailId,
    String? imageId,
  });

  @override
  $DashboardLocationSummaryCopyWith<$Res>? get location;
}

/// @nodoc
class __$$RecentDashboardItemImplCopyWithImpl<$Res>
    extends _$RecentDashboardItemCopyWithImpl<$Res, _$RecentDashboardItemImpl>
    implements _$$RecentDashboardItemImplCopyWith<$Res> {
  __$$RecentDashboardItemImplCopyWithImpl(
    _$RecentDashboardItemImpl _value,
    $Res Function(_$RecentDashboardItemImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of RecentDashboardItem
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? assetId = null,
    Object? name = null,
    Object? description = freezed,
    Object? quantity = null,
    Object? purchasePrice = freezed,
    Object? insuranceValue = freezed,
    Object? createdAt = null,
    Object? updatedAt = null,
    Object? location = freezed,
    Object? thumbnailId = freezed,
    Object? imageId = freezed,
  }) {
    return _then(
      _$RecentDashboardItemImpl(
        id: null == id
            ? _value.id
            : id // ignore: cast_nullable_to_non_nullable
                  as String,
        assetId: null == assetId
            ? _value.assetId
            : assetId // ignore: cast_nullable_to_non_nullable
                  as String,
        name: null == name
            ? _value.name
            : name // ignore: cast_nullable_to_non_nullable
                  as String,
        description: freezed == description
            ? _value.description
            : description // ignore: cast_nullable_to_non_nullable
                  as String?,
        quantity: null == quantity
            ? _value.quantity
            : quantity // ignore: cast_nullable_to_non_nullable
                  as int,
        purchasePrice: freezed == purchasePrice
            ? _value.purchasePrice
            : purchasePrice // ignore: cast_nullable_to_non_nullable
                  as num?,
        insuranceValue: freezed == insuranceValue
            ? _value.insuranceValue
            : insuranceValue // ignore: cast_nullable_to_non_nullable
                  as num?,
        createdAt: null == createdAt
            ? _value.createdAt
            : createdAt // ignore: cast_nullable_to_non_nullable
                  as DateTime,
        updatedAt: null == updatedAt
            ? _value.updatedAt
            : updatedAt // ignore: cast_nullable_to_non_nullable
                  as DateTime,
        location: freezed == location
            ? _value.location
            : location // ignore: cast_nullable_to_non_nullable
                  as DashboardLocationSummary?,
        thumbnailId: freezed == thumbnailId
            ? _value.thumbnailId
            : thumbnailId // ignore: cast_nullable_to_non_nullable
                  as String?,
        imageId: freezed == imageId
            ? _value.imageId
            : imageId // ignore: cast_nullable_to_non_nullable
                  as String?,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$RecentDashboardItemImpl implements _RecentDashboardItem {
  const _$RecentDashboardItemImpl({
    required this.id,
    required this.assetId,
    required this.name,
    this.description,
    required this.quantity,
    this.purchasePrice,
    this.insuranceValue,
    required this.createdAt,
    required this.updatedAt,
    this.location,
    this.thumbnailId,
    this.imageId,
  });

  factory _$RecentDashboardItemImpl.fromJson(Map<String, dynamic> json) =>
      _$$RecentDashboardItemImplFromJson(json);

  @override
  final String id;
  @override
  final String assetId;
  @override
  final String name;
  @override
  final String? description;
  @override
  final int quantity;
  @override
  final num? purchasePrice;
  @override
  final num? insuranceValue;
  @override
  final DateTime createdAt;
  @override
  final DateTime updatedAt;
  @override
  final DashboardLocationSummary? location;
  @override
  final String? thumbnailId;
  @override
  final String? imageId;

  @override
  String toString() {
    return 'RecentDashboardItem(id: $id, assetId: $assetId, name: $name, description: $description, quantity: $quantity, purchasePrice: $purchasePrice, insuranceValue: $insuranceValue, createdAt: $createdAt, updatedAt: $updatedAt, location: $location, thumbnailId: $thumbnailId, imageId: $imageId)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$RecentDashboardItemImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.assetId, assetId) || other.assetId == assetId) &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.description, description) ||
                other.description == description) &&
            (identical(other.quantity, quantity) ||
                other.quantity == quantity) &&
            (identical(other.purchasePrice, purchasePrice) ||
                other.purchasePrice == purchasePrice) &&
            (identical(other.insuranceValue, insuranceValue) ||
                other.insuranceValue == insuranceValue) &&
            (identical(other.createdAt, createdAt) ||
                other.createdAt == createdAt) &&
            (identical(other.updatedAt, updatedAt) ||
                other.updatedAt == updatedAt) &&
            (identical(other.location, location) ||
                other.location == location) &&
            (identical(other.thumbnailId, thumbnailId) ||
                other.thumbnailId == thumbnailId) &&
            (identical(other.imageId, imageId) || other.imageId == imageId));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    id,
    assetId,
    name,
    description,
    quantity,
    purchasePrice,
    insuranceValue,
    createdAt,
    updatedAt,
    location,
    thumbnailId,
    imageId,
  );

  /// Create a copy of RecentDashboardItem
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$RecentDashboardItemImplCopyWith<_$RecentDashboardItemImpl> get copyWith =>
      __$$RecentDashboardItemImplCopyWithImpl<_$RecentDashboardItemImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$RecentDashboardItemImplToJson(this);
  }
}

abstract class _RecentDashboardItem implements RecentDashboardItem {
  const factory _RecentDashboardItem({
    required final String id,
    required final String assetId,
    required final String name,
    final String? description,
    required final int quantity,
    final num? purchasePrice,
    final num? insuranceValue,
    required final DateTime createdAt,
    required final DateTime updatedAt,
    final DashboardLocationSummary? location,
    final String? thumbnailId,
    final String? imageId,
  }) = _$RecentDashboardItemImpl;

  factory _RecentDashboardItem.fromJson(Map<String, dynamic> json) =
      _$RecentDashboardItemImpl.fromJson;

  @override
  String get id;
  @override
  String get assetId;
  @override
  String get name;
  @override
  String? get description;
  @override
  int get quantity;
  @override
  num? get purchasePrice;
  @override
  num? get insuranceValue;
  @override
  DateTime get createdAt;
  @override
  DateTime get updatedAt;
  @override
  DashboardLocationSummary? get location;
  @override
  String? get thumbnailId;
  @override
  String? get imageId;

  /// Create a copy of RecentDashboardItem
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$RecentDashboardItemImplCopyWith<_$RecentDashboardItemImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

RecentItemsPage _$RecentItemsPageFromJson(Map<String, dynamic> json) {
  return _RecentItemsPage.fromJson(json);
}

/// @nodoc
mixin _$RecentItemsPage {
  int get page => throw _privateConstructorUsedError;
  int get pageSize => throw _privateConstructorUsedError;
  int get total => throw _privateConstructorUsedError;
  List<RecentDashboardItem> get items => throw _privateConstructorUsedError;

  /// Serializes this RecentItemsPage to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of RecentItemsPage
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $RecentItemsPageCopyWith<RecentItemsPage> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $RecentItemsPageCopyWith<$Res> {
  factory $RecentItemsPageCopyWith(
    RecentItemsPage value,
    $Res Function(RecentItemsPage) then,
  ) = _$RecentItemsPageCopyWithImpl<$Res, RecentItemsPage>;
  @useResult
  $Res call({
    int page,
    int pageSize,
    int total,
    List<RecentDashboardItem> items,
  });
}

/// @nodoc
class _$RecentItemsPageCopyWithImpl<$Res, $Val extends RecentItemsPage>
    implements $RecentItemsPageCopyWith<$Res> {
  _$RecentItemsPageCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of RecentItemsPage
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? page = null,
    Object? pageSize = null,
    Object? total = null,
    Object? items = null,
  }) {
    return _then(
      _value.copyWith(
            page: null == page
                ? _value.page
                : page // ignore: cast_nullable_to_non_nullable
                      as int,
            pageSize: null == pageSize
                ? _value.pageSize
                : pageSize // ignore: cast_nullable_to_non_nullable
                      as int,
            total: null == total
                ? _value.total
                : total // ignore: cast_nullable_to_non_nullable
                      as int,
            items: null == items
                ? _value.items
                : items // ignore: cast_nullable_to_non_nullable
                      as List<RecentDashboardItem>,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$RecentItemsPageImplCopyWith<$Res>
    implements $RecentItemsPageCopyWith<$Res> {
  factory _$$RecentItemsPageImplCopyWith(
    _$RecentItemsPageImpl value,
    $Res Function(_$RecentItemsPageImpl) then,
  ) = __$$RecentItemsPageImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    int page,
    int pageSize,
    int total,
    List<RecentDashboardItem> items,
  });
}

/// @nodoc
class __$$RecentItemsPageImplCopyWithImpl<$Res>
    extends _$RecentItemsPageCopyWithImpl<$Res, _$RecentItemsPageImpl>
    implements _$$RecentItemsPageImplCopyWith<$Res> {
  __$$RecentItemsPageImplCopyWithImpl(
    _$RecentItemsPageImpl _value,
    $Res Function(_$RecentItemsPageImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of RecentItemsPage
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? page = null,
    Object? pageSize = null,
    Object? total = null,
    Object? items = null,
  }) {
    return _then(
      _$RecentItemsPageImpl(
        page: null == page
            ? _value.page
            : page // ignore: cast_nullable_to_non_nullable
                  as int,
        pageSize: null == pageSize
            ? _value.pageSize
            : pageSize // ignore: cast_nullable_to_non_nullable
                  as int,
        total: null == total
            ? _value.total
            : total // ignore: cast_nullable_to_non_nullable
                  as int,
        items: null == items
            ? _value._items
            : items // ignore: cast_nullable_to_non_nullable
                  as List<RecentDashboardItem>,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$RecentItemsPageImpl implements _RecentItemsPage {
  const _$RecentItemsPageImpl({
    required this.page,
    required this.pageSize,
    required this.total,
    required final List<RecentDashboardItem> items,
  }) : _items = items;

  factory _$RecentItemsPageImpl.fromJson(Map<String, dynamic> json) =>
      _$$RecentItemsPageImplFromJson(json);

  @override
  final int page;
  @override
  final int pageSize;
  @override
  final int total;
  final List<RecentDashboardItem> _items;
  @override
  List<RecentDashboardItem> get items {
    if (_items is EqualUnmodifiableListView) return _items;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_items);
  }

  @override
  String toString() {
    return 'RecentItemsPage(page: $page, pageSize: $pageSize, total: $total, items: $items)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$RecentItemsPageImpl &&
            (identical(other.page, page) || other.page == page) &&
            (identical(other.pageSize, pageSize) ||
                other.pageSize == pageSize) &&
            (identical(other.total, total) || other.total == total) &&
            const DeepCollectionEquality().equals(other._items, _items));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    page,
    pageSize,
    total,
    const DeepCollectionEquality().hash(_items),
  );

  /// Create a copy of RecentItemsPage
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$RecentItemsPageImplCopyWith<_$RecentItemsPageImpl> get copyWith =>
      __$$RecentItemsPageImplCopyWithImpl<_$RecentItemsPageImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$RecentItemsPageImplToJson(this);
  }
}

abstract class _RecentItemsPage implements RecentItemsPage {
  const factory _RecentItemsPage({
    required final int page,
    required final int pageSize,
    required final int total,
    required final List<RecentDashboardItem> items,
  }) = _$RecentItemsPageImpl;

  factory _RecentItemsPage.fromJson(Map<String, dynamic> json) =
      _$RecentItemsPageImpl.fromJson;

  @override
  int get page;
  @override
  int get pageSize;
  @override
  int get total;
  @override
  List<RecentDashboardItem> get items;

  /// Create a copy of RecentItemsPage
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$RecentItemsPageImplCopyWith<_$RecentItemsPageImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

MaintenanceAlert _$MaintenanceAlertFromJson(Map<String, dynamic> json) {
  return _MaintenanceAlert.fromJson(json);
}

/// @nodoc
mixin _$MaintenanceAlert {
  String get id => throw _privateConstructorUsedError;
  String get itemId => throw _privateConstructorUsedError;
  String get itemName => throw _privateConstructorUsedError;
  String get name => throw _privateConstructorUsedError;
  @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: _nullableDateTimeToJson)
  DateTime? get scheduledDate => throw _privateConstructorUsedError;
  @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: _nullableDateTimeToJson)
  DateTime? get completedDate => throw _privateConstructorUsedError;
  String? get description => throw _privateConstructorUsedError;
  @JsonKey(fromJson: _numFromJson)
  num get cost => throw _privateConstructorUsedError;
  int get recurringIntervalDays => throw _privateConstructorUsedError;

  /// Serializes this MaintenanceAlert to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of MaintenanceAlert
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $MaintenanceAlertCopyWith<MaintenanceAlert> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $MaintenanceAlertCopyWith<$Res> {
  factory $MaintenanceAlertCopyWith(
    MaintenanceAlert value,
    $Res Function(MaintenanceAlert) then,
  ) = _$MaintenanceAlertCopyWithImpl<$Res, MaintenanceAlert>;
  @useResult
  $Res call({
    String id,
    String itemId,
    String itemName,
    String name,
    @JsonKey(
      fromJson: _nullableDateTimeFromJson,
      toJson: _nullableDateTimeToJson,
    )
    DateTime? scheduledDate,
    @JsonKey(
      fromJson: _nullableDateTimeFromJson,
      toJson: _nullableDateTimeToJson,
    )
    DateTime? completedDate,
    String? description,
    @JsonKey(fromJson: _numFromJson) num cost,
    int recurringIntervalDays,
  });
}

/// @nodoc
class _$MaintenanceAlertCopyWithImpl<$Res, $Val extends MaintenanceAlert>
    implements $MaintenanceAlertCopyWith<$Res> {
  _$MaintenanceAlertCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of MaintenanceAlert
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? itemId = null,
    Object? itemName = null,
    Object? name = null,
    Object? scheduledDate = freezed,
    Object? completedDate = freezed,
    Object? description = freezed,
    Object? cost = null,
    Object? recurringIntervalDays = null,
  }) {
    return _then(
      _value.copyWith(
            id: null == id
                ? _value.id
                : id // ignore: cast_nullable_to_non_nullable
                      as String,
            itemId: null == itemId
                ? _value.itemId
                : itemId // ignore: cast_nullable_to_non_nullable
                      as String,
            itemName: null == itemName
                ? _value.itemName
                : itemName // ignore: cast_nullable_to_non_nullable
                      as String,
            name: null == name
                ? _value.name
                : name // ignore: cast_nullable_to_non_nullable
                      as String,
            scheduledDate: freezed == scheduledDate
                ? _value.scheduledDate
                : scheduledDate // ignore: cast_nullable_to_non_nullable
                      as DateTime?,
            completedDate: freezed == completedDate
                ? _value.completedDate
                : completedDate // ignore: cast_nullable_to_non_nullable
                      as DateTime?,
            description: freezed == description
                ? _value.description
                : description // ignore: cast_nullable_to_non_nullable
                      as String?,
            cost: null == cost
                ? _value.cost
                : cost // ignore: cast_nullable_to_non_nullable
                      as num,
            recurringIntervalDays: null == recurringIntervalDays
                ? _value.recurringIntervalDays
                : recurringIntervalDays // ignore: cast_nullable_to_non_nullable
                      as int,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$MaintenanceAlertImplCopyWith<$Res>
    implements $MaintenanceAlertCopyWith<$Res> {
  factory _$$MaintenanceAlertImplCopyWith(
    _$MaintenanceAlertImpl value,
    $Res Function(_$MaintenanceAlertImpl) then,
  ) = __$$MaintenanceAlertImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    String id,
    String itemId,
    String itemName,
    String name,
    @JsonKey(
      fromJson: _nullableDateTimeFromJson,
      toJson: _nullableDateTimeToJson,
    )
    DateTime? scheduledDate,
    @JsonKey(
      fromJson: _nullableDateTimeFromJson,
      toJson: _nullableDateTimeToJson,
    )
    DateTime? completedDate,
    String? description,
    @JsonKey(fromJson: _numFromJson) num cost,
    int recurringIntervalDays,
  });
}

/// @nodoc
class __$$MaintenanceAlertImplCopyWithImpl<$Res>
    extends _$MaintenanceAlertCopyWithImpl<$Res, _$MaintenanceAlertImpl>
    implements _$$MaintenanceAlertImplCopyWith<$Res> {
  __$$MaintenanceAlertImplCopyWithImpl(
    _$MaintenanceAlertImpl _value,
    $Res Function(_$MaintenanceAlertImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of MaintenanceAlert
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? itemId = null,
    Object? itemName = null,
    Object? name = null,
    Object? scheduledDate = freezed,
    Object? completedDate = freezed,
    Object? description = freezed,
    Object? cost = null,
    Object? recurringIntervalDays = null,
  }) {
    return _then(
      _$MaintenanceAlertImpl(
        id: null == id
            ? _value.id
            : id // ignore: cast_nullable_to_non_nullable
                  as String,
        itemId: null == itemId
            ? _value.itemId
            : itemId // ignore: cast_nullable_to_non_nullable
                  as String,
        itemName: null == itemName
            ? _value.itemName
            : itemName // ignore: cast_nullable_to_non_nullable
                  as String,
        name: null == name
            ? _value.name
            : name // ignore: cast_nullable_to_non_nullable
                  as String,
        scheduledDate: freezed == scheduledDate
            ? _value.scheduledDate
            : scheduledDate // ignore: cast_nullable_to_non_nullable
                  as DateTime?,
        completedDate: freezed == completedDate
            ? _value.completedDate
            : completedDate // ignore: cast_nullable_to_non_nullable
                  as DateTime?,
        description: freezed == description
            ? _value.description
            : description // ignore: cast_nullable_to_non_nullable
                  as String?,
        cost: null == cost
            ? _value.cost
            : cost // ignore: cast_nullable_to_non_nullable
                  as num,
        recurringIntervalDays: null == recurringIntervalDays
            ? _value.recurringIntervalDays
            : recurringIntervalDays // ignore: cast_nullable_to_non_nullable
                  as int,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$MaintenanceAlertImpl implements _MaintenanceAlert {
  const _$MaintenanceAlertImpl({
    required this.id,
    required this.itemId,
    required this.itemName,
    required this.name,
    @JsonKey(
      fromJson: _nullableDateTimeFromJson,
      toJson: _nullableDateTimeToJson,
    )
    required this.scheduledDate,
    @JsonKey(
      fromJson: _nullableDateTimeFromJson,
      toJson: _nullableDateTimeToJson,
    )
    this.completedDate,
    this.description,
    @JsonKey(fromJson: _numFromJson) this.cost = 0,
    this.recurringIntervalDays = 0,
  });

  factory _$MaintenanceAlertImpl.fromJson(Map<String, dynamic> json) =>
      _$$MaintenanceAlertImplFromJson(json);

  @override
  final String id;
  @override
  final String itemId;
  @override
  final String itemName;
  @override
  final String name;
  @override
  @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: _nullableDateTimeToJson)
  final DateTime? scheduledDate;
  @override
  @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: _nullableDateTimeToJson)
  final DateTime? completedDate;
  @override
  final String? description;
  @override
  @JsonKey(fromJson: _numFromJson)
  final num cost;
  @override
  @JsonKey()
  final int recurringIntervalDays;

  @override
  String toString() {
    return 'MaintenanceAlert(id: $id, itemId: $itemId, itemName: $itemName, name: $name, scheduledDate: $scheduledDate, completedDate: $completedDate, description: $description, cost: $cost, recurringIntervalDays: $recurringIntervalDays)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$MaintenanceAlertImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.itemId, itemId) || other.itemId == itemId) &&
            (identical(other.itemName, itemName) ||
                other.itemName == itemName) &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.scheduledDate, scheduledDate) ||
                other.scheduledDate == scheduledDate) &&
            (identical(other.completedDate, completedDate) ||
                other.completedDate == completedDate) &&
            (identical(other.description, description) ||
                other.description == description) &&
            (identical(other.cost, cost) || other.cost == cost) &&
            (identical(other.recurringIntervalDays, recurringIntervalDays) ||
                other.recurringIntervalDays == recurringIntervalDays));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    id,
    itemId,
    itemName,
    name,
    scheduledDate,
    completedDate,
    description,
    cost,
    recurringIntervalDays,
  );

  /// Create a copy of MaintenanceAlert
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$MaintenanceAlertImplCopyWith<_$MaintenanceAlertImpl> get copyWith =>
      __$$MaintenanceAlertImplCopyWithImpl<_$MaintenanceAlertImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$MaintenanceAlertImplToJson(this);
  }
}

abstract class _MaintenanceAlert implements MaintenanceAlert {
  const factory _MaintenanceAlert({
    required final String id,
    required final String itemId,
    required final String itemName,
    required final String name,
    @JsonKey(
      fromJson: _nullableDateTimeFromJson,
      toJson: _nullableDateTimeToJson,
    )
    required final DateTime? scheduledDate,
    @JsonKey(
      fromJson: _nullableDateTimeFromJson,
      toJson: _nullableDateTimeToJson,
    )
    final DateTime? completedDate,
    final String? description,
    @JsonKey(fromJson: _numFromJson) final num cost,
    final int recurringIntervalDays,
  }) = _$MaintenanceAlertImpl;

  factory _MaintenanceAlert.fromJson(Map<String, dynamic> json) =
      _$MaintenanceAlertImpl.fromJson;

  @override
  String get id;
  @override
  String get itemId;
  @override
  String get itemName;
  @override
  String get name;
  @override
  @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: _nullableDateTimeToJson)
  DateTime? get scheduledDate;
  @override
  @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: _nullableDateTimeToJson)
  DateTime? get completedDate;
  @override
  String? get description;
  @override
  @JsonKey(fromJson: _numFromJson)
  num get cost;
  @override
  int get recurringIntervalDays;

  /// Create a copy of MaintenanceAlert
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$MaintenanceAlertImplCopyWith<_$MaintenanceAlertImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
