// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'printing_models.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
  'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models',
);

FilamentCreate _$FilamentCreateFromJson(Map<String, dynamic> json) {
  return _FilamentCreate.fromJson(json);
}

/// @nodoc
mixin _$FilamentCreate {
  String get name => throw _privateConstructorUsedError;
  String get material => throw _privateConstructorUsedError;
  String? get manufacturerId => throw _privateConstructorUsedError;
  String get colorName => throw _privateConstructorUsedError;
  List<String> get colors => throw _privateConstructorUsedError;
  double? get diameter => throw _privateConstructorUsedError;
  int? get printTempMin => throw _privateConstructorUsedError;
  int? get printTempMax => throw _privateConstructorUsedError;
  int? get bedTempMin => throw _privateConstructorUsedError;
  int? get bedTempMax => throw _privateConstructorUsedError;
  @JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson)
  double get density => throw _privateConstructorUsedError;
  String get type => throw _privateConstructorUsedError;
  int? get wavelength => throw _privateConstructorUsedError;
  double? get exposureTime => throw _privateConstructorUsedError;
  double? get bottomExposureTime => throw _privateConstructorUsedError;
  double? get viscosity => throw _privateConstructorUsedError;
  double? get price => throw _privateConstructorUsedError;
  double? get netWeight => throw _privateConstructorUsedError;
  double? get spoolWeight => throw _privateConstructorUsedError;
  String? get articleNumber => throw _privateConstructorUsedError;
  String get comment => throw _privateConstructorUsedError;
  Map<String, dynamic> get extraFields => throw _privateConstructorUsedError;
  @JsonKey(unknownEnumValue: JsonKey.nullForUndefinedEnumValue)
  MultiColorDirection? get multiColorDirection =>
      throw _privateConstructorUsedError;
  @JsonKey(unknownEnumValue: JsonKey.nullForUndefinedEnumValue)
  Finish? get finish => throw _privateConstructorUsedError;
  @JsonKey(unknownEnumValue: JsonKey.nullForUndefinedEnumValue)
  Pattern? get pattern => throw _privateConstructorUsedError;
  bool? get translucent => throw _privateConstructorUsedError;
  bool? get glow => throw _privateConstructorUsedError;
  String? get externalId => throw _privateConstructorUsedError;

  /// Serializes this FilamentCreate to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of FilamentCreate
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $FilamentCreateCopyWith<FilamentCreate> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $FilamentCreateCopyWith<$Res> {
  factory $FilamentCreateCopyWith(
    FilamentCreate value,
    $Res Function(FilamentCreate) then,
  ) = _$FilamentCreateCopyWithImpl<$Res, FilamentCreate>;
  @useResult
  $Res call({
    String name,
    String material,
    String? manufacturerId,
    String colorName,
    List<String> colors,
    double? diameter,
    int? printTempMin,
    int? printTempMax,
    int? bedTempMin,
    int? bedTempMax,
    @JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson) double density,
    String type,
    int? wavelength,
    double? exposureTime,
    double? bottomExposureTime,
    double? viscosity,
    double? price,
    double? netWeight,
    double? spoolWeight,
    String? articleNumber,
    String comment,
    Map<String, dynamic> extraFields,
    @JsonKey(unknownEnumValue: JsonKey.nullForUndefinedEnumValue)
    MultiColorDirection? multiColorDirection,
    @JsonKey(unknownEnumValue: JsonKey.nullForUndefinedEnumValue)
    Finish? finish,
    @JsonKey(unknownEnumValue: JsonKey.nullForUndefinedEnumValue)
    Pattern? pattern,
    bool? translucent,
    bool? glow,
    String? externalId,
  });
}

/// @nodoc
class _$FilamentCreateCopyWithImpl<$Res, $Val extends FilamentCreate>
    implements $FilamentCreateCopyWith<$Res> {
  _$FilamentCreateCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of FilamentCreate
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? name = null,
    Object? material = null,
    Object? manufacturerId = freezed,
    Object? colorName = null,
    Object? colors = null,
    Object? diameter = freezed,
    Object? printTempMin = freezed,
    Object? printTempMax = freezed,
    Object? bedTempMin = freezed,
    Object? bedTempMax = freezed,
    Object? density = null,
    Object? type = null,
    Object? wavelength = freezed,
    Object? exposureTime = freezed,
    Object? bottomExposureTime = freezed,
    Object? viscosity = freezed,
    Object? price = freezed,
    Object? netWeight = freezed,
    Object? spoolWeight = freezed,
    Object? articleNumber = freezed,
    Object? comment = null,
    Object? extraFields = null,
    Object? multiColorDirection = freezed,
    Object? finish = freezed,
    Object? pattern = freezed,
    Object? translucent = freezed,
    Object? glow = freezed,
    Object? externalId = freezed,
  }) {
    return _then(
      _value.copyWith(
            name: null == name
                ? _value.name
                : name // ignore: cast_nullable_to_non_nullable
                      as String,
            material: null == material
                ? _value.material
                : material // ignore: cast_nullable_to_non_nullable
                      as String,
            manufacturerId: freezed == manufacturerId
                ? _value.manufacturerId
                : manufacturerId // ignore: cast_nullable_to_non_nullable
                      as String?,
            colorName: null == colorName
                ? _value.colorName
                : colorName // ignore: cast_nullable_to_non_nullable
                      as String,
            colors: null == colors
                ? _value.colors
                : colors // ignore: cast_nullable_to_non_nullable
                      as List<String>,
            diameter: freezed == diameter
                ? _value.diameter
                : diameter // ignore: cast_nullable_to_non_nullable
                      as double?,
            printTempMin: freezed == printTempMin
                ? _value.printTempMin
                : printTempMin // ignore: cast_nullable_to_non_nullable
                      as int?,
            printTempMax: freezed == printTempMax
                ? _value.printTempMax
                : printTempMax // ignore: cast_nullable_to_non_nullable
                      as int?,
            bedTempMin: freezed == bedTempMin
                ? _value.bedTempMin
                : bedTempMin // ignore: cast_nullable_to_non_nullable
                      as int?,
            bedTempMax: freezed == bedTempMax
                ? _value.bedTempMax
                : bedTempMax // ignore: cast_nullable_to_non_nullable
                      as int?,
            density: null == density
                ? _value.density
                : density // ignore: cast_nullable_to_non_nullable
                      as double,
            type: null == type
                ? _value.type
                : type // ignore: cast_nullable_to_non_nullable
                      as String,
            wavelength: freezed == wavelength
                ? _value.wavelength
                : wavelength // ignore: cast_nullable_to_non_nullable
                      as int?,
            exposureTime: freezed == exposureTime
                ? _value.exposureTime
                : exposureTime // ignore: cast_nullable_to_non_nullable
                      as double?,
            bottomExposureTime: freezed == bottomExposureTime
                ? _value.bottomExposureTime
                : bottomExposureTime // ignore: cast_nullable_to_non_nullable
                      as double?,
            viscosity: freezed == viscosity
                ? _value.viscosity
                : viscosity // ignore: cast_nullable_to_non_nullable
                      as double?,
            price: freezed == price
                ? _value.price
                : price // ignore: cast_nullable_to_non_nullable
                      as double?,
            netWeight: freezed == netWeight
                ? _value.netWeight
                : netWeight // ignore: cast_nullable_to_non_nullable
                      as double?,
            spoolWeight: freezed == spoolWeight
                ? _value.spoolWeight
                : spoolWeight // ignore: cast_nullable_to_non_nullable
                      as double?,
            articleNumber: freezed == articleNumber
                ? _value.articleNumber
                : articleNumber // ignore: cast_nullable_to_non_nullable
                      as String?,
            comment: null == comment
                ? _value.comment
                : comment // ignore: cast_nullable_to_non_nullable
                      as String,
            extraFields: null == extraFields
                ? _value.extraFields
                : extraFields // ignore: cast_nullable_to_non_nullable
                      as Map<String, dynamic>,
            multiColorDirection: freezed == multiColorDirection
                ? _value.multiColorDirection
                : multiColorDirection // ignore: cast_nullable_to_non_nullable
                      as MultiColorDirection?,
            finish: freezed == finish
                ? _value.finish
                : finish // ignore: cast_nullable_to_non_nullable
                      as Finish?,
            pattern: freezed == pattern
                ? _value.pattern
                : pattern // ignore: cast_nullable_to_non_nullable
                      as Pattern?,
            translucent: freezed == translucent
                ? _value.translucent
                : translucent // ignore: cast_nullable_to_non_nullable
                      as bool?,
            glow: freezed == glow
                ? _value.glow
                : glow // ignore: cast_nullable_to_non_nullable
                      as bool?,
            externalId: freezed == externalId
                ? _value.externalId
                : externalId // ignore: cast_nullable_to_non_nullable
                      as String?,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$FilamentCreateImplCopyWith<$Res>
    implements $FilamentCreateCopyWith<$Res> {
  factory _$$FilamentCreateImplCopyWith(
    _$FilamentCreateImpl value,
    $Res Function(_$FilamentCreateImpl) then,
  ) = __$$FilamentCreateImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    String name,
    String material,
    String? manufacturerId,
    String colorName,
    List<String> colors,
    double? diameter,
    int? printTempMin,
    int? printTempMax,
    int? bedTempMin,
    int? bedTempMax,
    @JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson) double density,
    String type,
    int? wavelength,
    double? exposureTime,
    double? bottomExposureTime,
    double? viscosity,
    double? price,
    double? netWeight,
    double? spoolWeight,
    String? articleNumber,
    String comment,
    Map<String, dynamic> extraFields,
    @JsonKey(unknownEnumValue: JsonKey.nullForUndefinedEnumValue)
    MultiColorDirection? multiColorDirection,
    @JsonKey(unknownEnumValue: JsonKey.nullForUndefinedEnumValue)
    Finish? finish,
    @JsonKey(unknownEnumValue: JsonKey.nullForUndefinedEnumValue)
    Pattern? pattern,
    bool? translucent,
    bool? glow,
    String? externalId,
  });
}

/// @nodoc
class __$$FilamentCreateImplCopyWithImpl<$Res>
    extends _$FilamentCreateCopyWithImpl<$Res, _$FilamentCreateImpl>
    implements _$$FilamentCreateImplCopyWith<$Res> {
  __$$FilamentCreateImplCopyWithImpl(
    _$FilamentCreateImpl _value,
    $Res Function(_$FilamentCreateImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of FilamentCreate
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? name = null,
    Object? material = null,
    Object? manufacturerId = freezed,
    Object? colorName = null,
    Object? colors = null,
    Object? diameter = freezed,
    Object? printTempMin = freezed,
    Object? printTempMax = freezed,
    Object? bedTempMin = freezed,
    Object? bedTempMax = freezed,
    Object? density = null,
    Object? type = null,
    Object? wavelength = freezed,
    Object? exposureTime = freezed,
    Object? bottomExposureTime = freezed,
    Object? viscosity = freezed,
    Object? price = freezed,
    Object? netWeight = freezed,
    Object? spoolWeight = freezed,
    Object? articleNumber = freezed,
    Object? comment = null,
    Object? extraFields = null,
    Object? multiColorDirection = freezed,
    Object? finish = freezed,
    Object? pattern = freezed,
    Object? translucent = freezed,
    Object? glow = freezed,
    Object? externalId = freezed,
  }) {
    return _then(
      _$FilamentCreateImpl(
        name: null == name
            ? _value.name
            : name // ignore: cast_nullable_to_non_nullable
                  as String,
        material: null == material
            ? _value.material
            : material // ignore: cast_nullable_to_non_nullable
                  as String,
        manufacturerId: freezed == manufacturerId
            ? _value.manufacturerId
            : manufacturerId // ignore: cast_nullable_to_non_nullable
                  as String?,
        colorName: null == colorName
            ? _value.colorName
            : colorName // ignore: cast_nullable_to_non_nullable
                  as String,
        colors: null == colors
            ? _value._colors
            : colors // ignore: cast_nullable_to_non_nullable
                  as List<String>,
        diameter: freezed == diameter
            ? _value.diameter
            : diameter // ignore: cast_nullable_to_non_nullable
                  as double?,
        printTempMin: freezed == printTempMin
            ? _value.printTempMin
            : printTempMin // ignore: cast_nullable_to_non_nullable
                  as int?,
        printTempMax: freezed == printTempMax
            ? _value.printTempMax
            : printTempMax // ignore: cast_nullable_to_non_nullable
                  as int?,
        bedTempMin: freezed == bedTempMin
            ? _value.bedTempMin
            : bedTempMin // ignore: cast_nullable_to_non_nullable
                  as int?,
        bedTempMax: freezed == bedTempMax
            ? _value.bedTempMax
            : bedTempMax // ignore: cast_nullable_to_non_nullable
                  as int?,
        density: null == density
            ? _value.density
            : density // ignore: cast_nullable_to_non_nullable
                  as double,
        type: null == type
            ? _value.type
            : type // ignore: cast_nullable_to_non_nullable
                  as String,
        wavelength: freezed == wavelength
            ? _value.wavelength
            : wavelength // ignore: cast_nullable_to_non_nullable
                  as int?,
        exposureTime: freezed == exposureTime
            ? _value.exposureTime
            : exposureTime // ignore: cast_nullable_to_non_nullable
                  as double?,
        bottomExposureTime: freezed == bottomExposureTime
            ? _value.bottomExposureTime
            : bottomExposureTime // ignore: cast_nullable_to_non_nullable
                  as double?,
        viscosity: freezed == viscosity
            ? _value.viscosity
            : viscosity // ignore: cast_nullable_to_non_nullable
                  as double?,
        price: freezed == price
            ? _value.price
            : price // ignore: cast_nullable_to_non_nullable
                  as double?,
        netWeight: freezed == netWeight
            ? _value.netWeight
            : netWeight // ignore: cast_nullable_to_non_nullable
                  as double?,
        spoolWeight: freezed == spoolWeight
            ? _value.spoolWeight
            : spoolWeight // ignore: cast_nullable_to_non_nullable
                  as double?,
        articleNumber: freezed == articleNumber
            ? _value.articleNumber
            : articleNumber // ignore: cast_nullable_to_non_nullable
                  as String?,
        comment: null == comment
            ? _value.comment
            : comment // ignore: cast_nullable_to_non_nullable
                  as String,
        extraFields: null == extraFields
            ? _value._extraFields
            : extraFields // ignore: cast_nullable_to_non_nullable
                  as Map<String, dynamic>,
        multiColorDirection: freezed == multiColorDirection
            ? _value.multiColorDirection
            : multiColorDirection // ignore: cast_nullable_to_non_nullable
                  as MultiColorDirection?,
        finish: freezed == finish
            ? _value.finish
            : finish // ignore: cast_nullable_to_non_nullable
                  as Finish?,
        pattern: freezed == pattern
            ? _value.pattern
            : pattern // ignore: cast_nullable_to_non_nullable
                  as Pattern?,
        translucent: freezed == translucent
            ? _value.translucent
            : translucent // ignore: cast_nullable_to_non_nullable
                  as bool?,
        glow: freezed == glow
            ? _value.glow
            : glow // ignore: cast_nullable_to_non_nullable
                  as bool?,
        externalId: freezed == externalId
            ? _value.externalId
            : externalId // ignore: cast_nullable_to_non_nullable
                  as String?,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$FilamentCreateImpl implements _FilamentCreate {
  const _$FilamentCreateImpl({
    required this.name,
    required this.material,
    this.manufacturerId,
    this.colorName = '',
    final List<String> colors = const <String>[],
    this.diameter,
    this.printTempMin,
    this.printTempMax,
    this.bedTempMin,
    this.bedTempMax,
    @JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson)
    this.density = 1.24,
    this.type = 'filament',
    this.wavelength,
    this.exposureTime,
    this.bottomExposureTime,
    this.viscosity,
    this.price,
    this.netWeight,
    this.spoolWeight,
    this.articleNumber,
    this.comment = '',
    final Map<String, dynamic> extraFields = const <String, dynamic>{},
    @JsonKey(unknownEnumValue: JsonKey.nullForUndefinedEnumValue)
    this.multiColorDirection,
    @JsonKey(unknownEnumValue: JsonKey.nullForUndefinedEnumValue) this.finish,
    @JsonKey(unknownEnumValue: JsonKey.nullForUndefinedEnumValue) this.pattern,
    this.translucent,
    this.glow,
    this.externalId,
  }) : _colors = colors,
       _extraFields = extraFields;

  factory _$FilamentCreateImpl.fromJson(Map<String, dynamic> json) =>
      _$$FilamentCreateImplFromJson(json);

  @override
  final String name;
  @override
  final String material;
  @override
  final String? manufacturerId;
  @override
  @JsonKey()
  final String colorName;
  final List<String> _colors;
  @override
  @JsonKey()
  List<String> get colors {
    if (_colors is EqualUnmodifiableListView) return _colors;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_colors);
  }

  @override
  final double? diameter;
  @override
  final int? printTempMin;
  @override
  final int? printTempMax;
  @override
  final int? bedTempMin;
  @override
  final int? bedTempMax;
  @override
  @JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson)
  final double density;
  @override
  @JsonKey()
  final String type;
  @override
  final int? wavelength;
  @override
  final double? exposureTime;
  @override
  final double? bottomExposureTime;
  @override
  final double? viscosity;
  @override
  final double? price;
  @override
  final double? netWeight;
  @override
  final double? spoolWeight;
  @override
  final String? articleNumber;
  @override
  @JsonKey()
  final String comment;
  final Map<String, dynamic> _extraFields;
  @override
  @JsonKey()
  Map<String, dynamic> get extraFields {
    if (_extraFields is EqualUnmodifiableMapView) return _extraFields;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableMapView(_extraFields);
  }

  @override
  @JsonKey(unknownEnumValue: JsonKey.nullForUndefinedEnumValue)
  final MultiColorDirection? multiColorDirection;
  @override
  @JsonKey(unknownEnumValue: JsonKey.nullForUndefinedEnumValue)
  final Finish? finish;
  @override
  @JsonKey(unknownEnumValue: JsonKey.nullForUndefinedEnumValue)
  final Pattern? pattern;
  @override
  final bool? translucent;
  @override
  final bool? glow;
  @override
  final String? externalId;

  @override
  String toString() {
    return 'FilamentCreate(name: $name, material: $material, manufacturerId: $manufacturerId, colorName: $colorName, colors: $colors, diameter: $diameter, printTempMin: $printTempMin, printTempMax: $printTempMax, bedTempMin: $bedTempMin, bedTempMax: $bedTempMax, density: $density, type: $type, wavelength: $wavelength, exposureTime: $exposureTime, bottomExposureTime: $bottomExposureTime, viscosity: $viscosity, price: $price, netWeight: $netWeight, spoolWeight: $spoolWeight, articleNumber: $articleNumber, comment: $comment, extraFields: $extraFields, multiColorDirection: $multiColorDirection, finish: $finish, pattern: $pattern, translucent: $translucent, glow: $glow, externalId: $externalId)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$FilamentCreateImpl &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.material, material) ||
                other.material == material) &&
            (identical(other.manufacturerId, manufacturerId) ||
                other.manufacturerId == manufacturerId) &&
            (identical(other.colorName, colorName) ||
                other.colorName == colorName) &&
            const DeepCollectionEquality().equals(other._colors, _colors) &&
            (identical(other.diameter, diameter) ||
                other.diameter == diameter) &&
            (identical(other.printTempMin, printTempMin) ||
                other.printTempMin == printTempMin) &&
            (identical(other.printTempMax, printTempMax) ||
                other.printTempMax == printTempMax) &&
            (identical(other.bedTempMin, bedTempMin) ||
                other.bedTempMin == bedTempMin) &&
            (identical(other.bedTempMax, bedTempMax) ||
                other.bedTempMax == bedTempMax) &&
            (identical(other.density, density) || other.density == density) &&
            (identical(other.type, type) || other.type == type) &&
            (identical(other.wavelength, wavelength) ||
                other.wavelength == wavelength) &&
            (identical(other.exposureTime, exposureTime) ||
                other.exposureTime == exposureTime) &&
            (identical(other.bottomExposureTime, bottomExposureTime) ||
                other.bottomExposureTime == bottomExposureTime) &&
            (identical(other.viscosity, viscosity) ||
                other.viscosity == viscosity) &&
            (identical(other.price, price) || other.price == price) &&
            (identical(other.netWeight, netWeight) ||
                other.netWeight == netWeight) &&
            (identical(other.spoolWeight, spoolWeight) ||
                other.spoolWeight == spoolWeight) &&
            (identical(other.articleNumber, articleNumber) ||
                other.articleNumber == articleNumber) &&
            (identical(other.comment, comment) || other.comment == comment) &&
            const DeepCollectionEquality().equals(
              other._extraFields,
              _extraFields,
            ) &&
            (identical(other.multiColorDirection, multiColorDirection) ||
                other.multiColorDirection == multiColorDirection) &&
            (identical(other.finish, finish) || other.finish == finish) &&
            (identical(other.pattern, pattern) || other.pattern == pattern) &&
            (identical(other.translucent, translucent) ||
                other.translucent == translucent) &&
            (identical(other.glow, glow) || other.glow == glow) &&
            (identical(other.externalId, externalId) ||
                other.externalId == externalId));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hashAll([
    runtimeType,
    name,
    material,
    manufacturerId,
    colorName,
    const DeepCollectionEquality().hash(_colors),
    diameter,
    printTempMin,
    printTempMax,
    bedTempMin,
    bedTempMax,
    density,
    type,
    wavelength,
    exposureTime,
    bottomExposureTime,
    viscosity,
    price,
    netWeight,
    spoolWeight,
    articleNumber,
    comment,
    const DeepCollectionEquality().hash(_extraFields),
    multiColorDirection,
    finish,
    pattern,
    translucent,
    glow,
    externalId,
  ]);

  /// Create a copy of FilamentCreate
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$FilamentCreateImplCopyWith<_$FilamentCreateImpl> get copyWith =>
      __$$FilamentCreateImplCopyWithImpl<_$FilamentCreateImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$FilamentCreateImplToJson(this);
  }
}

abstract class _FilamentCreate implements FilamentCreate {
  const factory _FilamentCreate({
    required final String name,
    required final String material,
    final String? manufacturerId,
    final String colorName,
    final List<String> colors,
    final double? diameter,
    final int? printTempMin,
    final int? printTempMax,
    final int? bedTempMin,
    final int? bedTempMax,
    @JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson)
    final double density,
    final String type,
    final int? wavelength,
    final double? exposureTime,
    final double? bottomExposureTime,
    final double? viscosity,
    final double? price,
    final double? netWeight,
    final double? spoolWeight,
    final String? articleNumber,
    final String comment,
    final Map<String, dynamic> extraFields,
    @JsonKey(unknownEnumValue: JsonKey.nullForUndefinedEnumValue)
    final MultiColorDirection? multiColorDirection,
    @JsonKey(unknownEnumValue: JsonKey.nullForUndefinedEnumValue)
    final Finish? finish,
    @JsonKey(unknownEnumValue: JsonKey.nullForUndefinedEnumValue)
    final Pattern? pattern,
    final bool? translucent,
    final bool? glow,
    final String? externalId,
  }) = _$FilamentCreateImpl;

  factory _FilamentCreate.fromJson(Map<String, dynamic> json) =
      _$FilamentCreateImpl.fromJson;

  @override
  String get name;
  @override
  String get material;
  @override
  String? get manufacturerId;
  @override
  String get colorName;
  @override
  List<String> get colors;
  @override
  double? get diameter;
  @override
  int? get printTempMin;
  @override
  int? get printTempMax;
  @override
  int? get bedTempMin;
  @override
  int? get bedTempMax;
  @override
  @JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson)
  double get density;
  @override
  String get type;
  @override
  int? get wavelength;
  @override
  double? get exposureTime;
  @override
  double? get bottomExposureTime;
  @override
  double? get viscosity;
  @override
  double? get price;
  @override
  double? get netWeight;
  @override
  double? get spoolWeight;
  @override
  String? get articleNumber;
  @override
  String get comment;
  @override
  Map<String, dynamic> get extraFields;
  @override
  @JsonKey(unknownEnumValue: JsonKey.nullForUndefinedEnumValue)
  MultiColorDirection? get multiColorDirection;
  @override
  @JsonKey(unknownEnumValue: JsonKey.nullForUndefinedEnumValue)
  Finish? get finish;
  @override
  @JsonKey(unknownEnumValue: JsonKey.nullForUndefinedEnumValue)
  Pattern? get pattern;
  @override
  bool? get translucent;
  @override
  bool? get glow;
  @override
  String? get externalId;

  /// Create a copy of FilamentCreate
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$FilamentCreateImplCopyWith<_$FilamentCreateImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

FilamentUpdate _$FilamentUpdateFromJson(Map<String, dynamic> json) {
  return _FilamentUpdate.fromJson(json);
}

/// @nodoc
mixin _$FilamentUpdate {
  String get name => throw _privateConstructorUsedError;
  String get material => throw _privateConstructorUsedError;
  String? get manufacturerId => throw _privateConstructorUsedError;
  String get colorName => throw _privateConstructorUsedError;
  List<String> get colors => throw _privateConstructorUsedError;
  double? get diameter => throw _privateConstructorUsedError;
  int? get printTempMin => throw _privateConstructorUsedError;
  int? get printTempMax => throw _privateConstructorUsedError;
  int? get bedTempMin => throw _privateConstructorUsedError;
  int? get bedTempMax => throw _privateConstructorUsedError;
  @JsonKey(fromJson: _nullableDoubleFromJson, toJson: _nullableDoubleToJson)
  double? get density => throw _privateConstructorUsedError;
  String get type => throw _privateConstructorUsedError;
  int? get wavelength => throw _privateConstructorUsedError;
  double? get exposureTime => throw _privateConstructorUsedError;
  double? get bottomExposureTime => throw _privateConstructorUsedError;
  double? get viscosity => throw _privateConstructorUsedError;
  double? get price => throw _privateConstructorUsedError;
  double? get netWeight => throw _privateConstructorUsedError;
  double? get spoolWeight => throw _privateConstructorUsedError;
  String? get articleNumber => throw _privateConstructorUsedError;
  String get comment => throw _privateConstructorUsedError;
  Map<String, dynamic> get extraFields => throw _privateConstructorUsedError;
  @JsonKey(unknownEnumValue: JsonKey.nullForUndefinedEnumValue)
  MultiColorDirection? get multiColorDirection =>
      throw _privateConstructorUsedError;
  @JsonKey(unknownEnumValue: JsonKey.nullForUndefinedEnumValue)
  Finish? get finish => throw _privateConstructorUsedError;
  @JsonKey(unknownEnumValue: JsonKey.nullForUndefinedEnumValue)
  Pattern? get pattern => throw _privateConstructorUsedError;
  bool? get translucent => throw _privateConstructorUsedError;
  bool? get glow => throw _privateConstructorUsedError;
  String? get externalId => throw _privateConstructorUsedError;

  /// Serializes this FilamentUpdate to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of FilamentUpdate
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $FilamentUpdateCopyWith<FilamentUpdate> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $FilamentUpdateCopyWith<$Res> {
  factory $FilamentUpdateCopyWith(
    FilamentUpdate value,
    $Res Function(FilamentUpdate) then,
  ) = _$FilamentUpdateCopyWithImpl<$Res, FilamentUpdate>;
  @useResult
  $Res call({
    String name,
    String material,
    String? manufacturerId,
    String colorName,
    List<String> colors,
    double? diameter,
    int? printTempMin,
    int? printTempMax,
    int? bedTempMin,
    int? bedTempMax,
    @JsonKey(fromJson: _nullableDoubleFromJson, toJson: _nullableDoubleToJson)
    double? density,
    String type,
    int? wavelength,
    double? exposureTime,
    double? bottomExposureTime,
    double? viscosity,
    double? price,
    double? netWeight,
    double? spoolWeight,
    String? articleNumber,
    String comment,
    Map<String, dynamic> extraFields,
    @JsonKey(unknownEnumValue: JsonKey.nullForUndefinedEnumValue)
    MultiColorDirection? multiColorDirection,
    @JsonKey(unknownEnumValue: JsonKey.nullForUndefinedEnumValue)
    Finish? finish,
    @JsonKey(unknownEnumValue: JsonKey.nullForUndefinedEnumValue)
    Pattern? pattern,
    bool? translucent,
    bool? glow,
    String? externalId,
  });
}

/// @nodoc
class _$FilamentUpdateCopyWithImpl<$Res, $Val extends FilamentUpdate>
    implements $FilamentUpdateCopyWith<$Res> {
  _$FilamentUpdateCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of FilamentUpdate
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? name = null,
    Object? material = null,
    Object? manufacturerId = freezed,
    Object? colorName = null,
    Object? colors = null,
    Object? diameter = freezed,
    Object? printTempMin = freezed,
    Object? printTempMax = freezed,
    Object? bedTempMin = freezed,
    Object? bedTempMax = freezed,
    Object? density = freezed,
    Object? type = null,
    Object? wavelength = freezed,
    Object? exposureTime = freezed,
    Object? bottomExposureTime = freezed,
    Object? viscosity = freezed,
    Object? price = freezed,
    Object? netWeight = freezed,
    Object? spoolWeight = freezed,
    Object? articleNumber = freezed,
    Object? comment = null,
    Object? extraFields = null,
    Object? multiColorDirection = freezed,
    Object? finish = freezed,
    Object? pattern = freezed,
    Object? translucent = freezed,
    Object? glow = freezed,
    Object? externalId = freezed,
  }) {
    return _then(
      _value.copyWith(
            name: null == name
                ? _value.name
                : name // ignore: cast_nullable_to_non_nullable
                      as String,
            material: null == material
                ? _value.material
                : material // ignore: cast_nullable_to_non_nullable
                      as String,
            manufacturerId: freezed == manufacturerId
                ? _value.manufacturerId
                : manufacturerId // ignore: cast_nullable_to_non_nullable
                      as String?,
            colorName: null == colorName
                ? _value.colorName
                : colorName // ignore: cast_nullable_to_non_nullable
                      as String,
            colors: null == colors
                ? _value.colors
                : colors // ignore: cast_nullable_to_non_nullable
                      as List<String>,
            diameter: freezed == diameter
                ? _value.diameter
                : diameter // ignore: cast_nullable_to_non_nullable
                      as double?,
            printTempMin: freezed == printTempMin
                ? _value.printTempMin
                : printTempMin // ignore: cast_nullable_to_non_nullable
                      as int?,
            printTempMax: freezed == printTempMax
                ? _value.printTempMax
                : printTempMax // ignore: cast_nullable_to_non_nullable
                      as int?,
            bedTempMin: freezed == bedTempMin
                ? _value.bedTempMin
                : bedTempMin // ignore: cast_nullable_to_non_nullable
                      as int?,
            bedTempMax: freezed == bedTempMax
                ? _value.bedTempMax
                : bedTempMax // ignore: cast_nullable_to_non_nullable
                      as int?,
            density: freezed == density
                ? _value.density
                : density // ignore: cast_nullable_to_non_nullable
                      as double?,
            type: null == type
                ? _value.type
                : type // ignore: cast_nullable_to_non_nullable
                      as String,
            wavelength: freezed == wavelength
                ? _value.wavelength
                : wavelength // ignore: cast_nullable_to_non_nullable
                      as int?,
            exposureTime: freezed == exposureTime
                ? _value.exposureTime
                : exposureTime // ignore: cast_nullable_to_non_nullable
                      as double?,
            bottomExposureTime: freezed == bottomExposureTime
                ? _value.bottomExposureTime
                : bottomExposureTime // ignore: cast_nullable_to_non_nullable
                      as double?,
            viscosity: freezed == viscosity
                ? _value.viscosity
                : viscosity // ignore: cast_nullable_to_non_nullable
                      as double?,
            price: freezed == price
                ? _value.price
                : price // ignore: cast_nullable_to_non_nullable
                      as double?,
            netWeight: freezed == netWeight
                ? _value.netWeight
                : netWeight // ignore: cast_nullable_to_non_nullable
                      as double?,
            spoolWeight: freezed == spoolWeight
                ? _value.spoolWeight
                : spoolWeight // ignore: cast_nullable_to_non_nullable
                      as double?,
            articleNumber: freezed == articleNumber
                ? _value.articleNumber
                : articleNumber // ignore: cast_nullable_to_non_nullable
                      as String?,
            comment: null == comment
                ? _value.comment
                : comment // ignore: cast_nullable_to_non_nullable
                      as String,
            extraFields: null == extraFields
                ? _value.extraFields
                : extraFields // ignore: cast_nullable_to_non_nullable
                      as Map<String, dynamic>,
            multiColorDirection: freezed == multiColorDirection
                ? _value.multiColorDirection
                : multiColorDirection // ignore: cast_nullable_to_non_nullable
                      as MultiColorDirection?,
            finish: freezed == finish
                ? _value.finish
                : finish // ignore: cast_nullable_to_non_nullable
                      as Finish?,
            pattern: freezed == pattern
                ? _value.pattern
                : pattern // ignore: cast_nullable_to_non_nullable
                      as Pattern?,
            translucent: freezed == translucent
                ? _value.translucent
                : translucent // ignore: cast_nullable_to_non_nullable
                      as bool?,
            glow: freezed == glow
                ? _value.glow
                : glow // ignore: cast_nullable_to_non_nullable
                      as bool?,
            externalId: freezed == externalId
                ? _value.externalId
                : externalId // ignore: cast_nullable_to_non_nullable
                      as String?,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$FilamentUpdateImplCopyWith<$Res>
    implements $FilamentUpdateCopyWith<$Res> {
  factory _$$FilamentUpdateImplCopyWith(
    _$FilamentUpdateImpl value,
    $Res Function(_$FilamentUpdateImpl) then,
  ) = __$$FilamentUpdateImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    String name,
    String material,
    String? manufacturerId,
    String colorName,
    List<String> colors,
    double? diameter,
    int? printTempMin,
    int? printTempMax,
    int? bedTempMin,
    int? bedTempMax,
    @JsonKey(fromJson: _nullableDoubleFromJson, toJson: _nullableDoubleToJson)
    double? density,
    String type,
    int? wavelength,
    double? exposureTime,
    double? bottomExposureTime,
    double? viscosity,
    double? price,
    double? netWeight,
    double? spoolWeight,
    String? articleNumber,
    String comment,
    Map<String, dynamic> extraFields,
    @JsonKey(unknownEnumValue: JsonKey.nullForUndefinedEnumValue)
    MultiColorDirection? multiColorDirection,
    @JsonKey(unknownEnumValue: JsonKey.nullForUndefinedEnumValue)
    Finish? finish,
    @JsonKey(unknownEnumValue: JsonKey.nullForUndefinedEnumValue)
    Pattern? pattern,
    bool? translucent,
    bool? glow,
    String? externalId,
  });
}

/// @nodoc
class __$$FilamentUpdateImplCopyWithImpl<$Res>
    extends _$FilamentUpdateCopyWithImpl<$Res, _$FilamentUpdateImpl>
    implements _$$FilamentUpdateImplCopyWith<$Res> {
  __$$FilamentUpdateImplCopyWithImpl(
    _$FilamentUpdateImpl _value,
    $Res Function(_$FilamentUpdateImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of FilamentUpdate
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? name = null,
    Object? material = null,
    Object? manufacturerId = freezed,
    Object? colorName = null,
    Object? colors = null,
    Object? diameter = freezed,
    Object? printTempMin = freezed,
    Object? printTempMax = freezed,
    Object? bedTempMin = freezed,
    Object? bedTempMax = freezed,
    Object? density = freezed,
    Object? type = null,
    Object? wavelength = freezed,
    Object? exposureTime = freezed,
    Object? bottomExposureTime = freezed,
    Object? viscosity = freezed,
    Object? price = freezed,
    Object? netWeight = freezed,
    Object? spoolWeight = freezed,
    Object? articleNumber = freezed,
    Object? comment = null,
    Object? extraFields = null,
    Object? multiColorDirection = freezed,
    Object? finish = freezed,
    Object? pattern = freezed,
    Object? translucent = freezed,
    Object? glow = freezed,
    Object? externalId = freezed,
  }) {
    return _then(
      _$FilamentUpdateImpl(
        name: null == name
            ? _value.name
            : name // ignore: cast_nullable_to_non_nullable
                  as String,
        material: null == material
            ? _value.material
            : material // ignore: cast_nullable_to_non_nullable
                  as String,
        manufacturerId: freezed == manufacturerId
            ? _value.manufacturerId
            : manufacturerId // ignore: cast_nullable_to_non_nullable
                  as String?,
        colorName: null == colorName
            ? _value.colorName
            : colorName // ignore: cast_nullable_to_non_nullable
                  as String,
        colors: null == colors
            ? _value._colors
            : colors // ignore: cast_nullable_to_non_nullable
                  as List<String>,
        diameter: freezed == diameter
            ? _value.diameter
            : diameter // ignore: cast_nullable_to_non_nullable
                  as double?,
        printTempMin: freezed == printTempMin
            ? _value.printTempMin
            : printTempMin // ignore: cast_nullable_to_non_nullable
                  as int?,
        printTempMax: freezed == printTempMax
            ? _value.printTempMax
            : printTempMax // ignore: cast_nullable_to_non_nullable
                  as int?,
        bedTempMin: freezed == bedTempMin
            ? _value.bedTempMin
            : bedTempMin // ignore: cast_nullable_to_non_nullable
                  as int?,
        bedTempMax: freezed == bedTempMax
            ? _value.bedTempMax
            : bedTempMax // ignore: cast_nullable_to_non_nullable
                  as int?,
        density: freezed == density
            ? _value.density
            : density // ignore: cast_nullable_to_non_nullable
                  as double?,
        type: null == type
            ? _value.type
            : type // ignore: cast_nullable_to_non_nullable
                  as String,
        wavelength: freezed == wavelength
            ? _value.wavelength
            : wavelength // ignore: cast_nullable_to_non_nullable
                  as int?,
        exposureTime: freezed == exposureTime
            ? _value.exposureTime
            : exposureTime // ignore: cast_nullable_to_non_nullable
                  as double?,
        bottomExposureTime: freezed == bottomExposureTime
            ? _value.bottomExposureTime
            : bottomExposureTime // ignore: cast_nullable_to_non_nullable
                  as double?,
        viscosity: freezed == viscosity
            ? _value.viscosity
            : viscosity // ignore: cast_nullable_to_non_nullable
                  as double?,
        price: freezed == price
            ? _value.price
            : price // ignore: cast_nullable_to_non_nullable
                  as double?,
        netWeight: freezed == netWeight
            ? _value.netWeight
            : netWeight // ignore: cast_nullable_to_non_nullable
                  as double?,
        spoolWeight: freezed == spoolWeight
            ? _value.spoolWeight
            : spoolWeight // ignore: cast_nullable_to_non_nullable
                  as double?,
        articleNumber: freezed == articleNumber
            ? _value.articleNumber
            : articleNumber // ignore: cast_nullable_to_non_nullable
                  as String?,
        comment: null == comment
            ? _value.comment
            : comment // ignore: cast_nullable_to_non_nullable
                  as String,
        extraFields: null == extraFields
            ? _value._extraFields
            : extraFields // ignore: cast_nullable_to_non_nullable
                  as Map<String, dynamic>,
        multiColorDirection: freezed == multiColorDirection
            ? _value.multiColorDirection
            : multiColorDirection // ignore: cast_nullable_to_non_nullable
                  as MultiColorDirection?,
        finish: freezed == finish
            ? _value.finish
            : finish // ignore: cast_nullable_to_non_nullable
                  as Finish?,
        pattern: freezed == pattern
            ? _value.pattern
            : pattern // ignore: cast_nullable_to_non_nullable
                  as Pattern?,
        translucent: freezed == translucent
            ? _value.translucent
            : translucent // ignore: cast_nullable_to_non_nullable
                  as bool?,
        glow: freezed == glow
            ? _value.glow
            : glow // ignore: cast_nullable_to_non_nullable
                  as bool?,
        externalId: freezed == externalId
            ? _value.externalId
            : externalId // ignore: cast_nullable_to_non_nullable
                  as String?,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$FilamentUpdateImpl implements _FilamentUpdate {
  const _$FilamentUpdateImpl({
    required this.name,
    required this.material,
    this.manufacturerId,
    this.colorName = '',
    final List<String> colors = const <String>[],
    this.diameter,
    this.printTempMin,
    this.printTempMax,
    this.bedTempMin,
    this.bedTempMax,
    @JsonKey(fromJson: _nullableDoubleFromJson, toJson: _nullableDoubleToJson)
    this.density,
    this.type = 'filament',
    this.wavelength,
    this.exposureTime,
    this.bottomExposureTime,
    this.viscosity,
    this.price,
    this.netWeight,
    this.spoolWeight,
    this.articleNumber,
    this.comment = '',
    final Map<String, dynamic> extraFields = const <String, dynamic>{},
    @JsonKey(unknownEnumValue: JsonKey.nullForUndefinedEnumValue)
    this.multiColorDirection,
    @JsonKey(unknownEnumValue: JsonKey.nullForUndefinedEnumValue) this.finish,
    @JsonKey(unknownEnumValue: JsonKey.nullForUndefinedEnumValue) this.pattern,
    this.translucent,
    this.glow,
    this.externalId,
  }) : _colors = colors,
       _extraFields = extraFields;

  factory _$FilamentUpdateImpl.fromJson(Map<String, dynamic> json) =>
      _$$FilamentUpdateImplFromJson(json);

  @override
  final String name;
  @override
  final String material;
  @override
  final String? manufacturerId;
  @override
  @JsonKey()
  final String colorName;
  final List<String> _colors;
  @override
  @JsonKey()
  List<String> get colors {
    if (_colors is EqualUnmodifiableListView) return _colors;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_colors);
  }

  @override
  final double? diameter;
  @override
  final int? printTempMin;
  @override
  final int? printTempMax;
  @override
  final int? bedTempMin;
  @override
  final int? bedTempMax;
  @override
  @JsonKey(fromJson: _nullableDoubleFromJson, toJson: _nullableDoubleToJson)
  final double? density;
  @override
  @JsonKey()
  final String type;
  @override
  final int? wavelength;
  @override
  final double? exposureTime;
  @override
  final double? bottomExposureTime;
  @override
  final double? viscosity;
  @override
  final double? price;
  @override
  final double? netWeight;
  @override
  final double? spoolWeight;
  @override
  final String? articleNumber;
  @override
  @JsonKey()
  final String comment;
  final Map<String, dynamic> _extraFields;
  @override
  @JsonKey()
  Map<String, dynamic> get extraFields {
    if (_extraFields is EqualUnmodifiableMapView) return _extraFields;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableMapView(_extraFields);
  }

  @override
  @JsonKey(unknownEnumValue: JsonKey.nullForUndefinedEnumValue)
  final MultiColorDirection? multiColorDirection;
  @override
  @JsonKey(unknownEnumValue: JsonKey.nullForUndefinedEnumValue)
  final Finish? finish;
  @override
  @JsonKey(unknownEnumValue: JsonKey.nullForUndefinedEnumValue)
  final Pattern? pattern;
  @override
  final bool? translucent;
  @override
  final bool? glow;
  @override
  final String? externalId;

  @override
  String toString() {
    return 'FilamentUpdate(name: $name, material: $material, manufacturerId: $manufacturerId, colorName: $colorName, colors: $colors, diameter: $diameter, printTempMin: $printTempMin, printTempMax: $printTempMax, bedTempMin: $bedTempMin, bedTempMax: $bedTempMax, density: $density, type: $type, wavelength: $wavelength, exposureTime: $exposureTime, bottomExposureTime: $bottomExposureTime, viscosity: $viscosity, price: $price, netWeight: $netWeight, spoolWeight: $spoolWeight, articleNumber: $articleNumber, comment: $comment, extraFields: $extraFields, multiColorDirection: $multiColorDirection, finish: $finish, pattern: $pattern, translucent: $translucent, glow: $glow, externalId: $externalId)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$FilamentUpdateImpl &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.material, material) ||
                other.material == material) &&
            (identical(other.manufacturerId, manufacturerId) ||
                other.manufacturerId == manufacturerId) &&
            (identical(other.colorName, colorName) ||
                other.colorName == colorName) &&
            const DeepCollectionEquality().equals(other._colors, _colors) &&
            (identical(other.diameter, diameter) ||
                other.diameter == diameter) &&
            (identical(other.printTempMin, printTempMin) ||
                other.printTempMin == printTempMin) &&
            (identical(other.printTempMax, printTempMax) ||
                other.printTempMax == printTempMax) &&
            (identical(other.bedTempMin, bedTempMin) ||
                other.bedTempMin == bedTempMin) &&
            (identical(other.bedTempMax, bedTempMax) ||
                other.bedTempMax == bedTempMax) &&
            (identical(other.density, density) || other.density == density) &&
            (identical(other.type, type) || other.type == type) &&
            (identical(other.wavelength, wavelength) ||
                other.wavelength == wavelength) &&
            (identical(other.exposureTime, exposureTime) ||
                other.exposureTime == exposureTime) &&
            (identical(other.bottomExposureTime, bottomExposureTime) ||
                other.bottomExposureTime == bottomExposureTime) &&
            (identical(other.viscosity, viscosity) ||
                other.viscosity == viscosity) &&
            (identical(other.price, price) || other.price == price) &&
            (identical(other.netWeight, netWeight) ||
                other.netWeight == netWeight) &&
            (identical(other.spoolWeight, spoolWeight) ||
                other.spoolWeight == spoolWeight) &&
            (identical(other.articleNumber, articleNumber) ||
                other.articleNumber == articleNumber) &&
            (identical(other.comment, comment) || other.comment == comment) &&
            const DeepCollectionEquality().equals(
              other._extraFields,
              _extraFields,
            ) &&
            (identical(other.multiColorDirection, multiColorDirection) ||
                other.multiColorDirection == multiColorDirection) &&
            (identical(other.finish, finish) || other.finish == finish) &&
            (identical(other.pattern, pattern) || other.pattern == pattern) &&
            (identical(other.translucent, translucent) ||
                other.translucent == translucent) &&
            (identical(other.glow, glow) || other.glow == glow) &&
            (identical(other.externalId, externalId) ||
                other.externalId == externalId));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hashAll([
    runtimeType,
    name,
    material,
    manufacturerId,
    colorName,
    const DeepCollectionEquality().hash(_colors),
    diameter,
    printTempMin,
    printTempMax,
    bedTempMin,
    bedTempMax,
    density,
    type,
    wavelength,
    exposureTime,
    bottomExposureTime,
    viscosity,
    price,
    netWeight,
    spoolWeight,
    articleNumber,
    comment,
    const DeepCollectionEquality().hash(_extraFields),
    multiColorDirection,
    finish,
    pattern,
    translucent,
    glow,
    externalId,
  ]);

  /// Create a copy of FilamentUpdate
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$FilamentUpdateImplCopyWith<_$FilamentUpdateImpl> get copyWith =>
      __$$FilamentUpdateImplCopyWithImpl<_$FilamentUpdateImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$FilamentUpdateImplToJson(this);
  }
}

abstract class _FilamentUpdate implements FilamentUpdate {
  const factory _FilamentUpdate({
    required final String name,
    required final String material,
    final String? manufacturerId,
    final String colorName,
    final List<String> colors,
    final double? diameter,
    final int? printTempMin,
    final int? printTempMax,
    final int? bedTempMin,
    final int? bedTempMax,
    @JsonKey(fromJson: _nullableDoubleFromJson, toJson: _nullableDoubleToJson)
    final double? density,
    final String type,
    final int? wavelength,
    final double? exposureTime,
    final double? bottomExposureTime,
    final double? viscosity,
    final double? price,
    final double? netWeight,
    final double? spoolWeight,
    final String? articleNumber,
    final String comment,
    final Map<String, dynamic> extraFields,
    @JsonKey(unknownEnumValue: JsonKey.nullForUndefinedEnumValue)
    final MultiColorDirection? multiColorDirection,
    @JsonKey(unknownEnumValue: JsonKey.nullForUndefinedEnumValue)
    final Finish? finish,
    @JsonKey(unknownEnumValue: JsonKey.nullForUndefinedEnumValue)
    final Pattern? pattern,
    final bool? translucent,
    final bool? glow,
    final String? externalId,
  }) = _$FilamentUpdateImpl;

  factory _FilamentUpdate.fromJson(Map<String, dynamic> json) =
      _$FilamentUpdateImpl.fromJson;

  @override
  String get name;
  @override
  String get material;
  @override
  String? get manufacturerId;
  @override
  String get colorName;
  @override
  List<String> get colors;
  @override
  double? get diameter;
  @override
  int? get printTempMin;
  @override
  int? get printTempMax;
  @override
  int? get bedTempMin;
  @override
  int? get bedTempMax;
  @override
  @JsonKey(fromJson: _nullableDoubleFromJson, toJson: _nullableDoubleToJson)
  double? get density;
  @override
  String get type;
  @override
  int? get wavelength;
  @override
  double? get exposureTime;
  @override
  double? get bottomExposureTime;
  @override
  double? get viscosity;
  @override
  double? get price;
  @override
  double? get netWeight;
  @override
  double? get spoolWeight;
  @override
  String? get articleNumber;
  @override
  String get comment;
  @override
  Map<String, dynamic> get extraFields;
  @override
  @JsonKey(unknownEnumValue: JsonKey.nullForUndefinedEnumValue)
  MultiColorDirection? get multiColorDirection;
  @override
  @JsonKey(unknownEnumValue: JsonKey.nullForUndefinedEnumValue)
  Finish? get finish;
  @override
  @JsonKey(unknownEnumValue: JsonKey.nullForUndefinedEnumValue)
  Pattern? get pattern;
  @override
  bool? get translucent;
  @override
  bool? get glow;
  @override
  String? get externalId;

  /// Create a copy of FilamentUpdate
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$FilamentUpdateImplCopyWith<_$FilamentUpdateImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

FilamentOut _$FilamentOutFromJson(Map<String, dynamic> json) {
  return _FilamentOut.fromJson(json);
}

/// @nodoc
mixin _$FilamentOut {
  String get id => throw _privateConstructorUsedError;
  @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
  DateTime? get createdAt => throw _privateConstructorUsedError;
  @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
  DateTime? get updatedAt => throw _privateConstructorUsedError;
  String get name => throw _privateConstructorUsedError;
  String get material => throw _privateConstructorUsedError;
  String? get manufacturerId => throw _privateConstructorUsedError;
  ManufacturerOut? get manufacturer => throw _privateConstructorUsedError;
  String get colorName => throw _privateConstructorUsedError;
  List<String> get colors => throw _privateConstructorUsedError;
  double? get diameter => throw _privateConstructorUsedError;
  int? get printTempMin => throw _privateConstructorUsedError;
  int? get printTempMax => throw _privateConstructorUsedError;
  int? get bedTempMin => throw _privateConstructorUsedError;
  int? get bedTempMax => throw _privateConstructorUsedError;
  @JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson)
  double get density => throw _privateConstructorUsedError;
  String get type => throw _privateConstructorUsedError;
  int? get wavelength => throw _privateConstructorUsedError;
  double? get exposureTime => throw _privateConstructorUsedError;
  double? get bottomExposureTime => throw _privateConstructorUsedError;
  double? get viscosity => throw _privateConstructorUsedError;
  double? get price => throw _privateConstructorUsedError;
  double? get netWeight => throw _privateConstructorUsedError;
  double? get spoolWeight => throw _privateConstructorUsedError;
  String? get articleNumber => throw _privateConstructorUsedError;
  String get comment => throw _privateConstructorUsedError;
  Map<String, dynamic> get extraFields => throw _privateConstructorUsedError;
  @JsonKey(unknownEnumValue: JsonKey.nullForUndefinedEnumValue)
  MultiColorDirection? get multiColorDirection =>
      throw _privateConstructorUsedError;
  @JsonKey(unknownEnumValue: JsonKey.nullForUndefinedEnumValue)
  Finish? get finish => throw _privateConstructorUsedError;
  @JsonKey(unknownEnumValue: JsonKey.nullForUndefinedEnumValue)
  Pattern? get pattern => throw _privateConstructorUsedError;
  bool? get translucent => throw _privateConstructorUsedError;
  bool? get glow => throw _privateConstructorUsedError;
  String? get externalId => throw _privateConstructorUsedError;

  /// Serializes this FilamentOut to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of FilamentOut
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $FilamentOutCopyWith<FilamentOut> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $FilamentOutCopyWith<$Res> {
  factory $FilamentOutCopyWith(
    FilamentOut value,
    $Res Function(FilamentOut) then,
  ) = _$FilamentOutCopyWithImpl<$Res, FilamentOut>;
  @useResult
  $Res call({
    String id,
    @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
    DateTime? createdAt,
    @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
    DateTime? updatedAt,
    String name,
    String material,
    String? manufacturerId,
    ManufacturerOut? manufacturer,
    String colorName,
    List<String> colors,
    double? diameter,
    int? printTempMin,
    int? printTempMax,
    int? bedTempMin,
    int? bedTempMax,
    @JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson) double density,
    String type,
    int? wavelength,
    double? exposureTime,
    double? bottomExposureTime,
    double? viscosity,
    double? price,
    double? netWeight,
    double? spoolWeight,
    String? articleNumber,
    String comment,
    Map<String, dynamic> extraFields,
    @JsonKey(unknownEnumValue: JsonKey.nullForUndefinedEnumValue)
    MultiColorDirection? multiColorDirection,
    @JsonKey(unknownEnumValue: JsonKey.nullForUndefinedEnumValue)
    Finish? finish,
    @JsonKey(unknownEnumValue: JsonKey.nullForUndefinedEnumValue)
    Pattern? pattern,
    bool? translucent,
    bool? glow,
    String? externalId,
  });

  $ManufacturerOutCopyWith<$Res>? get manufacturer;
}

/// @nodoc
class _$FilamentOutCopyWithImpl<$Res, $Val extends FilamentOut>
    implements $FilamentOutCopyWith<$Res> {
  _$FilamentOutCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of FilamentOut
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? createdAt = freezed,
    Object? updatedAt = freezed,
    Object? name = null,
    Object? material = null,
    Object? manufacturerId = freezed,
    Object? manufacturer = freezed,
    Object? colorName = null,
    Object? colors = null,
    Object? diameter = freezed,
    Object? printTempMin = freezed,
    Object? printTempMax = freezed,
    Object? bedTempMin = freezed,
    Object? bedTempMax = freezed,
    Object? density = null,
    Object? type = null,
    Object? wavelength = freezed,
    Object? exposureTime = freezed,
    Object? bottomExposureTime = freezed,
    Object? viscosity = freezed,
    Object? price = freezed,
    Object? netWeight = freezed,
    Object? spoolWeight = freezed,
    Object? articleNumber = freezed,
    Object? comment = null,
    Object? extraFields = null,
    Object? multiColorDirection = freezed,
    Object? finish = freezed,
    Object? pattern = freezed,
    Object? translucent = freezed,
    Object? glow = freezed,
    Object? externalId = freezed,
  }) {
    return _then(
      _value.copyWith(
            id: null == id
                ? _value.id
                : id // ignore: cast_nullable_to_non_nullable
                      as String,
            createdAt: freezed == createdAt
                ? _value.createdAt
                : createdAt // ignore: cast_nullable_to_non_nullable
                      as DateTime?,
            updatedAt: freezed == updatedAt
                ? _value.updatedAt
                : updatedAt // ignore: cast_nullable_to_non_nullable
                      as DateTime?,
            name: null == name
                ? _value.name
                : name // ignore: cast_nullable_to_non_nullable
                      as String,
            material: null == material
                ? _value.material
                : material // ignore: cast_nullable_to_non_nullable
                      as String,
            manufacturerId: freezed == manufacturerId
                ? _value.manufacturerId
                : manufacturerId // ignore: cast_nullable_to_non_nullable
                      as String?,
            manufacturer: freezed == manufacturer
                ? _value.manufacturer
                : manufacturer // ignore: cast_nullable_to_non_nullable
                      as ManufacturerOut?,
            colorName: null == colorName
                ? _value.colorName
                : colorName // ignore: cast_nullable_to_non_nullable
                      as String,
            colors: null == colors
                ? _value.colors
                : colors // ignore: cast_nullable_to_non_nullable
                      as List<String>,
            diameter: freezed == diameter
                ? _value.diameter
                : diameter // ignore: cast_nullable_to_non_nullable
                      as double?,
            printTempMin: freezed == printTempMin
                ? _value.printTempMin
                : printTempMin // ignore: cast_nullable_to_non_nullable
                      as int?,
            printTempMax: freezed == printTempMax
                ? _value.printTempMax
                : printTempMax // ignore: cast_nullable_to_non_nullable
                      as int?,
            bedTempMin: freezed == bedTempMin
                ? _value.bedTempMin
                : bedTempMin // ignore: cast_nullable_to_non_nullable
                      as int?,
            bedTempMax: freezed == bedTempMax
                ? _value.bedTempMax
                : bedTempMax // ignore: cast_nullable_to_non_nullable
                      as int?,
            density: null == density
                ? _value.density
                : density // ignore: cast_nullable_to_non_nullable
                      as double,
            type: null == type
                ? _value.type
                : type // ignore: cast_nullable_to_non_nullable
                      as String,
            wavelength: freezed == wavelength
                ? _value.wavelength
                : wavelength // ignore: cast_nullable_to_non_nullable
                      as int?,
            exposureTime: freezed == exposureTime
                ? _value.exposureTime
                : exposureTime // ignore: cast_nullable_to_non_nullable
                      as double?,
            bottomExposureTime: freezed == bottomExposureTime
                ? _value.bottomExposureTime
                : bottomExposureTime // ignore: cast_nullable_to_non_nullable
                      as double?,
            viscosity: freezed == viscosity
                ? _value.viscosity
                : viscosity // ignore: cast_nullable_to_non_nullable
                      as double?,
            price: freezed == price
                ? _value.price
                : price // ignore: cast_nullable_to_non_nullable
                      as double?,
            netWeight: freezed == netWeight
                ? _value.netWeight
                : netWeight // ignore: cast_nullable_to_non_nullable
                      as double?,
            spoolWeight: freezed == spoolWeight
                ? _value.spoolWeight
                : spoolWeight // ignore: cast_nullable_to_non_nullable
                      as double?,
            articleNumber: freezed == articleNumber
                ? _value.articleNumber
                : articleNumber // ignore: cast_nullable_to_non_nullable
                      as String?,
            comment: null == comment
                ? _value.comment
                : comment // ignore: cast_nullable_to_non_nullable
                      as String,
            extraFields: null == extraFields
                ? _value.extraFields
                : extraFields // ignore: cast_nullable_to_non_nullable
                      as Map<String, dynamic>,
            multiColorDirection: freezed == multiColorDirection
                ? _value.multiColorDirection
                : multiColorDirection // ignore: cast_nullable_to_non_nullable
                      as MultiColorDirection?,
            finish: freezed == finish
                ? _value.finish
                : finish // ignore: cast_nullable_to_non_nullable
                      as Finish?,
            pattern: freezed == pattern
                ? _value.pattern
                : pattern // ignore: cast_nullable_to_non_nullable
                      as Pattern?,
            translucent: freezed == translucent
                ? _value.translucent
                : translucent // ignore: cast_nullable_to_non_nullable
                      as bool?,
            glow: freezed == glow
                ? _value.glow
                : glow // ignore: cast_nullable_to_non_nullable
                      as bool?,
            externalId: freezed == externalId
                ? _value.externalId
                : externalId // ignore: cast_nullable_to_non_nullable
                      as String?,
          )
          as $Val,
    );
  }

  /// Create a copy of FilamentOut
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $ManufacturerOutCopyWith<$Res>? get manufacturer {
    if (_value.manufacturer == null) {
      return null;
    }

    return $ManufacturerOutCopyWith<$Res>(_value.manufacturer!, (value) {
      return _then(_value.copyWith(manufacturer: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$FilamentOutImplCopyWith<$Res>
    implements $FilamentOutCopyWith<$Res> {
  factory _$$FilamentOutImplCopyWith(
    _$FilamentOutImpl value,
    $Res Function(_$FilamentOutImpl) then,
  ) = __$$FilamentOutImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    String id,
    @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
    DateTime? createdAt,
    @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
    DateTime? updatedAt,
    String name,
    String material,
    String? manufacturerId,
    ManufacturerOut? manufacturer,
    String colorName,
    List<String> colors,
    double? diameter,
    int? printTempMin,
    int? printTempMax,
    int? bedTempMin,
    int? bedTempMax,
    @JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson) double density,
    String type,
    int? wavelength,
    double? exposureTime,
    double? bottomExposureTime,
    double? viscosity,
    double? price,
    double? netWeight,
    double? spoolWeight,
    String? articleNumber,
    String comment,
    Map<String, dynamic> extraFields,
    @JsonKey(unknownEnumValue: JsonKey.nullForUndefinedEnumValue)
    MultiColorDirection? multiColorDirection,
    @JsonKey(unknownEnumValue: JsonKey.nullForUndefinedEnumValue)
    Finish? finish,
    @JsonKey(unknownEnumValue: JsonKey.nullForUndefinedEnumValue)
    Pattern? pattern,
    bool? translucent,
    bool? glow,
    String? externalId,
  });

  @override
  $ManufacturerOutCopyWith<$Res>? get manufacturer;
}

/// @nodoc
class __$$FilamentOutImplCopyWithImpl<$Res>
    extends _$FilamentOutCopyWithImpl<$Res, _$FilamentOutImpl>
    implements _$$FilamentOutImplCopyWith<$Res> {
  __$$FilamentOutImplCopyWithImpl(
    _$FilamentOutImpl _value,
    $Res Function(_$FilamentOutImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of FilamentOut
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? createdAt = freezed,
    Object? updatedAt = freezed,
    Object? name = null,
    Object? material = null,
    Object? manufacturerId = freezed,
    Object? manufacturer = freezed,
    Object? colorName = null,
    Object? colors = null,
    Object? diameter = freezed,
    Object? printTempMin = freezed,
    Object? printTempMax = freezed,
    Object? bedTempMin = freezed,
    Object? bedTempMax = freezed,
    Object? density = null,
    Object? type = null,
    Object? wavelength = freezed,
    Object? exposureTime = freezed,
    Object? bottomExposureTime = freezed,
    Object? viscosity = freezed,
    Object? price = freezed,
    Object? netWeight = freezed,
    Object? spoolWeight = freezed,
    Object? articleNumber = freezed,
    Object? comment = null,
    Object? extraFields = null,
    Object? multiColorDirection = freezed,
    Object? finish = freezed,
    Object? pattern = freezed,
    Object? translucent = freezed,
    Object? glow = freezed,
    Object? externalId = freezed,
  }) {
    return _then(
      _$FilamentOutImpl(
        id: null == id
            ? _value.id
            : id // ignore: cast_nullable_to_non_nullable
                  as String,
        createdAt: freezed == createdAt
            ? _value.createdAt
            : createdAt // ignore: cast_nullable_to_non_nullable
                  as DateTime?,
        updatedAt: freezed == updatedAt
            ? _value.updatedAt
            : updatedAt // ignore: cast_nullable_to_non_nullable
                  as DateTime?,
        name: null == name
            ? _value.name
            : name // ignore: cast_nullable_to_non_nullable
                  as String,
        material: null == material
            ? _value.material
            : material // ignore: cast_nullable_to_non_nullable
                  as String,
        manufacturerId: freezed == manufacturerId
            ? _value.manufacturerId
            : manufacturerId // ignore: cast_nullable_to_non_nullable
                  as String?,
        manufacturer: freezed == manufacturer
            ? _value.manufacturer
            : manufacturer // ignore: cast_nullable_to_non_nullable
                  as ManufacturerOut?,
        colorName: null == colorName
            ? _value.colorName
            : colorName // ignore: cast_nullable_to_non_nullable
                  as String,
        colors: null == colors
            ? _value._colors
            : colors // ignore: cast_nullable_to_non_nullable
                  as List<String>,
        diameter: freezed == diameter
            ? _value.diameter
            : diameter // ignore: cast_nullable_to_non_nullable
                  as double?,
        printTempMin: freezed == printTempMin
            ? _value.printTempMin
            : printTempMin // ignore: cast_nullable_to_non_nullable
                  as int?,
        printTempMax: freezed == printTempMax
            ? _value.printTempMax
            : printTempMax // ignore: cast_nullable_to_non_nullable
                  as int?,
        bedTempMin: freezed == bedTempMin
            ? _value.bedTempMin
            : bedTempMin // ignore: cast_nullable_to_non_nullable
                  as int?,
        bedTempMax: freezed == bedTempMax
            ? _value.bedTempMax
            : bedTempMax // ignore: cast_nullable_to_non_nullable
                  as int?,
        density: null == density
            ? _value.density
            : density // ignore: cast_nullable_to_non_nullable
                  as double,
        type: null == type
            ? _value.type
            : type // ignore: cast_nullable_to_non_nullable
                  as String,
        wavelength: freezed == wavelength
            ? _value.wavelength
            : wavelength // ignore: cast_nullable_to_non_nullable
                  as int?,
        exposureTime: freezed == exposureTime
            ? _value.exposureTime
            : exposureTime // ignore: cast_nullable_to_non_nullable
                  as double?,
        bottomExposureTime: freezed == bottomExposureTime
            ? _value.bottomExposureTime
            : bottomExposureTime // ignore: cast_nullable_to_non_nullable
                  as double?,
        viscosity: freezed == viscosity
            ? _value.viscosity
            : viscosity // ignore: cast_nullable_to_non_nullable
                  as double?,
        price: freezed == price
            ? _value.price
            : price // ignore: cast_nullable_to_non_nullable
                  as double?,
        netWeight: freezed == netWeight
            ? _value.netWeight
            : netWeight // ignore: cast_nullable_to_non_nullable
                  as double?,
        spoolWeight: freezed == spoolWeight
            ? _value.spoolWeight
            : spoolWeight // ignore: cast_nullable_to_non_nullable
                  as double?,
        articleNumber: freezed == articleNumber
            ? _value.articleNumber
            : articleNumber // ignore: cast_nullable_to_non_nullable
                  as String?,
        comment: null == comment
            ? _value.comment
            : comment // ignore: cast_nullable_to_non_nullable
                  as String,
        extraFields: null == extraFields
            ? _value._extraFields
            : extraFields // ignore: cast_nullable_to_non_nullable
                  as Map<String, dynamic>,
        multiColorDirection: freezed == multiColorDirection
            ? _value.multiColorDirection
            : multiColorDirection // ignore: cast_nullable_to_non_nullable
                  as MultiColorDirection?,
        finish: freezed == finish
            ? _value.finish
            : finish // ignore: cast_nullable_to_non_nullable
                  as Finish?,
        pattern: freezed == pattern
            ? _value.pattern
            : pattern // ignore: cast_nullable_to_non_nullable
                  as Pattern?,
        translucent: freezed == translucent
            ? _value.translucent
            : translucent // ignore: cast_nullable_to_non_nullable
                  as bool?,
        glow: freezed == glow
            ? _value.glow
            : glow // ignore: cast_nullable_to_non_nullable
                  as bool?,
        externalId: freezed == externalId
            ? _value.externalId
            : externalId // ignore: cast_nullable_to_non_nullable
                  as String?,
      ),
    );
  }
}

/// @nodoc

@JsonSerializable(explicitToJson: true)
class _$FilamentOutImpl implements _FilamentOut {
  const _$FilamentOutImpl({
    required this.id,
    @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
    this.createdAt,
    @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
    this.updatedAt,
    required this.name,
    required this.material,
    this.manufacturerId,
    this.manufacturer,
    this.colorName = '',
    final List<String> colors = const <String>[],
    this.diameter,
    this.printTempMin,
    this.printTempMax,
    this.bedTempMin,
    this.bedTempMax,
    @JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson)
    this.density = 1.24,
    this.type = 'filament',
    this.wavelength,
    this.exposureTime,
    this.bottomExposureTime,
    this.viscosity,
    this.price,
    this.netWeight,
    this.spoolWeight,
    this.articleNumber,
    this.comment = '',
    final Map<String, dynamic> extraFields = const <String, dynamic>{},
    @JsonKey(unknownEnumValue: JsonKey.nullForUndefinedEnumValue)
    this.multiColorDirection,
    @JsonKey(unknownEnumValue: JsonKey.nullForUndefinedEnumValue) this.finish,
    @JsonKey(unknownEnumValue: JsonKey.nullForUndefinedEnumValue) this.pattern,
    this.translucent,
    this.glow,
    this.externalId,
  }) : _colors = colors,
       _extraFields = extraFields;

  factory _$FilamentOutImpl.fromJson(Map<String, dynamic> json) =>
      _$$FilamentOutImplFromJson(json);

  @override
  final String id;
  @override
  @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
  final DateTime? createdAt;
  @override
  @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
  final DateTime? updatedAt;
  @override
  final String name;
  @override
  final String material;
  @override
  final String? manufacturerId;
  @override
  final ManufacturerOut? manufacturer;
  @override
  @JsonKey()
  final String colorName;
  final List<String> _colors;
  @override
  @JsonKey()
  List<String> get colors {
    if (_colors is EqualUnmodifiableListView) return _colors;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_colors);
  }

  @override
  final double? diameter;
  @override
  final int? printTempMin;
  @override
  final int? printTempMax;
  @override
  final int? bedTempMin;
  @override
  final int? bedTempMax;
  @override
  @JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson)
  final double density;
  @override
  @JsonKey()
  final String type;
  @override
  final int? wavelength;
  @override
  final double? exposureTime;
  @override
  final double? bottomExposureTime;
  @override
  final double? viscosity;
  @override
  final double? price;
  @override
  final double? netWeight;
  @override
  final double? spoolWeight;
  @override
  final String? articleNumber;
  @override
  @JsonKey()
  final String comment;
  final Map<String, dynamic> _extraFields;
  @override
  @JsonKey()
  Map<String, dynamic> get extraFields {
    if (_extraFields is EqualUnmodifiableMapView) return _extraFields;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableMapView(_extraFields);
  }

  @override
  @JsonKey(unknownEnumValue: JsonKey.nullForUndefinedEnumValue)
  final MultiColorDirection? multiColorDirection;
  @override
  @JsonKey(unknownEnumValue: JsonKey.nullForUndefinedEnumValue)
  final Finish? finish;
  @override
  @JsonKey(unknownEnumValue: JsonKey.nullForUndefinedEnumValue)
  final Pattern? pattern;
  @override
  final bool? translucent;
  @override
  final bool? glow;
  @override
  final String? externalId;

  @override
  String toString() {
    return 'FilamentOut(id: $id, createdAt: $createdAt, updatedAt: $updatedAt, name: $name, material: $material, manufacturerId: $manufacturerId, manufacturer: $manufacturer, colorName: $colorName, colors: $colors, diameter: $diameter, printTempMin: $printTempMin, printTempMax: $printTempMax, bedTempMin: $bedTempMin, bedTempMax: $bedTempMax, density: $density, type: $type, wavelength: $wavelength, exposureTime: $exposureTime, bottomExposureTime: $bottomExposureTime, viscosity: $viscosity, price: $price, netWeight: $netWeight, spoolWeight: $spoolWeight, articleNumber: $articleNumber, comment: $comment, extraFields: $extraFields, multiColorDirection: $multiColorDirection, finish: $finish, pattern: $pattern, translucent: $translucent, glow: $glow, externalId: $externalId)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$FilamentOutImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.createdAt, createdAt) ||
                other.createdAt == createdAt) &&
            (identical(other.updatedAt, updatedAt) ||
                other.updatedAt == updatedAt) &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.material, material) ||
                other.material == material) &&
            (identical(other.manufacturerId, manufacturerId) ||
                other.manufacturerId == manufacturerId) &&
            (identical(other.manufacturer, manufacturer) ||
                other.manufacturer == manufacturer) &&
            (identical(other.colorName, colorName) ||
                other.colorName == colorName) &&
            const DeepCollectionEquality().equals(other._colors, _colors) &&
            (identical(other.diameter, diameter) ||
                other.diameter == diameter) &&
            (identical(other.printTempMin, printTempMin) ||
                other.printTempMin == printTempMin) &&
            (identical(other.printTempMax, printTempMax) ||
                other.printTempMax == printTempMax) &&
            (identical(other.bedTempMin, bedTempMin) ||
                other.bedTempMin == bedTempMin) &&
            (identical(other.bedTempMax, bedTempMax) ||
                other.bedTempMax == bedTempMax) &&
            (identical(other.density, density) || other.density == density) &&
            (identical(other.type, type) || other.type == type) &&
            (identical(other.wavelength, wavelength) ||
                other.wavelength == wavelength) &&
            (identical(other.exposureTime, exposureTime) ||
                other.exposureTime == exposureTime) &&
            (identical(other.bottomExposureTime, bottomExposureTime) ||
                other.bottomExposureTime == bottomExposureTime) &&
            (identical(other.viscosity, viscosity) ||
                other.viscosity == viscosity) &&
            (identical(other.price, price) || other.price == price) &&
            (identical(other.netWeight, netWeight) ||
                other.netWeight == netWeight) &&
            (identical(other.spoolWeight, spoolWeight) ||
                other.spoolWeight == spoolWeight) &&
            (identical(other.articleNumber, articleNumber) ||
                other.articleNumber == articleNumber) &&
            (identical(other.comment, comment) || other.comment == comment) &&
            const DeepCollectionEquality().equals(
              other._extraFields,
              _extraFields,
            ) &&
            (identical(other.multiColorDirection, multiColorDirection) ||
                other.multiColorDirection == multiColorDirection) &&
            (identical(other.finish, finish) || other.finish == finish) &&
            (identical(other.pattern, pattern) || other.pattern == pattern) &&
            (identical(other.translucent, translucent) ||
                other.translucent == translucent) &&
            (identical(other.glow, glow) || other.glow == glow) &&
            (identical(other.externalId, externalId) ||
                other.externalId == externalId));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hashAll([
    runtimeType,
    id,
    createdAt,
    updatedAt,
    name,
    material,
    manufacturerId,
    manufacturer,
    colorName,
    const DeepCollectionEquality().hash(_colors),
    diameter,
    printTempMin,
    printTempMax,
    bedTempMin,
    bedTempMax,
    density,
    type,
    wavelength,
    exposureTime,
    bottomExposureTime,
    viscosity,
    price,
    netWeight,
    spoolWeight,
    articleNumber,
    comment,
    const DeepCollectionEquality().hash(_extraFields),
    multiColorDirection,
    finish,
    pattern,
    translucent,
    glow,
    externalId,
  ]);

  /// Create a copy of FilamentOut
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$FilamentOutImplCopyWith<_$FilamentOutImpl> get copyWith =>
      __$$FilamentOutImplCopyWithImpl<_$FilamentOutImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$FilamentOutImplToJson(this);
  }
}

abstract class _FilamentOut implements FilamentOut {
  const factory _FilamentOut({
    required final String id,
    @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
    final DateTime? createdAt,
    @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
    final DateTime? updatedAt,
    required final String name,
    required final String material,
    final String? manufacturerId,
    final ManufacturerOut? manufacturer,
    final String colorName,
    final List<String> colors,
    final double? diameter,
    final int? printTempMin,
    final int? printTempMax,
    final int? bedTempMin,
    final int? bedTempMax,
    @JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson)
    final double density,
    final String type,
    final int? wavelength,
    final double? exposureTime,
    final double? bottomExposureTime,
    final double? viscosity,
    final double? price,
    final double? netWeight,
    final double? spoolWeight,
    final String? articleNumber,
    final String comment,
    final Map<String, dynamic> extraFields,
    @JsonKey(unknownEnumValue: JsonKey.nullForUndefinedEnumValue)
    final MultiColorDirection? multiColorDirection,
    @JsonKey(unknownEnumValue: JsonKey.nullForUndefinedEnumValue)
    final Finish? finish,
    @JsonKey(unknownEnumValue: JsonKey.nullForUndefinedEnumValue)
    final Pattern? pattern,
    final bool? translucent,
    final bool? glow,
    final String? externalId,
  }) = _$FilamentOutImpl;

  factory _FilamentOut.fromJson(Map<String, dynamic> json) =
      _$FilamentOutImpl.fromJson;

  @override
  String get id;
  @override
  @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
  DateTime? get createdAt;
  @override
  @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
  DateTime? get updatedAt;
  @override
  String get name;
  @override
  String get material;
  @override
  String? get manufacturerId;
  @override
  ManufacturerOut? get manufacturer;
  @override
  String get colorName;
  @override
  List<String> get colors;
  @override
  double? get diameter;
  @override
  int? get printTempMin;
  @override
  int? get printTempMax;
  @override
  int? get bedTempMin;
  @override
  int? get bedTempMax;
  @override
  @JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson)
  double get density;
  @override
  String get type;
  @override
  int? get wavelength;
  @override
  double? get exposureTime;
  @override
  double? get bottomExposureTime;
  @override
  double? get viscosity;
  @override
  double? get price;
  @override
  double? get netWeight;
  @override
  double? get spoolWeight;
  @override
  String? get articleNumber;
  @override
  String get comment;
  @override
  Map<String, dynamic> get extraFields;
  @override
  @JsonKey(unknownEnumValue: JsonKey.nullForUndefinedEnumValue)
  MultiColorDirection? get multiColorDirection;
  @override
  @JsonKey(unknownEnumValue: JsonKey.nullForUndefinedEnumValue)
  Finish? get finish;
  @override
  @JsonKey(unknownEnumValue: JsonKey.nullForUndefinedEnumValue)
  Pattern? get pattern;
  @override
  bool? get translucent;
  @override
  bool? get glow;
  @override
  String? get externalId;

  /// Create a copy of FilamentOut
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$FilamentOutImplCopyWith<_$FilamentOutImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

ManufacturerCreate _$ManufacturerCreateFromJson(Map<String, dynamic> json) {
  return _ManufacturerCreate.fromJson(json);
}

/// @nodoc
mixin _$ManufacturerCreate {
  String get name => throw _privateConstructorUsedError;
  String get comment => throw _privateConstructorUsedError;
  double? get emptySpoolWeight => throw _privateConstructorUsedError;
  Map<String, dynamic> get extraFields => throw _privateConstructorUsedError;
  String? get externalId => throw _privateConstructorUsedError;

  /// Serializes this ManufacturerCreate to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of ManufacturerCreate
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $ManufacturerCreateCopyWith<ManufacturerCreate> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $ManufacturerCreateCopyWith<$Res> {
  factory $ManufacturerCreateCopyWith(
    ManufacturerCreate value,
    $Res Function(ManufacturerCreate) then,
  ) = _$ManufacturerCreateCopyWithImpl<$Res, ManufacturerCreate>;
  @useResult
  $Res call({
    String name,
    String comment,
    double? emptySpoolWeight,
    Map<String, dynamic> extraFields,
    String? externalId,
  });
}

/// @nodoc
class _$ManufacturerCreateCopyWithImpl<$Res, $Val extends ManufacturerCreate>
    implements $ManufacturerCreateCopyWith<$Res> {
  _$ManufacturerCreateCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of ManufacturerCreate
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? name = null,
    Object? comment = null,
    Object? emptySpoolWeight = freezed,
    Object? extraFields = null,
    Object? externalId = freezed,
  }) {
    return _then(
      _value.copyWith(
            name: null == name
                ? _value.name
                : name // ignore: cast_nullable_to_non_nullable
                      as String,
            comment: null == comment
                ? _value.comment
                : comment // ignore: cast_nullable_to_non_nullable
                      as String,
            emptySpoolWeight: freezed == emptySpoolWeight
                ? _value.emptySpoolWeight
                : emptySpoolWeight // ignore: cast_nullable_to_non_nullable
                      as double?,
            extraFields: null == extraFields
                ? _value.extraFields
                : extraFields // ignore: cast_nullable_to_non_nullable
                      as Map<String, dynamic>,
            externalId: freezed == externalId
                ? _value.externalId
                : externalId // ignore: cast_nullable_to_non_nullable
                      as String?,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$ManufacturerCreateImplCopyWith<$Res>
    implements $ManufacturerCreateCopyWith<$Res> {
  factory _$$ManufacturerCreateImplCopyWith(
    _$ManufacturerCreateImpl value,
    $Res Function(_$ManufacturerCreateImpl) then,
  ) = __$$ManufacturerCreateImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    String name,
    String comment,
    double? emptySpoolWeight,
    Map<String, dynamic> extraFields,
    String? externalId,
  });
}

/// @nodoc
class __$$ManufacturerCreateImplCopyWithImpl<$Res>
    extends _$ManufacturerCreateCopyWithImpl<$Res, _$ManufacturerCreateImpl>
    implements _$$ManufacturerCreateImplCopyWith<$Res> {
  __$$ManufacturerCreateImplCopyWithImpl(
    _$ManufacturerCreateImpl _value,
    $Res Function(_$ManufacturerCreateImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of ManufacturerCreate
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? name = null,
    Object? comment = null,
    Object? emptySpoolWeight = freezed,
    Object? extraFields = null,
    Object? externalId = freezed,
  }) {
    return _then(
      _$ManufacturerCreateImpl(
        name: null == name
            ? _value.name
            : name // ignore: cast_nullable_to_non_nullable
                  as String,
        comment: null == comment
            ? _value.comment
            : comment // ignore: cast_nullable_to_non_nullable
                  as String,
        emptySpoolWeight: freezed == emptySpoolWeight
            ? _value.emptySpoolWeight
            : emptySpoolWeight // ignore: cast_nullable_to_non_nullable
                  as double?,
        extraFields: null == extraFields
            ? _value._extraFields
            : extraFields // ignore: cast_nullable_to_non_nullable
                  as Map<String, dynamic>,
        externalId: freezed == externalId
            ? _value.externalId
            : externalId // ignore: cast_nullable_to_non_nullable
                  as String?,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$ManufacturerCreateImpl implements _ManufacturerCreate {
  const _$ManufacturerCreateImpl({
    required this.name,
    this.comment = '',
    this.emptySpoolWeight,
    final Map<String, dynamic> extraFields = const <String, dynamic>{},
    this.externalId,
  }) : _extraFields = extraFields;

  factory _$ManufacturerCreateImpl.fromJson(Map<String, dynamic> json) =>
      _$$ManufacturerCreateImplFromJson(json);

  @override
  final String name;
  @override
  @JsonKey()
  final String comment;
  @override
  final double? emptySpoolWeight;
  final Map<String, dynamic> _extraFields;
  @override
  @JsonKey()
  Map<String, dynamic> get extraFields {
    if (_extraFields is EqualUnmodifiableMapView) return _extraFields;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableMapView(_extraFields);
  }

  @override
  final String? externalId;

  @override
  String toString() {
    return 'ManufacturerCreate(name: $name, comment: $comment, emptySpoolWeight: $emptySpoolWeight, extraFields: $extraFields, externalId: $externalId)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ManufacturerCreateImpl &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.comment, comment) || other.comment == comment) &&
            (identical(other.emptySpoolWeight, emptySpoolWeight) ||
                other.emptySpoolWeight == emptySpoolWeight) &&
            const DeepCollectionEquality().equals(
              other._extraFields,
              _extraFields,
            ) &&
            (identical(other.externalId, externalId) ||
                other.externalId == externalId));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    name,
    comment,
    emptySpoolWeight,
    const DeepCollectionEquality().hash(_extraFields),
    externalId,
  );

  /// Create a copy of ManufacturerCreate
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$ManufacturerCreateImplCopyWith<_$ManufacturerCreateImpl> get copyWith =>
      __$$ManufacturerCreateImplCopyWithImpl<_$ManufacturerCreateImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$ManufacturerCreateImplToJson(this);
  }
}

abstract class _ManufacturerCreate implements ManufacturerCreate {
  const factory _ManufacturerCreate({
    required final String name,
    final String comment,
    final double? emptySpoolWeight,
    final Map<String, dynamic> extraFields,
    final String? externalId,
  }) = _$ManufacturerCreateImpl;

  factory _ManufacturerCreate.fromJson(Map<String, dynamic> json) =
      _$ManufacturerCreateImpl.fromJson;

  @override
  String get name;
  @override
  String get comment;
  @override
  double? get emptySpoolWeight;
  @override
  Map<String, dynamic> get extraFields;
  @override
  String? get externalId;

  /// Create a copy of ManufacturerCreate
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$ManufacturerCreateImplCopyWith<_$ManufacturerCreateImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

ManufacturerUpdate _$ManufacturerUpdateFromJson(Map<String, dynamic> json) {
  return _ManufacturerUpdate.fromJson(json);
}

/// @nodoc
mixin _$ManufacturerUpdate {
  String get name => throw _privateConstructorUsedError;
  String get comment => throw _privateConstructorUsedError;

  /// Triple-state semantics — see [spoolUpdateToJson] for the rules.
  /// `emptySpoolWeight: null` + `clearEmptySpoolWeight: false` → omit.
  /// `emptySpoolWeight: <value>` → emit value.
  /// `clearEmptySpoolWeight: true` → emit null (clear on the wire).
  double? get emptySpoolWeight => throw _privateConstructorUsedError;
  bool get clearEmptySpoolWeight => throw _privateConstructorUsedError;
  Map<String, dynamic>? get extraFields => throw _privateConstructorUsedError;
  bool get clearExtraFields => throw _privateConstructorUsedError;
  String? get externalId => throw _privateConstructorUsedError;

  /// Serializes this ManufacturerUpdate to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of ManufacturerUpdate
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $ManufacturerUpdateCopyWith<ManufacturerUpdate> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $ManufacturerUpdateCopyWith<$Res> {
  factory $ManufacturerUpdateCopyWith(
    ManufacturerUpdate value,
    $Res Function(ManufacturerUpdate) then,
  ) = _$ManufacturerUpdateCopyWithImpl<$Res, ManufacturerUpdate>;
  @useResult
  $Res call({
    String name,
    String comment,
    double? emptySpoolWeight,
    bool clearEmptySpoolWeight,
    Map<String, dynamic>? extraFields,
    bool clearExtraFields,
    String? externalId,
  });
}

/// @nodoc
class _$ManufacturerUpdateCopyWithImpl<$Res, $Val extends ManufacturerUpdate>
    implements $ManufacturerUpdateCopyWith<$Res> {
  _$ManufacturerUpdateCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of ManufacturerUpdate
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? name = null,
    Object? comment = null,
    Object? emptySpoolWeight = freezed,
    Object? clearEmptySpoolWeight = null,
    Object? extraFields = freezed,
    Object? clearExtraFields = null,
    Object? externalId = freezed,
  }) {
    return _then(
      _value.copyWith(
            name: null == name
                ? _value.name
                : name // ignore: cast_nullable_to_non_nullable
                      as String,
            comment: null == comment
                ? _value.comment
                : comment // ignore: cast_nullable_to_non_nullable
                      as String,
            emptySpoolWeight: freezed == emptySpoolWeight
                ? _value.emptySpoolWeight
                : emptySpoolWeight // ignore: cast_nullable_to_non_nullable
                      as double?,
            clearEmptySpoolWeight: null == clearEmptySpoolWeight
                ? _value.clearEmptySpoolWeight
                : clearEmptySpoolWeight // ignore: cast_nullable_to_non_nullable
                      as bool,
            extraFields: freezed == extraFields
                ? _value.extraFields
                : extraFields // ignore: cast_nullable_to_non_nullable
                      as Map<String, dynamic>?,
            clearExtraFields: null == clearExtraFields
                ? _value.clearExtraFields
                : clearExtraFields // ignore: cast_nullable_to_non_nullable
                      as bool,
            externalId: freezed == externalId
                ? _value.externalId
                : externalId // ignore: cast_nullable_to_non_nullable
                      as String?,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$ManufacturerUpdateImplCopyWith<$Res>
    implements $ManufacturerUpdateCopyWith<$Res> {
  factory _$$ManufacturerUpdateImplCopyWith(
    _$ManufacturerUpdateImpl value,
    $Res Function(_$ManufacturerUpdateImpl) then,
  ) = __$$ManufacturerUpdateImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    String name,
    String comment,
    double? emptySpoolWeight,
    bool clearEmptySpoolWeight,
    Map<String, dynamic>? extraFields,
    bool clearExtraFields,
    String? externalId,
  });
}

/// @nodoc
class __$$ManufacturerUpdateImplCopyWithImpl<$Res>
    extends _$ManufacturerUpdateCopyWithImpl<$Res, _$ManufacturerUpdateImpl>
    implements _$$ManufacturerUpdateImplCopyWith<$Res> {
  __$$ManufacturerUpdateImplCopyWithImpl(
    _$ManufacturerUpdateImpl _value,
    $Res Function(_$ManufacturerUpdateImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of ManufacturerUpdate
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? name = null,
    Object? comment = null,
    Object? emptySpoolWeight = freezed,
    Object? clearEmptySpoolWeight = null,
    Object? extraFields = freezed,
    Object? clearExtraFields = null,
    Object? externalId = freezed,
  }) {
    return _then(
      _$ManufacturerUpdateImpl(
        name: null == name
            ? _value.name
            : name // ignore: cast_nullable_to_non_nullable
                  as String,
        comment: null == comment
            ? _value.comment
            : comment // ignore: cast_nullable_to_non_nullable
                  as String,
        emptySpoolWeight: freezed == emptySpoolWeight
            ? _value.emptySpoolWeight
            : emptySpoolWeight // ignore: cast_nullable_to_non_nullable
                  as double?,
        clearEmptySpoolWeight: null == clearEmptySpoolWeight
            ? _value.clearEmptySpoolWeight
            : clearEmptySpoolWeight // ignore: cast_nullable_to_non_nullable
                  as bool,
        extraFields: freezed == extraFields
            ? _value._extraFields
            : extraFields // ignore: cast_nullable_to_non_nullable
                  as Map<String, dynamic>?,
        clearExtraFields: null == clearExtraFields
            ? _value.clearExtraFields
            : clearExtraFields // ignore: cast_nullable_to_non_nullable
                  as bool,
        externalId: freezed == externalId
            ? _value.externalId
            : externalId // ignore: cast_nullable_to_non_nullable
                  as String?,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$ManufacturerUpdateImpl extends _ManufacturerUpdate {
  const _$ManufacturerUpdateImpl({
    required this.name,
    this.comment = '',
    this.emptySpoolWeight,
    this.clearEmptySpoolWeight = false,
    final Map<String, dynamic>? extraFields,
    this.clearExtraFields = false,
    this.externalId,
  }) : _extraFields = extraFields,
       super._();

  factory _$ManufacturerUpdateImpl.fromJson(Map<String, dynamic> json) =>
      _$$ManufacturerUpdateImplFromJson(json);

  @override
  final String name;
  @override
  @JsonKey()
  final String comment;

  /// Triple-state semantics — see [spoolUpdateToJson] for the rules.
  /// `emptySpoolWeight: null` + `clearEmptySpoolWeight: false` → omit.
  /// `emptySpoolWeight: <value>` → emit value.
  /// `clearEmptySpoolWeight: true` → emit null (clear on the wire).
  @override
  final double? emptySpoolWeight;
  @override
  @JsonKey()
  final bool clearEmptySpoolWeight;
  final Map<String, dynamic>? _extraFields;
  @override
  Map<String, dynamic>? get extraFields {
    final value = _extraFields;
    if (value == null) return null;
    if (_extraFields is EqualUnmodifiableMapView) return _extraFields;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableMapView(value);
  }

  @override
  @JsonKey()
  final bool clearExtraFields;
  @override
  final String? externalId;

  @override
  String toString() {
    return 'ManufacturerUpdate(name: $name, comment: $comment, emptySpoolWeight: $emptySpoolWeight, clearEmptySpoolWeight: $clearEmptySpoolWeight, extraFields: $extraFields, clearExtraFields: $clearExtraFields, externalId: $externalId)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ManufacturerUpdateImpl &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.comment, comment) || other.comment == comment) &&
            (identical(other.emptySpoolWeight, emptySpoolWeight) ||
                other.emptySpoolWeight == emptySpoolWeight) &&
            (identical(other.clearEmptySpoolWeight, clearEmptySpoolWeight) ||
                other.clearEmptySpoolWeight == clearEmptySpoolWeight) &&
            const DeepCollectionEquality().equals(
              other._extraFields,
              _extraFields,
            ) &&
            (identical(other.clearExtraFields, clearExtraFields) ||
                other.clearExtraFields == clearExtraFields) &&
            (identical(other.externalId, externalId) ||
                other.externalId == externalId));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    name,
    comment,
    emptySpoolWeight,
    clearEmptySpoolWeight,
    const DeepCollectionEquality().hash(_extraFields),
    clearExtraFields,
    externalId,
  );

  /// Create a copy of ManufacturerUpdate
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$ManufacturerUpdateImplCopyWith<_$ManufacturerUpdateImpl> get copyWith =>
      __$$ManufacturerUpdateImplCopyWithImpl<_$ManufacturerUpdateImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$ManufacturerUpdateImplToJson(this);
  }
}

abstract class _ManufacturerUpdate extends ManufacturerUpdate {
  const factory _ManufacturerUpdate({
    required final String name,
    final String comment,
    final double? emptySpoolWeight,
    final bool clearEmptySpoolWeight,
    final Map<String, dynamic>? extraFields,
    final bool clearExtraFields,
    final String? externalId,
  }) = _$ManufacturerUpdateImpl;
  const _ManufacturerUpdate._() : super._();

  factory _ManufacturerUpdate.fromJson(Map<String, dynamic> json) =
      _$ManufacturerUpdateImpl.fromJson;

  @override
  String get name;
  @override
  String get comment;

  /// Triple-state semantics — see [spoolUpdateToJson] for the rules.
  /// `emptySpoolWeight: null` + `clearEmptySpoolWeight: false` → omit.
  /// `emptySpoolWeight: <value>` → emit value.
  /// `clearEmptySpoolWeight: true` → emit null (clear on the wire).
  @override
  double? get emptySpoolWeight;
  @override
  bool get clearEmptySpoolWeight;
  @override
  Map<String, dynamic>? get extraFields;
  @override
  bool get clearExtraFields;
  @override
  String? get externalId;

  /// Create a copy of ManufacturerUpdate
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$ManufacturerUpdateImplCopyWith<_$ManufacturerUpdateImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

ManufacturerOut _$ManufacturerOutFromJson(Map<String, dynamic> json) {
  return _ManufacturerOut.fromJson(json);
}

/// @nodoc
mixin _$ManufacturerOut {
  String get id => throw _privateConstructorUsedError;
  @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
  DateTime? get createdAt => throw _privateConstructorUsedError;
  @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
  DateTime? get updatedAt => throw _privateConstructorUsedError;
  String get name => throw _privateConstructorUsedError;
  String get comment => throw _privateConstructorUsedError;
  double? get emptySpoolWeight => throw _privateConstructorUsedError;
  Map<String, dynamic> get extraFields => throw _privateConstructorUsedError;
  String? get externalId => throw _privateConstructorUsedError;

  /// Serializes this ManufacturerOut to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of ManufacturerOut
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $ManufacturerOutCopyWith<ManufacturerOut> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $ManufacturerOutCopyWith<$Res> {
  factory $ManufacturerOutCopyWith(
    ManufacturerOut value,
    $Res Function(ManufacturerOut) then,
  ) = _$ManufacturerOutCopyWithImpl<$Res, ManufacturerOut>;
  @useResult
  $Res call({
    String id,
    @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
    DateTime? createdAt,
    @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
    DateTime? updatedAt,
    String name,
    String comment,
    double? emptySpoolWeight,
    Map<String, dynamic> extraFields,
    String? externalId,
  });
}

/// @nodoc
class _$ManufacturerOutCopyWithImpl<$Res, $Val extends ManufacturerOut>
    implements $ManufacturerOutCopyWith<$Res> {
  _$ManufacturerOutCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of ManufacturerOut
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? createdAt = freezed,
    Object? updatedAt = freezed,
    Object? name = null,
    Object? comment = null,
    Object? emptySpoolWeight = freezed,
    Object? extraFields = null,
    Object? externalId = freezed,
  }) {
    return _then(
      _value.copyWith(
            id: null == id
                ? _value.id
                : id // ignore: cast_nullable_to_non_nullable
                      as String,
            createdAt: freezed == createdAt
                ? _value.createdAt
                : createdAt // ignore: cast_nullable_to_non_nullable
                      as DateTime?,
            updatedAt: freezed == updatedAt
                ? _value.updatedAt
                : updatedAt // ignore: cast_nullable_to_non_nullable
                      as DateTime?,
            name: null == name
                ? _value.name
                : name // ignore: cast_nullable_to_non_nullable
                      as String,
            comment: null == comment
                ? _value.comment
                : comment // ignore: cast_nullable_to_non_nullable
                      as String,
            emptySpoolWeight: freezed == emptySpoolWeight
                ? _value.emptySpoolWeight
                : emptySpoolWeight // ignore: cast_nullable_to_non_nullable
                      as double?,
            extraFields: null == extraFields
                ? _value.extraFields
                : extraFields // ignore: cast_nullable_to_non_nullable
                      as Map<String, dynamic>,
            externalId: freezed == externalId
                ? _value.externalId
                : externalId // ignore: cast_nullable_to_non_nullable
                      as String?,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$ManufacturerOutImplCopyWith<$Res>
    implements $ManufacturerOutCopyWith<$Res> {
  factory _$$ManufacturerOutImplCopyWith(
    _$ManufacturerOutImpl value,
    $Res Function(_$ManufacturerOutImpl) then,
  ) = __$$ManufacturerOutImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    String id,
    @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
    DateTime? createdAt,
    @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
    DateTime? updatedAt,
    String name,
    String comment,
    double? emptySpoolWeight,
    Map<String, dynamic> extraFields,
    String? externalId,
  });
}

/// @nodoc
class __$$ManufacturerOutImplCopyWithImpl<$Res>
    extends _$ManufacturerOutCopyWithImpl<$Res, _$ManufacturerOutImpl>
    implements _$$ManufacturerOutImplCopyWith<$Res> {
  __$$ManufacturerOutImplCopyWithImpl(
    _$ManufacturerOutImpl _value,
    $Res Function(_$ManufacturerOutImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of ManufacturerOut
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? createdAt = freezed,
    Object? updatedAt = freezed,
    Object? name = null,
    Object? comment = null,
    Object? emptySpoolWeight = freezed,
    Object? extraFields = null,
    Object? externalId = freezed,
  }) {
    return _then(
      _$ManufacturerOutImpl(
        id: null == id
            ? _value.id
            : id // ignore: cast_nullable_to_non_nullable
                  as String,
        createdAt: freezed == createdAt
            ? _value.createdAt
            : createdAt // ignore: cast_nullable_to_non_nullable
                  as DateTime?,
        updatedAt: freezed == updatedAt
            ? _value.updatedAt
            : updatedAt // ignore: cast_nullable_to_non_nullable
                  as DateTime?,
        name: null == name
            ? _value.name
            : name // ignore: cast_nullable_to_non_nullable
                  as String,
        comment: null == comment
            ? _value.comment
            : comment // ignore: cast_nullable_to_non_nullable
                  as String,
        emptySpoolWeight: freezed == emptySpoolWeight
            ? _value.emptySpoolWeight
            : emptySpoolWeight // ignore: cast_nullable_to_non_nullable
                  as double?,
        extraFields: null == extraFields
            ? _value._extraFields
            : extraFields // ignore: cast_nullable_to_non_nullable
                  as Map<String, dynamic>,
        externalId: freezed == externalId
            ? _value.externalId
            : externalId // ignore: cast_nullable_to_non_nullable
                  as String?,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$ManufacturerOutImpl implements _ManufacturerOut {
  const _$ManufacturerOutImpl({
    required this.id,
    @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
    this.createdAt,
    @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
    this.updatedAt,
    required this.name,
    this.comment = '',
    this.emptySpoolWeight,
    final Map<String, dynamic> extraFields = const <String, dynamic>{},
    this.externalId,
  }) : _extraFields = extraFields;

  factory _$ManufacturerOutImpl.fromJson(Map<String, dynamic> json) =>
      _$$ManufacturerOutImplFromJson(json);

  @override
  final String id;
  @override
  @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
  final DateTime? createdAt;
  @override
  @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
  final DateTime? updatedAt;
  @override
  final String name;
  @override
  @JsonKey()
  final String comment;
  @override
  final double? emptySpoolWeight;
  final Map<String, dynamic> _extraFields;
  @override
  @JsonKey()
  Map<String, dynamic> get extraFields {
    if (_extraFields is EqualUnmodifiableMapView) return _extraFields;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableMapView(_extraFields);
  }

  @override
  final String? externalId;

  @override
  String toString() {
    return 'ManufacturerOut(id: $id, createdAt: $createdAt, updatedAt: $updatedAt, name: $name, comment: $comment, emptySpoolWeight: $emptySpoolWeight, extraFields: $extraFields, externalId: $externalId)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ManufacturerOutImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.createdAt, createdAt) ||
                other.createdAt == createdAt) &&
            (identical(other.updatedAt, updatedAt) ||
                other.updatedAt == updatedAt) &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.comment, comment) || other.comment == comment) &&
            (identical(other.emptySpoolWeight, emptySpoolWeight) ||
                other.emptySpoolWeight == emptySpoolWeight) &&
            const DeepCollectionEquality().equals(
              other._extraFields,
              _extraFields,
            ) &&
            (identical(other.externalId, externalId) ||
                other.externalId == externalId));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    id,
    createdAt,
    updatedAt,
    name,
    comment,
    emptySpoolWeight,
    const DeepCollectionEquality().hash(_extraFields),
    externalId,
  );

  /// Create a copy of ManufacturerOut
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$ManufacturerOutImplCopyWith<_$ManufacturerOutImpl> get copyWith =>
      __$$ManufacturerOutImplCopyWithImpl<_$ManufacturerOutImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$ManufacturerOutImplToJson(this);
  }
}

abstract class _ManufacturerOut implements ManufacturerOut {
  const factory _ManufacturerOut({
    required final String id,
    @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
    final DateTime? createdAt,
    @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
    final DateTime? updatedAt,
    required final String name,
    final String comment,
    final double? emptySpoolWeight,
    final Map<String, dynamic> extraFields,
    final String? externalId,
  }) = _$ManufacturerOutImpl;

  factory _ManufacturerOut.fromJson(Map<String, dynamic> json) =
      _$ManufacturerOutImpl.fromJson;

  @override
  String get id;
  @override
  @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
  DateTime? get createdAt;
  @override
  @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
  DateTime? get updatedAt;
  @override
  String get name;
  @override
  String get comment;
  @override
  double? get emptySpoolWeight;
  @override
  Map<String, dynamic> get extraFields;
  @override
  String? get externalId;

  /// Create a copy of ManufacturerOut
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$ManufacturerOutImplCopyWith<_$ManufacturerOutImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

SpoolCreate _$SpoolCreateFromJson(Map<String, dynamic> json) {
  return _SpoolCreate.fromJson(json);
}

/// @nodoc
mixin _$SpoolCreate {
  @JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson)
  double get weightTotal => throw _privateConstructorUsedError;
  @JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson)
  double get weightUsed => throw _privateConstructorUsedError;
  @JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson)
  double get price => throw _privateConstructorUsedError; // Go decodes into time.Time, which needs RFC 3339 — a bare
  // `YYYY-MM-DD` is rejected (the web client appends `T00:00:00Z` too).
  @JsonKey(
    fromJson: _nullableDateTimeFromJson,
    toJson: apiDateWithMidnightUTCOrNull,
  )
  DateTime? get purchaseDate => throw _privateConstructorUsedError;
  String? get lotNumber => throw _privateConstructorUsedError;
  String get notes => throw _privateConstructorUsedError;
  String get visibility => throw _privateConstructorUsedError;
  String get materialId => throw _privateConstructorUsedError;
  String? get locationId => throw _privateConstructorUsedError;
  @JsonKey(fromJson: _nullableDoubleFromJson, toJson: _nullableDoubleToJson)
  double? get volumeTotal => throw _privateConstructorUsedError;
  @JsonKey(fromJson: _nullableDoubleFromJson, toJson: _nullableDoubleToJson)
  double? get emptySpoolWeight => throw _privateConstructorUsedError;
  Map<String, dynamic> get extraFields => throw _privateConstructorUsedError;

  /// Serializes this SpoolCreate to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of SpoolCreate
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $SpoolCreateCopyWith<SpoolCreate> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $SpoolCreateCopyWith<$Res> {
  factory $SpoolCreateCopyWith(
    SpoolCreate value,
    $Res Function(SpoolCreate) then,
  ) = _$SpoolCreateCopyWithImpl<$Res, SpoolCreate>;
  @useResult
  $Res call({
    @JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson)
    double weightTotal,
    @JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson)
    double weightUsed,
    @JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson) double price,
    @JsonKey(
      fromJson: _nullableDateTimeFromJson,
      toJson: apiDateWithMidnightUTCOrNull,
    )
    DateTime? purchaseDate,
    String? lotNumber,
    String notes,
    String visibility,
    String materialId,
    String? locationId,
    @JsonKey(fromJson: _nullableDoubleFromJson, toJson: _nullableDoubleToJson)
    double? volumeTotal,
    @JsonKey(fromJson: _nullableDoubleFromJson, toJson: _nullableDoubleToJson)
    double? emptySpoolWeight,
    Map<String, dynamic> extraFields,
  });
}

/// @nodoc
class _$SpoolCreateCopyWithImpl<$Res, $Val extends SpoolCreate>
    implements $SpoolCreateCopyWith<$Res> {
  _$SpoolCreateCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of SpoolCreate
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? weightTotal = null,
    Object? weightUsed = null,
    Object? price = null,
    Object? purchaseDate = freezed,
    Object? lotNumber = freezed,
    Object? notes = null,
    Object? visibility = null,
    Object? materialId = null,
    Object? locationId = freezed,
    Object? volumeTotal = freezed,
    Object? emptySpoolWeight = freezed,
    Object? extraFields = null,
  }) {
    return _then(
      _value.copyWith(
            weightTotal: null == weightTotal
                ? _value.weightTotal
                : weightTotal // ignore: cast_nullable_to_non_nullable
                      as double,
            weightUsed: null == weightUsed
                ? _value.weightUsed
                : weightUsed // ignore: cast_nullable_to_non_nullable
                      as double,
            price: null == price
                ? _value.price
                : price // ignore: cast_nullable_to_non_nullable
                      as double,
            purchaseDate: freezed == purchaseDate
                ? _value.purchaseDate
                : purchaseDate // ignore: cast_nullable_to_non_nullable
                      as DateTime?,
            lotNumber: freezed == lotNumber
                ? _value.lotNumber
                : lotNumber // ignore: cast_nullable_to_non_nullable
                      as String?,
            notes: null == notes
                ? _value.notes
                : notes // ignore: cast_nullable_to_non_nullable
                      as String,
            visibility: null == visibility
                ? _value.visibility
                : visibility // ignore: cast_nullable_to_non_nullable
                      as String,
            materialId: null == materialId
                ? _value.materialId
                : materialId // ignore: cast_nullable_to_non_nullable
                      as String,
            locationId: freezed == locationId
                ? _value.locationId
                : locationId // ignore: cast_nullable_to_non_nullable
                      as String?,
            volumeTotal: freezed == volumeTotal
                ? _value.volumeTotal
                : volumeTotal // ignore: cast_nullable_to_non_nullable
                      as double?,
            emptySpoolWeight: freezed == emptySpoolWeight
                ? _value.emptySpoolWeight
                : emptySpoolWeight // ignore: cast_nullable_to_non_nullable
                      as double?,
            extraFields: null == extraFields
                ? _value.extraFields
                : extraFields // ignore: cast_nullable_to_non_nullable
                      as Map<String, dynamic>,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$SpoolCreateImplCopyWith<$Res>
    implements $SpoolCreateCopyWith<$Res> {
  factory _$$SpoolCreateImplCopyWith(
    _$SpoolCreateImpl value,
    $Res Function(_$SpoolCreateImpl) then,
  ) = __$$SpoolCreateImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    @JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson)
    double weightTotal,
    @JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson)
    double weightUsed,
    @JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson) double price,
    @JsonKey(
      fromJson: _nullableDateTimeFromJson,
      toJson: apiDateWithMidnightUTCOrNull,
    )
    DateTime? purchaseDate,
    String? lotNumber,
    String notes,
    String visibility,
    String materialId,
    String? locationId,
    @JsonKey(fromJson: _nullableDoubleFromJson, toJson: _nullableDoubleToJson)
    double? volumeTotal,
    @JsonKey(fromJson: _nullableDoubleFromJson, toJson: _nullableDoubleToJson)
    double? emptySpoolWeight,
    Map<String, dynamic> extraFields,
  });
}

/// @nodoc
class __$$SpoolCreateImplCopyWithImpl<$Res>
    extends _$SpoolCreateCopyWithImpl<$Res, _$SpoolCreateImpl>
    implements _$$SpoolCreateImplCopyWith<$Res> {
  __$$SpoolCreateImplCopyWithImpl(
    _$SpoolCreateImpl _value,
    $Res Function(_$SpoolCreateImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of SpoolCreate
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? weightTotal = null,
    Object? weightUsed = null,
    Object? price = null,
    Object? purchaseDate = freezed,
    Object? lotNumber = freezed,
    Object? notes = null,
    Object? visibility = null,
    Object? materialId = null,
    Object? locationId = freezed,
    Object? volumeTotal = freezed,
    Object? emptySpoolWeight = freezed,
    Object? extraFields = null,
  }) {
    return _then(
      _$SpoolCreateImpl(
        weightTotal: null == weightTotal
            ? _value.weightTotal
            : weightTotal // ignore: cast_nullable_to_non_nullable
                  as double,
        weightUsed: null == weightUsed
            ? _value.weightUsed
            : weightUsed // ignore: cast_nullable_to_non_nullable
                  as double,
        price: null == price
            ? _value.price
            : price // ignore: cast_nullable_to_non_nullable
                  as double,
        purchaseDate: freezed == purchaseDate
            ? _value.purchaseDate
            : purchaseDate // ignore: cast_nullable_to_non_nullable
                  as DateTime?,
        lotNumber: freezed == lotNumber
            ? _value.lotNumber
            : lotNumber // ignore: cast_nullable_to_non_nullable
                  as String?,
        notes: null == notes
            ? _value.notes
            : notes // ignore: cast_nullable_to_non_nullable
                  as String,
        visibility: null == visibility
            ? _value.visibility
            : visibility // ignore: cast_nullable_to_non_nullable
                  as String,
        materialId: null == materialId
            ? _value.materialId
            : materialId // ignore: cast_nullable_to_non_nullable
                  as String,
        locationId: freezed == locationId
            ? _value.locationId
            : locationId // ignore: cast_nullable_to_non_nullable
                  as String?,
        volumeTotal: freezed == volumeTotal
            ? _value.volumeTotal
            : volumeTotal // ignore: cast_nullable_to_non_nullable
                  as double?,
        emptySpoolWeight: freezed == emptySpoolWeight
            ? _value.emptySpoolWeight
            : emptySpoolWeight // ignore: cast_nullable_to_non_nullable
                  as double?,
        extraFields: null == extraFields
            ? _value._extraFields
            : extraFields // ignore: cast_nullable_to_non_nullable
                  as Map<String, dynamic>,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$SpoolCreateImpl extends _SpoolCreate {
  const _$SpoolCreateImpl({
    @JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson)
    this.weightTotal = 0,
    @JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson)
    this.weightUsed = 0,
    @JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson) this.price = 0,
    @JsonKey(
      fromJson: _nullableDateTimeFromJson,
      toJson: apiDateWithMidnightUTCOrNull,
    )
    this.purchaseDate,
    this.lotNumber,
    this.notes = '',
    this.visibility = 'home',
    required this.materialId,
    this.locationId,
    @JsonKey(fromJson: _nullableDoubleFromJson, toJson: _nullableDoubleToJson)
    this.volumeTotal,
    @JsonKey(fromJson: _nullableDoubleFromJson, toJson: _nullableDoubleToJson)
    this.emptySpoolWeight,
    final Map<String, dynamic> extraFields = const <String, dynamic>{},
  }) : _extraFields = extraFields,
       super._();

  factory _$SpoolCreateImpl.fromJson(Map<String, dynamic> json) =>
      _$$SpoolCreateImplFromJson(json);

  @override
  @JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson)
  final double weightTotal;
  @override
  @JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson)
  final double weightUsed;
  @override
  @JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson)
  final double price;
  // Go decodes into time.Time, which needs RFC 3339 — a bare
  // `YYYY-MM-DD` is rejected (the web client appends `T00:00:00Z` too).
  @override
  @JsonKey(
    fromJson: _nullableDateTimeFromJson,
    toJson: apiDateWithMidnightUTCOrNull,
  )
  final DateTime? purchaseDate;
  @override
  final String? lotNumber;
  @override
  @JsonKey()
  final String notes;
  @override
  @JsonKey()
  final String visibility;
  @override
  final String materialId;
  @override
  final String? locationId;
  @override
  @JsonKey(fromJson: _nullableDoubleFromJson, toJson: _nullableDoubleToJson)
  final double? volumeTotal;
  @override
  @JsonKey(fromJson: _nullableDoubleFromJson, toJson: _nullableDoubleToJson)
  final double? emptySpoolWeight;
  final Map<String, dynamic> _extraFields;
  @override
  @JsonKey()
  Map<String, dynamic> get extraFields {
    if (_extraFields is EqualUnmodifiableMapView) return _extraFields;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableMapView(_extraFields);
  }

  @override
  String toString() {
    return 'SpoolCreate(weightTotal: $weightTotal, weightUsed: $weightUsed, price: $price, purchaseDate: $purchaseDate, lotNumber: $lotNumber, notes: $notes, visibility: $visibility, materialId: $materialId, locationId: $locationId, volumeTotal: $volumeTotal, emptySpoolWeight: $emptySpoolWeight, extraFields: $extraFields)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$SpoolCreateImpl &&
            (identical(other.weightTotal, weightTotal) ||
                other.weightTotal == weightTotal) &&
            (identical(other.weightUsed, weightUsed) ||
                other.weightUsed == weightUsed) &&
            (identical(other.price, price) || other.price == price) &&
            (identical(other.purchaseDate, purchaseDate) ||
                other.purchaseDate == purchaseDate) &&
            (identical(other.lotNumber, lotNumber) ||
                other.lotNumber == lotNumber) &&
            (identical(other.notes, notes) || other.notes == notes) &&
            (identical(other.visibility, visibility) ||
                other.visibility == visibility) &&
            (identical(other.materialId, materialId) ||
                other.materialId == materialId) &&
            (identical(other.locationId, locationId) ||
                other.locationId == locationId) &&
            (identical(other.volumeTotal, volumeTotal) ||
                other.volumeTotal == volumeTotal) &&
            (identical(other.emptySpoolWeight, emptySpoolWeight) ||
                other.emptySpoolWeight == emptySpoolWeight) &&
            const DeepCollectionEquality().equals(
              other._extraFields,
              _extraFields,
            ));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    weightTotal,
    weightUsed,
    price,
    purchaseDate,
    lotNumber,
    notes,
    visibility,
    materialId,
    locationId,
    volumeTotal,
    emptySpoolWeight,
    const DeepCollectionEquality().hash(_extraFields),
  );

  /// Create a copy of SpoolCreate
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$SpoolCreateImplCopyWith<_$SpoolCreateImpl> get copyWith =>
      __$$SpoolCreateImplCopyWithImpl<_$SpoolCreateImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$SpoolCreateImplToJson(this);
  }
}

abstract class _SpoolCreate extends SpoolCreate {
  const factory _SpoolCreate({
    @JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson)
    final double weightTotal,
    @JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson)
    final double weightUsed,
    @JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson)
    final double price,
    @JsonKey(
      fromJson: _nullableDateTimeFromJson,
      toJson: apiDateWithMidnightUTCOrNull,
    )
    final DateTime? purchaseDate,
    final String? lotNumber,
    final String notes,
    final String visibility,
    required final String materialId,
    final String? locationId,
    @JsonKey(fromJson: _nullableDoubleFromJson, toJson: _nullableDoubleToJson)
    final double? volumeTotal,
    @JsonKey(fromJson: _nullableDoubleFromJson, toJson: _nullableDoubleToJson)
    final double? emptySpoolWeight,
    final Map<String, dynamic> extraFields,
  }) = _$SpoolCreateImpl;
  const _SpoolCreate._() : super._();

  factory _SpoolCreate.fromJson(Map<String, dynamic> json) =
      _$SpoolCreateImpl.fromJson;

  @override
  @JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson)
  double get weightTotal;
  @override
  @JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson)
  double get weightUsed;
  @override
  @JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson)
  double get price; // Go decodes into time.Time, which needs RFC 3339 — a bare
  // `YYYY-MM-DD` is rejected (the web client appends `T00:00:00Z` too).
  @override
  @JsonKey(
    fromJson: _nullableDateTimeFromJson,
    toJson: apiDateWithMidnightUTCOrNull,
  )
  DateTime? get purchaseDate;
  @override
  String? get lotNumber;
  @override
  String get notes;
  @override
  String get visibility;
  @override
  String get materialId;
  @override
  String? get locationId;
  @override
  @JsonKey(fromJson: _nullableDoubleFromJson, toJson: _nullableDoubleToJson)
  double? get volumeTotal;
  @override
  @JsonKey(fromJson: _nullableDoubleFromJson, toJson: _nullableDoubleToJson)
  double? get emptySpoolWeight;
  @override
  Map<String, dynamic> get extraFields;

  /// Create a copy of SpoolCreate
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$SpoolCreateImplCopyWith<_$SpoolCreateImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

SpoolBatchCreate _$SpoolBatchCreateFromJson(Map<String, dynamic> json) {
  return _SpoolBatchCreate.fromJson(json);
}

/// @nodoc
mixin _$SpoolBatchCreate {
  @JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson)
  double get weightTotal => throw _privateConstructorUsedError;
  @JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson)
  double get weightUsed => throw _privateConstructorUsedError;
  @JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson)
  double get price => throw _privateConstructorUsedError; // Go decodes into time.Time, which needs RFC 3339 — a bare
  // `YYYY-MM-DD` is rejected (the web client appends `T00:00:00Z` too).
  @JsonKey(
    fromJson: _nullableDateTimeFromJson,
    toJson: apiDateWithMidnightUTCOrNull,
  )
  DateTime? get purchaseDate => throw _privateConstructorUsedError;
  String? get lotNumber => throw _privateConstructorUsedError;
  String get notes => throw _privateConstructorUsedError;
  String get visibility => throw _privateConstructorUsedError;
  String get materialId => throw _privateConstructorUsedError;
  String? get locationId => throw _privateConstructorUsedError;
  @JsonKey(fromJson: _nullableDoubleFromJson, toJson: _nullableDoubleToJson)
  double? get volumeTotal => throw _privateConstructorUsedError;
  @JsonKey(fromJson: _nullableDoubleFromJson, toJson: _nullableDoubleToJson)
  double? get emptySpoolWeight => throw _privateConstructorUsedError;
  Map<String, dynamic> get extraFields => throw _privateConstructorUsedError;

  /// Backend hard limit is 1..50 per item (divergence not yet numbered —
  /// see `repo_spool.go:51`).
  int get count => throw _privateConstructorUsedError;

  /// Serializes this SpoolBatchCreate to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of SpoolBatchCreate
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $SpoolBatchCreateCopyWith<SpoolBatchCreate> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $SpoolBatchCreateCopyWith<$Res> {
  factory $SpoolBatchCreateCopyWith(
    SpoolBatchCreate value,
    $Res Function(SpoolBatchCreate) then,
  ) = _$SpoolBatchCreateCopyWithImpl<$Res, SpoolBatchCreate>;
  @useResult
  $Res call({
    @JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson)
    double weightTotal,
    @JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson)
    double weightUsed,
    @JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson) double price,
    @JsonKey(
      fromJson: _nullableDateTimeFromJson,
      toJson: apiDateWithMidnightUTCOrNull,
    )
    DateTime? purchaseDate,
    String? lotNumber,
    String notes,
    String visibility,
    String materialId,
    String? locationId,
    @JsonKey(fromJson: _nullableDoubleFromJson, toJson: _nullableDoubleToJson)
    double? volumeTotal,
    @JsonKey(fromJson: _nullableDoubleFromJson, toJson: _nullableDoubleToJson)
    double? emptySpoolWeight,
    Map<String, dynamic> extraFields,
    int count,
  });
}

/// @nodoc
class _$SpoolBatchCreateCopyWithImpl<$Res, $Val extends SpoolBatchCreate>
    implements $SpoolBatchCreateCopyWith<$Res> {
  _$SpoolBatchCreateCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of SpoolBatchCreate
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? weightTotal = null,
    Object? weightUsed = null,
    Object? price = null,
    Object? purchaseDate = freezed,
    Object? lotNumber = freezed,
    Object? notes = null,
    Object? visibility = null,
    Object? materialId = null,
    Object? locationId = freezed,
    Object? volumeTotal = freezed,
    Object? emptySpoolWeight = freezed,
    Object? extraFields = null,
    Object? count = null,
  }) {
    return _then(
      _value.copyWith(
            weightTotal: null == weightTotal
                ? _value.weightTotal
                : weightTotal // ignore: cast_nullable_to_non_nullable
                      as double,
            weightUsed: null == weightUsed
                ? _value.weightUsed
                : weightUsed // ignore: cast_nullable_to_non_nullable
                      as double,
            price: null == price
                ? _value.price
                : price // ignore: cast_nullable_to_non_nullable
                      as double,
            purchaseDate: freezed == purchaseDate
                ? _value.purchaseDate
                : purchaseDate // ignore: cast_nullable_to_non_nullable
                      as DateTime?,
            lotNumber: freezed == lotNumber
                ? _value.lotNumber
                : lotNumber // ignore: cast_nullable_to_non_nullable
                      as String?,
            notes: null == notes
                ? _value.notes
                : notes // ignore: cast_nullable_to_non_nullable
                      as String,
            visibility: null == visibility
                ? _value.visibility
                : visibility // ignore: cast_nullable_to_non_nullable
                      as String,
            materialId: null == materialId
                ? _value.materialId
                : materialId // ignore: cast_nullable_to_non_nullable
                      as String,
            locationId: freezed == locationId
                ? _value.locationId
                : locationId // ignore: cast_nullable_to_non_nullable
                      as String?,
            volumeTotal: freezed == volumeTotal
                ? _value.volumeTotal
                : volumeTotal // ignore: cast_nullable_to_non_nullable
                      as double?,
            emptySpoolWeight: freezed == emptySpoolWeight
                ? _value.emptySpoolWeight
                : emptySpoolWeight // ignore: cast_nullable_to_non_nullable
                      as double?,
            extraFields: null == extraFields
                ? _value.extraFields
                : extraFields // ignore: cast_nullable_to_non_nullable
                      as Map<String, dynamic>,
            count: null == count
                ? _value.count
                : count // ignore: cast_nullable_to_non_nullable
                      as int,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$SpoolBatchCreateImplCopyWith<$Res>
    implements $SpoolBatchCreateCopyWith<$Res> {
  factory _$$SpoolBatchCreateImplCopyWith(
    _$SpoolBatchCreateImpl value,
    $Res Function(_$SpoolBatchCreateImpl) then,
  ) = __$$SpoolBatchCreateImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    @JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson)
    double weightTotal,
    @JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson)
    double weightUsed,
    @JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson) double price,
    @JsonKey(
      fromJson: _nullableDateTimeFromJson,
      toJson: apiDateWithMidnightUTCOrNull,
    )
    DateTime? purchaseDate,
    String? lotNumber,
    String notes,
    String visibility,
    String materialId,
    String? locationId,
    @JsonKey(fromJson: _nullableDoubleFromJson, toJson: _nullableDoubleToJson)
    double? volumeTotal,
    @JsonKey(fromJson: _nullableDoubleFromJson, toJson: _nullableDoubleToJson)
    double? emptySpoolWeight,
    Map<String, dynamic> extraFields,
    int count,
  });
}

/// @nodoc
class __$$SpoolBatchCreateImplCopyWithImpl<$Res>
    extends _$SpoolBatchCreateCopyWithImpl<$Res, _$SpoolBatchCreateImpl>
    implements _$$SpoolBatchCreateImplCopyWith<$Res> {
  __$$SpoolBatchCreateImplCopyWithImpl(
    _$SpoolBatchCreateImpl _value,
    $Res Function(_$SpoolBatchCreateImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of SpoolBatchCreate
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? weightTotal = null,
    Object? weightUsed = null,
    Object? price = null,
    Object? purchaseDate = freezed,
    Object? lotNumber = freezed,
    Object? notes = null,
    Object? visibility = null,
    Object? materialId = null,
    Object? locationId = freezed,
    Object? volumeTotal = freezed,
    Object? emptySpoolWeight = freezed,
    Object? extraFields = null,
    Object? count = null,
  }) {
    return _then(
      _$SpoolBatchCreateImpl(
        weightTotal: null == weightTotal
            ? _value.weightTotal
            : weightTotal // ignore: cast_nullable_to_non_nullable
                  as double,
        weightUsed: null == weightUsed
            ? _value.weightUsed
            : weightUsed // ignore: cast_nullable_to_non_nullable
                  as double,
        price: null == price
            ? _value.price
            : price // ignore: cast_nullable_to_non_nullable
                  as double,
        purchaseDate: freezed == purchaseDate
            ? _value.purchaseDate
            : purchaseDate // ignore: cast_nullable_to_non_nullable
                  as DateTime?,
        lotNumber: freezed == lotNumber
            ? _value.lotNumber
            : lotNumber // ignore: cast_nullable_to_non_nullable
                  as String?,
        notes: null == notes
            ? _value.notes
            : notes // ignore: cast_nullable_to_non_nullable
                  as String,
        visibility: null == visibility
            ? _value.visibility
            : visibility // ignore: cast_nullable_to_non_nullable
                  as String,
        materialId: null == materialId
            ? _value.materialId
            : materialId // ignore: cast_nullable_to_non_nullable
                  as String,
        locationId: freezed == locationId
            ? _value.locationId
            : locationId // ignore: cast_nullable_to_non_nullable
                  as String?,
        volumeTotal: freezed == volumeTotal
            ? _value.volumeTotal
            : volumeTotal // ignore: cast_nullable_to_non_nullable
                  as double?,
        emptySpoolWeight: freezed == emptySpoolWeight
            ? _value.emptySpoolWeight
            : emptySpoolWeight // ignore: cast_nullable_to_non_nullable
                  as double?,
        extraFields: null == extraFields
            ? _value._extraFields
            : extraFields // ignore: cast_nullable_to_non_nullable
                  as Map<String, dynamic>,
        count: null == count
            ? _value.count
            : count // ignore: cast_nullable_to_non_nullable
                  as int,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$SpoolBatchCreateImpl implements _SpoolBatchCreate {
  const _$SpoolBatchCreateImpl({
    @JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson)
    this.weightTotal = 0,
    @JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson)
    this.weightUsed = 0,
    @JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson) this.price = 0,
    @JsonKey(
      fromJson: _nullableDateTimeFromJson,
      toJson: apiDateWithMidnightUTCOrNull,
    )
    this.purchaseDate,
    this.lotNumber,
    this.notes = '',
    this.visibility = 'home',
    required this.materialId,
    this.locationId,
    @JsonKey(fromJson: _nullableDoubleFromJson, toJson: _nullableDoubleToJson)
    this.volumeTotal,
    @JsonKey(fromJson: _nullableDoubleFromJson, toJson: _nullableDoubleToJson)
    this.emptySpoolWeight,
    final Map<String, dynamic> extraFields = const <String, dynamic>{},
    this.count = 1,
  }) : _extraFields = extraFields;

  factory _$SpoolBatchCreateImpl.fromJson(Map<String, dynamic> json) =>
      _$$SpoolBatchCreateImplFromJson(json);

  @override
  @JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson)
  final double weightTotal;
  @override
  @JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson)
  final double weightUsed;
  @override
  @JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson)
  final double price;
  // Go decodes into time.Time, which needs RFC 3339 — a bare
  // `YYYY-MM-DD` is rejected (the web client appends `T00:00:00Z` too).
  @override
  @JsonKey(
    fromJson: _nullableDateTimeFromJson,
    toJson: apiDateWithMidnightUTCOrNull,
  )
  final DateTime? purchaseDate;
  @override
  final String? lotNumber;
  @override
  @JsonKey()
  final String notes;
  @override
  @JsonKey()
  final String visibility;
  @override
  final String materialId;
  @override
  final String? locationId;
  @override
  @JsonKey(fromJson: _nullableDoubleFromJson, toJson: _nullableDoubleToJson)
  final double? volumeTotal;
  @override
  @JsonKey(fromJson: _nullableDoubleFromJson, toJson: _nullableDoubleToJson)
  final double? emptySpoolWeight;
  final Map<String, dynamic> _extraFields;
  @override
  @JsonKey()
  Map<String, dynamic> get extraFields {
    if (_extraFields is EqualUnmodifiableMapView) return _extraFields;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableMapView(_extraFields);
  }

  /// Backend hard limit is 1..50 per item (divergence not yet numbered —
  /// see `repo_spool.go:51`).
  @override
  @JsonKey()
  final int count;

  @override
  String toString() {
    return 'SpoolBatchCreate(weightTotal: $weightTotal, weightUsed: $weightUsed, price: $price, purchaseDate: $purchaseDate, lotNumber: $lotNumber, notes: $notes, visibility: $visibility, materialId: $materialId, locationId: $locationId, volumeTotal: $volumeTotal, emptySpoolWeight: $emptySpoolWeight, extraFields: $extraFields, count: $count)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$SpoolBatchCreateImpl &&
            (identical(other.weightTotal, weightTotal) ||
                other.weightTotal == weightTotal) &&
            (identical(other.weightUsed, weightUsed) ||
                other.weightUsed == weightUsed) &&
            (identical(other.price, price) || other.price == price) &&
            (identical(other.purchaseDate, purchaseDate) ||
                other.purchaseDate == purchaseDate) &&
            (identical(other.lotNumber, lotNumber) ||
                other.lotNumber == lotNumber) &&
            (identical(other.notes, notes) || other.notes == notes) &&
            (identical(other.visibility, visibility) ||
                other.visibility == visibility) &&
            (identical(other.materialId, materialId) ||
                other.materialId == materialId) &&
            (identical(other.locationId, locationId) ||
                other.locationId == locationId) &&
            (identical(other.volumeTotal, volumeTotal) ||
                other.volumeTotal == volumeTotal) &&
            (identical(other.emptySpoolWeight, emptySpoolWeight) ||
                other.emptySpoolWeight == emptySpoolWeight) &&
            const DeepCollectionEquality().equals(
              other._extraFields,
              _extraFields,
            ) &&
            (identical(other.count, count) || other.count == count));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    weightTotal,
    weightUsed,
    price,
    purchaseDate,
    lotNumber,
    notes,
    visibility,
    materialId,
    locationId,
    volumeTotal,
    emptySpoolWeight,
    const DeepCollectionEquality().hash(_extraFields),
    count,
  );

  /// Create a copy of SpoolBatchCreate
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$SpoolBatchCreateImplCopyWith<_$SpoolBatchCreateImpl> get copyWith =>
      __$$SpoolBatchCreateImplCopyWithImpl<_$SpoolBatchCreateImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$SpoolBatchCreateImplToJson(this);
  }
}

abstract class _SpoolBatchCreate implements SpoolBatchCreate {
  const factory _SpoolBatchCreate({
    @JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson)
    final double weightTotal,
    @JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson)
    final double weightUsed,
    @JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson)
    final double price,
    @JsonKey(
      fromJson: _nullableDateTimeFromJson,
      toJson: apiDateWithMidnightUTCOrNull,
    )
    final DateTime? purchaseDate,
    final String? lotNumber,
    final String notes,
    final String visibility,
    required final String materialId,
    final String? locationId,
    @JsonKey(fromJson: _nullableDoubleFromJson, toJson: _nullableDoubleToJson)
    final double? volumeTotal,
    @JsonKey(fromJson: _nullableDoubleFromJson, toJson: _nullableDoubleToJson)
    final double? emptySpoolWeight,
    final Map<String, dynamic> extraFields,
    final int count,
  }) = _$SpoolBatchCreateImpl;

  factory _SpoolBatchCreate.fromJson(Map<String, dynamic> json) =
      _$SpoolBatchCreateImpl.fromJson;

  @override
  @JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson)
  double get weightTotal;
  @override
  @JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson)
  double get weightUsed;
  @override
  @JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson)
  double get price; // Go decodes into time.Time, which needs RFC 3339 — a bare
  // `YYYY-MM-DD` is rejected (the web client appends `T00:00:00Z` too).
  @override
  @JsonKey(
    fromJson: _nullableDateTimeFromJson,
    toJson: apiDateWithMidnightUTCOrNull,
  )
  DateTime? get purchaseDate;
  @override
  String? get lotNumber;
  @override
  String get notes;
  @override
  String get visibility;
  @override
  String get materialId;
  @override
  String? get locationId;
  @override
  @JsonKey(fromJson: _nullableDoubleFromJson, toJson: _nullableDoubleToJson)
  double? get volumeTotal;
  @override
  @JsonKey(fromJson: _nullableDoubleFromJson, toJson: _nullableDoubleToJson)
  double? get emptySpoolWeight;
  @override
  Map<String, dynamic> get extraFields;

  /// Backend hard limit is 1..50 per item (divergence not yet numbered —
  /// see `repo_spool.go:51`).
  @override
  int get count;

  /// Create a copy of SpoolBatchCreate
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$SpoolBatchCreateImplCopyWith<_$SpoolBatchCreateImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

SpoolUpdate _$SpoolUpdateFromJson(Map<String, dynamic> json) {
  return _SpoolUpdate.fromJson(json);
}

/// @nodoc
mixin _$SpoolUpdate {
  @JsonKey(fromJson: _nullableDoubleFromJson, toJson: _nullableDoubleToJson)
  double? get weightTotal => throw _privateConstructorUsedError;
  @JsonKey(fromJson: _nullableDoubleFromJson, toJson: _nullableDoubleToJson)
  double? get price => throw _privateConstructorUsedError;
  @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateOnlyOrNull)
  DateTime? get purchaseDate => throw _privateConstructorUsedError;
  @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
  DateTime? get openedAt => throw _privateConstructorUsedError;
  bool? get archived => throw _privateConstructorUsedError;
  String? get lotNumber => throw _privateConstructorUsedError;
  String? get notes => throw _privateConstructorUsedError;
  String? get visibility => throw _privateConstructorUsedError;
  String? get materialId => throw _privateConstructorUsedError;

  /// Triple-state semantics — see [spoolUpdateToJson] for the wire rules.
  /// `locationId: null` + `clearLocationId: false` → omit (keep existing).
  /// `locationId: <uuid>` → emit uuid (set).
  /// `clearLocationId: true` → emit null + flag (explicit clear).
  String? get locationId => throw _privateConstructorUsedError;
  bool get clearLocationId => throw _privateConstructorUsedError;
  @JsonKey(fromJson: _nullableDoubleFromJson, toJson: _nullableDoubleToJson)
  double? get volumeTotal => throw _privateConstructorUsedError;
  @JsonKey(fromJson: _nullableDoubleFromJson, toJson: _nullableDoubleToJson)
  double? get volumeUsed => throw _privateConstructorUsedError;
  @JsonKey(fromJson: _nullableDoubleFromJson, toJson: _nullableDoubleToJson)
  double? get emptySpoolWeight => throw _privateConstructorUsedError;

  /// Triple-state pattern: omit (null + clear=false) → don't touch;
  /// present map → set; `clearExtraFields: true` → emit null (clear).
  Map<String, dynamic>? get extraFields => throw _privateConstructorUsedError;
  bool get clearExtraFields => throw _privateConstructorUsedError;

  /// Serializes this SpoolUpdate to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of SpoolUpdate
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $SpoolUpdateCopyWith<SpoolUpdate> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $SpoolUpdateCopyWith<$Res> {
  factory $SpoolUpdateCopyWith(
    SpoolUpdate value,
    $Res Function(SpoolUpdate) then,
  ) = _$SpoolUpdateCopyWithImpl<$Res, SpoolUpdate>;
  @useResult
  $Res call({
    @JsonKey(fromJson: _nullableDoubleFromJson, toJson: _nullableDoubleToJson)
    double? weightTotal,
    @JsonKey(fromJson: _nullableDoubleFromJson, toJson: _nullableDoubleToJson)
    double? price,
    @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateOnlyOrNull)
    DateTime? purchaseDate,
    @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
    DateTime? openedAt,
    bool? archived,
    String? lotNumber,
    String? notes,
    String? visibility,
    String? materialId,
    String? locationId,
    bool clearLocationId,
    @JsonKey(fromJson: _nullableDoubleFromJson, toJson: _nullableDoubleToJson)
    double? volumeTotal,
    @JsonKey(fromJson: _nullableDoubleFromJson, toJson: _nullableDoubleToJson)
    double? volumeUsed,
    @JsonKey(fromJson: _nullableDoubleFromJson, toJson: _nullableDoubleToJson)
    double? emptySpoolWeight,
    Map<String, dynamic>? extraFields,
    bool clearExtraFields,
  });
}

/// @nodoc
class _$SpoolUpdateCopyWithImpl<$Res, $Val extends SpoolUpdate>
    implements $SpoolUpdateCopyWith<$Res> {
  _$SpoolUpdateCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of SpoolUpdate
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? weightTotal = freezed,
    Object? price = freezed,
    Object? purchaseDate = freezed,
    Object? openedAt = freezed,
    Object? archived = freezed,
    Object? lotNumber = freezed,
    Object? notes = freezed,
    Object? visibility = freezed,
    Object? materialId = freezed,
    Object? locationId = freezed,
    Object? clearLocationId = null,
    Object? volumeTotal = freezed,
    Object? volumeUsed = freezed,
    Object? emptySpoolWeight = freezed,
    Object? extraFields = freezed,
    Object? clearExtraFields = null,
  }) {
    return _then(
      _value.copyWith(
            weightTotal: freezed == weightTotal
                ? _value.weightTotal
                : weightTotal // ignore: cast_nullable_to_non_nullable
                      as double?,
            price: freezed == price
                ? _value.price
                : price // ignore: cast_nullable_to_non_nullable
                      as double?,
            purchaseDate: freezed == purchaseDate
                ? _value.purchaseDate
                : purchaseDate // ignore: cast_nullable_to_non_nullable
                      as DateTime?,
            openedAt: freezed == openedAt
                ? _value.openedAt
                : openedAt // ignore: cast_nullable_to_non_nullable
                      as DateTime?,
            archived: freezed == archived
                ? _value.archived
                : archived // ignore: cast_nullable_to_non_nullable
                      as bool?,
            lotNumber: freezed == lotNumber
                ? _value.lotNumber
                : lotNumber // ignore: cast_nullable_to_non_nullable
                      as String?,
            notes: freezed == notes
                ? _value.notes
                : notes // ignore: cast_nullable_to_non_nullable
                      as String?,
            visibility: freezed == visibility
                ? _value.visibility
                : visibility // ignore: cast_nullable_to_non_nullable
                      as String?,
            materialId: freezed == materialId
                ? _value.materialId
                : materialId // ignore: cast_nullable_to_non_nullable
                      as String?,
            locationId: freezed == locationId
                ? _value.locationId
                : locationId // ignore: cast_nullable_to_non_nullable
                      as String?,
            clearLocationId: null == clearLocationId
                ? _value.clearLocationId
                : clearLocationId // ignore: cast_nullable_to_non_nullable
                      as bool,
            volumeTotal: freezed == volumeTotal
                ? _value.volumeTotal
                : volumeTotal // ignore: cast_nullable_to_non_nullable
                      as double?,
            volumeUsed: freezed == volumeUsed
                ? _value.volumeUsed
                : volumeUsed // ignore: cast_nullable_to_non_nullable
                      as double?,
            emptySpoolWeight: freezed == emptySpoolWeight
                ? _value.emptySpoolWeight
                : emptySpoolWeight // ignore: cast_nullable_to_non_nullable
                      as double?,
            extraFields: freezed == extraFields
                ? _value.extraFields
                : extraFields // ignore: cast_nullable_to_non_nullable
                      as Map<String, dynamic>?,
            clearExtraFields: null == clearExtraFields
                ? _value.clearExtraFields
                : clearExtraFields // ignore: cast_nullable_to_non_nullable
                      as bool,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$SpoolUpdateImplCopyWith<$Res>
    implements $SpoolUpdateCopyWith<$Res> {
  factory _$$SpoolUpdateImplCopyWith(
    _$SpoolUpdateImpl value,
    $Res Function(_$SpoolUpdateImpl) then,
  ) = __$$SpoolUpdateImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    @JsonKey(fromJson: _nullableDoubleFromJson, toJson: _nullableDoubleToJson)
    double? weightTotal,
    @JsonKey(fromJson: _nullableDoubleFromJson, toJson: _nullableDoubleToJson)
    double? price,
    @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateOnlyOrNull)
    DateTime? purchaseDate,
    @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
    DateTime? openedAt,
    bool? archived,
    String? lotNumber,
    String? notes,
    String? visibility,
    String? materialId,
    String? locationId,
    bool clearLocationId,
    @JsonKey(fromJson: _nullableDoubleFromJson, toJson: _nullableDoubleToJson)
    double? volumeTotal,
    @JsonKey(fromJson: _nullableDoubleFromJson, toJson: _nullableDoubleToJson)
    double? volumeUsed,
    @JsonKey(fromJson: _nullableDoubleFromJson, toJson: _nullableDoubleToJson)
    double? emptySpoolWeight,
    Map<String, dynamic>? extraFields,
    bool clearExtraFields,
  });
}

/// @nodoc
class __$$SpoolUpdateImplCopyWithImpl<$Res>
    extends _$SpoolUpdateCopyWithImpl<$Res, _$SpoolUpdateImpl>
    implements _$$SpoolUpdateImplCopyWith<$Res> {
  __$$SpoolUpdateImplCopyWithImpl(
    _$SpoolUpdateImpl _value,
    $Res Function(_$SpoolUpdateImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of SpoolUpdate
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? weightTotal = freezed,
    Object? price = freezed,
    Object? purchaseDate = freezed,
    Object? openedAt = freezed,
    Object? archived = freezed,
    Object? lotNumber = freezed,
    Object? notes = freezed,
    Object? visibility = freezed,
    Object? materialId = freezed,
    Object? locationId = freezed,
    Object? clearLocationId = null,
    Object? volumeTotal = freezed,
    Object? volumeUsed = freezed,
    Object? emptySpoolWeight = freezed,
    Object? extraFields = freezed,
    Object? clearExtraFields = null,
  }) {
    return _then(
      _$SpoolUpdateImpl(
        weightTotal: freezed == weightTotal
            ? _value.weightTotal
            : weightTotal // ignore: cast_nullable_to_non_nullable
                  as double?,
        price: freezed == price
            ? _value.price
            : price // ignore: cast_nullable_to_non_nullable
                  as double?,
        purchaseDate: freezed == purchaseDate
            ? _value.purchaseDate
            : purchaseDate // ignore: cast_nullable_to_non_nullable
                  as DateTime?,
        openedAt: freezed == openedAt
            ? _value.openedAt
            : openedAt // ignore: cast_nullable_to_non_nullable
                  as DateTime?,
        archived: freezed == archived
            ? _value.archived
            : archived // ignore: cast_nullable_to_non_nullable
                  as bool?,
        lotNumber: freezed == lotNumber
            ? _value.lotNumber
            : lotNumber // ignore: cast_nullable_to_non_nullable
                  as String?,
        notes: freezed == notes
            ? _value.notes
            : notes // ignore: cast_nullable_to_non_nullable
                  as String?,
        visibility: freezed == visibility
            ? _value.visibility
            : visibility // ignore: cast_nullable_to_non_nullable
                  as String?,
        materialId: freezed == materialId
            ? _value.materialId
            : materialId // ignore: cast_nullable_to_non_nullable
                  as String?,
        locationId: freezed == locationId
            ? _value.locationId
            : locationId // ignore: cast_nullable_to_non_nullable
                  as String?,
        clearLocationId: null == clearLocationId
            ? _value.clearLocationId
            : clearLocationId // ignore: cast_nullable_to_non_nullable
                  as bool,
        volumeTotal: freezed == volumeTotal
            ? _value.volumeTotal
            : volumeTotal // ignore: cast_nullable_to_non_nullable
                  as double?,
        volumeUsed: freezed == volumeUsed
            ? _value.volumeUsed
            : volumeUsed // ignore: cast_nullable_to_non_nullable
                  as double?,
        emptySpoolWeight: freezed == emptySpoolWeight
            ? _value.emptySpoolWeight
            : emptySpoolWeight // ignore: cast_nullable_to_non_nullable
                  as double?,
        extraFields: freezed == extraFields
            ? _value._extraFields
            : extraFields // ignore: cast_nullable_to_non_nullable
                  as Map<String, dynamic>?,
        clearExtraFields: null == clearExtraFields
            ? _value.clearExtraFields
            : clearExtraFields // ignore: cast_nullable_to_non_nullable
                  as bool,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$SpoolUpdateImpl extends _SpoolUpdate {
  const _$SpoolUpdateImpl({
    @JsonKey(fromJson: _nullableDoubleFromJson, toJson: _nullableDoubleToJson)
    this.weightTotal,
    @JsonKey(fromJson: _nullableDoubleFromJson, toJson: _nullableDoubleToJson)
    this.price,
    @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateOnlyOrNull)
    this.purchaseDate,
    @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
    this.openedAt,
    this.archived,
    this.lotNumber,
    this.notes,
    this.visibility,
    this.materialId,
    this.locationId,
    this.clearLocationId = false,
    @JsonKey(fromJson: _nullableDoubleFromJson, toJson: _nullableDoubleToJson)
    this.volumeTotal,
    @JsonKey(fromJson: _nullableDoubleFromJson, toJson: _nullableDoubleToJson)
    this.volumeUsed,
    @JsonKey(fromJson: _nullableDoubleFromJson, toJson: _nullableDoubleToJson)
    this.emptySpoolWeight,
    final Map<String, dynamic>? extraFields,
    this.clearExtraFields = false,
  }) : _extraFields = extraFields,
       super._();

  factory _$SpoolUpdateImpl.fromJson(Map<String, dynamic> json) =>
      _$$SpoolUpdateImplFromJson(json);

  @override
  @JsonKey(fromJson: _nullableDoubleFromJson, toJson: _nullableDoubleToJson)
  final double? weightTotal;
  @override
  @JsonKey(fromJson: _nullableDoubleFromJson, toJson: _nullableDoubleToJson)
  final double? price;
  @override
  @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateOnlyOrNull)
  final DateTime? purchaseDate;
  @override
  @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
  final DateTime? openedAt;
  @override
  final bool? archived;
  @override
  final String? lotNumber;
  @override
  final String? notes;
  @override
  final String? visibility;
  @override
  final String? materialId;

  /// Triple-state semantics — see [spoolUpdateToJson] for the wire rules.
  /// `locationId: null` + `clearLocationId: false` → omit (keep existing).
  /// `locationId: <uuid>` → emit uuid (set).
  /// `clearLocationId: true` → emit null + flag (explicit clear).
  @override
  final String? locationId;
  @override
  @JsonKey()
  final bool clearLocationId;
  @override
  @JsonKey(fromJson: _nullableDoubleFromJson, toJson: _nullableDoubleToJson)
  final double? volumeTotal;
  @override
  @JsonKey(fromJson: _nullableDoubleFromJson, toJson: _nullableDoubleToJson)
  final double? volumeUsed;
  @override
  @JsonKey(fromJson: _nullableDoubleFromJson, toJson: _nullableDoubleToJson)
  final double? emptySpoolWeight;

  /// Triple-state pattern: omit (null + clear=false) → don't touch;
  /// present map → set; `clearExtraFields: true` → emit null (clear).
  final Map<String, dynamic>? _extraFields;

  /// Triple-state pattern: omit (null + clear=false) → don't touch;
  /// present map → set; `clearExtraFields: true` → emit null (clear).
  @override
  Map<String, dynamic>? get extraFields {
    final value = _extraFields;
    if (value == null) return null;
    if (_extraFields is EqualUnmodifiableMapView) return _extraFields;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableMapView(value);
  }

  @override
  @JsonKey()
  final bool clearExtraFields;

  @override
  String toString() {
    return 'SpoolUpdate(weightTotal: $weightTotal, price: $price, purchaseDate: $purchaseDate, openedAt: $openedAt, archived: $archived, lotNumber: $lotNumber, notes: $notes, visibility: $visibility, materialId: $materialId, locationId: $locationId, clearLocationId: $clearLocationId, volumeTotal: $volumeTotal, volumeUsed: $volumeUsed, emptySpoolWeight: $emptySpoolWeight, extraFields: $extraFields, clearExtraFields: $clearExtraFields)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$SpoolUpdateImpl &&
            (identical(other.weightTotal, weightTotal) ||
                other.weightTotal == weightTotal) &&
            (identical(other.price, price) || other.price == price) &&
            (identical(other.purchaseDate, purchaseDate) ||
                other.purchaseDate == purchaseDate) &&
            (identical(other.openedAt, openedAt) ||
                other.openedAt == openedAt) &&
            (identical(other.archived, archived) ||
                other.archived == archived) &&
            (identical(other.lotNumber, lotNumber) ||
                other.lotNumber == lotNumber) &&
            (identical(other.notes, notes) || other.notes == notes) &&
            (identical(other.visibility, visibility) ||
                other.visibility == visibility) &&
            (identical(other.materialId, materialId) ||
                other.materialId == materialId) &&
            (identical(other.locationId, locationId) ||
                other.locationId == locationId) &&
            (identical(other.clearLocationId, clearLocationId) ||
                other.clearLocationId == clearLocationId) &&
            (identical(other.volumeTotal, volumeTotal) ||
                other.volumeTotal == volumeTotal) &&
            (identical(other.volumeUsed, volumeUsed) ||
                other.volumeUsed == volumeUsed) &&
            (identical(other.emptySpoolWeight, emptySpoolWeight) ||
                other.emptySpoolWeight == emptySpoolWeight) &&
            const DeepCollectionEquality().equals(
              other._extraFields,
              _extraFields,
            ) &&
            (identical(other.clearExtraFields, clearExtraFields) ||
                other.clearExtraFields == clearExtraFields));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    weightTotal,
    price,
    purchaseDate,
    openedAt,
    archived,
    lotNumber,
    notes,
    visibility,
    materialId,
    locationId,
    clearLocationId,
    volumeTotal,
    volumeUsed,
    emptySpoolWeight,
    const DeepCollectionEquality().hash(_extraFields),
    clearExtraFields,
  );

  /// Create a copy of SpoolUpdate
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$SpoolUpdateImplCopyWith<_$SpoolUpdateImpl> get copyWith =>
      __$$SpoolUpdateImplCopyWithImpl<_$SpoolUpdateImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$SpoolUpdateImplToJson(this);
  }
}

abstract class _SpoolUpdate extends SpoolUpdate {
  const factory _SpoolUpdate({
    @JsonKey(fromJson: _nullableDoubleFromJson, toJson: _nullableDoubleToJson)
    final double? weightTotal,
    @JsonKey(fromJson: _nullableDoubleFromJson, toJson: _nullableDoubleToJson)
    final double? price,
    @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateOnlyOrNull)
    final DateTime? purchaseDate,
    @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
    final DateTime? openedAt,
    final bool? archived,
    final String? lotNumber,
    final String? notes,
    final String? visibility,
    final String? materialId,
    final String? locationId,
    final bool clearLocationId,
    @JsonKey(fromJson: _nullableDoubleFromJson, toJson: _nullableDoubleToJson)
    final double? volumeTotal,
    @JsonKey(fromJson: _nullableDoubleFromJson, toJson: _nullableDoubleToJson)
    final double? volumeUsed,
    @JsonKey(fromJson: _nullableDoubleFromJson, toJson: _nullableDoubleToJson)
    final double? emptySpoolWeight,
    final Map<String, dynamic>? extraFields,
    final bool clearExtraFields,
  }) = _$SpoolUpdateImpl;
  const _SpoolUpdate._() : super._();

  factory _SpoolUpdate.fromJson(Map<String, dynamic> json) =
      _$SpoolUpdateImpl.fromJson;

  @override
  @JsonKey(fromJson: _nullableDoubleFromJson, toJson: _nullableDoubleToJson)
  double? get weightTotal;
  @override
  @JsonKey(fromJson: _nullableDoubleFromJson, toJson: _nullableDoubleToJson)
  double? get price;
  @override
  @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateOnlyOrNull)
  DateTime? get purchaseDate;
  @override
  @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
  DateTime? get openedAt;
  @override
  bool? get archived;
  @override
  String? get lotNumber;
  @override
  String? get notes;
  @override
  String? get visibility;
  @override
  String? get materialId;

  /// Triple-state semantics — see [spoolUpdateToJson] for the wire rules.
  /// `locationId: null` + `clearLocationId: false` → omit (keep existing).
  /// `locationId: <uuid>` → emit uuid (set).
  /// `clearLocationId: true` → emit null + flag (explicit clear).
  @override
  String? get locationId;
  @override
  bool get clearLocationId;
  @override
  @JsonKey(fromJson: _nullableDoubleFromJson, toJson: _nullableDoubleToJson)
  double? get volumeTotal;
  @override
  @JsonKey(fromJson: _nullableDoubleFromJson, toJson: _nullableDoubleToJson)
  double? get volumeUsed;
  @override
  @JsonKey(fromJson: _nullableDoubleFromJson, toJson: _nullableDoubleToJson)
  double? get emptySpoolWeight;

  /// Triple-state pattern: omit (null + clear=false) → don't touch;
  /// present map → set; `clearExtraFields: true` → emit null (clear).
  @override
  Map<String, dynamic>? get extraFields;
  @override
  bool get clearExtraFields;

  /// Create a copy of SpoolUpdate
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$SpoolUpdateImplCopyWith<_$SpoolUpdateImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

SpoolOut _$SpoolOutFromJson(Map<String, dynamic> json) {
  return _SpoolOut.fromJson(json);
}

/// @nodoc
mixin _$SpoolOut {
  String get id => throw _privateConstructorUsedError;
  @JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson)
  double get weightTotal => throw _privateConstructorUsedError;
  @JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson)
  double get weightUsed => throw _privateConstructorUsedError;
  @JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson)
  double get weightRemaining => throw _privateConstructorUsedError;
  @JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson)
  double get percentRemaining => throw _privateConstructorUsedError;
  @JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson)
  double get price => throw _privateConstructorUsedError;
  @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateOnlyOrNull)
  DateTime? get purchaseDate => throw _privateConstructorUsedError;
  @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
  DateTime? get openedAt => throw _privateConstructorUsedError;
  bool get archived => throw _privateConstructorUsedError;
  bool get autoArchived => throw _privateConstructorUsedError;
  String? get lotNumber => throw _privateConstructorUsedError;
  String get notes => throw _privateConstructorUsedError;
  String get visibility => throw _privateConstructorUsedError;
  FilamentOut? get filament => throw _privateConstructorUsedError;
  String? get locationId => throw _privateConstructorUsedError;
  @JsonKey(fromJson: _nullableDoubleFromJson, toJson: _nullableDoubleToJson)
  double? get volumeTotal => throw _privateConstructorUsedError;
  @JsonKey(fromJson: _nullableDoubleFromJson, toJson: _nullableDoubleToJson)
  double? get volumeUsed => throw _privateConstructorUsedError;
  @JsonKey(fromJson: _nullableDoubleFromJson, toJson: _nullableDoubleToJson)
  double? get volumeRemaining => throw _privateConstructorUsedError;
  @JsonKey(fromJson: _nullableDoubleFromJson, toJson: _nullableDoubleToJson)
  double? get emptySpoolWeight => throw _privateConstructorUsedError;
  @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
  DateTime? get firstUsedAt => throw _privateConstructorUsedError;
  @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
  DateTime? get lastUsedAt => throw _privateConstructorUsedError;
  Map<String, dynamic> get extraFields => throw _privateConstructorUsedError;
  @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
  DateTime? get createdAt => throw _privateConstructorUsedError;
  @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
  DateTime? get updatedAt => throw _privateConstructorUsedError;

  /// Serializes this SpoolOut to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of SpoolOut
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $SpoolOutCopyWith<SpoolOut> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $SpoolOutCopyWith<$Res> {
  factory $SpoolOutCopyWith(SpoolOut value, $Res Function(SpoolOut) then) =
      _$SpoolOutCopyWithImpl<$Res, SpoolOut>;
  @useResult
  $Res call({
    String id,
    @JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson)
    double weightTotal,
    @JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson)
    double weightUsed,
    @JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson)
    double weightRemaining,
    @JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson)
    double percentRemaining,
    @JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson) double price,
    @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateOnlyOrNull)
    DateTime? purchaseDate,
    @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
    DateTime? openedAt,
    bool archived,
    bool autoArchived,
    String? lotNumber,
    String notes,
    String visibility,
    FilamentOut? filament,
    String? locationId,
    @JsonKey(fromJson: _nullableDoubleFromJson, toJson: _nullableDoubleToJson)
    double? volumeTotal,
    @JsonKey(fromJson: _nullableDoubleFromJson, toJson: _nullableDoubleToJson)
    double? volumeUsed,
    @JsonKey(fromJson: _nullableDoubleFromJson, toJson: _nullableDoubleToJson)
    double? volumeRemaining,
    @JsonKey(fromJson: _nullableDoubleFromJson, toJson: _nullableDoubleToJson)
    double? emptySpoolWeight,
    @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
    DateTime? firstUsedAt,
    @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
    DateTime? lastUsedAt,
    Map<String, dynamic> extraFields,
    @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
    DateTime? createdAt,
    @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
    DateTime? updatedAt,
  });

  $FilamentOutCopyWith<$Res>? get filament;
}

/// @nodoc
class _$SpoolOutCopyWithImpl<$Res, $Val extends SpoolOut>
    implements $SpoolOutCopyWith<$Res> {
  _$SpoolOutCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of SpoolOut
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? weightTotal = null,
    Object? weightUsed = null,
    Object? weightRemaining = null,
    Object? percentRemaining = null,
    Object? price = null,
    Object? purchaseDate = freezed,
    Object? openedAt = freezed,
    Object? archived = null,
    Object? autoArchived = null,
    Object? lotNumber = freezed,
    Object? notes = null,
    Object? visibility = null,
    Object? filament = freezed,
    Object? locationId = freezed,
    Object? volumeTotal = freezed,
    Object? volumeUsed = freezed,
    Object? volumeRemaining = freezed,
    Object? emptySpoolWeight = freezed,
    Object? firstUsedAt = freezed,
    Object? lastUsedAt = freezed,
    Object? extraFields = null,
    Object? createdAt = freezed,
    Object? updatedAt = freezed,
  }) {
    return _then(
      _value.copyWith(
            id: null == id
                ? _value.id
                : id // ignore: cast_nullable_to_non_nullable
                      as String,
            weightTotal: null == weightTotal
                ? _value.weightTotal
                : weightTotal // ignore: cast_nullable_to_non_nullable
                      as double,
            weightUsed: null == weightUsed
                ? _value.weightUsed
                : weightUsed // ignore: cast_nullable_to_non_nullable
                      as double,
            weightRemaining: null == weightRemaining
                ? _value.weightRemaining
                : weightRemaining // ignore: cast_nullable_to_non_nullable
                      as double,
            percentRemaining: null == percentRemaining
                ? _value.percentRemaining
                : percentRemaining // ignore: cast_nullable_to_non_nullable
                      as double,
            price: null == price
                ? _value.price
                : price // ignore: cast_nullable_to_non_nullable
                      as double,
            purchaseDate: freezed == purchaseDate
                ? _value.purchaseDate
                : purchaseDate // ignore: cast_nullable_to_non_nullable
                      as DateTime?,
            openedAt: freezed == openedAt
                ? _value.openedAt
                : openedAt // ignore: cast_nullable_to_non_nullable
                      as DateTime?,
            archived: null == archived
                ? _value.archived
                : archived // ignore: cast_nullable_to_non_nullable
                      as bool,
            autoArchived: null == autoArchived
                ? _value.autoArchived
                : autoArchived // ignore: cast_nullable_to_non_nullable
                      as bool,
            lotNumber: freezed == lotNumber
                ? _value.lotNumber
                : lotNumber // ignore: cast_nullable_to_non_nullable
                      as String?,
            notes: null == notes
                ? _value.notes
                : notes // ignore: cast_nullable_to_non_nullable
                      as String,
            visibility: null == visibility
                ? _value.visibility
                : visibility // ignore: cast_nullable_to_non_nullable
                      as String,
            filament: freezed == filament
                ? _value.filament
                : filament // ignore: cast_nullable_to_non_nullable
                      as FilamentOut?,
            locationId: freezed == locationId
                ? _value.locationId
                : locationId // ignore: cast_nullable_to_non_nullable
                      as String?,
            volumeTotal: freezed == volumeTotal
                ? _value.volumeTotal
                : volumeTotal // ignore: cast_nullable_to_non_nullable
                      as double?,
            volumeUsed: freezed == volumeUsed
                ? _value.volumeUsed
                : volumeUsed // ignore: cast_nullable_to_non_nullable
                      as double?,
            volumeRemaining: freezed == volumeRemaining
                ? _value.volumeRemaining
                : volumeRemaining // ignore: cast_nullable_to_non_nullable
                      as double?,
            emptySpoolWeight: freezed == emptySpoolWeight
                ? _value.emptySpoolWeight
                : emptySpoolWeight // ignore: cast_nullable_to_non_nullable
                      as double?,
            firstUsedAt: freezed == firstUsedAt
                ? _value.firstUsedAt
                : firstUsedAt // ignore: cast_nullable_to_non_nullable
                      as DateTime?,
            lastUsedAt: freezed == lastUsedAt
                ? _value.lastUsedAt
                : lastUsedAt // ignore: cast_nullable_to_non_nullable
                      as DateTime?,
            extraFields: null == extraFields
                ? _value.extraFields
                : extraFields // ignore: cast_nullable_to_non_nullable
                      as Map<String, dynamic>,
            createdAt: freezed == createdAt
                ? _value.createdAt
                : createdAt // ignore: cast_nullable_to_non_nullable
                      as DateTime?,
            updatedAt: freezed == updatedAt
                ? _value.updatedAt
                : updatedAt // ignore: cast_nullable_to_non_nullable
                      as DateTime?,
          )
          as $Val,
    );
  }

  /// Create a copy of SpoolOut
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $FilamentOutCopyWith<$Res>? get filament {
    if (_value.filament == null) {
      return null;
    }

    return $FilamentOutCopyWith<$Res>(_value.filament!, (value) {
      return _then(_value.copyWith(filament: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$SpoolOutImplCopyWith<$Res>
    implements $SpoolOutCopyWith<$Res> {
  factory _$$SpoolOutImplCopyWith(
    _$SpoolOutImpl value,
    $Res Function(_$SpoolOutImpl) then,
  ) = __$$SpoolOutImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    String id,
    @JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson)
    double weightTotal,
    @JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson)
    double weightUsed,
    @JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson)
    double weightRemaining,
    @JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson)
    double percentRemaining,
    @JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson) double price,
    @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateOnlyOrNull)
    DateTime? purchaseDate,
    @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
    DateTime? openedAt,
    bool archived,
    bool autoArchived,
    String? lotNumber,
    String notes,
    String visibility,
    FilamentOut? filament,
    String? locationId,
    @JsonKey(fromJson: _nullableDoubleFromJson, toJson: _nullableDoubleToJson)
    double? volumeTotal,
    @JsonKey(fromJson: _nullableDoubleFromJson, toJson: _nullableDoubleToJson)
    double? volumeUsed,
    @JsonKey(fromJson: _nullableDoubleFromJson, toJson: _nullableDoubleToJson)
    double? volumeRemaining,
    @JsonKey(fromJson: _nullableDoubleFromJson, toJson: _nullableDoubleToJson)
    double? emptySpoolWeight,
    @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
    DateTime? firstUsedAt,
    @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
    DateTime? lastUsedAt,
    Map<String, dynamic> extraFields,
    @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
    DateTime? createdAt,
    @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
    DateTime? updatedAt,
  });

  @override
  $FilamentOutCopyWith<$Res>? get filament;
}

/// @nodoc
class __$$SpoolOutImplCopyWithImpl<$Res>
    extends _$SpoolOutCopyWithImpl<$Res, _$SpoolOutImpl>
    implements _$$SpoolOutImplCopyWith<$Res> {
  __$$SpoolOutImplCopyWithImpl(
    _$SpoolOutImpl _value,
    $Res Function(_$SpoolOutImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of SpoolOut
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? weightTotal = null,
    Object? weightUsed = null,
    Object? weightRemaining = null,
    Object? percentRemaining = null,
    Object? price = null,
    Object? purchaseDate = freezed,
    Object? openedAt = freezed,
    Object? archived = null,
    Object? autoArchived = null,
    Object? lotNumber = freezed,
    Object? notes = null,
    Object? visibility = null,
    Object? filament = freezed,
    Object? locationId = freezed,
    Object? volumeTotal = freezed,
    Object? volumeUsed = freezed,
    Object? volumeRemaining = freezed,
    Object? emptySpoolWeight = freezed,
    Object? firstUsedAt = freezed,
    Object? lastUsedAt = freezed,
    Object? extraFields = null,
    Object? createdAt = freezed,
    Object? updatedAt = freezed,
  }) {
    return _then(
      _$SpoolOutImpl(
        id: null == id
            ? _value.id
            : id // ignore: cast_nullable_to_non_nullable
                  as String,
        weightTotal: null == weightTotal
            ? _value.weightTotal
            : weightTotal // ignore: cast_nullable_to_non_nullable
                  as double,
        weightUsed: null == weightUsed
            ? _value.weightUsed
            : weightUsed // ignore: cast_nullable_to_non_nullable
                  as double,
        weightRemaining: null == weightRemaining
            ? _value.weightRemaining
            : weightRemaining // ignore: cast_nullable_to_non_nullable
                  as double,
        percentRemaining: null == percentRemaining
            ? _value.percentRemaining
            : percentRemaining // ignore: cast_nullable_to_non_nullable
                  as double,
        price: null == price
            ? _value.price
            : price // ignore: cast_nullable_to_non_nullable
                  as double,
        purchaseDate: freezed == purchaseDate
            ? _value.purchaseDate
            : purchaseDate // ignore: cast_nullable_to_non_nullable
                  as DateTime?,
        openedAt: freezed == openedAt
            ? _value.openedAt
            : openedAt // ignore: cast_nullable_to_non_nullable
                  as DateTime?,
        archived: null == archived
            ? _value.archived
            : archived // ignore: cast_nullable_to_non_nullable
                  as bool,
        autoArchived: null == autoArchived
            ? _value.autoArchived
            : autoArchived // ignore: cast_nullable_to_non_nullable
                  as bool,
        lotNumber: freezed == lotNumber
            ? _value.lotNumber
            : lotNumber // ignore: cast_nullable_to_non_nullable
                  as String?,
        notes: null == notes
            ? _value.notes
            : notes // ignore: cast_nullable_to_non_nullable
                  as String,
        visibility: null == visibility
            ? _value.visibility
            : visibility // ignore: cast_nullable_to_non_nullable
                  as String,
        filament: freezed == filament
            ? _value.filament
            : filament // ignore: cast_nullable_to_non_nullable
                  as FilamentOut?,
        locationId: freezed == locationId
            ? _value.locationId
            : locationId // ignore: cast_nullable_to_non_nullable
                  as String?,
        volumeTotal: freezed == volumeTotal
            ? _value.volumeTotal
            : volumeTotal // ignore: cast_nullable_to_non_nullable
                  as double?,
        volumeUsed: freezed == volumeUsed
            ? _value.volumeUsed
            : volumeUsed // ignore: cast_nullable_to_non_nullable
                  as double?,
        volumeRemaining: freezed == volumeRemaining
            ? _value.volumeRemaining
            : volumeRemaining // ignore: cast_nullable_to_non_nullable
                  as double?,
        emptySpoolWeight: freezed == emptySpoolWeight
            ? _value.emptySpoolWeight
            : emptySpoolWeight // ignore: cast_nullable_to_non_nullable
                  as double?,
        firstUsedAt: freezed == firstUsedAt
            ? _value.firstUsedAt
            : firstUsedAt // ignore: cast_nullable_to_non_nullable
                  as DateTime?,
        lastUsedAt: freezed == lastUsedAt
            ? _value.lastUsedAt
            : lastUsedAt // ignore: cast_nullable_to_non_nullable
                  as DateTime?,
        extraFields: null == extraFields
            ? _value._extraFields
            : extraFields // ignore: cast_nullable_to_non_nullable
                  as Map<String, dynamic>,
        createdAt: freezed == createdAt
            ? _value.createdAt
            : createdAt // ignore: cast_nullable_to_non_nullable
                  as DateTime?,
        updatedAt: freezed == updatedAt
            ? _value.updatedAt
            : updatedAt // ignore: cast_nullable_to_non_nullable
                  as DateTime?,
      ),
    );
  }
}

/// @nodoc

@JsonSerializable(explicitToJson: true)
class _$SpoolOutImpl implements _SpoolOut {
  const _$SpoolOutImpl({
    required this.id,
    @JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson)
    this.weightTotal = 0,
    @JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson)
    this.weightUsed = 0,
    @JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson)
    this.weightRemaining = 0,
    @JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson)
    this.percentRemaining = 0,
    @JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson) this.price = 0,
    @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateOnlyOrNull)
    this.purchaseDate,
    @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
    this.openedAt,
    this.archived = false,
    this.autoArchived = false,
    this.lotNumber,
    this.notes = '',
    this.visibility = 'home',
    this.filament,
    this.locationId,
    @JsonKey(fromJson: _nullableDoubleFromJson, toJson: _nullableDoubleToJson)
    this.volumeTotal,
    @JsonKey(fromJson: _nullableDoubleFromJson, toJson: _nullableDoubleToJson)
    this.volumeUsed,
    @JsonKey(fromJson: _nullableDoubleFromJson, toJson: _nullableDoubleToJson)
    this.volumeRemaining,
    @JsonKey(fromJson: _nullableDoubleFromJson, toJson: _nullableDoubleToJson)
    this.emptySpoolWeight,
    @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
    this.firstUsedAt,
    @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
    this.lastUsedAt,
    final Map<String, dynamic> extraFields = const <String, dynamic>{},
    @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
    this.createdAt,
    @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
    this.updatedAt,
  }) : _extraFields = extraFields;

  factory _$SpoolOutImpl.fromJson(Map<String, dynamic> json) =>
      _$$SpoolOutImplFromJson(json);

  @override
  final String id;
  @override
  @JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson)
  final double weightTotal;
  @override
  @JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson)
  final double weightUsed;
  @override
  @JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson)
  final double weightRemaining;
  @override
  @JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson)
  final double percentRemaining;
  @override
  @JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson)
  final double price;
  @override
  @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateOnlyOrNull)
  final DateTime? purchaseDate;
  @override
  @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
  final DateTime? openedAt;
  @override
  @JsonKey()
  final bool archived;
  @override
  @JsonKey()
  final bool autoArchived;
  @override
  final String? lotNumber;
  @override
  @JsonKey()
  final String notes;
  @override
  @JsonKey()
  final String visibility;
  @override
  final FilamentOut? filament;
  @override
  final String? locationId;
  @override
  @JsonKey(fromJson: _nullableDoubleFromJson, toJson: _nullableDoubleToJson)
  final double? volumeTotal;
  @override
  @JsonKey(fromJson: _nullableDoubleFromJson, toJson: _nullableDoubleToJson)
  final double? volumeUsed;
  @override
  @JsonKey(fromJson: _nullableDoubleFromJson, toJson: _nullableDoubleToJson)
  final double? volumeRemaining;
  @override
  @JsonKey(fromJson: _nullableDoubleFromJson, toJson: _nullableDoubleToJson)
  final double? emptySpoolWeight;
  @override
  @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
  final DateTime? firstUsedAt;
  @override
  @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
  final DateTime? lastUsedAt;
  final Map<String, dynamic> _extraFields;
  @override
  @JsonKey()
  Map<String, dynamic> get extraFields {
    if (_extraFields is EqualUnmodifiableMapView) return _extraFields;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableMapView(_extraFields);
  }

  @override
  @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
  final DateTime? createdAt;
  @override
  @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
  final DateTime? updatedAt;

  @override
  String toString() {
    return 'SpoolOut(id: $id, weightTotal: $weightTotal, weightUsed: $weightUsed, weightRemaining: $weightRemaining, percentRemaining: $percentRemaining, price: $price, purchaseDate: $purchaseDate, openedAt: $openedAt, archived: $archived, autoArchived: $autoArchived, lotNumber: $lotNumber, notes: $notes, visibility: $visibility, filament: $filament, locationId: $locationId, volumeTotal: $volumeTotal, volumeUsed: $volumeUsed, volumeRemaining: $volumeRemaining, emptySpoolWeight: $emptySpoolWeight, firstUsedAt: $firstUsedAt, lastUsedAt: $lastUsedAt, extraFields: $extraFields, createdAt: $createdAt, updatedAt: $updatedAt)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$SpoolOutImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.weightTotal, weightTotal) ||
                other.weightTotal == weightTotal) &&
            (identical(other.weightUsed, weightUsed) ||
                other.weightUsed == weightUsed) &&
            (identical(other.weightRemaining, weightRemaining) ||
                other.weightRemaining == weightRemaining) &&
            (identical(other.percentRemaining, percentRemaining) ||
                other.percentRemaining == percentRemaining) &&
            (identical(other.price, price) || other.price == price) &&
            (identical(other.purchaseDate, purchaseDate) ||
                other.purchaseDate == purchaseDate) &&
            (identical(other.openedAt, openedAt) ||
                other.openedAt == openedAt) &&
            (identical(other.archived, archived) ||
                other.archived == archived) &&
            (identical(other.autoArchived, autoArchived) ||
                other.autoArchived == autoArchived) &&
            (identical(other.lotNumber, lotNumber) ||
                other.lotNumber == lotNumber) &&
            (identical(other.notes, notes) || other.notes == notes) &&
            (identical(other.visibility, visibility) ||
                other.visibility == visibility) &&
            (identical(other.filament, filament) ||
                other.filament == filament) &&
            (identical(other.locationId, locationId) ||
                other.locationId == locationId) &&
            (identical(other.volumeTotal, volumeTotal) ||
                other.volumeTotal == volumeTotal) &&
            (identical(other.volumeUsed, volumeUsed) ||
                other.volumeUsed == volumeUsed) &&
            (identical(other.volumeRemaining, volumeRemaining) ||
                other.volumeRemaining == volumeRemaining) &&
            (identical(other.emptySpoolWeight, emptySpoolWeight) ||
                other.emptySpoolWeight == emptySpoolWeight) &&
            (identical(other.firstUsedAt, firstUsedAt) ||
                other.firstUsedAt == firstUsedAt) &&
            (identical(other.lastUsedAt, lastUsedAt) ||
                other.lastUsedAt == lastUsedAt) &&
            const DeepCollectionEquality().equals(
              other._extraFields,
              _extraFields,
            ) &&
            (identical(other.createdAt, createdAt) ||
                other.createdAt == createdAt) &&
            (identical(other.updatedAt, updatedAt) ||
                other.updatedAt == updatedAt));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hashAll([
    runtimeType,
    id,
    weightTotal,
    weightUsed,
    weightRemaining,
    percentRemaining,
    price,
    purchaseDate,
    openedAt,
    archived,
    autoArchived,
    lotNumber,
    notes,
    visibility,
    filament,
    locationId,
    volumeTotal,
    volumeUsed,
    volumeRemaining,
    emptySpoolWeight,
    firstUsedAt,
    lastUsedAt,
    const DeepCollectionEquality().hash(_extraFields),
    createdAt,
    updatedAt,
  ]);

  /// Create a copy of SpoolOut
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$SpoolOutImplCopyWith<_$SpoolOutImpl> get copyWith =>
      __$$SpoolOutImplCopyWithImpl<_$SpoolOutImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$SpoolOutImplToJson(this);
  }
}

abstract class _SpoolOut implements SpoolOut {
  const factory _SpoolOut({
    required final String id,
    @JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson)
    final double weightTotal,
    @JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson)
    final double weightUsed,
    @JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson)
    final double weightRemaining,
    @JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson)
    final double percentRemaining,
    @JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson)
    final double price,
    @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateOnlyOrNull)
    final DateTime? purchaseDate,
    @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
    final DateTime? openedAt,
    final bool archived,
    final bool autoArchived,
    final String? lotNumber,
    final String notes,
    final String visibility,
    final FilamentOut? filament,
    final String? locationId,
    @JsonKey(fromJson: _nullableDoubleFromJson, toJson: _nullableDoubleToJson)
    final double? volumeTotal,
    @JsonKey(fromJson: _nullableDoubleFromJson, toJson: _nullableDoubleToJson)
    final double? volumeUsed,
    @JsonKey(fromJson: _nullableDoubleFromJson, toJson: _nullableDoubleToJson)
    final double? volumeRemaining,
    @JsonKey(fromJson: _nullableDoubleFromJson, toJson: _nullableDoubleToJson)
    final double? emptySpoolWeight,
    @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
    final DateTime? firstUsedAt,
    @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
    final DateTime? lastUsedAt,
    final Map<String, dynamic> extraFields,
    @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
    final DateTime? createdAt,
    @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
    final DateTime? updatedAt,
  }) = _$SpoolOutImpl;

  factory _SpoolOut.fromJson(Map<String, dynamic> json) =
      _$SpoolOutImpl.fromJson;

  @override
  String get id;
  @override
  @JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson)
  double get weightTotal;
  @override
  @JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson)
  double get weightUsed;
  @override
  @JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson)
  double get weightRemaining;
  @override
  @JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson)
  double get percentRemaining;
  @override
  @JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson)
  double get price;
  @override
  @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateOnlyOrNull)
  DateTime? get purchaseDate;
  @override
  @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
  DateTime? get openedAt;
  @override
  bool get archived;
  @override
  bool get autoArchived;
  @override
  String? get lotNumber;
  @override
  String get notes;
  @override
  String get visibility;
  @override
  FilamentOut? get filament;
  @override
  String? get locationId;
  @override
  @JsonKey(fromJson: _nullableDoubleFromJson, toJson: _nullableDoubleToJson)
  double? get volumeTotal;
  @override
  @JsonKey(fromJson: _nullableDoubleFromJson, toJson: _nullableDoubleToJson)
  double? get volumeUsed;
  @override
  @JsonKey(fromJson: _nullableDoubleFromJson, toJson: _nullableDoubleToJson)
  double? get volumeRemaining;
  @override
  @JsonKey(fromJson: _nullableDoubleFromJson, toJson: _nullableDoubleToJson)
  double? get emptySpoolWeight;
  @override
  @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
  DateTime? get firstUsedAt;
  @override
  @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
  DateTime? get lastUsedAt;
  @override
  Map<String, dynamic> get extraFields;
  @override
  @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
  DateTime? get createdAt;
  @override
  @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
  DateTime? get updatedAt;

  /// Create a copy of SpoolOut
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$SpoolOutImplCopyWith<_$SpoolOutImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

SpoolQuery _$SpoolQueryFromJson(Map<String, dynamic> json) {
  return _SpoolQuery.fromJson(json);
}

/// @nodoc
mixin _$SpoolQuery {
  bool? get archived => throw _privateConstructorUsedError;

  /// Serializes this SpoolQuery to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of SpoolQuery
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $SpoolQueryCopyWith<SpoolQuery> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $SpoolQueryCopyWith<$Res> {
  factory $SpoolQueryCopyWith(
    SpoolQuery value,
    $Res Function(SpoolQuery) then,
  ) = _$SpoolQueryCopyWithImpl<$Res, SpoolQuery>;
  @useResult
  $Res call({bool? archived});
}

/// @nodoc
class _$SpoolQueryCopyWithImpl<$Res, $Val extends SpoolQuery>
    implements $SpoolQueryCopyWith<$Res> {
  _$SpoolQueryCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of SpoolQuery
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? archived = freezed}) {
    return _then(
      _value.copyWith(
            archived: freezed == archived
                ? _value.archived
                : archived // ignore: cast_nullable_to_non_nullable
                      as bool?,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$SpoolQueryImplCopyWith<$Res>
    implements $SpoolQueryCopyWith<$Res> {
  factory _$$SpoolQueryImplCopyWith(
    _$SpoolQueryImpl value,
    $Res Function(_$SpoolQueryImpl) then,
  ) = __$$SpoolQueryImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({bool? archived});
}

/// @nodoc
class __$$SpoolQueryImplCopyWithImpl<$Res>
    extends _$SpoolQueryCopyWithImpl<$Res, _$SpoolQueryImpl>
    implements _$$SpoolQueryImplCopyWith<$Res> {
  __$$SpoolQueryImplCopyWithImpl(
    _$SpoolQueryImpl _value,
    $Res Function(_$SpoolQueryImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of SpoolQuery
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? archived = freezed}) {
    return _then(
      _$SpoolQueryImpl(
        archived: freezed == archived
            ? _value.archived
            : archived // ignore: cast_nullable_to_non_nullable
                  as bool?,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$SpoolQueryImpl extends _SpoolQuery {
  const _$SpoolQueryImpl({this.archived}) : super._();

  factory _$SpoolQueryImpl.fromJson(Map<String, dynamic> json) =>
      _$$SpoolQueryImplFromJson(json);

  @override
  final bool? archived;

  @override
  String toString() {
    return 'SpoolQuery(archived: $archived)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$SpoolQueryImpl &&
            (identical(other.archived, archived) ||
                other.archived == archived));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, archived);

  /// Create a copy of SpoolQuery
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$SpoolQueryImplCopyWith<_$SpoolQueryImpl> get copyWith =>
      __$$SpoolQueryImplCopyWithImpl<_$SpoolQueryImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$SpoolQueryImplToJson(this);
  }
}

abstract class _SpoolQuery extends SpoolQuery {
  const factory _SpoolQuery({final bool? archived}) = _$SpoolQueryImpl;
  const _SpoolQuery._() : super._();

  factory _SpoolQuery.fromJson(Map<String, dynamic> json) =
      _$SpoolQueryImpl.fromJson;

  @override
  bool? get archived;

  /// Create a copy of SpoolQuery
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$SpoolQueryImplCopyWith<_$SpoolQueryImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

WeightAdjustment _$WeightAdjustmentFromJson(Map<String, dynamic> json) {
  return _WeightAdjustment.fromJson(json);
}

/// @nodoc
mixin _$WeightAdjustment {
  @JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson)
  double get weightUsed => throw _privateConstructorUsedError;

  /// Serializes this WeightAdjustment to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of WeightAdjustment
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $WeightAdjustmentCopyWith<WeightAdjustment> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $WeightAdjustmentCopyWith<$Res> {
  factory $WeightAdjustmentCopyWith(
    WeightAdjustment value,
    $Res Function(WeightAdjustment) then,
  ) = _$WeightAdjustmentCopyWithImpl<$Res, WeightAdjustment>;
  @useResult
  $Res call({
    @JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson)
    double weightUsed,
  });
}

/// @nodoc
class _$WeightAdjustmentCopyWithImpl<$Res, $Val extends WeightAdjustment>
    implements $WeightAdjustmentCopyWith<$Res> {
  _$WeightAdjustmentCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of WeightAdjustment
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? weightUsed = null}) {
    return _then(
      _value.copyWith(
            weightUsed: null == weightUsed
                ? _value.weightUsed
                : weightUsed // ignore: cast_nullable_to_non_nullable
                      as double,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$WeightAdjustmentImplCopyWith<$Res>
    implements $WeightAdjustmentCopyWith<$Res> {
  factory _$$WeightAdjustmentImplCopyWith(
    _$WeightAdjustmentImpl value,
    $Res Function(_$WeightAdjustmentImpl) then,
  ) = __$$WeightAdjustmentImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    @JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson)
    double weightUsed,
  });
}

/// @nodoc
class __$$WeightAdjustmentImplCopyWithImpl<$Res>
    extends _$WeightAdjustmentCopyWithImpl<$Res, _$WeightAdjustmentImpl>
    implements _$$WeightAdjustmentImplCopyWith<$Res> {
  __$$WeightAdjustmentImplCopyWithImpl(
    _$WeightAdjustmentImpl _value,
    $Res Function(_$WeightAdjustmentImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of WeightAdjustment
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? weightUsed = null}) {
    return _then(
      _$WeightAdjustmentImpl(
        weightUsed: null == weightUsed
            ? _value.weightUsed
            : weightUsed // ignore: cast_nullable_to_non_nullable
                  as double,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$WeightAdjustmentImpl implements _WeightAdjustment {
  const _$WeightAdjustmentImpl({
    @JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson)
    required this.weightUsed,
  });

  factory _$WeightAdjustmentImpl.fromJson(Map<String, dynamic> json) =>
      _$$WeightAdjustmentImplFromJson(json);

  @override
  @JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson)
  final double weightUsed;

  @override
  String toString() {
    return 'WeightAdjustment(weightUsed: $weightUsed)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$WeightAdjustmentImpl &&
            (identical(other.weightUsed, weightUsed) ||
                other.weightUsed == weightUsed));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, weightUsed);

  /// Create a copy of WeightAdjustment
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$WeightAdjustmentImplCopyWith<_$WeightAdjustmentImpl> get copyWith =>
      __$$WeightAdjustmentImplCopyWithImpl<_$WeightAdjustmentImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$WeightAdjustmentImplToJson(this);
  }
}

abstract class _WeightAdjustment implements WeightAdjustment {
  const factory _WeightAdjustment({
    @JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson)
    required final double weightUsed,
  }) = _$WeightAdjustmentImpl;

  factory _WeightAdjustment.fromJson(Map<String, dynamic> json) =
      _$WeightAdjustmentImpl.fromJson;

  @override
  @JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson)
  double get weightUsed;

  /// Create a copy of WeightAdjustment
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$WeightAdjustmentImplCopyWith<_$WeightAdjustmentImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

SpoolUseRequest _$SpoolUseRequestFromJson(Map<String, dynamic> json) {
  return _SpoolUseRequest.fromJson(json);
}

/// @nodoc
mixin _$SpoolUseRequest {
  @JsonKey(
    name: 'useWeightG',
    includeIfNull: false,
    fromJson: _doubleFromJson,
    toJson: _nullableDoubleToJson,
  )
  double? get useWeightG => throw _privateConstructorUsedError;
  @JsonKey(
    name: 'useLengthMm',
    includeIfNull: false,
    fromJson: _doubleFromJson,
    toJson: _nullableDoubleToJson,
  )
  double? get useLengthMm => throw _privateConstructorUsedError;

  /// Serializes this SpoolUseRequest to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of SpoolUseRequest
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $SpoolUseRequestCopyWith<SpoolUseRequest> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $SpoolUseRequestCopyWith<$Res> {
  factory $SpoolUseRequestCopyWith(
    SpoolUseRequest value,
    $Res Function(SpoolUseRequest) then,
  ) = _$SpoolUseRequestCopyWithImpl<$Res, SpoolUseRequest>;
  @useResult
  $Res call({
    @JsonKey(
      name: 'useWeightG',
      includeIfNull: false,
      fromJson: _doubleFromJson,
      toJson: _nullableDoubleToJson,
    )
    double? useWeightG,
    @JsonKey(
      name: 'useLengthMm',
      includeIfNull: false,
      fromJson: _doubleFromJson,
      toJson: _nullableDoubleToJson,
    )
    double? useLengthMm,
  });
}

/// @nodoc
class _$SpoolUseRequestCopyWithImpl<$Res, $Val extends SpoolUseRequest>
    implements $SpoolUseRequestCopyWith<$Res> {
  _$SpoolUseRequestCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of SpoolUseRequest
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? useWeightG = freezed, Object? useLengthMm = freezed}) {
    return _then(
      _value.copyWith(
            useWeightG: freezed == useWeightG
                ? _value.useWeightG
                : useWeightG // ignore: cast_nullable_to_non_nullable
                      as double?,
            useLengthMm: freezed == useLengthMm
                ? _value.useLengthMm
                : useLengthMm // ignore: cast_nullable_to_non_nullable
                      as double?,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$SpoolUseRequestImplCopyWith<$Res>
    implements $SpoolUseRequestCopyWith<$Res> {
  factory _$$SpoolUseRequestImplCopyWith(
    _$SpoolUseRequestImpl value,
    $Res Function(_$SpoolUseRequestImpl) then,
  ) = __$$SpoolUseRequestImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    @JsonKey(
      name: 'useWeightG',
      includeIfNull: false,
      fromJson: _doubleFromJson,
      toJson: _nullableDoubleToJson,
    )
    double? useWeightG,
    @JsonKey(
      name: 'useLengthMm',
      includeIfNull: false,
      fromJson: _doubleFromJson,
      toJson: _nullableDoubleToJson,
    )
    double? useLengthMm,
  });
}

/// @nodoc
class __$$SpoolUseRequestImplCopyWithImpl<$Res>
    extends _$SpoolUseRequestCopyWithImpl<$Res, _$SpoolUseRequestImpl>
    implements _$$SpoolUseRequestImplCopyWith<$Res> {
  __$$SpoolUseRequestImplCopyWithImpl(
    _$SpoolUseRequestImpl _value,
    $Res Function(_$SpoolUseRequestImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of SpoolUseRequest
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? useWeightG = freezed, Object? useLengthMm = freezed}) {
    return _then(
      _$SpoolUseRequestImpl(
        useWeightG: freezed == useWeightG
            ? _value.useWeightG
            : useWeightG // ignore: cast_nullable_to_non_nullable
                  as double?,
        useLengthMm: freezed == useLengthMm
            ? _value.useLengthMm
            : useLengthMm // ignore: cast_nullable_to_non_nullable
                  as double?,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$SpoolUseRequestImpl implements _SpoolUseRequest {
  const _$SpoolUseRequestImpl({
    @JsonKey(
      name: 'useWeightG',
      includeIfNull: false,
      fromJson: _doubleFromJson,
      toJson: _nullableDoubleToJson,
    )
    this.useWeightG,
    @JsonKey(
      name: 'useLengthMm',
      includeIfNull: false,
      fromJson: _doubleFromJson,
      toJson: _nullableDoubleToJson,
    )
    this.useLengthMm,
  });

  factory _$SpoolUseRequestImpl.fromJson(Map<String, dynamic> json) =>
      _$$SpoolUseRequestImplFromJson(json);

  @override
  @JsonKey(
    name: 'useWeightG',
    includeIfNull: false,
    fromJson: _doubleFromJson,
    toJson: _nullableDoubleToJson,
  )
  final double? useWeightG;
  @override
  @JsonKey(
    name: 'useLengthMm',
    includeIfNull: false,
    fromJson: _doubleFromJson,
    toJson: _nullableDoubleToJson,
  )
  final double? useLengthMm;

  @override
  String toString() {
    return 'SpoolUseRequest(useWeightG: $useWeightG, useLengthMm: $useLengthMm)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$SpoolUseRequestImpl &&
            (identical(other.useWeightG, useWeightG) ||
                other.useWeightG == useWeightG) &&
            (identical(other.useLengthMm, useLengthMm) ||
                other.useLengthMm == useLengthMm));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, useWeightG, useLengthMm);

  /// Create a copy of SpoolUseRequest
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$SpoolUseRequestImplCopyWith<_$SpoolUseRequestImpl> get copyWith =>
      __$$SpoolUseRequestImplCopyWithImpl<_$SpoolUseRequestImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$SpoolUseRequestImplToJson(this);
  }
}

abstract class _SpoolUseRequest implements SpoolUseRequest {
  const factory _SpoolUseRequest({
    @JsonKey(
      name: 'useWeightG',
      includeIfNull: false,
      fromJson: _doubleFromJson,
      toJson: _nullableDoubleToJson,
    )
    final double? useWeightG,
    @JsonKey(
      name: 'useLengthMm',
      includeIfNull: false,
      fromJson: _doubleFromJson,
      toJson: _nullableDoubleToJson,
    )
    final double? useLengthMm,
  }) = _$SpoolUseRequestImpl;

  factory _SpoolUseRequest.fromJson(Map<String, dynamic> json) =
      _$SpoolUseRequestImpl.fromJson;

  @override
  @JsonKey(
    name: 'useWeightG',
    includeIfNull: false,
    fromJson: _doubleFromJson,
    toJson: _nullableDoubleToJson,
  )
  double? get useWeightG;
  @override
  @JsonKey(
    name: 'useLengthMm',
    includeIfNull: false,
    fromJson: _doubleFromJson,
    toJson: _nullableDoubleToJson,
  )
  double? get useLengthMm;

  /// Create a copy of SpoolUseRequest
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$SpoolUseRequestImplCopyWith<_$SpoolUseRequestImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

SpoolMeasureRequest _$SpoolMeasureRequestFromJson(Map<String, dynamic> json) {
  return _SpoolMeasureRequest.fromJson(json);
}

/// @nodoc
mixin _$SpoolMeasureRequest {
  @JsonKey(
    name: 'grossWeightG',
    fromJson: _doubleFromJson,
    toJson: _doubleToJson,
  )
  double get grossWeightG => throw _privateConstructorUsedError;

  /// Serializes this SpoolMeasureRequest to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of SpoolMeasureRequest
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $SpoolMeasureRequestCopyWith<SpoolMeasureRequest> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $SpoolMeasureRequestCopyWith<$Res> {
  factory $SpoolMeasureRequestCopyWith(
    SpoolMeasureRequest value,
    $Res Function(SpoolMeasureRequest) then,
  ) = _$SpoolMeasureRequestCopyWithImpl<$Res, SpoolMeasureRequest>;
  @useResult
  $Res call({
    @JsonKey(
      name: 'grossWeightG',
      fromJson: _doubleFromJson,
      toJson: _doubleToJson,
    )
    double grossWeightG,
  });
}

/// @nodoc
class _$SpoolMeasureRequestCopyWithImpl<$Res, $Val extends SpoolMeasureRequest>
    implements $SpoolMeasureRequestCopyWith<$Res> {
  _$SpoolMeasureRequestCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of SpoolMeasureRequest
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? grossWeightG = null}) {
    return _then(
      _value.copyWith(
            grossWeightG: null == grossWeightG
                ? _value.grossWeightG
                : grossWeightG // ignore: cast_nullable_to_non_nullable
                      as double,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$SpoolMeasureRequestImplCopyWith<$Res>
    implements $SpoolMeasureRequestCopyWith<$Res> {
  factory _$$SpoolMeasureRequestImplCopyWith(
    _$SpoolMeasureRequestImpl value,
    $Res Function(_$SpoolMeasureRequestImpl) then,
  ) = __$$SpoolMeasureRequestImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    @JsonKey(
      name: 'grossWeightG',
      fromJson: _doubleFromJson,
      toJson: _doubleToJson,
    )
    double grossWeightG,
  });
}

/// @nodoc
class __$$SpoolMeasureRequestImplCopyWithImpl<$Res>
    extends _$SpoolMeasureRequestCopyWithImpl<$Res, _$SpoolMeasureRequestImpl>
    implements _$$SpoolMeasureRequestImplCopyWith<$Res> {
  __$$SpoolMeasureRequestImplCopyWithImpl(
    _$SpoolMeasureRequestImpl _value,
    $Res Function(_$SpoolMeasureRequestImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of SpoolMeasureRequest
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? grossWeightG = null}) {
    return _then(
      _$SpoolMeasureRequestImpl(
        grossWeightG: null == grossWeightG
            ? _value.grossWeightG
            : grossWeightG // ignore: cast_nullable_to_non_nullable
                  as double,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$SpoolMeasureRequestImpl implements _SpoolMeasureRequest {
  const _$SpoolMeasureRequestImpl({
    @JsonKey(
      name: 'grossWeightG',
      fromJson: _doubleFromJson,
      toJson: _doubleToJson,
    )
    required this.grossWeightG,
  });

  factory _$SpoolMeasureRequestImpl.fromJson(Map<String, dynamic> json) =>
      _$$SpoolMeasureRequestImplFromJson(json);

  @override
  @JsonKey(
    name: 'grossWeightG',
    fromJson: _doubleFromJson,
    toJson: _doubleToJson,
  )
  final double grossWeightG;

  @override
  String toString() {
    return 'SpoolMeasureRequest(grossWeightG: $grossWeightG)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$SpoolMeasureRequestImpl &&
            (identical(other.grossWeightG, grossWeightG) ||
                other.grossWeightG == grossWeightG));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, grossWeightG);

  /// Create a copy of SpoolMeasureRequest
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$SpoolMeasureRequestImplCopyWith<_$SpoolMeasureRequestImpl> get copyWith =>
      __$$SpoolMeasureRequestImplCopyWithImpl<_$SpoolMeasureRequestImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$SpoolMeasureRequestImplToJson(this);
  }
}

abstract class _SpoolMeasureRequest implements SpoolMeasureRequest {
  const factory _SpoolMeasureRequest({
    @JsonKey(
      name: 'grossWeightG',
      fromJson: _doubleFromJson,
      toJson: _doubleToJson,
    )
    required final double grossWeightG,
  }) = _$SpoolMeasureRequestImpl;

  factory _SpoolMeasureRequest.fromJson(Map<String, dynamic> json) =
      _$SpoolMeasureRequestImpl.fromJson;

  @override
  @JsonKey(
    name: 'grossWeightG',
    fromJson: _doubleFromJson,
    toJson: _doubleToJson,
  )
  double get grossWeightG;

  /// Create a copy of SpoolMeasureRequest
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$SpoolMeasureRequestImplCopyWith<_$SpoolMeasureRequestImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

PrintJobCreate _$PrintJobCreateFromJson(Map<String, dynamic> json) {
  return _PrintJobCreate.fromJson(json);
}

/// @nodoc
mixin _$PrintJobCreate {
  String get name => throw _privateConstructorUsedError;
  @JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson)
  double get weightUsed => throw _privateConstructorUsedError;
  int get durationMins => throw _privateConstructorUsedError;
  String get status =>
      throw _privateConstructorUsedError; // UTC with offset: a local `toIso8601String()` has no zone and Go's
  // time.Time decoder rejects it.
  @JsonKey(toJson: apiDateTime)
  DateTime get printedAt => throw _privateConstructorUsedError;
  String get printerName => throw _privateConstructorUsedError;
  String get notes => throw _privateConstructorUsedError;
  String get source => throw _privateConstructorUsedError;
  @JsonKey(includeIfNull: false)
  String? get moonrakerJobId => throw _privateConstructorUsedError;
  @JsonKey(includeIfNull: false)
  String? get printerId => throw _privateConstructorUsedError;

  /// Serializes this PrintJobCreate to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of PrintJobCreate
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $PrintJobCreateCopyWith<PrintJobCreate> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $PrintJobCreateCopyWith<$Res> {
  factory $PrintJobCreateCopyWith(
    PrintJobCreate value,
    $Res Function(PrintJobCreate) then,
  ) = _$PrintJobCreateCopyWithImpl<$Res, PrintJobCreate>;
  @useResult
  $Res call({
    String name,
    @JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson)
    double weightUsed,
    int durationMins,
    String status,
    @JsonKey(toJson: apiDateTime) DateTime printedAt,
    String printerName,
    String notes,
    String source,
    @JsonKey(includeIfNull: false) String? moonrakerJobId,
    @JsonKey(includeIfNull: false) String? printerId,
  });
}

/// @nodoc
class _$PrintJobCreateCopyWithImpl<$Res, $Val extends PrintJobCreate>
    implements $PrintJobCreateCopyWith<$Res> {
  _$PrintJobCreateCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of PrintJobCreate
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? name = null,
    Object? weightUsed = null,
    Object? durationMins = null,
    Object? status = null,
    Object? printedAt = null,
    Object? printerName = null,
    Object? notes = null,
    Object? source = null,
    Object? moonrakerJobId = freezed,
    Object? printerId = freezed,
  }) {
    return _then(
      _value.copyWith(
            name: null == name
                ? _value.name
                : name // ignore: cast_nullable_to_non_nullable
                      as String,
            weightUsed: null == weightUsed
                ? _value.weightUsed
                : weightUsed // ignore: cast_nullable_to_non_nullable
                      as double,
            durationMins: null == durationMins
                ? _value.durationMins
                : durationMins // ignore: cast_nullable_to_non_nullable
                      as int,
            status: null == status
                ? _value.status
                : status // ignore: cast_nullable_to_non_nullable
                      as String,
            printedAt: null == printedAt
                ? _value.printedAt
                : printedAt // ignore: cast_nullable_to_non_nullable
                      as DateTime,
            printerName: null == printerName
                ? _value.printerName
                : printerName // ignore: cast_nullable_to_non_nullable
                      as String,
            notes: null == notes
                ? _value.notes
                : notes // ignore: cast_nullable_to_non_nullable
                      as String,
            source: null == source
                ? _value.source
                : source // ignore: cast_nullable_to_non_nullable
                      as String,
            moonrakerJobId: freezed == moonrakerJobId
                ? _value.moonrakerJobId
                : moonrakerJobId // ignore: cast_nullable_to_non_nullable
                      as String?,
            printerId: freezed == printerId
                ? _value.printerId
                : printerId // ignore: cast_nullable_to_non_nullable
                      as String?,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$PrintJobCreateImplCopyWith<$Res>
    implements $PrintJobCreateCopyWith<$Res> {
  factory _$$PrintJobCreateImplCopyWith(
    _$PrintJobCreateImpl value,
    $Res Function(_$PrintJobCreateImpl) then,
  ) = __$$PrintJobCreateImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    String name,
    @JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson)
    double weightUsed,
    int durationMins,
    String status,
    @JsonKey(toJson: apiDateTime) DateTime printedAt,
    String printerName,
    String notes,
    String source,
    @JsonKey(includeIfNull: false) String? moonrakerJobId,
    @JsonKey(includeIfNull: false) String? printerId,
  });
}

/// @nodoc
class __$$PrintJobCreateImplCopyWithImpl<$Res>
    extends _$PrintJobCreateCopyWithImpl<$Res, _$PrintJobCreateImpl>
    implements _$$PrintJobCreateImplCopyWith<$Res> {
  __$$PrintJobCreateImplCopyWithImpl(
    _$PrintJobCreateImpl _value,
    $Res Function(_$PrintJobCreateImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of PrintJobCreate
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? name = null,
    Object? weightUsed = null,
    Object? durationMins = null,
    Object? status = null,
    Object? printedAt = null,
    Object? printerName = null,
    Object? notes = null,
    Object? source = null,
    Object? moonrakerJobId = freezed,
    Object? printerId = freezed,
  }) {
    return _then(
      _$PrintJobCreateImpl(
        name: null == name
            ? _value.name
            : name // ignore: cast_nullable_to_non_nullable
                  as String,
        weightUsed: null == weightUsed
            ? _value.weightUsed
            : weightUsed // ignore: cast_nullable_to_non_nullable
                  as double,
        durationMins: null == durationMins
            ? _value.durationMins
            : durationMins // ignore: cast_nullable_to_non_nullable
                  as int,
        status: null == status
            ? _value.status
            : status // ignore: cast_nullable_to_non_nullable
                  as String,
        printedAt: null == printedAt
            ? _value.printedAt
            : printedAt // ignore: cast_nullable_to_non_nullable
                  as DateTime,
        printerName: null == printerName
            ? _value.printerName
            : printerName // ignore: cast_nullable_to_non_nullable
                  as String,
        notes: null == notes
            ? _value.notes
            : notes // ignore: cast_nullable_to_non_nullable
                  as String,
        source: null == source
            ? _value.source
            : source // ignore: cast_nullable_to_non_nullable
                  as String,
        moonrakerJobId: freezed == moonrakerJobId
            ? _value.moonrakerJobId
            : moonrakerJobId // ignore: cast_nullable_to_non_nullable
                  as String?,
        printerId: freezed == printerId
            ? _value.printerId
            : printerId // ignore: cast_nullable_to_non_nullable
                  as String?,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$PrintJobCreateImpl implements _PrintJobCreate {
  const _$PrintJobCreateImpl({
    required this.name,
    @JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson)
    required this.weightUsed,
    this.durationMins = 0,
    this.status = 'completed',
    @JsonKey(toJson: apiDateTime) required this.printedAt,
    this.printerName = '',
    this.notes = '',
    this.source = 'manual',
    @JsonKey(includeIfNull: false) this.moonrakerJobId,
    @JsonKey(includeIfNull: false) this.printerId,
  });

  factory _$PrintJobCreateImpl.fromJson(Map<String, dynamic> json) =>
      _$$PrintJobCreateImplFromJson(json);

  @override
  final String name;
  @override
  @JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson)
  final double weightUsed;
  @override
  @JsonKey()
  final int durationMins;
  @override
  @JsonKey()
  final String status;
  // UTC with offset: a local `toIso8601String()` has no zone and Go's
  // time.Time decoder rejects it.
  @override
  @JsonKey(toJson: apiDateTime)
  final DateTime printedAt;
  @override
  @JsonKey()
  final String printerName;
  @override
  @JsonKey()
  final String notes;
  @override
  @JsonKey()
  final String source;
  @override
  @JsonKey(includeIfNull: false)
  final String? moonrakerJobId;
  @override
  @JsonKey(includeIfNull: false)
  final String? printerId;

  @override
  String toString() {
    return 'PrintJobCreate(name: $name, weightUsed: $weightUsed, durationMins: $durationMins, status: $status, printedAt: $printedAt, printerName: $printerName, notes: $notes, source: $source, moonrakerJobId: $moonrakerJobId, printerId: $printerId)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$PrintJobCreateImpl &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.weightUsed, weightUsed) ||
                other.weightUsed == weightUsed) &&
            (identical(other.durationMins, durationMins) ||
                other.durationMins == durationMins) &&
            (identical(other.status, status) || other.status == status) &&
            (identical(other.printedAt, printedAt) ||
                other.printedAt == printedAt) &&
            (identical(other.printerName, printerName) ||
                other.printerName == printerName) &&
            (identical(other.notes, notes) || other.notes == notes) &&
            (identical(other.source, source) || other.source == source) &&
            (identical(other.moonrakerJobId, moonrakerJobId) ||
                other.moonrakerJobId == moonrakerJobId) &&
            (identical(other.printerId, printerId) ||
                other.printerId == printerId));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    name,
    weightUsed,
    durationMins,
    status,
    printedAt,
    printerName,
    notes,
    source,
    moonrakerJobId,
    printerId,
  );

  /// Create a copy of PrintJobCreate
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$PrintJobCreateImplCopyWith<_$PrintJobCreateImpl> get copyWith =>
      __$$PrintJobCreateImplCopyWithImpl<_$PrintJobCreateImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$PrintJobCreateImplToJson(this);
  }
}

abstract class _PrintJobCreate implements PrintJobCreate {
  const factory _PrintJobCreate({
    required final String name,
    @JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson)
    required final double weightUsed,
    final int durationMins,
    final String status,
    @JsonKey(toJson: apiDateTime) required final DateTime printedAt,
    final String printerName,
    final String notes,
    final String source,
    @JsonKey(includeIfNull: false) final String? moonrakerJobId,
    @JsonKey(includeIfNull: false) final String? printerId,
  }) = _$PrintJobCreateImpl;

  factory _PrintJobCreate.fromJson(Map<String, dynamic> json) =
      _$PrintJobCreateImpl.fromJson;

  @override
  String get name;
  @override
  @JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson)
  double get weightUsed;
  @override
  int get durationMins;
  @override
  String get status; // UTC with offset: a local `toIso8601String()` has no zone and Go's
  // time.Time decoder rejects it.
  @override
  @JsonKey(toJson: apiDateTime)
  DateTime get printedAt;
  @override
  String get printerName;
  @override
  String get notes;
  @override
  String get source;
  @override
  @JsonKey(includeIfNull: false)
  String? get moonrakerJobId;
  @override
  @JsonKey(includeIfNull: false)
  String? get printerId;

  /// Create a copy of PrintJobCreate
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$PrintJobCreateImplCopyWith<_$PrintJobCreateImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

PrintJobUpdate _$PrintJobUpdateFromJson(Map<String, dynamic> json) {
  return _PrintJobUpdate.fromJson(json);
}

/// @nodoc
mixin _$PrintJobUpdate {
  @JsonKey(includeIfNull: false)
  String? get name => throw _privateConstructorUsedError; // PRT2: correctable after creation; the backend moves the spool's used
  // weight by the difference for completed jobs. A null printerId means
  // "unchanged" (the backend can't clear it).
  @JsonKey(includeIfNull: false)
  double? get weightUsed => throw _privateConstructorUsedError;
  @JsonKey(includeIfNull: false)
  String? get printerId => throw _privateConstructorUsedError;
  @JsonKey(includeIfNull: false)
  int? get durationMins => throw _privateConstructorUsedError;
  @JsonKey(includeIfNull: false)
  String? get status => throw _privateConstructorUsedError;
  @JsonKey(
    fromJson: _nullableDateTimeFromJson,
    toJson: apiDateTimeOrNull,
    includeIfNull: false,
  )
  DateTime? get printedAt => throw _privateConstructorUsedError;
  @JsonKey(includeIfNull: false)
  String? get printerName => throw _privateConstructorUsedError;
  @JsonKey(includeIfNull: false)
  String? get notes => throw _privateConstructorUsedError;

  /// Serializes this PrintJobUpdate to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of PrintJobUpdate
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $PrintJobUpdateCopyWith<PrintJobUpdate> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $PrintJobUpdateCopyWith<$Res> {
  factory $PrintJobUpdateCopyWith(
    PrintJobUpdate value,
    $Res Function(PrintJobUpdate) then,
  ) = _$PrintJobUpdateCopyWithImpl<$Res, PrintJobUpdate>;
  @useResult
  $Res call({
    @JsonKey(includeIfNull: false) String? name,
    @JsonKey(includeIfNull: false) double? weightUsed,
    @JsonKey(includeIfNull: false) String? printerId,
    @JsonKey(includeIfNull: false) int? durationMins,
    @JsonKey(includeIfNull: false) String? status,
    @JsonKey(
      fromJson: _nullableDateTimeFromJson,
      toJson: apiDateTimeOrNull,
      includeIfNull: false,
    )
    DateTime? printedAt,
    @JsonKey(includeIfNull: false) String? printerName,
    @JsonKey(includeIfNull: false) String? notes,
  });
}

/// @nodoc
class _$PrintJobUpdateCopyWithImpl<$Res, $Val extends PrintJobUpdate>
    implements $PrintJobUpdateCopyWith<$Res> {
  _$PrintJobUpdateCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of PrintJobUpdate
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? name = freezed,
    Object? weightUsed = freezed,
    Object? printerId = freezed,
    Object? durationMins = freezed,
    Object? status = freezed,
    Object? printedAt = freezed,
    Object? printerName = freezed,
    Object? notes = freezed,
  }) {
    return _then(
      _value.copyWith(
            name: freezed == name
                ? _value.name
                : name // ignore: cast_nullable_to_non_nullable
                      as String?,
            weightUsed: freezed == weightUsed
                ? _value.weightUsed
                : weightUsed // ignore: cast_nullable_to_non_nullable
                      as double?,
            printerId: freezed == printerId
                ? _value.printerId
                : printerId // ignore: cast_nullable_to_non_nullable
                      as String?,
            durationMins: freezed == durationMins
                ? _value.durationMins
                : durationMins // ignore: cast_nullable_to_non_nullable
                      as int?,
            status: freezed == status
                ? _value.status
                : status // ignore: cast_nullable_to_non_nullable
                      as String?,
            printedAt: freezed == printedAt
                ? _value.printedAt
                : printedAt // ignore: cast_nullable_to_non_nullable
                      as DateTime?,
            printerName: freezed == printerName
                ? _value.printerName
                : printerName // ignore: cast_nullable_to_non_nullable
                      as String?,
            notes: freezed == notes
                ? _value.notes
                : notes // ignore: cast_nullable_to_non_nullable
                      as String?,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$PrintJobUpdateImplCopyWith<$Res>
    implements $PrintJobUpdateCopyWith<$Res> {
  factory _$$PrintJobUpdateImplCopyWith(
    _$PrintJobUpdateImpl value,
    $Res Function(_$PrintJobUpdateImpl) then,
  ) = __$$PrintJobUpdateImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    @JsonKey(includeIfNull: false) String? name,
    @JsonKey(includeIfNull: false) double? weightUsed,
    @JsonKey(includeIfNull: false) String? printerId,
    @JsonKey(includeIfNull: false) int? durationMins,
    @JsonKey(includeIfNull: false) String? status,
    @JsonKey(
      fromJson: _nullableDateTimeFromJson,
      toJson: apiDateTimeOrNull,
      includeIfNull: false,
    )
    DateTime? printedAt,
    @JsonKey(includeIfNull: false) String? printerName,
    @JsonKey(includeIfNull: false) String? notes,
  });
}

/// @nodoc
class __$$PrintJobUpdateImplCopyWithImpl<$Res>
    extends _$PrintJobUpdateCopyWithImpl<$Res, _$PrintJobUpdateImpl>
    implements _$$PrintJobUpdateImplCopyWith<$Res> {
  __$$PrintJobUpdateImplCopyWithImpl(
    _$PrintJobUpdateImpl _value,
    $Res Function(_$PrintJobUpdateImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of PrintJobUpdate
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? name = freezed,
    Object? weightUsed = freezed,
    Object? printerId = freezed,
    Object? durationMins = freezed,
    Object? status = freezed,
    Object? printedAt = freezed,
    Object? printerName = freezed,
    Object? notes = freezed,
  }) {
    return _then(
      _$PrintJobUpdateImpl(
        name: freezed == name
            ? _value.name
            : name // ignore: cast_nullable_to_non_nullable
                  as String?,
        weightUsed: freezed == weightUsed
            ? _value.weightUsed
            : weightUsed // ignore: cast_nullable_to_non_nullable
                  as double?,
        printerId: freezed == printerId
            ? _value.printerId
            : printerId // ignore: cast_nullable_to_non_nullable
                  as String?,
        durationMins: freezed == durationMins
            ? _value.durationMins
            : durationMins // ignore: cast_nullable_to_non_nullable
                  as int?,
        status: freezed == status
            ? _value.status
            : status // ignore: cast_nullable_to_non_nullable
                  as String?,
        printedAt: freezed == printedAt
            ? _value.printedAt
            : printedAt // ignore: cast_nullable_to_non_nullable
                  as DateTime?,
        printerName: freezed == printerName
            ? _value.printerName
            : printerName // ignore: cast_nullable_to_non_nullable
                  as String?,
        notes: freezed == notes
            ? _value.notes
            : notes // ignore: cast_nullable_to_non_nullable
                  as String?,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$PrintJobUpdateImpl implements _PrintJobUpdate {
  const _$PrintJobUpdateImpl({
    @JsonKey(includeIfNull: false) this.name,
    @JsonKey(includeIfNull: false) this.weightUsed,
    @JsonKey(includeIfNull: false) this.printerId,
    @JsonKey(includeIfNull: false) this.durationMins,
    @JsonKey(includeIfNull: false) this.status,
    @JsonKey(
      fromJson: _nullableDateTimeFromJson,
      toJson: apiDateTimeOrNull,
      includeIfNull: false,
    )
    this.printedAt,
    @JsonKey(includeIfNull: false) this.printerName,
    @JsonKey(includeIfNull: false) this.notes,
  });

  factory _$PrintJobUpdateImpl.fromJson(Map<String, dynamic> json) =>
      _$$PrintJobUpdateImplFromJson(json);

  @override
  @JsonKey(includeIfNull: false)
  final String? name;
  // PRT2: correctable after creation; the backend moves the spool's used
  // weight by the difference for completed jobs. A null printerId means
  // "unchanged" (the backend can't clear it).
  @override
  @JsonKey(includeIfNull: false)
  final double? weightUsed;
  @override
  @JsonKey(includeIfNull: false)
  final String? printerId;
  @override
  @JsonKey(includeIfNull: false)
  final int? durationMins;
  @override
  @JsonKey(includeIfNull: false)
  final String? status;
  @override
  @JsonKey(
    fromJson: _nullableDateTimeFromJson,
    toJson: apiDateTimeOrNull,
    includeIfNull: false,
  )
  final DateTime? printedAt;
  @override
  @JsonKey(includeIfNull: false)
  final String? printerName;
  @override
  @JsonKey(includeIfNull: false)
  final String? notes;

  @override
  String toString() {
    return 'PrintJobUpdate(name: $name, weightUsed: $weightUsed, printerId: $printerId, durationMins: $durationMins, status: $status, printedAt: $printedAt, printerName: $printerName, notes: $notes)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$PrintJobUpdateImpl &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.weightUsed, weightUsed) ||
                other.weightUsed == weightUsed) &&
            (identical(other.printerId, printerId) ||
                other.printerId == printerId) &&
            (identical(other.durationMins, durationMins) ||
                other.durationMins == durationMins) &&
            (identical(other.status, status) || other.status == status) &&
            (identical(other.printedAt, printedAt) ||
                other.printedAt == printedAt) &&
            (identical(other.printerName, printerName) ||
                other.printerName == printerName) &&
            (identical(other.notes, notes) || other.notes == notes));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    name,
    weightUsed,
    printerId,
    durationMins,
    status,
    printedAt,
    printerName,
    notes,
  );

  /// Create a copy of PrintJobUpdate
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$PrintJobUpdateImplCopyWith<_$PrintJobUpdateImpl> get copyWith =>
      __$$PrintJobUpdateImplCopyWithImpl<_$PrintJobUpdateImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$PrintJobUpdateImplToJson(this);
  }
}

abstract class _PrintJobUpdate implements PrintJobUpdate {
  const factory _PrintJobUpdate({
    @JsonKey(includeIfNull: false) final String? name,
    @JsonKey(includeIfNull: false) final double? weightUsed,
    @JsonKey(includeIfNull: false) final String? printerId,
    @JsonKey(includeIfNull: false) final int? durationMins,
    @JsonKey(includeIfNull: false) final String? status,
    @JsonKey(
      fromJson: _nullableDateTimeFromJson,
      toJson: apiDateTimeOrNull,
      includeIfNull: false,
    )
    final DateTime? printedAt,
    @JsonKey(includeIfNull: false) final String? printerName,
    @JsonKey(includeIfNull: false) final String? notes,
  }) = _$PrintJobUpdateImpl;

  factory _PrintJobUpdate.fromJson(Map<String, dynamic> json) =
      _$PrintJobUpdateImpl.fromJson;

  @override
  @JsonKey(includeIfNull: false)
  String? get name; // PRT2: correctable after creation; the backend moves the spool's used
  // weight by the difference for completed jobs. A null printerId means
  // "unchanged" (the backend can't clear it).
  @override
  @JsonKey(includeIfNull: false)
  double? get weightUsed;
  @override
  @JsonKey(includeIfNull: false)
  String? get printerId;
  @override
  @JsonKey(includeIfNull: false)
  int? get durationMins;
  @override
  @JsonKey(includeIfNull: false)
  String? get status;
  @override
  @JsonKey(
    fromJson: _nullableDateTimeFromJson,
    toJson: apiDateTimeOrNull,
    includeIfNull: false,
  )
  DateTime? get printedAt;
  @override
  @JsonKey(includeIfNull: false)
  String? get printerName;
  @override
  @JsonKey(includeIfNull: false)
  String? get notes;

  /// Create a copy of PrintJobUpdate
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$PrintJobUpdateImplCopyWith<_$PrintJobUpdateImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

PrintJobOut _$PrintJobOutFromJson(Map<String, dynamic> json) {
  return _PrintJobOut.fromJson(json);
}

/// @nodoc
mixin _$PrintJobOut {
  String get id => throw _privateConstructorUsedError;
  String get name => throw _privateConstructorUsedError;
  @JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson)
  double get weightUsed => throw _privateConstructorUsedError;
  int get durationMins => throw _privateConstructorUsedError;
  String get status => throw _privateConstructorUsedError;
  @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
  DateTime? get printedAt => throw _privateConstructorUsedError;
  String get printerName => throw _privateConstructorUsedError;
  String get notes => throw _privateConstructorUsedError;
  String get spoolId => throw _privateConstructorUsedError;
  String get source => throw _privateConstructorUsedError;
  String? get moonrakerJobId => throw _privateConstructorUsedError;
  String? get printerId => throw _privateConstructorUsedError;
  @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
  DateTime? get createdAt => throw _privateConstructorUsedError;
  @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
  DateTime? get updatedAt => throw _privateConstructorUsedError;

  /// Serializes this PrintJobOut to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of PrintJobOut
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $PrintJobOutCopyWith<PrintJobOut> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $PrintJobOutCopyWith<$Res> {
  factory $PrintJobOutCopyWith(
    PrintJobOut value,
    $Res Function(PrintJobOut) then,
  ) = _$PrintJobOutCopyWithImpl<$Res, PrintJobOut>;
  @useResult
  $Res call({
    String id,
    String name,
    @JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson)
    double weightUsed,
    int durationMins,
    String status,
    @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
    DateTime? printedAt,
    String printerName,
    String notes,
    String spoolId,
    String source,
    String? moonrakerJobId,
    String? printerId,
    @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
    DateTime? createdAt,
    @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
    DateTime? updatedAt,
  });
}

/// @nodoc
class _$PrintJobOutCopyWithImpl<$Res, $Val extends PrintJobOut>
    implements $PrintJobOutCopyWith<$Res> {
  _$PrintJobOutCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of PrintJobOut
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? name = null,
    Object? weightUsed = null,
    Object? durationMins = null,
    Object? status = null,
    Object? printedAt = freezed,
    Object? printerName = null,
    Object? notes = null,
    Object? spoolId = null,
    Object? source = null,
    Object? moonrakerJobId = freezed,
    Object? printerId = freezed,
    Object? createdAt = freezed,
    Object? updatedAt = freezed,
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
            weightUsed: null == weightUsed
                ? _value.weightUsed
                : weightUsed // ignore: cast_nullable_to_non_nullable
                      as double,
            durationMins: null == durationMins
                ? _value.durationMins
                : durationMins // ignore: cast_nullable_to_non_nullable
                      as int,
            status: null == status
                ? _value.status
                : status // ignore: cast_nullable_to_non_nullable
                      as String,
            printedAt: freezed == printedAt
                ? _value.printedAt
                : printedAt // ignore: cast_nullable_to_non_nullable
                      as DateTime?,
            printerName: null == printerName
                ? _value.printerName
                : printerName // ignore: cast_nullable_to_non_nullable
                      as String,
            notes: null == notes
                ? _value.notes
                : notes // ignore: cast_nullable_to_non_nullable
                      as String,
            spoolId: null == spoolId
                ? _value.spoolId
                : spoolId // ignore: cast_nullable_to_non_nullable
                      as String,
            source: null == source
                ? _value.source
                : source // ignore: cast_nullable_to_non_nullable
                      as String,
            moonrakerJobId: freezed == moonrakerJobId
                ? _value.moonrakerJobId
                : moonrakerJobId // ignore: cast_nullable_to_non_nullable
                      as String?,
            printerId: freezed == printerId
                ? _value.printerId
                : printerId // ignore: cast_nullable_to_non_nullable
                      as String?,
            createdAt: freezed == createdAt
                ? _value.createdAt
                : createdAt // ignore: cast_nullable_to_non_nullable
                      as DateTime?,
            updatedAt: freezed == updatedAt
                ? _value.updatedAt
                : updatedAt // ignore: cast_nullable_to_non_nullable
                      as DateTime?,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$PrintJobOutImplCopyWith<$Res>
    implements $PrintJobOutCopyWith<$Res> {
  factory _$$PrintJobOutImplCopyWith(
    _$PrintJobOutImpl value,
    $Res Function(_$PrintJobOutImpl) then,
  ) = __$$PrintJobOutImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    String id,
    String name,
    @JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson)
    double weightUsed,
    int durationMins,
    String status,
    @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
    DateTime? printedAt,
    String printerName,
    String notes,
    String spoolId,
    String source,
    String? moonrakerJobId,
    String? printerId,
    @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
    DateTime? createdAt,
    @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
    DateTime? updatedAt,
  });
}

/// @nodoc
class __$$PrintJobOutImplCopyWithImpl<$Res>
    extends _$PrintJobOutCopyWithImpl<$Res, _$PrintJobOutImpl>
    implements _$$PrintJobOutImplCopyWith<$Res> {
  __$$PrintJobOutImplCopyWithImpl(
    _$PrintJobOutImpl _value,
    $Res Function(_$PrintJobOutImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of PrintJobOut
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? name = null,
    Object? weightUsed = null,
    Object? durationMins = null,
    Object? status = null,
    Object? printedAt = freezed,
    Object? printerName = null,
    Object? notes = null,
    Object? spoolId = null,
    Object? source = null,
    Object? moonrakerJobId = freezed,
    Object? printerId = freezed,
    Object? createdAt = freezed,
    Object? updatedAt = freezed,
  }) {
    return _then(
      _$PrintJobOutImpl(
        id: null == id
            ? _value.id
            : id // ignore: cast_nullable_to_non_nullable
                  as String,
        name: null == name
            ? _value.name
            : name // ignore: cast_nullable_to_non_nullable
                  as String,
        weightUsed: null == weightUsed
            ? _value.weightUsed
            : weightUsed // ignore: cast_nullable_to_non_nullable
                  as double,
        durationMins: null == durationMins
            ? _value.durationMins
            : durationMins // ignore: cast_nullable_to_non_nullable
                  as int,
        status: null == status
            ? _value.status
            : status // ignore: cast_nullable_to_non_nullable
                  as String,
        printedAt: freezed == printedAt
            ? _value.printedAt
            : printedAt // ignore: cast_nullable_to_non_nullable
                  as DateTime?,
        printerName: null == printerName
            ? _value.printerName
            : printerName // ignore: cast_nullable_to_non_nullable
                  as String,
        notes: null == notes
            ? _value.notes
            : notes // ignore: cast_nullable_to_non_nullable
                  as String,
        spoolId: null == spoolId
            ? _value.spoolId
            : spoolId // ignore: cast_nullable_to_non_nullable
                  as String,
        source: null == source
            ? _value.source
            : source // ignore: cast_nullable_to_non_nullable
                  as String,
        moonrakerJobId: freezed == moonrakerJobId
            ? _value.moonrakerJobId
            : moonrakerJobId // ignore: cast_nullable_to_non_nullable
                  as String?,
        printerId: freezed == printerId
            ? _value.printerId
            : printerId // ignore: cast_nullable_to_non_nullable
                  as String?,
        createdAt: freezed == createdAt
            ? _value.createdAt
            : createdAt // ignore: cast_nullable_to_non_nullable
                  as DateTime?,
        updatedAt: freezed == updatedAt
            ? _value.updatedAt
            : updatedAt // ignore: cast_nullable_to_non_nullable
                  as DateTime?,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$PrintJobOutImpl implements _PrintJobOut {
  const _$PrintJobOutImpl({
    required this.id,
    this.name = '',
    @JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson)
    this.weightUsed = 0,
    this.durationMins = 0,
    this.status = 'completed',
    @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
    this.printedAt,
    this.printerName = '',
    this.notes = '',
    this.spoolId = '',
    this.source = 'manual',
    this.moonrakerJobId,
    this.printerId,
    @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
    this.createdAt,
    @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
    this.updatedAt,
  });

  factory _$PrintJobOutImpl.fromJson(Map<String, dynamic> json) =>
      _$$PrintJobOutImplFromJson(json);

  @override
  final String id;
  @override
  @JsonKey()
  final String name;
  @override
  @JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson)
  final double weightUsed;
  @override
  @JsonKey()
  final int durationMins;
  @override
  @JsonKey()
  final String status;
  @override
  @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
  final DateTime? printedAt;
  @override
  @JsonKey()
  final String printerName;
  @override
  @JsonKey()
  final String notes;
  @override
  @JsonKey()
  final String spoolId;
  @override
  @JsonKey()
  final String source;
  @override
  final String? moonrakerJobId;
  @override
  final String? printerId;
  @override
  @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
  final DateTime? createdAt;
  @override
  @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
  final DateTime? updatedAt;

  @override
  String toString() {
    return 'PrintJobOut(id: $id, name: $name, weightUsed: $weightUsed, durationMins: $durationMins, status: $status, printedAt: $printedAt, printerName: $printerName, notes: $notes, spoolId: $spoolId, source: $source, moonrakerJobId: $moonrakerJobId, printerId: $printerId, createdAt: $createdAt, updatedAt: $updatedAt)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$PrintJobOutImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.weightUsed, weightUsed) ||
                other.weightUsed == weightUsed) &&
            (identical(other.durationMins, durationMins) ||
                other.durationMins == durationMins) &&
            (identical(other.status, status) || other.status == status) &&
            (identical(other.printedAt, printedAt) ||
                other.printedAt == printedAt) &&
            (identical(other.printerName, printerName) ||
                other.printerName == printerName) &&
            (identical(other.notes, notes) || other.notes == notes) &&
            (identical(other.spoolId, spoolId) || other.spoolId == spoolId) &&
            (identical(other.source, source) || other.source == source) &&
            (identical(other.moonrakerJobId, moonrakerJobId) ||
                other.moonrakerJobId == moonrakerJobId) &&
            (identical(other.printerId, printerId) ||
                other.printerId == printerId) &&
            (identical(other.createdAt, createdAt) ||
                other.createdAt == createdAt) &&
            (identical(other.updatedAt, updatedAt) ||
                other.updatedAt == updatedAt));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    id,
    name,
    weightUsed,
    durationMins,
    status,
    printedAt,
    printerName,
    notes,
    spoolId,
    source,
    moonrakerJobId,
    printerId,
    createdAt,
    updatedAt,
  );

  /// Create a copy of PrintJobOut
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$PrintJobOutImplCopyWith<_$PrintJobOutImpl> get copyWith =>
      __$$PrintJobOutImplCopyWithImpl<_$PrintJobOutImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$PrintJobOutImplToJson(this);
  }
}

abstract class _PrintJobOut implements PrintJobOut {
  const factory _PrintJobOut({
    required final String id,
    final String name,
    @JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson)
    final double weightUsed,
    final int durationMins,
    final String status,
    @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
    final DateTime? printedAt,
    final String printerName,
    final String notes,
    final String spoolId,
    final String source,
    final String? moonrakerJobId,
    final String? printerId,
    @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
    final DateTime? createdAt,
    @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
    final DateTime? updatedAt,
  }) = _$PrintJobOutImpl;

  factory _PrintJobOut.fromJson(Map<String, dynamic> json) =
      _$PrintJobOutImpl.fromJson;

  @override
  String get id;
  @override
  String get name;
  @override
  @JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson)
  double get weightUsed;
  @override
  int get durationMins;
  @override
  String get status;
  @override
  @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
  DateTime? get printedAt;
  @override
  String get printerName;
  @override
  String get notes;
  @override
  String get spoolId;
  @override
  String get source;
  @override
  String? get moonrakerJobId;
  @override
  String? get printerId;
  @override
  @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
  DateTime? get createdAt;
  @override
  @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
  DateTime? get updatedAt;

  /// Create a copy of PrintJobOut
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$PrintJobOutImplCopyWith<_$PrintJobOutImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

PrintingStats _$PrintingStatsFromJson(Map<String, dynamic> json) {
  return _PrintingStats.fromJson(json);
}

/// @nodoc
mixin _$PrintingStats {
  int get totalJobs => throw _privateConstructorUsedError;
  int get completedJobs => throw _privateConstructorUsedError;
  int get failedJobs => throw _privateConstructorUsedError;
  @JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson)
  double get totalWeight => throw _privateConstructorUsedError;
  @JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson)
  double get successRate => throw _privateConstructorUsedError;

  /// Serializes this PrintingStats to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of PrintingStats
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $PrintingStatsCopyWith<PrintingStats> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $PrintingStatsCopyWith<$Res> {
  factory $PrintingStatsCopyWith(
    PrintingStats value,
    $Res Function(PrintingStats) then,
  ) = _$PrintingStatsCopyWithImpl<$Res, PrintingStats>;
  @useResult
  $Res call({
    int totalJobs,
    int completedJobs,
    int failedJobs,
    @JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson)
    double totalWeight,
    @JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson)
    double successRate,
  });
}

/// @nodoc
class _$PrintingStatsCopyWithImpl<$Res, $Val extends PrintingStats>
    implements $PrintingStatsCopyWith<$Res> {
  _$PrintingStatsCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of PrintingStats
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? totalJobs = null,
    Object? completedJobs = null,
    Object? failedJobs = null,
    Object? totalWeight = null,
    Object? successRate = null,
  }) {
    return _then(
      _value.copyWith(
            totalJobs: null == totalJobs
                ? _value.totalJobs
                : totalJobs // ignore: cast_nullable_to_non_nullable
                      as int,
            completedJobs: null == completedJobs
                ? _value.completedJobs
                : completedJobs // ignore: cast_nullable_to_non_nullable
                      as int,
            failedJobs: null == failedJobs
                ? _value.failedJobs
                : failedJobs // ignore: cast_nullable_to_non_nullable
                      as int,
            totalWeight: null == totalWeight
                ? _value.totalWeight
                : totalWeight // ignore: cast_nullable_to_non_nullable
                      as double,
            successRate: null == successRate
                ? _value.successRate
                : successRate // ignore: cast_nullable_to_non_nullable
                      as double,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$PrintingStatsImplCopyWith<$Res>
    implements $PrintingStatsCopyWith<$Res> {
  factory _$$PrintingStatsImplCopyWith(
    _$PrintingStatsImpl value,
    $Res Function(_$PrintingStatsImpl) then,
  ) = __$$PrintingStatsImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    int totalJobs,
    int completedJobs,
    int failedJobs,
    @JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson)
    double totalWeight,
    @JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson)
    double successRate,
  });
}

/// @nodoc
class __$$PrintingStatsImplCopyWithImpl<$Res>
    extends _$PrintingStatsCopyWithImpl<$Res, _$PrintingStatsImpl>
    implements _$$PrintingStatsImplCopyWith<$Res> {
  __$$PrintingStatsImplCopyWithImpl(
    _$PrintingStatsImpl _value,
    $Res Function(_$PrintingStatsImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of PrintingStats
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? totalJobs = null,
    Object? completedJobs = null,
    Object? failedJobs = null,
    Object? totalWeight = null,
    Object? successRate = null,
  }) {
    return _then(
      _$PrintingStatsImpl(
        totalJobs: null == totalJobs
            ? _value.totalJobs
            : totalJobs // ignore: cast_nullable_to_non_nullable
                  as int,
        completedJobs: null == completedJobs
            ? _value.completedJobs
            : completedJobs // ignore: cast_nullable_to_non_nullable
                  as int,
        failedJobs: null == failedJobs
            ? _value.failedJobs
            : failedJobs // ignore: cast_nullable_to_non_nullable
                  as int,
        totalWeight: null == totalWeight
            ? _value.totalWeight
            : totalWeight // ignore: cast_nullable_to_non_nullable
                  as double,
        successRate: null == successRate
            ? _value.successRate
            : successRate // ignore: cast_nullable_to_non_nullable
                  as double,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$PrintingStatsImpl implements _PrintingStats {
  const _$PrintingStatsImpl({
    this.totalJobs = 0,
    this.completedJobs = 0,
    this.failedJobs = 0,
    @JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson)
    this.totalWeight = 0,
    @JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson)
    this.successRate = 0,
  });

  factory _$PrintingStatsImpl.fromJson(Map<String, dynamic> json) =>
      _$$PrintingStatsImplFromJson(json);

  @override
  @JsonKey()
  final int totalJobs;
  @override
  @JsonKey()
  final int completedJobs;
  @override
  @JsonKey()
  final int failedJobs;
  @override
  @JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson)
  final double totalWeight;
  @override
  @JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson)
  final double successRate;

  @override
  String toString() {
    return 'PrintingStats(totalJobs: $totalJobs, completedJobs: $completedJobs, failedJobs: $failedJobs, totalWeight: $totalWeight, successRate: $successRate)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$PrintingStatsImpl &&
            (identical(other.totalJobs, totalJobs) ||
                other.totalJobs == totalJobs) &&
            (identical(other.completedJobs, completedJobs) ||
                other.completedJobs == completedJobs) &&
            (identical(other.failedJobs, failedJobs) ||
                other.failedJobs == failedJobs) &&
            (identical(other.totalWeight, totalWeight) ||
                other.totalWeight == totalWeight) &&
            (identical(other.successRate, successRate) ||
                other.successRate == successRate));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    totalJobs,
    completedJobs,
    failedJobs,
    totalWeight,
    successRate,
  );

  /// Create a copy of PrintingStats
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$PrintingStatsImplCopyWith<_$PrintingStatsImpl> get copyWith =>
      __$$PrintingStatsImplCopyWithImpl<_$PrintingStatsImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$PrintingStatsImplToJson(this);
  }
}

abstract class _PrintingStats implements PrintingStats {
  const factory _PrintingStats({
    final int totalJobs,
    final int completedJobs,
    final int failedJobs,
    @JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson)
    final double totalWeight,
    @JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson)
    final double successRate,
  }) = _$PrintingStatsImpl;

  factory _PrintingStats.fromJson(Map<String, dynamic> json) =
      _$PrintingStatsImpl.fromJson;

  @override
  int get totalJobs;
  @override
  int get completedJobs;
  @override
  int get failedJobs;
  @override
  @JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson)
  double get totalWeight;
  @override
  @JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson)
  double get successRate;

  /// Create a copy of PrintingStats
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$PrintingStatsImplCopyWith<_$PrintingStatsImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

AnalyticsSummary _$AnalyticsSummaryFromJson(Map<String, dynamic> json) {
  return _AnalyticsSummary.fromJson(json);
}

/// @nodoc
mixin _$AnalyticsSummary {
  int get totalSpools => throw _privateConstructorUsedError;
  int get activeSpools => throw _privateConstructorUsedError;
  @JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson)
  double get totalSpend => throw _privateConstructorUsedError;
  @JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson)
  double get totalVolumeMl => throw _privateConstructorUsedError;
  @JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson)
  double get totalWeightG => throw _privateConstructorUsedError;
  int get totalJobs => throw _privateConstructorUsedError;
  int get completedJobs => throw _privateConstructorUsedError;
  int get failedJobs => throw _privateConstructorUsedError;
  @JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson)
  double get successRate => throw _privateConstructorUsedError;

  /// Serializes this AnalyticsSummary to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of AnalyticsSummary
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $AnalyticsSummaryCopyWith<AnalyticsSummary> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $AnalyticsSummaryCopyWith<$Res> {
  factory $AnalyticsSummaryCopyWith(
    AnalyticsSummary value,
    $Res Function(AnalyticsSummary) then,
  ) = _$AnalyticsSummaryCopyWithImpl<$Res, AnalyticsSummary>;
  @useResult
  $Res call({
    int totalSpools,
    int activeSpools,
    @JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson)
    double totalSpend,
    @JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson)
    double totalVolumeMl,
    @JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson)
    double totalWeightG,
    int totalJobs,
    int completedJobs,
    int failedJobs,
    @JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson)
    double successRate,
  });
}

/// @nodoc
class _$AnalyticsSummaryCopyWithImpl<$Res, $Val extends AnalyticsSummary>
    implements $AnalyticsSummaryCopyWith<$Res> {
  _$AnalyticsSummaryCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of AnalyticsSummary
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? totalSpools = null,
    Object? activeSpools = null,
    Object? totalSpend = null,
    Object? totalVolumeMl = null,
    Object? totalWeightG = null,
    Object? totalJobs = null,
    Object? completedJobs = null,
    Object? failedJobs = null,
    Object? successRate = null,
  }) {
    return _then(
      _value.copyWith(
            totalSpools: null == totalSpools
                ? _value.totalSpools
                : totalSpools // ignore: cast_nullable_to_non_nullable
                      as int,
            activeSpools: null == activeSpools
                ? _value.activeSpools
                : activeSpools // ignore: cast_nullable_to_non_nullable
                      as int,
            totalSpend: null == totalSpend
                ? _value.totalSpend
                : totalSpend // ignore: cast_nullable_to_non_nullable
                      as double,
            totalVolumeMl: null == totalVolumeMl
                ? _value.totalVolumeMl
                : totalVolumeMl // ignore: cast_nullable_to_non_nullable
                      as double,
            totalWeightG: null == totalWeightG
                ? _value.totalWeightG
                : totalWeightG // ignore: cast_nullable_to_non_nullable
                      as double,
            totalJobs: null == totalJobs
                ? _value.totalJobs
                : totalJobs // ignore: cast_nullable_to_non_nullable
                      as int,
            completedJobs: null == completedJobs
                ? _value.completedJobs
                : completedJobs // ignore: cast_nullable_to_non_nullable
                      as int,
            failedJobs: null == failedJobs
                ? _value.failedJobs
                : failedJobs // ignore: cast_nullable_to_non_nullable
                      as int,
            successRate: null == successRate
                ? _value.successRate
                : successRate // ignore: cast_nullable_to_non_nullable
                      as double,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$AnalyticsSummaryImplCopyWith<$Res>
    implements $AnalyticsSummaryCopyWith<$Res> {
  factory _$$AnalyticsSummaryImplCopyWith(
    _$AnalyticsSummaryImpl value,
    $Res Function(_$AnalyticsSummaryImpl) then,
  ) = __$$AnalyticsSummaryImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    int totalSpools,
    int activeSpools,
    @JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson)
    double totalSpend,
    @JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson)
    double totalVolumeMl,
    @JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson)
    double totalWeightG,
    int totalJobs,
    int completedJobs,
    int failedJobs,
    @JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson)
    double successRate,
  });
}

/// @nodoc
class __$$AnalyticsSummaryImplCopyWithImpl<$Res>
    extends _$AnalyticsSummaryCopyWithImpl<$Res, _$AnalyticsSummaryImpl>
    implements _$$AnalyticsSummaryImplCopyWith<$Res> {
  __$$AnalyticsSummaryImplCopyWithImpl(
    _$AnalyticsSummaryImpl _value,
    $Res Function(_$AnalyticsSummaryImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of AnalyticsSummary
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? totalSpools = null,
    Object? activeSpools = null,
    Object? totalSpend = null,
    Object? totalVolumeMl = null,
    Object? totalWeightG = null,
    Object? totalJobs = null,
    Object? completedJobs = null,
    Object? failedJobs = null,
    Object? successRate = null,
  }) {
    return _then(
      _$AnalyticsSummaryImpl(
        totalSpools: null == totalSpools
            ? _value.totalSpools
            : totalSpools // ignore: cast_nullable_to_non_nullable
                  as int,
        activeSpools: null == activeSpools
            ? _value.activeSpools
            : activeSpools // ignore: cast_nullable_to_non_nullable
                  as int,
        totalSpend: null == totalSpend
            ? _value.totalSpend
            : totalSpend // ignore: cast_nullable_to_non_nullable
                  as double,
        totalVolumeMl: null == totalVolumeMl
            ? _value.totalVolumeMl
            : totalVolumeMl // ignore: cast_nullable_to_non_nullable
                  as double,
        totalWeightG: null == totalWeightG
            ? _value.totalWeightG
            : totalWeightG // ignore: cast_nullable_to_non_nullable
                  as double,
        totalJobs: null == totalJobs
            ? _value.totalJobs
            : totalJobs // ignore: cast_nullable_to_non_nullable
                  as int,
        completedJobs: null == completedJobs
            ? _value.completedJobs
            : completedJobs // ignore: cast_nullable_to_non_nullable
                  as int,
        failedJobs: null == failedJobs
            ? _value.failedJobs
            : failedJobs // ignore: cast_nullable_to_non_nullable
                  as int,
        successRate: null == successRate
            ? _value.successRate
            : successRate // ignore: cast_nullable_to_non_nullable
                  as double,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$AnalyticsSummaryImpl implements _AnalyticsSummary {
  const _$AnalyticsSummaryImpl({
    this.totalSpools = 0,
    this.activeSpools = 0,
    @JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson)
    this.totalSpend = 0,
    @JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson)
    this.totalVolumeMl = 0,
    @JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson)
    this.totalWeightG = 0,
    this.totalJobs = 0,
    this.completedJobs = 0,
    this.failedJobs = 0,
    @JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson)
    this.successRate = 0,
  });

  factory _$AnalyticsSummaryImpl.fromJson(Map<String, dynamic> json) =>
      _$$AnalyticsSummaryImplFromJson(json);

  @override
  @JsonKey()
  final int totalSpools;
  @override
  @JsonKey()
  final int activeSpools;
  @override
  @JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson)
  final double totalSpend;
  @override
  @JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson)
  final double totalVolumeMl;
  @override
  @JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson)
  final double totalWeightG;
  @override
  @JsonKey()
  final int totalJobs;
  @override
  @JsonKey()
  final int completedJobs;
  @override
  @JsonKey()
  final int failedJobs;
  @override
  @JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson)
  final double successRate;

  @override
  String toString() {
    return 'AnalyticsSummary(totalSpools: $totalSpools, activeSpools: $activeSpools, totalSpend: $totalSpend, totalVolumeMl: $totalVolumeMl, totalWeightG: $totalWeightG, totalJobs: $totalJobs, completedJobs: $completedJobs, failedJobs: $failedJobs, successRate: $successRate)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$AnalyticsSummaryImpl &&
            (identical(other.totalSpools, totalSpools) ||
                other.totalSpools == totalSpools) &&
            (identical(other.activeSpools, activeSpools) ||
                other.activeSpools == activeSpools) &&
            (identical(other.totalSpend, totalSpend) ||
                other.totalSpend == totalSpend) &&
            (identical(other.totalVolumeMl, totalVolumeMl) ||
                other.totalVolumeMl == totalVolumeMl) &&
            (identical(other.totalWeightG, totalWeightG) ||
                other.totalWeightG == totalWeightG) &&
            (identical(other.totalJobs, totalJobs) ||
                other.totalJobs == totalJobs) &&
            (identical(other.completedJobs, completedJobs) ||
                other.completedJobs == completedJobs) &&
            (identical(other.failedJobs, failedJobs) ||
                other.failedJobs == failedJobs) &&
            (identical(other.successRate, successRate) ||
                other.successRate == successRate));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    totalSpools,
    activeSpools,
    totalSpend,
    totalVolumeMl,
    totalWeightG,
    totalJobs,
    completedJobs,
    failedJobs,
    successRate,
  );

  /// Create a copy of AnalyticsSummary
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$AnalyticsSummaryImplCopyWith<_$AnalyticsSummaryImpl> get copyWith =>
      __$$AnalyticsSummaryImplCopyWithImpl<_$AnalyticsSummaryImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$AnalyticsSummaryImplToJson(this);
  }
}

abstract class _AnalyticsSummary implements AnalyticsSummary {
  const factory _AnalyticsSummary({
    final int totalSpools,
    final int activeSpools,
    @JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson)
    final double totalSpend,
    @JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson)
    final double totalVolumeMl,
    @JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson)
    final double totalWeightG,
    final int totalJobs,
    final int completedJobs,
    final int failedJobs,
    @JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson)
    final double successRate,
  }) = _$AnalyticsSummaryImpl;

  factory _AnalyticsSummary.fromJson(Map<String, dynamic> json) =
      _$AnalyticsSummaryImpl.fromJson;

  @override
  int get totalSpools;
  @override
  int get activeSpools;
  @override
  @JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson)
  double get totalSpend;
  @override
  @JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson)
  double get totalVolumeMl;
  @override
  @JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson)
  double get totalWeightG;
  @override
  int get totalJobs;
  @override
  int get completedJobs;
  @override
  int get failedJobs;
  @override
  @JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson)
  double get successRate;

  /// Create a copy of AnalyticsSummary
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$AnalyticsSummaryImplCopyWith<_$AnalyticsSummaryImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

ConsumptionMonth _$ConsumptionMonthFromJson(Map<String, dynamic> json) {
  return _ConsumptionMonth.fromJson(json);
}

/// @nodoc
mixin _$ConsumptionMonth {
  String get month => throw _privateConstructorUsedError;
  @JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson)
  double get weightUsedG => throw _privateConstructorUsedError;
  @JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson)
  double get volumeUsedMl => throw _privateConstructorUsedError;

  /// Serializes this ConsumptionMonth to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of ConsumptionMonth
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $ConsumptionMonthCopyWith<ConsumptionMonth> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $ConsumptionMonthCopyWith<$Res> {
  factory $ConsumptionMonthCopyWith(
    ConsumptionMonth value,
    $Res Function(ConsumptionMonth) then,
  ) = _$ConsumptionMonthCopyWithImpl<$Res, ConsumptionMonth>;
  @useResult
  $Res call({
    String month,
    @JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson)
    double weightUsedG,
    @JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson)
    double volumeUsedMl,
  });
}

/// @nodoc
class _$ConsumptionMonthCopyWithImpl<$Res, $Val extends ConsumptionMonth>
    implements $ConsumptionMonthCopyWith<$Res> {
  _$ConsumptionMonthCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of ConsumptionMonth
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? month = null,
    Object? weightUsedG = null,
    Object? volumeUsedMl = null,
  }) {
    return _then(
      _value.copyWith(
            month: null == month
                ? _value.month
                : month // ignore: cast_nullable_to_non_nullable
                      as String,
            weightUsedG: null == weightUsedG
                ? _value.weightUsedG
                : weightUsedG // ignore: cast_nullable_to_non_nullable
                      as double,
            volumeUsedMl: null == volumeUsedMl
                ? _value.volumeUsedMl
                : volumeUsedMl // ignore: cast_nullable_to_non_nullable
                      as double,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$ConsumptionMonthImplCopyWith<$Res>
    implements $ConsumptionMonthCopyWith<$Res> {
  factory _$$ConsumptionMonthImplCopyWith(
    _$ConsumptionMonthImpl value,
    $Res Function(_$ConsumptionMonthImpl) then,
  ) = __$$ConsumptionMonthImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    String month,
    @JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson)
    double weightUsedG,
    @JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson)
    double volumeUsedMl,
  });
}

/// @nodoc
class __$$ConsumptionMonthImplCopyWithImpl<$Res>
    extends _$ConsumptionMonthCopyWithImpl<$Res, _$ConsumptionMonthImpl>
    implements _$$ConsumptionMonthImplCopyWith<$Res> {
  __$$ConsumptionMonthImplCopyWithImpl(
    _$ConsumptionMonthImpl _value,
    $Res Function(_$ConsumptionMonthImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of ConsumptionMonth
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? month = null,
    Object? weightUsedG = null,
    Object? volumeUsedMl = null,
  }) {
    return _then(
      _$ConsumptionMonthImpl(
        month: null == month
            ? _value.month
            : month // ignore: cast_nullable_to_non_nullable
                  as String,
        weightUsedG: null == weightUsedG
            ? _value.weightUsedG
            : weightUsedG // ignore: cast_nullable_to_non_nullable
                  as double,
        volumeUsedMl: null == volumeUsedMl
            ? _value.volumeUsedMl
            : volumeUsedMl // ignore: cast_nullable_to_non_nullable
                  as double,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$ConsumptionMonthImpl implements _ConsumptionMonth {
  const _$ConsumptionMonthImpl({
    this.month = '',
    @JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson)
    this.weightUsedG = 0,
    @JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson)
    this.volumeUsedMl = 0,
  });

  factory _$ConsumptionMonthImpl.fromJson(Map<String, dynamic> json) =>
      _$$ConsumptionMonthImplFromJson(json);

  @override
  @JsonKey()
  final String month;
  @override
  @JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson)
  final double weightUsedG;
  @override
  @JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson)
  final double volumeUsedMl;

  @override
  String toString() {
    return 'ConsumptionMonth(month: $month, weightUsedG: $weightUsedG, volumeUsedMl: $volumeUsedMl)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ConsumptionMonthImpl &&
            (identical(other.month, month) || other.month == month) &&
            (identical(other.weightUsedG, weightUsedG) ||
                other.weightUsedG == weightUsedG) &&
            (identical(other.volumeUsedMl, volumeUsedMl) ||
                other.volumeUsedMl == volumeUsedMl));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode =>
      Object.hash(runtimeType, month, weightUsedG, volumeUsedMl);

  /// Create a copy of ConsumptionMonth
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$ConsumptionMonthImplCopyWith<_$ConsumptionMonthImpl> get copyWith =>
      __$$ConsumptionMonthImplCopyWithImpl<_$ConsumptionMonthImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$ConsumptionMonthImplToJson(this);
  }
}

abstract class _ConsumptionMonth implements ConsumptionMonth {
  const factory _ConsumptionMonth({
    final String month,
    @JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson)
    final double weightUsedG,
    @JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson)
    final double volumeUsedMl,
  }) = _$ConsumptionMonthImpl;

  factory _ConsumptionMonth.fromJson(Map<String, dynamic> json) =
      _$ConsumptionMonthImpl.fromJson;

  @override
  String get month;
  @override
  @JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson)
  double get weightUsedG;
  @override
  @JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson)
  double get volumeUsedMl;

  /// Create a copy of ConsumptionMonth
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$ConsumptionMonthImplCopyWith<_$ConsumptionMonthImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

ConsumptionResponse _$ConsumptionResponseFromJson(Map<String, dynamic> json) {
  return _ConsumptionResponse.fromJson(json);
}

/// @nodoc
mixin _$ConsumptionResponse {
  List<ConsumptionMonth> get months => throw _privateConstructorUsedError;

  /// Serializes this ConsumptionResponse to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of ConsumptionResponse
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $ConsumptionResponseCopyWith<ConsumptionResponse> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $ConsumptionResponseCopyWith<$Res> {
  factory $ConsumptionResponseCopyWith(
    ConsumptionResponse value,
    $Res Function(ConsumptionResponse) then,
  ) = _$ConsumptionResponseCopyWithImpl<$Res, ConsumptionResponse>;
  @useResult
  $Res call({List<ConsumptionMonth> months});
}

/// @nodoc
class _$ConsumptionResponseCopyWithImpl<$Res, $Val extends ConsumptionResponse>
    implements $ConsumptionResponseCopyWith<$Res> {
  _$ConsumptionResponseCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of ConsumptionResponse
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? months = null}) {
    return _then(
      _value.copyWith(
            months: null == months
                ? _value.months
                : months // ignore: cast_nullable_to_non_nullable
                      as List<ConsumptionMonth>,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$ConsumptionResponseImplCopyWith<$Res>
    implements $ConsumptionResponseCopyWith<$Res> {
  factory _$$ConsumptionResponseImplCopyWith(
    _$ConsumptionResponseImpl value,
    $Res Function(_$ConsumptionResponseImpl) then,
  ) = __$$ConsumptionResponseImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({List<ConsumptionMonth> months});
}

/// @nodoc
class __$$ConsumptionResponseImplCopyWithImpl<$Res>
    extends _$ConsumptionResponseCopyWithImpl<$Res, _$ConsumptionResponseImpl>
    implements _$$ConsumptionResponseImplCopyWith<$Res> {
  __$$ConsumptionResponseImplCopyWithImpl(
    _$ConsumptionResponseImpl _value,
    $Res Function(_$ConsumptionResponseImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of ConsumptionResponse
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? months = null}) {
    return _then(
      _$ConsumptionResponseImpl(
        months: null == months
            ? _value._months
            : months // ignore: cast_nullable_to_non_nullable
                  as List<ConsumptionMonth>,
      ),
    );
  }
}

/// @nodoc

@JsonSerializable(explicitToJson: true)
class _$ConsumptionResponseImpl implements _ConsumptionResponse {
  const _$ConsumptionResponseImpl({
    final List<ConsumptionMonth> months = const <ConsumptionMonth>[],
  }) : _months = months;

  factory _$ConsumptionResponseImpl.fromJson(Map<String, dynamic> json) =>
      _$$ConsumptionResponseImplFromJson(json);

  final List<ConsumptionMonth> _months;
  @override
  @JsonKey()
  List<ConsumptionMonth> get months {
    if (_months is EqualUnmodifiableListView) return _months;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_months);
  }

  @override
  String toString() {
    return 'ConsumptionResponse(months: $months)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ConsumptionResponseImpl &&
            const DeepCollectionEquality().equals(other._months, _months));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode =>
      Object.hash(runtimeType, const DeepCollectionEquality().hash(_months));

  /// Create a copy of ConsumptionResponse
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$ConsumptionResponseImplCopyWith<_$ConsumptionResponseImpl> get copyWith =>
      __$$ConsumptionResponseImplCopyWithImpl<_$ConsumptionResponseImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$ConsumptionResponseImplToJson(this);
  }
}

abstract class _ConsumptionResponse implements ConsumptionResponse {
  const factory _ConsumptionResponse({final List<ConsumptionMonth> months}) =
      _$ConsumptionResponseImpl;

  factory _ConsumptionResponse.fromJson(Map<String, dynamic> json) =
      _$ConsumptionResponseImpl.fromJson;

  @override
  List<ConsumptionMonth> get months;

  /// Create a copy of ConsumptionResponse
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$ConsumptionResponseImplCopyWith<_$ConsumptionResponseImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

MaterialBreakdown _$MaterialBreakdownFromJson(Map<String, dynamic> json) {
  return _MaterialBreakdown.fromJson(json);
}

/// @nodoc
mixin _$MaterialBreakdown {
  String get material => throw _privateConstructorUsedError;
  int get spoolCount => throw _privateConstructorUsedError;
  @JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson)
  double get weightG => throw _privateConstructorUsedError;

  /// Serializes this MaterialBreakdown to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of MaterialBreakdown
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $MaterialBreakdownCopyWith<MaterialBreakdown> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $MaterialBreakdownCopyWith<$Res> {
  factory $MaterialBreakdownCopyWith(
    MaterialBreakdown value,
    $Res Function(MaterialBreakdown) then,
  ) = _$MaterialBreakdownCopyWithImpl<$Res, MaterialBreakdown>;
  @useResult
  $Res call({
    String material,
    int spoolCount,
    @JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson) double weightG,
  });
}

/// @nodoc
class _$MaterialBreakdownCopyWithImpl<$Res, $Val extends MaterialBreakdown>
    implements $MaterialBreakdownCopyWith<$Res> {
  _$MaterialBreakdownCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of MaterialBreakdown
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? material = null,
    Object? spoolCount = null,
    Object? weightG = null,
  }) {
    return _then(
      _value.copyWith(
            material: null == material
                ? _value.material
                : material // ignore: cast_nullable_to_non_nullable
                      as String,
            spoolCount: null == spoolCount
                ? _value.spoolCount
                : spoolCount // ignore: cast_nullable_to_non_nullable
                      as int,
            weightG: null == weightG
                ? _value.weightG
                : weightG // ignore: cast_nullable_to_non_nullable
                      as double,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$MaterialBreakdownImplCopyWith<$Res>
    implements $MaterialBreakdownCopyWith<$Res> {
  factory _$$MaterialBreakdownImplCopyWith(
    _$MaterialBreakdownImpl value,
    $Res Function(_$MaterialBreakdownImpl) then,
  ) = __$$MaterialBreakdownImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    String material,
    int spoolCount,
    @JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson) double weightG,
  });
}

/// @nodoc
class __$$MaterialBreakdownImplCopyWithImpl<$Res>
    extends _$MaterialBreakdownCopyWithImpl<$Res, _$MaterialBreakdownImpl>
    implements _$$MaterialBreakdownImplCopyWith<$Res> {
  __$$MaterialBreakdownImplCopyWithImpl(
    _$MaterialBreakdownImpl _value,
    $Res Function(_$MaterialBreakdownImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of MaterialBreakdown
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? material = null,
    Object? spoolCount = null,
    Object? weightG = null,
  }) {
    return _then(
      _$MaterialBreakdownImpl(
        material: null == material
            ? _value.material
            : material // ignore: cast_nullable_to_non_nullable
                  as String,
        spoolCount: null == spoolCount
            ? _value.spoolCount
            : spoolCount // ignore: cast_nullable_to_non_nullable
                  as int,
        weightG: null == weightG
            ? _value.weightG
            : weightG // ignore: cast_nullable_to_non_nullable
                  as double,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$MaterialBreakdownImpl implements _MaterialBreakdown {
  const _$MaterialBreakdownImpl({
    this.material = '',
    this.spoolCount = 0,
    @JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson) this.weightG = 0,
  });

  factory _$MaterialBreakdownImpl.fromJson(Map<String, dynamic> json) =>
      _$$MaterialBreakdownImplFromJson(json);

  @override
  @JsonKey()
  final String material;
  @override
  @JsonKey()
  final int spoolCount;
  @override
  @JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson)
  final double weightG;

  @override
  String toString() {
    return 'MaterialBreakdown(material: $material, spoolCount: $spoolCount, weightG: $weightG)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$MaterialBreakdownImpl &&
            (identical(other.material, material) ||
                other.material == material) &&
            (identical(other.spoolCount, spoolCount) ||
                other.spoolCount == spoolCount) &&
            (identical(other.weightG, weightG) || other.weightG == weightG));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, material, spoolCount, weightG);

  /// Create a copy of MaterialBreakdown
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$MaterialBreakdownImplCopyWith<_$MaterialBreakdownImpl> get copyWith =>
      __$$MaterialBreakdownImplCopyWithImpl<_$MaterialBreakdownImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$MaterialBreakdownImplToJson(this);
  }
}

abstract class _MaterialBreakdown implements MaterialBreakdown {
  const factory _MaterialBreakdown({
    final String material,
    final int spoolCount,
    @JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson)
    final double weightG,
  }) = _$MaterialBreakdownImpl;

  factory _MaterialBreakdown.fromJson(Map<String, dynamic> json) =
      _$MaterialBreakdownImpl.fromJson;

  @override
  String get material;
  @override
  int get spoolCount;
  @override
  @JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson)
  double get weightG;

  /// Create a copy of MaterialBreakdown
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$MaterialBreakdownImplCopyWith<_$MaterialBreakdownImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

QuarterlySpend _$QuarterlySpendFromJson(Map<String, dynamic> json) {
  return _QuarterlySpend.fromJson(json);
}

/// @nodoc
mixin _$QuarterlySpend {
  String get quarter => throw _privateConstructorUsedError;
  @JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson)
  double get amount => throw _privateConstructorUsedError;

  /// Serializes this QuarterlySpend to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of QuarterlySpend
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $QuarterlySpendCopyWith<QuarterlySpend> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $QuarterlySpendCopyWith<$Res> {
  factory $QuarterlySpendCopyWith(
    QuarterlySpend value,
    $Res Function(QuarterlySpend) then,
  ) = _$QuarterlySpendCopyWithImpl<$Res, QuarterlySpend>;
  @useResult
  $Res call({
    String quarter,
    @JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson) double amount,
  });
}

/// @nodoc
class _$QuarterlySpendCopyWithImpl<$Res, $Val extends QuarterlySpend>
    implements $QuarterlySpendCopyWith<$Res> {
  _$QuarterlySpendCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of QuarterlySpend
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? quarter = null, Object? amount = null}) {
    return _then(
      _value.copyWith(
            quarter: null == quarter
                ? _value.quarter
                : quarter // ignore: cast_nullable_to_non_nullable
                      as String,
            amount: null == amount
                ? _value.amount
                : amount // ignore: cast_nullable_to_non_nullable
                      as double,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$QuarterlySpendImplCopyWith<$Res>
    implements $QuarterlySpendCopyWith<$Res> {
  factory _$$QuarterlySpendImplCopyWith(
    _$QuarterlySpendImpl value,
    $Res Function(_$QuarterlySpendImpl) then,
  ) = __$$QuarterlySpendImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    String quarter,
    @JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson) double amount,
  });
}

/// @nodoc
class __$$QuarterlySpendImplCopyWithImpl<$Res>
    extends _$QuarterlySpendCopyWithImpl<$Res, _$QuarterlySpendImpl>
    implements _$$QuarterlySpendImplCopyWith<$Res> {
  __$$QuarterlySpendImplCopyWithImpl(
    _$QuarterlySpendImpl _value,
    $Res Function(_$QuarterlySpendImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of QuarterlySpend
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? quarter = null, Object? amount = null}) {
    return _then(
      _$QuarterlySpendImpl(
        quarter: null == quarter
            ? _value.quarter
            : quarter // ignore: cast_nullable_to_non_nullable
                  as String,
        amount: null == amount
            ? _value.amount
            : amount // ignore: cast_nullable_to_non_nullable
                  as double,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$QuarterlySpendImpl implements _QuarterlySpend {
  const _$QuarterlySpendImpl({
    this.quarter = '',
    @JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson) this.amount = 0,
  });

  factory _$QuarterlySpendImpl.fromJson(Map<String, dynamic> json) =>
      _$$QuarterlySpendImplFromJson(json);

  @override
  @JsonKey()
  final String quarter;
  @override
  @JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson)
  final double amount;

  @override
  String toString() {
    return 'QuarterlySpend(quarter: $quarter, amount: $amount)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$QuarterlySpendImpl &&
            (identical(other.quarter, quarter) || other.quarter == quarter) &&
            (identical(other.amount, amount) || other.amount == amount));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, quarter, amount);

  /// Create a copy of QuarterlySpend
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$QuarterlySpendImplCopyWith<_$QuarterlySpendImpl> get copyWith =>
      __$$QuarterlySpendImplCopyWithImpl<_$QuarterlySpendImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$QuarterlySpendImplToJson(this);
  }
}

abstract class _QuarterlySpend implements QuarterlySpend {
  const factory _QuarterlySpend({
    final String quarter,
    @JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson)
    final double amount,
  }) = _$QuarterlySpendImpl;

  factory _QuarterlySpend.fromJson(Map<String, dynamic> json) =
      _$QuarterlySpendImpl.fromJson;

  @override
  String get quarter;
  @override
  @JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson)
  double get amount;

  /// Create a copy of QuarterlySpend
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$QuarterlySpendImplCopyWith<_$QuarterlySpendImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

BreakdownResponse _$BreakdownResponseFromJson(Map<String, dynamic> json) {
  return _BreakdownResponse.fromJson(json);
}

/// @nodoc
mixin _$BreakdownResponse {
  List<MaterialBreakdown> get byMaterial => throw _privateConstructorUsedError;
  List<QuarterlySpend> get spendByQuarter => throw _privateConstructorUsedError;

  /// Serializes this BreakdownResponse to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of BreakdownResponse
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $BreakdownResponseCopyWith<BreakdownResponse> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $BreakdownResponseCopyWith<$Res> {
  factory $BreakdownResponseCopyWith(
    BreakdownResponse value,
    $Res Function(BreakdownResponse) then,
  ) = _$BreakdownResponseCopyWithImpl<$Res, BreakdownResponse>;
  @useResult
  $Res call({
    List<MaterialBreakdown> byMaterial,
    List<QuarterlySpend> spendByQuarter,
  });
}

/// @nodoc
class _$BreakdownResponseCopyWithImpl<$Res, $Val extends BreakdownResponse>
    implements $BreakdownResponseCopyWith<$Res> {
  _$BreakdownResponseCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of BreakdownResponse
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? byMaterial = null, Object? spendByQuarter = null}) {
    return _then(
      _value.copyWith(
            byMaterial: null == byMaterial
                ? _value.byMaterial
                : byMaterial // ignore: cast_nullable_to_non_nullable
                      as List<MaterialBreakdown>,
            spendByQuarter: null == spendByQuarter
                ? _value.spendByQuarter
                : spendByQuarter // ignore: cast_nullable_to_non_nullable
                      as List<QuarterlySpend>,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$BreakdownResponseImplCopyWith<$Res>
    implements $BreakdownResponseCopyWith<$Res> {
  factory _$$BreakdownResponseImplCopyWith(
    _$BreakdownResponseImpl value,
    $Res Function(_$BreakdownResponseImpl) then,
  ) = __$$BreakdownResponseImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    List<MaterialBreakdown> byMaterial,
    List<QuarterlySpend> spendByQuarter,
  });
}

/// @nodoc
class __$$BreakdownResponseImplCopyWithImpl<$Res>
    extends _$BreakdownResponseCopyWithImpl<$Res, _$BreakdownResponseImpl>
    implements _$$BreakdownResponseImplCopyWith<$Res> {
  __$$BreakdownResponseImplCopyWithImpl(
    _$BreakdownResponseImpl _value,
    $Res Function(_$BreakdownResponseImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of BreakdownResponse
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? byMaterial = null, Object? spendByQuarter = null}) {
    return _then(
      _$BreakdownResponseImpl(
        byMaterial: null == byMaterial
            ? _value._byMaterial
            : byMaterial // ignore: cast_nullable_to_non_nullable
                  as List<MaterialBreakdown>,
        spendByQuarter: null == spendByQuarter
            ? _value._spendByQuarter
            : spendByQuarter // ignore: cast_nullable_to_non_nullable
                  as List<QuarterlySpend>,
      ),
    );
  }
}

/// @nodoc

@JsonSerializable(explicitToJson: true)
class _$BreakdownResponseImpl implements _BreakdownResponse {
  const _$BreakdownResponseImpl({
    final List<MaterialBreakdown> byMaterial = const <MaterialBreakdown>[],
    final List<QuarterlySpend> spendByQuarter = const <QuarterlySpend>[],
  }) : _byMaterial = byMaterial,
       _spendByQuarter = spendByQuarter;

  factory _$BreakdownResponseImpl.fromJson(Map<String, dynamic> json) =>
      _$$BreakdownResponseImplFromJson(json);

  final List<MaterialBreakdown> _byMaterial;
  @override
  @JsonKey()
  List<MaterialBreakdown> get byMaterial {
    if (_byMaterial is EqualUnmodifiableListView) return _byMaterial;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_byMaterial);
  }

  final List<QuarterlySpend> _spendByQuarter;
  @override
  @JsonKey()
  List<QuarterlySpend> get spendByQuarter {
    if (_spendByQuarter is EqualUnmodifiableListView) return _spendByQuarter;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_spendByQuarter);
  }

  @override
  String toString() {
    return 'BreakdownResponse(byMaterial: $byMaterial, spendByQuarter: $spendByQuarter)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$BreakdownResponseImpl &&
            const DeepCollectionEquality().equals(
              other._byMaterial,
              _byMaterial,
            ) &&
            const DeepCollectionEquality().equals(
              other._spendByQuarter,
              _spendByQuarter,
            ));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    const DeepCollectionEquality().hash(_byMaterial),
    const DeepCollectionEquality().hash(_spendByQuarter),
  );

  /// Create a copy of BreakdownResponse
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$BreakdownResponseImplCopyWith<_$BreakdownResponseImpl> get copyWith =>
      __$$BreakdownResponseImplCopyWithImpl<_$BreakdownResponseImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$BreakdownResponseImplToJson(this);
  }
}

abstract class _BreakdownResponse implements BreakdownResponse {
  const factory _BreakdownResponse({
    final List<MaterialBreakdown> byMaterial,
    final List<QuarterlySpend> spendByQuarter,
  }) = _$BreakdownResponseImpl;

  factory _BreakdownResponse.fromJson(Map<String, dynamic> json) =
      _$BreakdownResponseImpl.fromJson;

  @override
  List<MaterialBreakdown> get byMaterial;
  @override
  List<QuarterlySpend> get spendByQuarter;

  /// Create a copy of BreakdownResponse
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$BreakdownResponseImplCopyWith<_$BreakdownResponseImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

TimeBreakdownItem _$TimeBreakdownItemFromJson(Map<String, dynamic> json) {
  return _TimeBreakdownItem.fromJson(json);
}

/// @nodoc
mixin _$TimeBreakdownItem {
  String get material => throw _privateConstructorUsedError;
  int get totalJobs => throw _privateConstructorUsedError;
  int get totalDurationMins => throw _privateConstructorUsedError;
  @JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson)
  double get avgDurationMins => throw _privateConstructorUsedError;

  /// Serializes this TimeBreakdownItem to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of TimeBreakdownItem
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $TimeBreakdownItemCopyWith<TimeBreakdownItem> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $TimeBreakdownItemCopyWith<$Res> {
  factory $TimeBreakdownItemCopyWith(
    TimeBreakdownItem value,
    $Res Function(TimeBreakdownItem) then,
  ) = _$TimeBreakdownItemCopyWithImpl<$Res, TimeBreakdownItem>;
  @useResult
  $Res call({
    String material,
    int totalJobs,
    int totalDurationMins,
    @JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson)
    double avgDurationMins,
  });
}

/// @nodoc
class _$TimeBreakdownItemCopyWithImpl<$Res, $Val extends TimeBreakdownItem>
    implements $TimeBreakdownItemCopyWith<$Res> {
  _$TimeBreakdownItemCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of TimeBreakdownItem
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? material = null,
    Object? totalJobs = null,
    Object? totalDurationMins = null,
    Object? avgDurationMins = null,
  }) {
    return _then(
      _value.copyWith(
            material: null == material
                ? _value.material
                : material // ignore: cast_nullable_to_non_nullable
                      as String,
            totalJobs: null == totalJobs
                ? _value.totalJobs
                : totalJobs // ignore: cast_nullable_to_non_nullable
                      as int,
            totalDurationMins: null == totalDurationMins
                ? _value.totalDurationMins
                : totalDurationMins // ignore: cast_nullable_to_non_nullable
                      as int,
            avgDurationMins: null == avgDurationMins
                ? _value.avgDurationMins
                : avgDurationMins // ignore: cast_nullable_to_non_nullable
                      as double,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$TimeBreakdownItemImplCopyWith<$Res>
    implements $TimeBreakdownItemCopyWith<$Res> {
  factory _$$TimeBreakdownItemImplCopyWith(
    _$TimeBreakdownItemImpl value,
    $Res Function(_$TimeBreakdownItemImpl) then,
  ) = __$$TimeBreakdownItemImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    String material,
    int totalJobs,
    int totalDurationMins,
    @JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson)
    double avgDurationMins,
  });
}

/// @nodoc
class __$$TimeBreakdownItemImplCopyWithImpl<$Res>
    extends _$TimeBreakdownItemCopyWithImpl<$Res, _$TimeBreakdownItemImpl>
    implements _$$TimeBreakdownItemImplCopyWith<$Res> {
  __$$TimeBreakdownItemImplCopyWithImpl(
    _$TimeBreakdownItemImpl _value,
    $Res Function(_$TimeBreakdownItemImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of TimeBreakdownItem
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? material = null,
    Object? totalJobs = null,
    Object? totalDurationMins = null,
    Object? avgDurationMins = null,
  }) {
    return _then(
      _$TimeBreakdownItemImpl(
        material: null == material
            ? _value.material
            : material // ignore: cast_nullable_to_non_nullable
                  as String,
        totalJobs: null == totalJobs
            ? _value.totalJobs
            : totalJobs // ignore: cast_nullable_to_non_nullable
                  as int,
        totalDurationMins: null == totalDurationMins
            ? _value.totalDurationMins
            : totalDurationMins // ignore: cast_nullable_to_non_nullable
                  as int,
        avgDurationMins: null == avgDurationMins
            ? _value.avgDurationMins
            : avgDurationMins // ignore: cast_nullable_to_non_nullable
                  as double,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$TimeBreakdownItemImpl implements _TimeBreakdownItem {
  const _$TimeBreakdownItemImpl({
    this.material = '',
    this.totalJobs = 0,
    this.totalDurationMins = 0,
    @JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson)
    this.avgDurationMins = 0,
  });

  factory _$TimeBreakdownItemImpl.fromJson(Map<String, dynamic> json) =>
      _$$TimeBreakdownItemImplFromJson(json);

  @override
  @JsonKey()
  final String material;
  @override
  @JsonKey()
  final int totalJobs;
  @override
  @JsonKey()
  final int totalDurationMins;
  @override
  @JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson)
  final double avgDurationMins;

  @override
  String toString() {
    return 'TimeBreakdownItem(material: $material, totalJobs: $totalJobs, totalDurationMins: $totalDurationMins, avgDurationMins: $avgDurationMins)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$TimeBreakdownItemImpl &&
            (identical(other.material, material) ||
                other.material == material) &&
            (identical(other.totalJobs, totalJobs) ||
                other.totalJobs == totalJobs) &&
            (identical(other.totalDurationMins, totalDurationMins) ||
                other.totalDurationMins == totalDurationMins) &&
            (identical(other.avgDurationMins, avgDurationMins) ||
                other.avgDurationMins == avgDurationMins));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    material,
    totalJobs,
    totalDurationMins,
    avgDurationMins,
  );

  /// Create a copy of TimeBreakdownItem
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$TimeBreakdownItemImplCopyWith<_$TimeBreakdownItemImpl> get copyWith =>
      __$$TimeBreakdownItemImplCopyWithImpl<_$TimeBreakdownItemImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$TimeBreakdownItemImplToJson(this);
  }
}

abstract class _TimeBreakdownItem implements TimeBreakdownItem {
  const factory _TimeBreakdownItem({
    final String material,
    final int totalJobs,
    final int totalDurationMins,
    @JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson)
    final double avgDurationMins,
  }) = _$TimeBreakdownItemImpl;

  factory _TimeBreakdownItem.fromJson(Map<String, dynamic> json) =
      _$TimeBreakdownItemImpl.fromJson;

  @override
  String get material;
  @override
  int get totalJobs;
  @override
  int get totalDurationMins;
  @override
  @JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson)
  double get avgDurationMins;

  /// Create a copy of TimeBreakdownItem
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$TimeBreakdownItemImplCopyWith<_$TimeBreakdownItemImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

PrinterTimeBreakdownItem _$PrinterTimeBreakdownItemFromJson(
  Map<String, dynamic> json,
) {
  return _PrinterTimeBreakdownItem.fromJson(json);
}

/// @nodoc
mixin _$PrinterTimeBreakdownItem {
  String get printerId => throw _privateConstructorUsedError;
  String get printerName => throw _privateConstructorUsedError;
  int get totalJobs => throw _privateConstructorUsedError;
  int get totalDurationMins => throw _privateConstructorUsedError;
  @JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson)
  double get avgDurationMins => throw _privateConstructorUsedError;

  /// Serializes this PrinterTimeBreakdownItem to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of PrinterTimeBreakdownItem
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $PrinterTimeBreakdownItemCopyWith<PrinterTimeBreakdownItem> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $PrinterTimeBreakdownItemCopyWith<$Res> {
  factory $PrinterTimeBreakdownItemCopyWith(
    PrinterTimeBreakdownItem value,
    $Res Function(PrinterTimeBreakdownItem) then,
  ) = _$PrinterTimeBreakdownItemCopyWithImpl<$Res, PrinterTimeBreakdownItem>;
  @useResult
  $Res call({
    String printerId,
    String printerName,
    int totalJobs,
    int totalDurationMins,
    @JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson)
    double avgDurationMins,
  });
}

/// @nodoc
class _$PrinterTimeBreakdownItemCopyWithImpl<
  $Res,
  $Val extends PrinterTimeBreakdownItem
>
    implements $PrinterTimeBreakdownItemCopyWith<$Res> {
  _$PrinterTimeBreakdownItemCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of PrinterTimeBreakdownItem
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? printerId = null,
    Object? printerName = null,
    Object? totalJobs = null,
    Object? totalDurationMins = null,
    Object? avgDurationMins = null,
  }) {
    return _then(
      _value.copyWith(
            printerId: null == printerId
                ? _value.printerId
                : printerId // ignore: cast_nullable_to_non_nullable
                      as String,
            printerName: null == printerName
                ? _value.printerName
                : printerName // ignore: cast_nullable_to_non_nullable
                      as String,
            totalJobs: null == totalJobs
                ? _value.totalJobs
                : totalJobs // ignore: cast_nullable_to_non_nullable
                      as int,
            totalDurationMins: null == totalDurationMins
                ? _value.totalDurationMins
                : totalDurationMins // ignore: cast_nullable_to_non_nullable
                      as int,
            avgDurationMins: null == avgDurationMins
                ? _value.avgDurationMins
                : avgDurationMins // ignore: cast_nullable_to_non_nullable
                      as double,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$PrinterTimeBreakdownItemImplCopyWith<$Res>
    implements $PrinterTimeBreakdownItemCopyWith<$Res> {
  factory _$$PrinterTimeBreakdownItemImplCopyWith(
    _$PrinterTimeBreakdownItemImpl value,
    $Res Function(_$PrinterTimeBreakdownItemImpl) then,
  ) = __$$PrinterTimeBreakdownItemImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    String printerId,
    String printerName,
    int totalJobs,
    int totalDurationMins,
    @JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson)
    double avgDurationMins,
  });
}

/// @nodoc
class __$$PrinterTimeBreakdownItemImplCopyWithImpl<$Res>
    extends
        _$PrinterTimeBreakdownItemCopyWithImpl<
          $Res,
          _$PrinterTimeBreakdownItemImpl
        >
    implements _$$PrinterTimeBreakdownItemImplCopyWith<$Res> {
  __$$PrinterTimeBreakdownItemImplCopyWithImpl(
    _$PrinterTimeBreakdownItemImpl _value,
    $Res Function(_$PrinterTimeBreakdownItemImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of PrinterTimeBreakdownItem
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? printerId = null,
    Object? printerName = null,
    Object? totalJobs = null,
    Object? totalDurationMins = null,
    Object? avgDurationMins = null,
  }) {
    return _then(
      _$PrinterTimeBreakdownItemImpl(
        printerId: null == printerId
            ? _value.printerId
            : printerId // ignore: cast_nullable_to_non_nullable
                  as String,
        printerName: null == printerName
            ? _value.printerName
            : printerName // ignore: cast_nullable_to_non_nullable
                  as String,
        totalJobs: null == totalJobs
            ? _value.totalJobs
            : totalJobs // ignore: cast_nullable_to_non_nullable
                  as int,
        totalDurationMins: null == totalDurationMins
            ? _value.totalDurationMins
            : totalDurationMins // ignore: cast_nullable_to_non_nullable
                  as int,
        avgDurationMins: null == avgDurationMins
            ? _value.avgDurationMins
            : avgDurationMins // ignore: cast_nullable_to_non_nullable
                  as double,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$PrinterTimeBreakdownItemImpl implements _PrinterTimeBreakdownItem {
  const _$PrinterTimeBreakdownItemImpl({
    this.printerId = '',
    this.printerName = '',
    this.totalJobs = 0,
    this.totalDurationMins = 0,
    @JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson)
    this.avgDurationMins = 0,
  });

  factory _$PrinterTimeBreakdownItemImpl.fromJson(Map<String, dynamic> json) =>
      _$$PrinterTimeBreakdownItemImplFromJson(json);

  @override
  @JsonKey()
  final String printerId;
  @override
  @JsonKey()
  final String printerName;
  @override
  @JsonKey()
  final int totalJobs;
  @override
  @JsonKey()
  final int totalDurationMins;
  @override
  @JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson)
  final double avgDurationMins;

  @override
  String toString() {
    return 'PrinterTimeBreakdownItem(printerId: $printerId, printerName: $printerName, totalJobs: $totalJobs, totalDurationMins: $totalDurationMins, avgDurationMins: $avgDurationMins)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$PrinterTimeBreakdownItemImpl &&
            (identical(other.printerId, printerId) ||
                other.printerId == printerId) &&
            (identical(other.printerName, printerName) ||
                other.printerName == printerName) &&
            (identical(other.totalJobs, totalJobs) ||
                other.totalJobs == totalJobs) &&
            (identical(other.totalDurationMins, totalDurationMins) ||
                other.totalDurationMins == totalDurationMins) &&
            (identical(other.avgDurationMins, avgDurationMins) ||
                other.avgDurationMins == avgDurationMins));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    printerId,
    printerName,
    totalJobs,
    totalDurationMins,
    avgDurationMins,
  );

  /// Create a copy of PrinterTimeBreakdownItem
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$PrinterTimeBreakdownItemImplCopyWith<_$PrinterTimeBreakdownItemImpl>
  get copyWith =>
      __$$PrinterTimeBreakdownItemImplCopyWithImpl<
        _$PrinterTimeBreakdownItemImpl
      >(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$PrinterTimeBreakdownItemImplToJson(this);
  }
}

abstract class _PrinterTimeBreakdownItem implements PrinterTimeBreakdownItem {
  const factory _PrinterTimeBreakdownItem({
    final String printerId,
    final String printerName,
    final int totalJobs,
    final int totalDurationMins,
    @JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson)
    final double avgDurationMins,
  }) = _$PrinterTimeBreakdownItemImpl;

  factory _PrinterTimeBreakdownItem.fromJson(Map<String, dynamic> json) =
      _$PrinterTimeBreakdownItemImpl.fromJson;

  @override
  String get printerId;
  @override
  String get printerName;
  @override
  int get totalJobs;
  @override
  int get totalDurationMins;
  @override
  @JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson)
  double get avgDurationMins;

  /// Create a copy of PrinterTimeBreakdownItem
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$PrinterTimeBreakdownItemImplCopyWith<_$PrinterTimeBreakdownItemImpl>
  get copyWith => throw _privateConstructorUsedError;
}

TimeBreakdownResponse _$TimeBreakdownResponseFromJson(
  Map<String, dynamic> json,
) {
  return _TimeBreakdownResponse.fromJson(json);
}

/// @nodoc
mixin _$TimeBreakdownResponse {
  List<TimeBreakdownItem> get byMaterial => throw _privateConstructorUsedError;
  List<PrinterTimeBreakdownItem> get byPrinter =>
      throw _privateConstructorUsedError;
  bool get hasPrinters => throw _privateConstructorUsedError;

  /// Serializes this TimeBreakdownResponse to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of TimeBreakdownResponse
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $TimeBreakdownResponseCopyWith<TimeBreakdownResponse> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $TimeBreakdownResponseCopyWith<$Res> {
  factory $TimeBreakdownResponseCopyWith(
    TimeBreakdownResponse value,
    $Res Function(TimeBreakdownResponse) then,
  ) = _$TimeBreakdownResponseCopyWithImpl<$Res, TimeBreakdownResponse>;
  @useResult
  $Res call({
    List<TimeBreakdownItem> byMaterial,
    List<PrinterTimeBreakdownItem> byPrinter,
    bool hasPrinters,
  });
}

/// @nodoc
class _$TimeBreakdownResponseCopyWithImpl<
  $Res,
  $Val extends TimeBreakdownResponse
>
    implements $TimeBreakdownResponseCopyWith<$Res> {
  _$TimeBreakdownResponseCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of TimeBreakdownResponse
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? byMaterial = null,
    Object? byPrinter = null,
    Object? hasPrinters = null,
  }) {
    return _then(
      _value.copyWith(
            byMaterial: null == byMaterial
                ? _value.byMaterial
                : byMaterial // ignore: cast_nullable_to_non_nullable
                      as List<TimeBreakdownItem>,
            byPrinter: null == byPrinter
                ? _value.byPrinter
                : byPrinter // ignore: cast_nullable_to_non_nullable
                      as List<PrinterTimeBreakdownItem>,
            hasPrinters: null == hasPrinters
                ? _value.hasPrinters
                : hasPrinters // ignore: cast_nullable_to_non_nullable
                      as bool,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$TimeBreakdownResponseImplCopyWith<$Res>
    implements $TimeBreakdownResponseCopyWith<$Res> {
  factory _$$TimeBreakdownResponseImplCopyWith(
    _$TimeBreakdownResponseImpl value,
    $Res Function(_$TimeBreakdownResponseImpl) then,
  ) = __$$TimeBreakdownResponseImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    List<TimeBreakdownItem> byMaterial,
    List<PrinterTimeBreakdownItem> byPrinter,
    bool hasPrinters,
  });
}

/// @nodoc
class __$$TimeBreakdownResponseImplCopyWithImpl<$Res>
    extends
        _$TimeBreakdownResponseCopyWithImpl<$Res, _$TimeBreakdownResponseImpl>
    implements _$$TimeBreakdownResponseImplCopyWith<$Res> {
  __$$TimeBreakdownResponseImplCopyWithImpl(
    _$TimeBreakdownResponseImpl _value,
    $Res Function(_$TimeBreakdownResponseImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of TimeBreakdownResponse
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? byMaterial = null,
    Object? byPrinter = null,
    Object? hasPrinters = null,
  }) {
    return _then(
      _$TimeBreakdownResponseImpl(
        byMaterial: null == byMaterial
            ? _value._byMaterial
            : byMaterial // ignore: cast_nullable_to_non_nullable
                  as List<TimeBreakdownItem>,
        byPrinter: null == byPrinter
            ? _value._byPrinter
            : byPrinter // ignore: cast_nullable_to_non_nullable
                  as List<PrinterTimeBreakdownItem>,
        hasPrinters: null == hasPrinters
            ? _value.hasPrinters
            : hasPrinters // ignore: cast_nullable_to_non_nullable
                  as bool,
      ),
    );
  }
}

/// @nodoc

@JsonSerializable(explicitToJson: true)
class _$TimeBreakdownResponseImpl implements _TimeBreakdownResponse {
  const _$TimeBreakdownResponseImpl({
    final List<TimeBreakdownItem> byMaterial = const <TimeBreakdownItem>[],
    final List<PrinterTimeBreakdownItem> byPrinter =
        const <PrinterTimeBreakdownItem>[],
    this.hasPrinters = false,
  }) : _byMaterial = byMaterial,
       _byPrinter = byPrinter;

  factory _$TimeBreakdownResponseImpl.fromJson(Map<String, dynamic> json) =>
      _$$TimeBreakdownResponseImplFromJson(json);

  final List<TimeBreakdownItem> _byMaterial;
  @override
  @JsonKey()
  List<TimeBreakdownItem> get byMaterial {
    if (_byMaterial is EqualUnmodifiableListView) return _byMaterial;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_byMaterial);
  }

  final List<PrinterTimeBreakdownItem> _byPrinter;
  @override
  @JsonKey()
  List<PrinterTimeBreakdownItem> get byPrinter {
    if (_byPrinter is EqualUnmodifiableListView) return _byPrinter;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_byPrinter);
  }

  @override
  @JsonKey()
  final bool hasPrinters;

  @override
  String toString() {
    return 'TimeBreakdownResponse(byMaterial: $byMaterial, byPrinter: $byPrinter, hasPrinters: $hasPrinters)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$TimeBreakdownResponseImpl &&
            const DeepCollectionEquality().equals(
              other._byMaterial,
              _byMaterial,
            ) &&
            const DeepCollectionEquality().equals(
              other._byPrinter,
              _byPrinter,
            ) &&
            (identical(other.hasPrinters, hasPrinters) ||
                other.hasPrinters == hasPrinters));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    const DeepCollectionEquality().hash(_byMaterial),
    const DeepCollectionEquality().hash(_byPrinter),
    hasPrinters,
  );

  /// Create a copy of TimeBreakdownResponse
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$TimeBreakdownResponseImplCopyWith<_$TimeBreakdownResponseImpl>
  get copyWith =>
      __$$TimeBreakdownResponseImplCopyWithImpl<_$TimeBreakdownResponseImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$TimeBreakdownResponseImplToJson(this);
  }
}

abstract class _TimeBreakdownResponse implements TimeBreakdownResponse {
  const factory _TimeBreakdownResponse({
    final List<TimeBreakdownItem> byMaterial,
    final List<PrinterTimeBreakdownItem> byPrinter,
    final bool hasPrinters,
  }) = _$TimeBreakdownResponseImpl;

  factory _TimeBreakdownResponse.fromJson(Map<String, dynamic> json) =
      _$TimeBreakdownResponseImpl.fromJson;

  @override
  List<TimeBreakdownItem> get byMaterial;
  @override
  List<PrinterTimeBreakdownItem> get byPrinter;
  @override
  bool get hasPrinters;

  /// Create a copy of TimeBreakdownResponse
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$TimeBreakdownResponseImplCopyWith<_$TimeBreakdownResponseImpl>
  get copyWith => throw _privateConstructorUsedError;
}

CostBreakdownItem _$CostBreakdownItemFromJson(Map<String, dynamic> json) {
  return _CostBreakdownItem.fromJson(json);
}

/// @nodoc
mixin _$CostBreakdownItem {
  String get material => throw _privateConstructorUsedError;
  int get spoolCount => throw _privateConstructorUsedError;
  @JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson)
  double get totalSpend => throw _privateConstructorUsedError;
  @JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson)
  double get avgCostPerGram => throw _privateConstructorUsedError;

  /// Serializes this CostBreakdownItem to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of CostBreakdownItem
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $CostBreakdownItemCopyWith<CostBreakdownItem> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $CostBreakdownItemCopyWith<$Res> {
  factory $CostBreakdownItemCopyWith(
    CostBreakdownItem value,
    $Res Function(CostBreakdownItem) then,
  ) = _$CostBreakdownItemCopyWithImpl<$Res, CostBreakdownItem>;
  @useResult
  $Res call({
    String material,
    int spoolCount,
    @JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson)
    double totalSpend,
    @JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson)
    double avgCostPerGram,
  });
}

/// @nodoc
class _$CostBreakdownItemCopyWithImpl<$Res, $Val extends CostBreakdownItem>
    implements $CostBreakdownItemCopyWith<$Res> {
  _$CostBreakdownItemCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of CostBreakdownItem
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? material = null,
    Object? spoolCount = null,
    Object? totalSpend = null,
    Object? avgCostPerGram = null,
  }) {
    return _then(
      _value.copyWith(
            material: null == material
                ? _value.material
                : material // ignore: cast_nullable_to_non_nullable
                      as String,
            spoolCount: null == spoolCount
                ? _value.spoolCount
                : spoolCount // ignore: cast_nullable_to_non_nullable
                      as int,
            totalSpend: null == totalSpend
                ? _value.totalSpend
                : totalSpend // ignore: cast_nullable_to_non_nullable
                      as double,
            avgCostPerGram: null == avgCostPerGram
                ? _value.avgCostPerGram
                : avgCostPerGram // ignore: cast_nullable_to_non_nullable
                      as double,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$CostBreakdownItemImplCopyWith<$Res>
    implements $CostBreakdownItemCopyWith<$Res> {
  factory _$$CostBreakdownItemImplCopyWith(
    _$CostBreakdownItemImpl value,
    $Res Function(_$CostBreakdownItemImpl) then,
  ) = __$$CostBreakdownItemImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    String material,
    int spoolCount,
    @JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson)
    double totalSpend,
    @JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson)
    double avgCostPerGram,
  });
}

/// @nodoc
class __$$CostBreakdownItemImplCopyWithImpl<$Res>
    extends _$CostBreakdownItemCopyWithImpl<$Res, _$CostBreakdownItemImpl>
    implements _$$CostBreakdownItemImplCopyWith<$Res> {
  __$$CostBreakdownItemImplCopyWithImpl(
    _$CostBreakdownItemImpl _value,
    $Res Function(_$CostBreakdownItemImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of CostBreakdownItem
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? material = null,
    Object? spoolCount = null,
    Object? totalSpend = null,
    Object? avgCostPerGram = null,
  }) {
    return _then(
      _$CostBreakdownItemImpl(
        material: null == material
            ? _value.material
            : material // ignore: cast_nullable_to_non_nullable
                  as String,
        spoolCount: null == spoolCount
            ? _value.spoolCount
            : spoolCount // ignore: cast_nullable_to_non_nullable
                  as int,
        totalSpend: null == totalSpend
            ? _value.totalSpend
            : totalSpend // ignore: cast_nullable_to_non_nullable
                  as double,
        avgCostPerGram: null == avgCostPerGram
            ? _value.avgCostPerGram
            : avgCostPerGram // ignore: cast_nullable_to_non_nullable
                  as double,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$CostBreakdownItemImpl implements _CostBreakdownItem {
  const _$CostBreakdownItemImpl({
    this.material = '',
    this.spoolCount = 0,
    @JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson)
    this.totalSpend = 0,
    @JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson)
    this.avgCostPerGram = 0,
  });

  factory _$CostBreakdownItemImpl.fromJson(Map<String, dynamic> json) =>
      _$$CostBreakdownItemImplFromJson(json);

  @override
  @JsonKey()
  final String material;
  @override
  @JsonKey()
  final int spoolCount;
  @override
  @JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson)
  final double totalSpend;
  @override
  @JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson)
  final double avgCostPerGram;

  @override
  String toString() {
    return 'CostBreakdownItem(material: $material, spoolCount: $spoolCount, totalSpend: $totalSpend, avgCostPerGram: $avgCostPerGram)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$CostBreakdownItemImpl &&
            (identical(other.material, material) ||
                other.material == material) &&
            (identical(other.spoolCount, spoolCount) ||
                other.spoolCount == spoolCount) &&
            (identical(other.totalSpend, totalSpend) ||
                other.totalSpend == totalSpend) &&
            (identical(other.avgCostPerGram, avgCostPerGram) ||
                other.avgCostPerGram == avgCostPerGram));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    material,
    spoolCount,
    totalSpend,
    avgCostPerGram,
  );

  /// Create a copy of CostBreakdownItem
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$CostBreakdownItemImplCopyWith<_$CostBreakdownItemImpl> get copyWith =>
      __$$CostBreakdownItemImplCopyWithImpl<_$CostBreakdownItemImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$CostBreakdownItemImplToJson(this);
  }
}

abstract class _CostBreakdownItem implements CostBreakdownItem {
  const factory _CostBreakdownItem({
    final String material,
    final int spoolCount,
    @JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson)
    final double totalSpend,
    @JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson)
    final double avgCostPerGram,
  }) = _$CostBreakdownItemImpl;

  factory _CostBreakdownItem.fromJson(Map<String, dynamic> json) =
      _$CostBreakdownItemImpl.fromJson;

  @override
  String get material;
  @override
  int get spoolCount;
  @override
  @JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson)
  double get totalSpend;
  @override
  @JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson)
  double get avgCostPerGram;

  /// Create a copy of CostBreakdownItem
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$CostBreakdownItemImplCopyWith<_$CostBreakdownItemImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

CostBreakdownResponse _$CostBreakdownResponseFromJson(
  Map<String, dynamic> json,
) {
  return _CostBreakdownResponse.fromJson(json);
}

/// @nodoc
mixin _$CostBreakdownResponse {
  List<CostBreakdownItem> get byMaterial => throw _privateConstructorUsedError;

  /// Serializes this CostBreakdownResponse to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of CostBreakdownResponse
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $CostBreakdownResponseCopyWith<CostBreakdownResponse> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $CostBreakdownResponseCopyWith<$Res> {
  factory $CostBreakdownResponseCopyWith(
    CostBreakdownResponse value,
    $Res Function(CostBreakdownResponse) then,
  ) = _$CostBreakdownResponseCopyWithImpl<$Res, CostBreakdownResponse>;
  @useResult
  $Res call({List<CostBreakdownItem> byMaterial});
}

/// @nodoc
class _$CostBreakdownResponseCopyWithImpl<
  $Res,
  $Val extends CostBreakdownResponse
>
    implements $CostBreakdownResponseCopyWith<$Res> {
  _$CostBreakdownResponseCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of CostBreakdownResponse
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? byMaterial = null}) {
    return _then(
      _value.copyWith(
            byMaterial: null == byMaterial
                ? _value.byMaterial
                : byMaterial // ignore: cast_nullable_to_non_nullable
                      as List<CostBreakdownItem>,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$CostBreakdownResponseImplCopyWith<$Res>
    implements $CostBreakdownResponseCopyWith<$Res> {
  factory _$$CostBreakdownResponseImplCopyWith(
    _$CostBreakdownResponseImpl value,
    $Res Function(_$CostBreakdownResponseImpl) then,
  ) = __$$CostBreakdownResponseImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({List<CostBreakdownItem> byMaterial});
}

/// @nodoc
class __$$CostBreakdownResponseImplCopyWithImpl<$Res>
    extends
        _$CostBreakdownResponseCopyWithImpl<$Res, _$CostBreakdownResponseImpl>
    implements _$$CostBreakdownResponseImplCopyWith<$Res> {
  __$$CostBreakdownResponseImplCopyWithImpl(
    _$CostBreakdownResponseImpl _value,
    $Res Function(_$CostBreakdownResponseImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of CostBreakdownResponse
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? byMaterial = null}) {
    return _then(
      _$CostBreakdownResponseImpl(
        byMaterial: null == byMaterial
            ? _value._byMaterial
            : byMaterial // ignore: cast_nullable_to_non_nullable
                  as List<CostBreakdownItem>,
      ),
    );
  }
}

/// @nodoc

@JsonSerializable(explicitToJson: true)
class _$CostBreakdownResponseImpl implements _CostBreakdownResponse {
  const _$CostBreakdownResponseImpl({
    final List<CostBreakdownItem> byMaterial = const <CostBreakdownItem>[],
  }) : _byMaterial = byMaterial;

  factory _$CostBreakdownResponseImpl.fromJson(Map<String, dynamic> json) =>
      _$$CostBreakdownResponseImplFromJson(json);

  final List<CostBreakdownItem> _byMaterial;
  @override
  @JsonKey()
  List<CostBreakdownItem> get byMaterial {
    if (_byMaterial is EqualUnmodifiableListView) return _byMaterial;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_byMaterial);
  }

  @override
  String toString() {
    return 'CostBreakdownResponse(byMaterial: $byMaterial)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$CostBreakdownResponseImpl &&
            const DeepCollectionEquality().equals(
              other._byMaterial,
              _byMaterial,
            ));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    const DeepCollectionEquality().hash(_byMaterial),
  );

  /// Create a copy of CostBreakdownResponse
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$CostBreakdownResponseImplCopyWith<_$CostBreakdownResponseImpl>
  get copyWith =>
      __$$CostBreakdownResponseImplCopyWithImpl<_$CostBreakdownResponseImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$CostBreakdownResponseImplToJson(this);
  }
}

abstract class _CostBreakdownResponse implements CostBreakdownResponse {
  const factory _CostBreakdownResponse({
    final List<CostBreakdownItem> byMaterial,
  }) = _$CostBreakdownResponseImpl;

  factory _CostBreakdownResponse.fromJson(Map<String, dynamic> json) =
      _$CostBreakdownResponseImpl.fromJson;

  @override
  List<CostBreakdownItem> get byMaterial;

  /// Create a copy of CostBreakdownResponse
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$CostBreakdownResponseImplCopyWith<_$CostBreakdownResponseImpl>
  get copyWith => throw _privateConstructorUsedError;
}

SettingsCreate _$SettingsCreateFromJson(Map<String, dynamic> json) {
  return _SettingsCreate.fromJson(json);
}

/// @nodoc
mixin _$SettingsCreate {
  @JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson)
  double get lowStockThreshold => throw _privateConstructorUsedError;
  int get analyticsWindowMonths => throw _privateConstructorUsedError;
  int get historyRetentionMonths => throw _privateConstructorUsedError;
  bool get autoArchiveEmpty => throw _privateConstructorUsedError;
  bool get externalCatalogEnabled => throw _privateConstructorUsedError;

  /// Serializes this SettingsCreate to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of SettingsCreate
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $SettingsCreateCopyWith<SettingsCreate> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $SettingsCreateCopyWith<$Res> {
  factory $SettingsCreateCopyWith(
    SettingsCreate value,
    $Res Function(SettingsCreate) then,
  ) = _$SettingsCreateCopyWithImpl<$Res, SettingsCreate>;
  @useResult
  $Res call({
    @JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson)
    double lowStockThreshold,
    int analyticsWindowMonths,
    int historyRetentionMonths,
    bool autoArchiveEmpty,
    bool externalCatalogEnabled,
  });
}

/// @nodoc
class _$SettingsCreateCopyWithImpl<$Res, $Val extends SettingsCreate>
    implements $SettingsCreateCopyWith<$Res> {
  _$SettingsCreateCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of SettingsCreate
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? lowStockThreshold = null,
    Object? analyticsWindowMonths = null,
    Object? historyRetentionMonths = null,
    Object? autoArchiveEmpty = null,
    Object? externalCatalogEnabled = null,
  }) {
    return _then(
      _value.copyWith(
            lowStockThreshold: null == lowStockThreshold
                ? _value.lowStockThreshold
                : lowStockThreshold // ignore: cast_nullable_to_non_nullable
                      as double,
            analyticsWindowMonths: null == analyticsWindowMonths
                ? _value.analyticsWindowMonths
                : analyticsWindowMonths // ignore: cast_nullable_to_non_nullable
                      as int,
            historyRetentionMonths: null == historyRetentionMonths
                ? _value.historyRetentionMonths
                : historyRetentionMonths // ignore: cast_nullable_to_non_nullable
                      as int,
            autoArchiveEmpty: null == autoArchiveEmpty
                ? _value.autoArchiveEmpty
                : autoArchiveEmpty // ignore: cast_nullable_to_non_nullable
                      as bool,
            externalCatalogEnabled: null == externalCatalogEnabled
                ? _value.externalCatalogEnabled
                : externalCatalogEnabled // ignore: cast_nullable_to_non_nullable
                      as bool,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$SettingsCreateImplCopyWith<$Res>
    implements $SettingsCreateCopyWith<$Res> {
  factory _$$SettingsCreateImplCopyWith(
    _$SettingsCreateImpl value,
    $Res Function(_$SettingsCreateImpl) then,
  ) = __$$SettingsCreateImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    @JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson)
    double lowStockThreshold,
    int analyticsWindowMonths,
    int historyRetentionMonths,
    bool autoArchiveEmpty,
    bool externalCatalogEnabled,
  });
}

/// @nodoc
class __$$SettingsCreateImplCopyWithImpl<$Res>
    extends _$SettingsCreateCopyWithImpl<$Res, _$SettingsCreateImpl>
    implements _$$SettingsCreateImplCopyWith<$Res> {
  __$$SettingsCreateImplCopyWithImpl(
    _$SettingsCreateImpl _value,
    $Res Function(_$SettingsCreateImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of SettingsCreate
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? lowStockThreshold = null,
    Object? analyticsWindowMonths = null,
    Object? historyRetentionMonths = null,
    Object? autoArchiveEmpty = null,
    Object? externalCatalogEnabled = null,
  }) {
    return _then(
      _$SettingsCreateImpl(
        lowStockThreshold: null == lowStockThreshold
            ? _value.lowStockThreshold
            : lowStockThreshold // ignore: cast_nullable_to_non_nullable
                  as double,
        analyticsWindowMonths: null == analyticsWindowMonths
            ? _value.analyticsWindowMonths
            : analyticsWindowMonths // ignore: cast_nullable_to_non_nullable
                  as int,
        historyRetentionMonths: null == historyRetentionMonths
            ? _value.historyRetentionMonths
            : historyRetentionMonths // ignore: cast_nullable_to_non_nullable
                  as int,
        autoArchiveEmpty: null == autoArchiveEmpty
            ? _value.autoArchiveEmpty
            : autoArchiveEmpty // ignore: cast_nullable_to_non_nullable
                  as bool,
        externalCatalogEnabled: null == externalCatalogEnabled
            ? _value.externalCatalogEnabled
            : externalCatalogEnabled // ignore: cast_nullable_to_non_nullable
                  as bool,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$SettingsCreateImpl implements _SettingsCreate {
  const _$SettingsCreateImpl({
    @JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson)
    this.lowStockThreshold = 0.10,
    this.analyticsWindowMonths = 3,
    this.historyRetentionMonths = 12,
    this.autoArchiveEmpty = true,
    this.externalCatalogEnabled = false,
  });

  factory _$SettingsCreateImpl.fromJson(Map<String, dynamic> json) =>
      _$$SettingsCreateImplFromJson(json);

  @override
  @JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson)
  final double lowStockThreshold;
  @override
  @JsonKey()
  final int analyticsWindowMonths;
  @override
  @JsonKey()
  final int historyRetentionMonths;
  @override
  @JsonKey()
  final bool autoArchiveEmpty;
  @override
  @JsonKey()
  final bool externalCatalogEnabled;

  @override
  String toString() {
    return 'SettingsCreate(lowStockThreshold: $lowStockThreshold, analyticsWindowMonths: $analyticsWindowMonths, historyRetentionMonths: $historyRetentionMonths, autoArchiveEmpty: $autoArchiveEmpty, externalCatalogEnabled: $externalCatalogEnabled)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$SettingsCreateImpl &&
            (identical(other.lowStockThreshold, lowStockThreshold) ||
                other.lowStockThreshold == lowStockThreshold) &&
            (identical(other.analyticsWindowMonths, analyticsWindowMonths) ||
                other.analyticsWindowMonths == analyticsWindowMonths) &&
            (identical(other.historyRetentionMonths, historyRetentionMonths) ||
                other.historyRetentionMonths == historyRetentionMonths) &&
            (identical(other.autoArchiveEmpty, autoArchiveEmpty) ||
                other.autoArchiveEmpty == autoArchiveEmpty) &&
            (identical(other.externalCatalogEnabled, externalCatalogEnabled) ||
                other.externalCatalogEnabled == externalCatalogEnabled));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    lowStockThreshold,
    analyticsWindowMonths,
    historyRetentionMonths,
    autoArchiveEmpty,
    externalCatalogEnabled,
  );

  /// Create a copy of SettingsCreate
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$SettingsCreateImplCopyWith<_$SettingsCreateImpl> get copyWith =>
      __$$SettingsCreateImplCopyWithImpl<_$SettingsCreateImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$SettingsCreateImplToJson(this);
  }
}

abstract class _SettingsCreate implements SettingsCreate {
  const factory _SettingsCreate({
    @JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson)
    final double lowStockThreshold,
    final int analyticsWindowMonths,
    final int historyRetentionMonths,
    final bool autoArchiveEmpty,
    final bool externalCatalogEnabled,
  }) = _$SettingsCreateImpl;

  factory _SettingsCreate.fromJson(Map<String, dynamic> json) =
      _$SettingsCreateImpl.fromJson;

  @override
  @JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson)
  double get lowStockThreshold;
  @override
  int get analyticsWindowMonths;
  @override
  int get historyRetentionMonths;
  @override
  bool get autoArchiveEmpty;
  @override
  bool get externalCatalogEnabled;

  /// Create a copy of SettingsCreate
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$SettingsCreateImplCopyWith<_$SettingsCreateImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

SettingsUpdate _$SettingsUpdateFromJson(Map<String, dynamic> json) {
  return _SettingsUpdate.fromJson(json);
}

/// @nodoc
mixin _$SettingsUpdate {
  @JsonKey(fromJson: _nullableDoubleFromJson, toJson: _nullableDoubleToJson)
  double? get lowStockThreshold => throw _privateConstructorUsedError;
  int? get analyticsWindowMonths => throw _privateConstructorUsedError;
  int? get historyRetentionMonths => throw _privateConstructorUsedError;
  @JsonKey(includeIfNull: false)
  bool? get autoArchiveEmpty => throw _privateConstructorUsedError;
  @JsonKey(includeIfNull: false)
  bool? get externalCatalogEnabled => throw _privateConstructorUsedError;

  /// Serializes this SettingsUpdate to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of SettingsUpdate
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $SettingsUpdateCopyWith<SettingsUpdate> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $SettingsUpdateCopyWith<$Res> {
  factory $SettingsUpdateCopyWith(
    SettingsUpdate value,
    $Res Function(SettingsUpdate) then,
  ) = _$SettingsUpdateCopyWithImpl<$Res, SettingsUpdate>;
  @useResult
  $Res call({
    @JsonKey(fromJson: _nullableDoubleFromJson, toJson: _nullableDoubleToJson)
    double? lowStockThreshold,
    int? analyticsWindowMonths,
    int? historyRetentionMonths,
    @JsonKey(includeIfNull: false) bool? autoArchiveEmpty,
    @JsonKey(includeIfNull: false) bool? externalCatalogEnabled,
  });
}

/// @nodoc
class _$SettingsUpdateCopyWithImpl<$Res, $Val extends SettingsUpdate>
    implements $SettingsUpdateCopyWith<$Res> {
  _$SettingsUpdateCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of SettingsUpdate
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? lowStockThreshold = freezed,
    Object? analyticsWindowMonths = freezed,
    Object? historyRetentionMonths = freezed,
    Object? autoArchiveEmpty = freezed,
    Object? externalCatalogEnabled = freezed,
  }) {
    return _then(
      _value.copyWith(
            lowStockThreshold: freezed == lowStockThreshold
                ? _value.lowStockThreshold
                : lowStockThreshold // ignore: cast_nullable_to_non_nullable
                      as double?,
            analyticsWindowMonths: freezed == analyticsWindowMonths
                ? _value.analyticsWindowMonths
                : analyticsWindowMonths // ignore: cast_nullable_to_non_nullable
                      as int?,
            historyRetentionMonths: freezed == historyRetentionMonths
                ? _value.historyRetentionMonths
                : historyRetentionMonths // ignore: cast_nullable_to_non_nullable
                      as int?,
            autoArchiveEmpty: freezed == autoArchiveEmpty
                ? _value.autoArchiveEmpty
                : autoArchiveEmpty // ignore: cast_nullable_to_non_nullable
                      as bool?,
            externalCatalogEnabled: freezed == externalCatalogEnabled
                ? _value.externalCatalogEnabled
                : externalCatalogEnabled // ignore: cast_nullable_to_non_nullable
                      as bool?,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$SettingsUpdateImplCopyWith<$Res>
    implements $SettingsUpdateCopyWith<$Res> {
  factory _$$SettingsUpdateImplCopyWith(
    _$SettingsUpdateImpl value,
    $Res Function(_$SettingsUpdateImpl) then,
  ) = __$$SettingsUpdateImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    @JsonKey(fromJson: _nullableDoubleFromJson, toJson: _nullableDoubleToJson)
    double? lowStockThreshold,
    int? analyticsWindowMonths,
    int? historyRetentionMonths,
    @JsonKey(includeIfNull: false) bool? autoArchiveEmpty,
    @JsonKey(includeIfNull: false) bool? externalCatalogEnabled,
  });
}

/// @nodoc
class __$$SettingsUpdateImplCopyWithImpl<$Res>
    extends _$SettingsUpdateCopyWithImpl<$Res, _$SettingsUpdateImpl>
    implements _$$SettingsUpdateImplCopyWith<$Res> {
  __$$SettingsUpdateImplCopyWithImpl(
    _$SettingsUpdateImpl _value,
    $Res Function(_$SettingsUpdateImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of SettingsUpdate
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? lowStockThreshold = freezed,
    Object? analyticsWindowMonths = freezed,
    Object? historyRetentionMonths = freezed,
    Object? autoArchiveEmpty = freezed,
    Object? externalCatalogEnabled = freezed,
  }) {
    return _then(
      _$SettingsUpdateImpl(
        lowStockThreshold: freezed == lowStockThreshold
            ? _value.lowStockThreshold
            : lowStockThreshold // ignore: cast_nullable_to_non_nullable
                  as double?,
        analyticsWindowMonths: freezed == analyticsWindowMonths
            ? _value.analyticsWindowMonths
            : analyticsWindowMonths // ignore: cast_nullable_to_non_nullable
                  as int?,
        historyRetentionMonths: freezed == historyRetentionMonths
            ? _value.historyRetentionMonths
            : historyRetentionMonths // ignore: cast_nullable_to_non_nullable
                  as int?,
        autoArchiveEmpty: freezed == autoArchiveEmpty
            ? _value.autoArchiveEmpty
            : autoArchiveEmpty // ignore: cast_nullable_to_non_nullable
                  as bool?,
        externalCatalogEnabled: freezed == externalCatalogEnabled
            ? _value.externalCatalogEnabled
            : externalCatalogEnabled // ignore: cast_nullable_to_non_nullable
                  as bool?,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$SettingsUpdateImpl implements _SettingsUpdate {
  const _$SettingsUpdateImpl({
    @JsonKey(fromJson: _nullableDoubleFromJson, toJson: _nullableDoubleToJson)
    this.lowStockThreshold,
    this.analyticsWindowMonths,
    this.historyRetentionMonths,
    @JsonKey(includeIfNull: false) this.autoArchiveEmpty,
    @JsonKey(includeIfNull: false) this.externalCatalogEnabled,
  });

  factory _$SettingsUpdateImpl.fromJson(Map<String, dynamic> json) =>
      _$$SettingsUpdateImplFromJson(json);

  @override
  @JsonKey(fromJson: _nullableDoubleFromJson, toJson: _nullableDoubleToJson)
  final double? lowStockThreshold;
  @override
  final int? analyticsWindowMonths;
  @override
  final int? historyRetentionMonths;
  @override
  @JsonKey(includeIfNull: false)
  final bool? autoArchiveEmpty;
  @override
  @JsonKey(includeIfNull: false)
  final bool? externalCatalogEnabled;

  @override
  String toString() {
    return 'SettingsUpdate(lowStockThreshold: $lowStockThreshold, analyticsWindowMonths: $analyticsWindowMonths, historyRetentionMonths: $historyRetentionMonths, autoArchiveEmpty: $autoArchiveEmpty, externalCatalogEnabled: $externalCatalogEnabled)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$SettingsUpdateImpl &&
            (identical(other.lowStockThreshold, lowStockThreshold) ||
                other.lowStockThreshold == lowStockThreshold) &&
            (identical(other.analyticsWindowMonths, analyticsWindowMonths) ||
                other.analyticsWindowMonths == analyticsWindowMonths) &&
            (identical(other.historyRetentionMonths, historyRetentionMonths) ||
                other.historyRetentionMonths == historyRetentionMonths) &&
            (identical(other.autoArchiveEmpty, autoArchiveEmpty) ||
                other.autoArchiveEmpty == autoArchiveEmpty) &&
            (identical(other.externalCatalogEnabled, externalCatalogEnabled) ||
                other.externalCatalogEnabled == externalCatalogEnabled));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    lowStockThreshold,
    analyticsWindowMonths,
    historyRetentionMonths,
    autoArchiveEmpty,
    externalCatalogEnabled,
  );

  /// Create a copy of SettingsUpdate
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$SettingsUpdateImplCopyWith<_$SettingsUpdateImpl> get copyWith =>
      __$$SettingsUpdateImplCopyWithImpl<_$SettingsUpdateImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$SettingsUpdateImplToJson(this);
  }
}

abstract class _SettingsUpdate implements SettingsUpdate {
  const factory _SettingsUpdate({
    @JsonKey(fromJson: _nullableDoubleFromJson, toJson: _nullableDoubleToJson)
    final double? lowStockThreshold,
    final int? analyticsWindowMonths,
    final int? historyRetentionMonths,
    @JsonKey(includeIfNull: false) final bool? autoArchiveEmpty,
    @JsonKey(includeIfNull: false) final bool? externalCatalogEnabled,
  }) = _$SettingsUpdateImpl;

  factory _SettingsUpdate.fromJson(Map<String, dynamic> json) =
      _$SettingsUpdateImpl.fromJson;

  @override
  @JsonKey(fromJson: _nullableDoubleFromJson, toJson: _nullableDoubleToJson)
  double? get lowStockThreshold;
  @override
  int? get analyticsWindowMonths;
  @override
  int? get historyRetentionMonths;
  @override
  @JsonKey(includeIfNull: false)
  bool? get autoArchiveEmpty;
  @override
  @JsonKey(includeIfNull: false)
  bool? get externalCatalogEnabled;

  /// Create a copy of SettingsUpdate
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$SettingsUpdateImplCopyWith<_$SettingsUpdateImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

SettingsOut _$SettingsOutFromJson(Map<String, dynamic> json) {
  return _SettingsOut.fromJson(json);
}

/// @nodoc
mixin _$SettingsOut {
  @JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson)
  double get lowStockThreshold => throw _privateConstructorUsedError;
  int get analyticsWindowMonths => throw _privateConstructorUsedError;
  int get historyRetentionMonths => throw _privateConstructorUsedError;
  bool get autoArchiveEmpty => throw _privateConstructorUsedError;
  bool get externalCatalogEnabled => throw _privateConstructorUsedError;

  /// Serializes this SettingsOut to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of SettingsOut
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $SettingsOutCopyWith<SettingsOut> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $SettingsOutCopyWith<$Res> {
  factory $SettingsOutCopyWith(
    SettingsOut value,
    $Res Function(SettingsOut) then,
  ) = _$SettingsOutCopyWithImpl<$Res, SettingsOut>;
  @useResult
  $Res call({
    @JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson)
    double lowStockThreshold,
    int analyticsWindowMonths,
    int historyRetentionMonths,
    bool autoArchiveEmpty,
    bool externalCatalogEnabled,
  });
}

/// @nodoc
class _$SettingsOutCopyWithImpl<$Res, $Val extends SettingsOut>
    implements $SettingsOutCopyWith<$Res> {
  _$SettingsOutCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of SettingsOut
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? lowStockThreshold = null,
    Object? analyticsWindowMonths = null,
    Object? historyRetentionMonths = null,
    Object? autoArchiveEmpty = null,
    Object? externalCatalogEnabled = null,
  }) {
    return _then(
      _value.copyWith(
            lowStockThreshold: null == lowStockThreshold
                ? _value.lowStockThreshold
                : lowStockThreshold // ignore: cast_nullable_to_non_nullable
                      as double,
            analyticsWindowMonths: null == analyticsWindowMonths
                ? _value.analyticsWindowMonths
                : analyticsWindowMonths // ignore: cast_nullable_to_non_nullable
                      as int,
            historyRetentionMonths: null == historyRetentionMonths
                ? _value.historyRetentionMonths
                : historyRetentionMonths // ignore: cast_nullable_to_non_nullable
                      as int,
            autoArchiveEmpty: null == autoArchiveEmpty
                ? _value.autoArchiveEmpty
                : autoArchiveEmpty // ignore: cast_nullable_to_non_nullable
                      as bool,
            externalCatalogEnabled: null == externalCatalogEnabled
                ? _value.externalCatalogEnabled
                : externalCatalogEnabled // ignore: cast_nullable_to_non_nullable
                      as bool,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$SettingsOutImplCopyWith<$Res>
    implements $SettingsOutCopyWith<$Res> {
  factory _$$SettingsOutImplCopyWith(
    _$SettingsOutImpl value,
    $Res Function(_$SettingsOutImpl) then,
  ) = __$$SettingsOutImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    @JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson)
    double lowStockThreshold,
    int analyticsWindowMonths,
    int historyRetentionMonths,
    bool autoArchiveEmpty,
    bool externalCatalogEnabled,
  });
}

/// @nodoc
class __$$SettingsOutImplCopyWithImpl<$Res>
    extends _$SettingsOutCopyWithImpl<$Res, _$SettingsOutImpl>
    implements _$$SettingsOutImplCopyWith<$Res> {
  __$$SettingsOutImplCopyWithImpl(
    _$SettingsOutImpl _value,
    $Res Function(_$SettingsOutImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of SettingsOut
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? lowStockThreshold = null,
    Object? analyticsWindowMonths = null,
    Object? historyRetentionMonths = null,
    Object? autoArchiveEmpty = null,
    Object? externalCatalogEnabled = null,
  }) {
    return _then(
      _$SettingsOutImpl(
        lowStockThreshold: null == lowStockThreshold
            ? _value.lowStockThreshold
            : lowStockThreshold // ignore: cast_nullable_to_non_nullable
                  as double,
        analyticsWindowMonths: null == analyticsWindowMonths
            ? _value.analyticsWindowMonths
            : analyticsWindowMonths // ignore: cast_nullable_to_non_nullable
                  as int,
        historyRetentionMonths: null == historyRetentionMonths
            ? _value.historyRetentionMonths
            : historyRetentionMonths // ignore: cast_nullable_to_non_nullable
                  as int,
        autoArchiveEmpty: null == autoArchiveEmpty
            ? _value.autoArchiveEmpty
            : autoArchiveEmpty // ignore: cast_nullable_to_non_nullable
                  as bool,
        externalCatalogEnabled: null == externalCatalogEnabled
            ? _value.externalCatalogEnabled
            : externalCatalogEnabled // ignore: cast_nullable_to_non_nullable
                  as bool,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$SettingsOutImpl implements _SettingsOut {
  const _$SettingsOutImpl({
    @JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson)
    this.lowStockThreshold = 0.10,
    this.analyticsWindowMonths = 3,
    this.historyRetentionMonths = 12,
    this.autoArchiveEmpty = true,
    this.externalCatalogEnabled = false,
  });

  factory _$SettingsOutImpl.fromJson(Map<String, dynamic> json) =>
      _$$SettingsOutImplFromJson(json);

  @override
  @JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson)
  final double lowStockThreshold;
  @override
  @JsonKey()
  final int analyticsWindowMonths;
  @override
  @JsonKey()
  final int historyRetentionMonths;
  @override
  @JsonKey()
  final bool autoArchiveEmpty;
  @override
  @JsonKey()
  final bool externalCatalogEnabled;

  @override
  String toString() {
    return 'SettingsOut(lowStockThreshold: $lowStockThreshold, analyticsWindowMonths: $analyticsWindowMonths, historyRetentionMonths: $historyRetentionMonths, autoArchiveEmpty: $autoArchiveEmpty, externalCatalogEnabled: $externalCatalogEnabled)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$SettingsOutImpl &&
            (identical(other.lowStockThreshold, lowStockThreshold) ||
                other.lowStockThreshold == lowStockThreshold) &&
            (identical(other.analyticsWindowMonths, analyticsWindowMonths) ||
                other.analyticsWindowMonths == analyticsWindowMonths) &&
            (identical(other.historyRetentionMonths, historyRetentionMonths) ||
                other.historyRetentionMonths == historyRetentionMonths) &&
            (identical(other.autoArchiveEmpty, autoArchiveEmpty) ||
                other.autoArchiveEmpty == autoArchiveEmpty) &&
            (identical(other.externalCatalogEnabled, externalCatalogEnabled) ||
                other.externalCatalogEnabled == externalCatalogEnabled));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    lowStockThreshold,
    analyticsWindowMonths,
    historyRetentionMonths,
    autoArchiveEmpty,
    externalCatalogEnabled,
  );

  /// Create a copy of SettingsOut
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$SettingsOutImplCopyWith<_$SettingsOutImpl> get copyWith =>
      __$$SettingsOutImplCopyWithImpl<_$SettingsOutImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$SettingsOutImplToJson(this);
  }
}

abstract class _SettingsOut implements SettingsOut {
  const factory _SettingsOut({
    @JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson)
    final double lowStockThreshold,
    final int analyticsWindowMonths,
    final int historyRetentionMonths,
    final bool autoArchiveEmpty,
    final bool externalCatalogEnabled,
  }) = _$SettingsOutImpl;

  factory _SettingsOut.fromJson(Map<String, dynamic> json) =
      _$SettingsOutImpl.fromJson;

  @override
  @JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson)
  double get lowStockThreshold;
  @override
  int get analyticsWindowMonths;
  @override
  int get historyRetentionMonths;
  @override
  bool get autoArchiveEmpty;
  @override
  bool get externalCatalogEnabled;

  /// Create a copy of SettingsOut
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$SettingsOutImplCopyWith<_$SettingsOutImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

CatalogCandidate _$CatalogCandidateFromJson(Map<String, dynamic> json) {
  return _CatalogCandidate.fromJson(json);
}

/// @nodoc
mixin _$CatalogCandidate {
  String get externalId => throw _privateConstructorUsedError;
  String get manufacturerExternalId => throw _privateConstructorUsedError;
  String get manufacturerName => throw _privateConstructorUsedError;
  String get name => throw _privateConstructorUsedError;
  String get material => throw _privateConstructorUsedError;
  double get density => throw _privateConstructorUsedError;
  double get diameter => throw _privateConstructorUsedError;
  String get colorName => throw _privateConstructorUsedError;
  List<String> get colors => throw _privateConstructorUsedError;
  double? get netWeight => throw _privateConstructorUsedError;
  double? get spoolWeight => throw _privateConstructorUsedError;
  String? get spoolType => throw _privateConstructorUsedError;
  int? get printTempMin => throw _privateConstructorUsedError;
  int? get printTempMax => throw _privateConstructorUsedError;
  int? get bedTempMin => throw _privateConstructorUsedError;
  int? get bedTempMax => throw _privateConstructorUsedError;
  @JsonKey(unknownEnumValue: JsonKey.nullForUndefinedEnumValue)
  Finish? get finish => throw _privateConstructorUsedError;
  @JsonKey(unknownEnumValue: JsonKey.nullForUndefinedEnumValue)
  MultiColorDirection? get multiColorDirection =>
      throw _privateConstructorUsedError;
  @JsonKey(unknownEnumValue: JsonKey.nullForUndefinedEnumValue)
  Pattern? get pattern => throw _privateConstructorUsedError;
  bool get translucent => throw _privateConstructorUsedError;
  bool get glow => throw _privateConstructorUsedError;
  String? get sourceId => throw _privateConstructorUsedError;

  /// Serializes this CatalogCandidate to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of CatalogCandidate
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $CatalogCandidateCopyWith<CatalogCandidate> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $CatalogCandidateCopyWith<$Res> {
  factory $CatalogCandidateCopyWith(
    CatalogCandidate value,
    $Res Function(CatalogCandidate) then,
  ) = _$CatalogCandidateCopyWithImpl<$Res, CatalogCandidate>;
  @useResult
  $Res call({
    String externalId,
    String manufacturerExternalId,
    String manufacturerName,
    String name,
    String material,
    double density,
    double diameter,
    String colorName,
    List<String> colors,
    double? netWeight,
    double? spoolWeight,
    String? spoolType,
    int? printTempMin,
    int? printTempMax,
    int? bedTempMin,
    int? bedTempMax,
    @JsonKey(unknownEnumValue: JsonKey.nullForUndefinedEnumValue)
    Finish? finish,
    @JsonKey(unknownEnumValue: JsonKey.nullForUndefinedEnumValue)
    MultiColorDirection? multiColorDirection,
    @JsonKey(unknownEnumValue: JsonKey.nullForUndefinedEnumValue)
    Pattern? pattern,
    bool translucent,
    bool glow,
    String? sourceId,
  });
}

/// @nodoc
class _$CatalogCandidateCopyWithImpl<$Res, $Val extends CatalogCandidate>
    implements $CatalogCandidateCopyWith<$Res> {
  _$CatalogCandidateCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of CatalogCandidate
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? externalId = null,
    Object? manufacturerExternalId = null,
    Object? manufacturerName = null,
    Object? name = null,
    Object? material = null,
    Object? density = null,
    Object? diameter = null,
    Object? colorName = null,
    Object? colors = null,
    Object? netWeight = freezed,
    Object? spoolWeight = freezed,
    Object? spoolType = freezed,
    Object? printTempMin = freezed,
    Object? printTempMax = freezed,
    Object? bedTempMin = freezed,
    Object? bedTempMax = freezed,
    Object? finish = freezed,
    Object? multiColorDirection = freezed,
    Object? pattern = freezed,
    Object? translucent = null,
    Object? glow = null,
    Object? sourceId = freezed,
  }) {
    return _then(
      _value.copyWith(
            externalId: null == externalId
                ? _value.externalId
                : externalId // ignore: cast_nullable_to_non_nullable
                      as String,
            manufacturerExternalId: null == manufacturerExternalId
                ? _value.manufacturerExternalId
                : manufacturerExternalId // ignore: cast_nullable_to_non_nullable
                      as String,
            manufacturerName: null == manufacturerName
                ? _value.manufacturerName
                : manufacturerName // ignore: cast_nullable_to_non_nullable
                      as String,
            name: null == name
                ? _value.name
                : name // ignore: cast_nullable_to_non_nullable
                      as String,
            material: null == material
                ? _value.material
                : material // ignore: cast_nullable_to_non_nullable
                      as String,
            density: null == density
                ? _value.density
                : density // ignore: cast_nullable_to_non_nullable
                      as double,
            diameter: null == diameter
                ? _value.diameter
                : diameter // ignore: cast_nullable_to_non_nullable
                      as double,
            colorName: null == colorName
                ? _value.colorName
                : colorName // ignore: cast_nullable_to_non_nullable
                      as String,
            colors: null == colors
                ? _value.colors
                : colors // ignore: cast_nullable_to_non_nullable
                      as List<String>,
            netWeight: freezed == netWeight
                ? _value.netWeight
                : netWeight // ignore: cast_nullable_to_non_nullable
                      as double?,
            spoolWeight: freezed == spoolWeight
                ? _value.spoolWeight
                : spoolWeight // ignore: cast_nullable_to_non_nullable
                      as double?,
            spoolType: freezed == spoolType
                ? _value.spoolType
                : spoolType // ignore: cast_nullable_to_non_nullable
                      as String?,
            printTempMin: freezed == printTempMin
                ? _value.printTempMin
                : printTempMin // ignore: cast_nullable_to_non_nullable
                      as int?,
            printTempMax: freezed == printTempMax
                ? _value.printTempMax
                : printTempMax // ignore: cast_nullable_to_non_nullable
                      as int?,
            bedTempMin: freezed == bedTempMin
                ? _value.bedTempMin
                : bedTempMin // ignore: cast_nullable_to_non_nullable
                      as int?,
            bedTempMax: freezed == bedTempMax
                ? _value.bedTempMax
                : bedTempMax // ignore: cast_nullable_to_non_nullable
                      as int?,
            finish: freezed == finish
                ? _value.finish
                : finish // ignore: cast_nullable_to_non_nullable
                      as Finish?,
            multiColorDirection: freezed == multiColorDirection
                ? _value.multiColorDirection
                : multiColorDirection // ignore: cast_nullable_to_non_nullable
                      as MultiColorDirection?,
            pattern: freezed == pattern
                ? _value.pattern
                : pattern // ignore: cast_nullable_to_non_nullable
                      as Pattern?,
            translucent: null == translucent
                ? _value.translucent
                : translucent // ignore: cast_nullable_to_non_nullable
                      as bool,
            glow: null == glow
                ? _value.glow
                : glow // ignore: cast_nullable_to_non_nullable
                      as bool,
            sourceId: freezed == sourceId
                ? _value.sourceId
                : sourceId // ignore: cast_nullable_to_non_nullable
                      as String?,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$CatalogCandidateImplCopyWith<$Res>
    implements $CatalogCandidateCopyWith<$Res> {
  factory _$$CatalogCandidateImplCopyWith(
    _$CatalogCandidateImpl value,
    $Res Function(_$CatalogCandidateImpl) then,
  ) = __$$CatalogCandidateImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    String externalId,
    String manufacturerExternalId,
    String manufacturerName,
    String name,
    String material,
    double density,
    double diameter,
    String colorName,
    List<String> colors,
    double? netWeight,
    double? spoolWeight,
    String? spoolType,
    int? printTempMin,
    int? printTempMax,
    int? bedTempMin,
    int? bedTempMax,
    @JsonKey(unknownEnumValue: JsonKey.nullForUndefinedEnumValue)
    Finish? finish,
    @JsonKey(unknownEnumValue: JsonKey.nullForUndefinedEnumValue)
    MultiColorDirection? multiColorDirection,
    @JsonKey(unknownEnumValue: JsonKey.nullForUndefinedEnumValue)
    Pattern? pattern,
    bool translucent,
    bool glow,
    String? sourceId,
  });
}

/// @nodoc
class __$$CatalogCandidateImplCopyWithImpl<$Res>
    extends _$CatalogCandidateCopyWithImpl<$Res, _$CatalogCandidateImpl>
    implements _$$CatalogCandidateImplCopyWith<$Res> {
  __$$CatalogCandidateImplCopyWithImpl(
    _$CatalogCandidateImpl _value,
    $Res Function(_$CatalogCandidateImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of CatalogCandidate
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? externalId = null,
    Object? manufacturerExternalId = null,
    Object? manufacturerName = null,
    Object? name = null,
    Object? material = null,
    Object? density = null,
    Object? diameter = null,
    Object? colorName = null,
    Object? colors = null,
    Object? netWeight = freezed,
    Object? spoolWeight = freezed,
    Object? spoolType = freezed,
    Object? printTempMin = freezed,
    Object? printTempMax = freezed,
    Object? bedTempMin = freezed,
    Object? bedTempMax = freezed,
    Object? finish = freezed,
    Object? multiColorDirection = freezed,
    Object? pattern = freezed,
    Object? translucent = null,
    Object? glow = null,
    Object? sourceId = freezed,
  }) {
    return _then(
      _$CatalogCandidateImpl(
        externalId: null == externalId
            ? _value.externalId
            : externalId // ignore: cast_nullable_to_non_nullable
                  as String,
        manufacturerExternalId: null == manufacturerExternalId
            ? _value.manufacturerExternalId
            : manufacturerExternalId // ignore: cast_nullable_to_non_nullable
                  as String,
        manufacturerName: null == manufacturerName
            ? _value.manufacturerName
            : manufacturerName // ignore: cast_nullable_to_non_nullable
                  as String,
        name: null == name
            ? _value.name
            : name // ignore: cast_nullable_to_non_nullable
                  as String,
        material: null == material
            ? _value.material
            : material // ignore: cast_nullable_to_non_nullable
                  as String,
        density: null == density
            ? _value.density
            : density // ignore: cast_nullable_to_non_nullable
                  as double,
        diameter: null == diameter
            ? _value.diameter
            : diameter // ignore: cast_nullable_to_non_nullable
                  as double,
        colorName: null == colorName
            ? _value.colorName
            : colorName // ignore: cast_nullable_to_non_nullable
                  as String,
        colors: null == colors
            ? _value._colors
            : colors // ignore: cast_nullable_to_non_nullable
                  as List<String>,
        netWeight: freezed == netWeight
            ? _value.netWeight
            : netWeight // ignore: cast_nullable_to_non_nullable
                  as double?,
        spoolWeight: freezed == spoolWeight
            ? _value.spoolWeight
            : spoolWeight // ignore: cast_nullable_to_non_nullable
                  as double?,
        spoolType: freezed == spoolType
            ? _value.spoolType
            : spoolType // ignore: cast_nullable_to_non_nullable
                  as String?,
        printTempMin: freezed == printTempMin
            ? _value.printTempMin
            : printTempMin // ignore: cast_nullable_to_non_nullable
                  as int?,
        printTempMax: freezed == printTempMax
            ? _value.printTempMax
            : printTempMax // ignore: cast_nullable_to_non_nullable
                  as int?,
        bedTempMin: freezed == bedTempMin
            ? _value.bedTempMin
            : bedTempMin // ignore: cast_nullable_to_non_nullable
                  as int?,
        bedTempMax: freezed == bedTempMax
            ? _value.bedTempMax
            : bedTempMax // ignore: cast_nullable_to_non_nullable
                  as int?,
        finish: freezed == finish
            ? _value.finish
            : finish // ignore: cast_nullable_to_non_nullable
                  as Finish?,
        multiColorDirection: freezed == multiColorDirection
            ? _value.multiColorDirection
            : multiColorDirection // ignore: cast_nullable_to_non_nullable
                  as MultiColorDirection?,
        pattern: freezed == pattern
            ? _value.pattern
            : pattern // ignore: cast_nullable_to_non_nullable
                  as Pattern?,
        translucent: null == translucent
            ? _value.translucent
            : translucent // ignore: cast_nullable_to_non_nullable
                  as bool,
        glow: null == glow
            ? _value.glow
            : glow // ignore: cast_nullable_to_non_nullable
                  as bool,
        sourceId: freezed == sourceId
            ? _value.sourceId
            : sourceId // ignore: cast_nullable_to_non_nullable
                  as String?,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$CatalogCandidateImpl implements _CatalogCandidate {
  const _$CatalogCandidateImpl({
    required this.externalId,
    required this.manufacturerExternalId,
    required this.manufacturerName,
    required this.name,
    required this.material,
    required this.density,
    required this.diameter,
    required this.colorName,
    final List<String> colors = const <String>[],
    this.netWeight,
    this.spoolWeight,
    this.spoolType,
    this.printTempMin,
    this.printTempMax,
    this.bedTempMin,
    this.bedTempMax,
    @JsonKey(unknownEnumValue: JsonKey.nullForUndefinedEnumValue) this.finish,
    @JsonKey(unknownEnumValue: JsonKey.nullForUndefinedEnumValue)
    this.multiColorDirection,
    @JsonKey(unknownEnumValue: JsonKey.nullForUndefinedEnumValue) this.pattern,
    this.translucent = false,
    this.glow = false,
    this.sourceId,
  }) : _colors = colors;

  factory _$CatalogCandidateImpl.fromJson(Map<String, dynamic> json) =>
      _$$CatalogCandidateImplFromJson(json);

  @override
  final String externalId;
  @override
  final String manufacturerExternalId;
  @override
  final String manufacturerName;
  @override
  final String name;
  @override
  final String material;
  @override
  final double density;
  @override
  final double diameter;
  @override
  final String colorName;
  final List<String> _colors;
  @override
  @JsonKey()
  List<String> get colors {
    if (_colors is EqualUnmodifiableListView) return _colors;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_colors);
  }

  @override
  final double? netWeight;
  @override
  final double? spoolWeight;
  @override
  final String? spoolType;
  @override
  final int? printTempMin;
  @override
  final int? printTempMax;
  @override
  final int? bedTempMin;
  @override
  final int? bedTempMax;
  @override
  @JsonKey(unknownEnumValue: JsonKey.nullForUndefinedEnumValue)
  final Finish? finish;
  @override
  @JsonKey(unknownEnumValue: JsonKey.nullForUndefinedEnumValue)
  final MultiColorDirection? multiColorDirection;
  @override
  @JsonKey(unknownEnumValue: JsonKey.nullForUndefinedEnumValue)
  final Pattern? pattern;
  @override
  @JsonKey()
  final bool translucent;
  @override
  @JsonKey()
  final bool glow;
  @override
  final String? sourceId;

  @override
  String toString() {
    return 'CatalogCandidate(externalId: $externalId, manufacturerExternalId: $manufacturerExternalId, manufacturerName: $manufacturerName, name: $name, material: $material, density: $density, diameter: $diameter, colorName: $colorName, colors: $colors, netWeight: $netWeight, spoolWeight: $spoolWeight, spoolType: $spoolType, printTempMin: $printTempMin, printTempMax: $printTempMax, bedTempMin: $bedTempMin, bedTempMax: $bedTempMax, finish: $finish, multiColorDirection: $multiColorDirection, pattern: $pattern, translucent: $translucent, glow: $glow, sourceId: $sourceId)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$CatalogCandidateImpl &&
            (identical(other.externalId, externalId) ||
                other.externalId == externalId) &&
            (identical(other.manufacturerExternalId, manufacturerExternalId) ||
                other.manufacturerExternalId == manufacturerExternalId) &&
            (identical(other.manufacturerName, manufacturerName) ||
                other.manufacturerName == manufacturerName) &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.material, material) ||
                other.material == material) &&
            (identical(other.density, density) || other.density == density) &&
            (identical(other.diameter, diameter) ||
                other.diameter == diameter) &&
            (identical(other.colorName, colorName) ||
                other.colorName == colorName) &&
            const DeepCollectionEquality().equals(other._colors, _colors) &&
            (identical(other.netWeight, netWeight) ||
                other.netWeight == netWeight) &&
            (identical(other.spoolWeight, spoolWeight) ||
                other.spoolWeight == spoolWeight) &&
            (identical(other.spoolType, spoolType) ||
                other.spoolType == spoolType) &&
            (identical(other.printTempMin, printTempMin) ||
                other.printTempMin == printTempMin) &&
            (identical(other.printTempMax, printTempMax) ||
                other.printTempMax == printTempMax) &&
            (identical(other.bedTempMin, bedTempMin) ||
                other.bedTempMin == bedTempMin) &&
            (identical(other.bedTempMax, bedTempMax) ||
                other.bedTempMax == bedTempMax) &&
            (identical(other.finish, finish) || other.finish == finish) &&
            (identical(other.multiColorDirection, multiColorDirection) ||
                other.multiColorDirection == multiColorDirection) &&
            (identical(other.pattern, pattern) || other.pattern == pattern) &&
            (identical(other.translucent, translucent) ||
                other.translucent == translucent) &&
            (identical(other.glow, glow) || other.glow == glow) &&
            (identical(other.sourceId, sourceId) ||
                other.sourceId == sourceId));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hashAll([
    runtimeType,
    externalId,
    manufacturerExternalId,
    manufacturerName,
    name,
    material,
    density,
    diameter,
    colorName,
    const DeepCollectionEquality().hash(_colors),
    netWeight,
    spoolWeight,
    spoolType,
    printTempMin,
    printTempMax,
    bedTempMin,
    bedTempMax,
    finish,
    multiColorDirection,
    pattern,
    translucent,
    glow,
    sourceId,
  ]);

  /// Create a copy of CatalogCandidate
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$CatalogCandidateImplCopyWith<_$CatalogCandidateImpl> get copyWith =>
      __$$CatalogCandidateImplCopyWithImpl<_$CatalogCandidateImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$CatalogCandidateImplToJson(this);
  }
}

abstract class _CatalogCandidate implements CatalogCandidate {
  const factory _CatalogCandidate({
    required final String externalId,
    required final String manufacturerExternalId,
    required final String manufacturerName,
    required final String name,
    required final String material,
    required final double density,
    required final double diameter,
    required final String colorName,
    final List<String> colors,
    final double? netWeight,
    final double? spoolWeight,
    final String? spoolType,
    final int? printTempMin,
    final int? printTempMax,
    final int? bedTempMin,
    final int? bedTempMax,
    @JsonKey(unknownEnumValue: JsonKey.nullForUndefinedEnumValue)
    final Finish? finish,
    @JsonKey(unknownEnumValue: JsonKey.nullForUndefinedEnumValue)
    final MultiColorDirection? multiColorDirection,
    @JsonKey(unknownEnumValue: JsonKey.nullForUndefinedEnumValue)
    final Pattern? pattern,
    final bool translucent,
    final bool glow,
    final String? sourceId,
  }) = _$CatalogCandidateImpl;

  factory _CatalogCandidate.fromJson(Map<String, dynamic> json) =
      _$CatalogCandidateImpl.fromJson;

  @override
  String get externalId;
  @override
  String get manufacturerExternalId;
  @override
  String get manufacturerName;
  @override
  String get name;
  @override
  String get material;
  @override
  double get density;
  @override
  double get diameter;
  @override
  String get colorName;
  @override
  List<String> get colors;
  @override
  double? get netWeight;
  @override
  double? get spoolWeight;
  @override
  String? get spoolType;
  @override
  int? get printTempMin;
  @override
  int? get printTempMax;
  @override
  int? get bedTempMin;
  @override
  int? get bedTempMax;
  @override
  @JsonKey(unknownEnumValue: JsonKey.nullForUndefinedEnumValue)
  Finish? get finish;
  @override
  @JsonKey(unknownEnumValue: JsonKey.nullForUndefinedEnumValue)
  MultiColorDirection? get multiColorDirection;
  @override
  @JsonKey(unknownEnumValue: JsonKey.nullForUndefinedEnumValue)
  Pattern? get pattern;
  @override
  bool get translucent;
  @override
  bool get glow;
  @override
  String? get sourceId;

  /// Create a copy of CatalogCandidate
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$CatalogCandidateImplCopyWith<_$CatalogCandidateImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

CatalogPreview _$CatalogPreviewFromJson(Map<String, dynamic> json) {
  return _CatalogPreview.fromJson(json);
}

/// @nodoc
mixin _$CatalogPreview {
  String get sourceFormat => throw _privateConstructorUsedError;
  List<CatalogCandidate> get items => throw _privateConstructorUsedError;
  int get total => throw _privateConstructorUsedError;

  /// Serializes this CatalogPreview to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of CatalogPreview
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $CatalogPreviewCopyWith<CatalogPreview> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $CatalogPreviewCopyWith<$Res> {
  factory $CatalogPreviewCopyWith(
    CatalogPreview value,
    $Res Function(CatalogPreview) then,
  ) = _$CatalogPreviewCopyWithImpl<$Res, CatalogPreview>;
  @useResult
  $Res call({String sourceFormat, List<CatalogCandidate> items, int total});
}

/// @nodoc
class _$CatalogPreviewCopyWithImpl<$Res, $Val extends CatalogPreview>
    implements $CatalogPreviewCopyWith<$Res> {
  _$CatalogPreviewCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of CatalogPreview
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? sourceFormat = null,
    Object? items = null,
    Object? total = null,
  }) {
    return _then(
      _value.copyWith(
            sourceFormat: null == sourceFormat
                ? _value.sourceFormat
                : sourceFormat // ignore: cast_nullable_to_non_nullable
                      as String,
            items: null == items
                ? _value.items
                : items // ignore: cast_nullable_to_non_nullable
                      as List<CatalogCandidate>,
            total: null == total
                ? _value.total
                : total // ignore: cast_nullable_to_non_nullable
                      as int,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$CatalogPreviewImplCopyWith<$Res>
    implements $CatalogPreviewCopyWith<$Res> {
  factory _$$CatalogPreviewImplCopyWith(
    _$CatalogPreviewImpl value,
    $Res Function(_$CatalogPreviewImpl) then,
  ) = __$$CatalogPreviewImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({String sourceFormat, List<CatalogCandidate> items, int total});
}

/// @nodoc
class __$$CatalogPreviewImplCopyWithImpl<$Res>
    extends _$CatalogPreviewCopyWithImpl<$Res, _$CatalogPreviewImpl>
    implements _$$CatalogPreviewImplCopyWith<$Res> {
  __$$CatalogPreviewImplCopyWithImpl(
    _$CatalogPreviewImpl _value,
    $Res Function(_$CatalogPreviewImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of CatalogPreview
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? sourceFormat = null,
    Object? items = null,
    Object? total = null,
  }) {
    return _then(
      _$CatalogPreviewImpl(
        sourceFormat: null == sourceFormat
            ? _value.sourceFormat
            : sourceFormat // ignore: cast_nullable_to_non_nullable
                  as String,
        items: null == items
            ? _value._items
            : items // ignore: cast_nullable_to_non_nullable
                  as List<CatalogCandidate>,
        total: null == total
            ? _value.total
            : total // ignore: cast_nullable_to_non_nullable
                  as int,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$CatalogPreviewImpl implements _CatalogPreview {
  const _$CatalogPreviewImpl({
    required this.sourceFormat,
    final List<CatalogCandidate> items = const <CatalogCandidate>[],
    this.total = 0,
  }) : _items = items;

  factory _$CatalogPreviewImpl.fromJson(Map<String, dynamic> json) =>
      _$$CatalogPreviewImplFromJson(json);

  @override
  final String sourceFormat;
  final List<CatalogCandidate> _items;
  @override
  @JsonKey()
  List<CatalogCandidate> get items {
    if (_items is EqualUnmodifiableListView) return _items;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_items);
  }

  @override
  @JsonKey()
  final int total;

  @override
  String toString() {
    return 'CatalogPreview(sourceFormat: $sourceFormat, items: $items, total: $total)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$CatalogPreviewImpl &&
            (identical(other.sourceFormat, sourceFormat) ||
                other.sourceFormat == sourceFormat) &&
            const DeepCollectionEquality().equals(other._items, _items) &&
            (identical(other.total, total) || other.total == total));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    sourceFormat,
    const DeepCollectionEquality().hash(_items),
    total,
  );

  /// Create a copy of CatalogPreview
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$CatalogPreviewImplCopyWith<_$CatalogPreviewImpl> get copyWith =>
      __$$CatalogPreviewImplCopyWithImpl<_$CatalogPreviewImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$CatalogPreviewImplToJson(this);
  }
}

abstract class _CatalogPreview implements CatalogPreview {
  const factory _CatalogPreview({
    required final String sourceFormat,
    final List<CatalogCandidate> items,
    final int total,
  }) = _$CatalogPreviewImpl;

  factory _CatalogPreview.fromJson(Map<String, dynamic> json) =
      _$CatalogPreviewImpl.fromJson;

  @override
  String get sourceFormat;
  @override
  List<CatalogCandidate> get items;
  @override
  int get total;

  /// Create a copy of CatalogPreview
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$CatalogPreviewImplCopyWith<_$CatalogPreviewImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

CatalogImportSuccess _$CatalogImportSuccessFromJson(Map<String, dynamic> json) {
  return _CatalogImportSuccess.fromJson(json);
}

/// @nodoc
mixin _$CatalogImportSuccess {
  String get externalId => throw _privateConstructorUsedError;
  String get id => throw _privateConstructorUsedError;

  /// Serializes this CatalogImportSuccess to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of CatalogImportSuccess
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $CatalogImportSuccessCopyWith<CatalogImportSuccess> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $CatalogImportSuccessCopyWith<$Res> {
  factory $CatalogImportSuccessCopyWith(
    CatalogImportSuccess value,
    $Res Function(CatalogImportSuccess) then,
  ) = _$CatalogImportSuccessCopyWithImpl<$Res, CatalogImportSuccess>;
  @useResult
  $Res call({String externalId, String id});
}

/// @nodoc
class _$CatalogImportSuccessCopyWithImpl<
  $Res,
  $Val extends CatalogImportSuccess
>
    implements $CatalogImportSuccessCopyWith<$Res> {
  _$CatalogImportSuccessCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of CatalogImportSuccess
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? externalId = null, Object? id = null}) {
    return _then(
      _value.copyWith(
            externalId: null == externalId
                ? _value.externalId
                : externalId // ignore: cast_nullable_to_non_nullable
                      as String,
            id: null == id
                ? _value.id
                : id // ignore: cast_nullable_to_non_nullable
                      as String,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$CatalogImportSuccessImplCopyWith<$Res>
    implements $CatalogImportSuccessCopyWith<$Res> {
  factory _$$CatalogImportSuccessImplCopyWith(
    _$CatalogImportSuccessImpl value,
    $Res Function(_$CatalogImportSuccessImpl) then,
  ) = __$$CatalogImportSuccessImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({String externalId, String id});
}

/// @nodoc
class __$$CatalogImportSuccessImplCopyWithImpl<$Res>
    extends _$CatalogImportSuccessCopyWithImpl<$Res, _$CatalogImportSuccessImpl>
    implements _$$CatalogImportSuccessImplCopyWith<$Res> {
  __$$CatalogImportSuccessImplCopyWithImpl(
    _$CatalogImportSuccessImpl _value,
    $Res Function(_$CatalogImportSuccessImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of CatalogImportSuccess
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? externalId = null, Object? id = null}) {
    return _then(
      _$CatalogImportSuccessImpl(
        externalId: null == externalId
            ? _value.externalId
            : externalId // ignore: cast_nullable_to_non_nullable
                  as String,
        id: null == id
            ? _value.id
            : id // ignore: cast_nullable_to_non_nullable
                  as String,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$CatalogImportSuccessImpl implements _CatalogImportSuccess {
  const _$CatalogImportSuccessImpl({
    required this.externalId,
    required this.id,
  });

  factory _$CatalogImportSuccessImpl.fromJson(Map<String, dynamic> json) =>
      _$$CatalogImportSuccessImplFromJson(json);

  @override
  final String externalId;
  @override
  final String id;

  @override
  String toString() {
    return 'CatalogImportSuccess(externalId: $externalId, id: $id)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$CatalogImportSuccessImpl &&
            (identical(other.externalId, externalId) ||
                other.externalId == externalId) &&
            (identical(other.id, id) || other.id == id));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, externalId, id);

  /// Create a copy of CatalogImportSuccess
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$CatalogImportSuccessImplCopyWith<_$CatalogImportSuccessImpl>
  get copyWith =>
      __$$CatalogImportSuccessImplCopyWithImpl<_$CatalogImportSuccessImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$CatalogImportSuccessImplToJson(this);
  }
}

abstract class _CatalogImportSuccess implements CatalogImportSuccess {
  const factory _CatalogImportSuccess({
    required final String externalId,
    required final String id,
  }) = _$CatalogImportSuccessImpl;

  factory _CatalogImportSuccess.fromJson(Map<String, dynamic> json) =
      _$CatalogImportSuccessImpl.fromJson;

  @override
  String get externalId;
  @override
  String get id;

  /// Create a copy of CatalogImportSuccess
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$CatalogImportSuccessImplCopyWith<_$CatalogImportSuccessImpl>
  get copyWith => throw _privateConstructorUsedError;
}

CatalogImportSkip _$CatalogImportSkipFromJson(Map<String, dynamic> json) {
  return _CatalogImportSkip.fromJson(json);
}

/// @nodoc
mixin _$CatalogImportSkip {
  String get externalId => throw _privateConstructorUsedError;
  String get reason => throw _privateConstructorUsedError;

  /// Serializes this CatalogImportSkip to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of CatalogImportSkip
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $CatalogImportSkipCopyWith<CatalogImportSkip> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $CatalogImportSkipCopyWith<$Res> {
  factory $CatalogImportSkipCopyWith(
    CatalogImportSkip value,
    $Res Function(CatalogImportSkip) then,
  ) = _$CatalogImportSkipCopyWithImpl<$Res, CatalogImportSkip>;
  @useResult
  $Res call({String externalId, String reason});
}

/// @nodoc
class _$CatalogImportSkipCopyWithImpl<$Res, $Val extends CatalogImportSkip>
    implements $CatalogImportSkipCopyWith<$Res> {
  _$CatalogImportSkipCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of CatalogImportSkip
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? externalId = null, Object? reason = null}) {
    return _then(
      _value.copyWith(
            externalId: null == externalId
                ? _value.externalId
                : externalId // ignore: cast_nullable_to_non_nullable
                      as String,
            reason: null == reason
                ? _value.reason
                : reason // ignore: cast_nullable_to_non_nullable
                      as String,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$CatalogImportSkipImplCopyWith<$Res>
    implements $CatalogImportSkipCopyWith<$Res> {
  factory _$$CatalogImportSkipImplCopyWith(
    _$CatalogImportSkipImpl value,
    $Res Function(_$CatalogImportSkipImpl) then,
  ) = __$$CatalogImportSkipImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({String externalId, String reason});
}

/// @nodoc
class __$$CatalogImportSkipImplCopyWithImpl<$Res>
    extends _$CatalogImportSkipCopyWithImpl<$Res, _$CatalogImportSkipImpl>
    implements _$$CatalogImportSkipImplCopyWith<$Res> {
  __$$CatalogImportSkipImplCopyWithImpl(
    _$CatalogImportSkipImpl _value,
    $Res Function(_$CatalogImportSkipImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of CatalogImportSkip
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? externalId = null, Object? reason = null}) {
    return _then(
      _$CatalogImportSkipImpl(
        externalId: null == externalId
            ? _value.externalId
            : externalId // ignore: cast_nullable_to_non_nullable
                  as String,
        reason: null == reason
            ? _value.reason
            : reason // ignore: cast_nullable_to_non_nullable
                  as String,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$CatalogImportSkipImpl implements _CatalogImportSkip {
  const _$CatalogImportSkipImpl({
    required this.externalId,
    required this.reason,
  });

  factory _$CatalogImportSkipImpl.fromJson(Map<String, dynamic> json) =>
      _$$CatalogImportSkipImplFromJson(json);

  @override
  final String externalId;
  @override
  final String reason;

  @override
  String toString() {
    return 'CatalogImportSkip(externalId: $externalId, reason: $reason)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$CatalogImportSkipImpl &&
            (identical(other.externalId, externalId) ||
                other.externalId == externalId) &&
            (identical(other.reason, reason) || other.reason == reason));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, externalId, reason);

  /// Create a copy of CatalogImportSkip
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$CatalogImportSkipImplCopyWith<_$CatalogImportSkipImpl> get copyWith =>
      __$$CatalogImportSkipImplCopyWithImpl<_$CatalogImportSkipImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$CatalogImportSkipImplToJson(this);
  }
}

abstract class _CatalogImportSkip implements CatalogImportSkip {
  const factory _CatalogImportSkip({
    required final String externalId,
    required final String reason,
  }) = _$CatalogImportSkipImpl;

  factory _CatalogImportSkip.fromJson(Map<String, dynamic> json) =
      _$CatalogImportSkipImpl.fromJson;

  @override
  String get externalId;
  @override
  String get reason;

  /// Create a copy of CatalogImportSkip
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$CatalogImportSkipImplCopyWith<_$CatalogImportSkipImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

CatalogImportError _$CatalogImportErrorFromJson(Map<String, dynamic> json) {
  return _CatalogImportError.fromJson(json);
}

/// @nodoc
mixin _$CatalogImportError {
  String get externalId => throw _privateConstructorUsedError;
  String get error =>
      throw _privateConstructorUsedError; // PRT9: `validation_failed` | `invalid_filament` | `import_failed`.
  String get code => throw _privateConstructorUsedError;

  /// Serializes this CatalogImportError to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of CatalogImportError
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $CatalogImportErrorCopyWith<CatalogImportError> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $CatalogImportErrorCopyWith<$Res> {
  factory $CatalogImportErrorCopyWith(
    CatalogImportError value,
    $Res Function(CatalogImportError) then,
  ) = _$CatalogImportErrorCopyWithImpl<$Res, CatalogImportError>;
  @useResult
  $Res call({String externalId, String error, String code});
}

/// @nodoc
class _$CatalogImportErrorCopyWithImpl<$Res, $Val extends CatalogImportError>
    implements $CatalogImportErrorCopyWith<$Res> {
  _$CatalogImportErrorCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of CatalogImportError
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? externalId = null,
    Object? error = null,
    Object? code = null,
  }) {
    return _then(
      _value.copyWith(
            externalId: null == externalId
                ? _value.externalId
                : externalId // ignore: cast_nullable_to_non_nullable
                      as String,
            error: null == error
                ? _value.error
                : error // ignore: cast_nullable_to_non_nullable
                      as String,
            code: null == code
                ? _value.code
                : code // ignore: cast_nullable_to_non_nullable
                      as String,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$CatalogImportErrorImplCopyWith<$Res>
    implements $CatalogImportErrorCopyWith<$Res> {
  factory _$$CatalogImportErrorImplCopyWith(
    _$CatalogImportErrorImpl value,
    $Res Function(_$CatalogImportErrorImpl) then,
  ) = __$$CatalogImportErrorImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({String externalId, String error, String code});
}

/// @nodoc
class __$$CatalogImportErrorImplCopyWithImpl<$Res>
    extends _$CatalogImportErrorCopyWithImpl<$Res, _$CatalogImportErrorImpl>
    implements _$$CatalogImportErrorImplCopyWith<$Res> {
  __$$CatalogImportErrorImplCopyWithImpl(
    _$CatalogImportErrorImpl _value,
    $Res Function(_$CatalogImportErrorImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of CatalogImportError
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? externalId = null,
    Object? error = null,
    Object? code = null,
  }) {
    return _then(
      _$CatalogImportErrorImpl(
        externalId: null == externalId
            ? _value.externalId
            : externalId // ignore: cast_nullable_to_non_nullable
                  as String,
        error: null == error
            ? _value.error
            : error // ignore: cast_nullable_to_non_nullable
                  as String,
        code: null == code
            ? _value.code
            : code // ignore: cast_nullable_to_non_nullable
                  as String,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$CatalogImportErrorImpl implements _CatalogImportError {
  const _$CatalogImportErrorImpl({
    required this.externalId,
    required this.error,
    this.code = '',
  });

  factory _$CatalogImportErrorImpl.fromJson(Map<String, dynamic> json) =>
      _$$CatalogImportErrorImplFromJson(json);

  @override
  final String externalId;
  @override
  final String error;
  // PRT9: `validation_failed` | `invalid_filament` | `import_failed`.
  @override
  @JsonKey()
  final String code;

  @override
  String toString() {
    return 'CatalogImportError(externalId: $externalId, error: $error, code: $code)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$CatalogImportErrorImpl &&
            (identical(other.externalId, externalId) ||
                other.externalId == externalId) &&
            (identical(other.error, error) || other.error == error) &&
            (identical(other.code, code) || other.code == code));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, externalId, error, code);

  /// Create a copy of CatalogImportError
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$CatalogImportErrorImplCopyWith<_$CatalogImportErrorImpl> get copyWith =>
      __$$CatalogImportErrorImplCopyWithImpl<_$CatalogImportErrorImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$CatalogImportErrorImplToJson(this);
  }
}

abstract class _CatalogImportError implements CatalogImportError {
  const factory _CatalogImportError({
    required final String externalId,
    required final String error,
    final String code,
  }) = _$CatalogImportErrorImpl;

  factory _CatalogImportError.fromJson(Map<String, dynamic> json) =
      _$CatalogImportErrorImpl.fromJson;

  @override
  String get externalId;
  @override
  String get error; // PRT9: `validation_failed` | `invalid_filament` | `import_failed`.
  @override
  String get code;

  /// Create a copy of CatalogImportError
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$CatalogImportErrorImplCopyWith<_$CatalogImportErrorImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

CatalogBulkImportResult _$CatalogBulkImportResultFromJson(
  Map<String, dynamic> json,
) {
  return _CatalogBulkImportResult.fromJson(json);
}

/// @nodoc
mixin _$CatalogBulkImportResult {
  List<CatalogImportSuccess> get imported => throw _privateConstructorUsedError;
  List<CatalogImportSkip> get skipped => throw _privateConstructorUsedError;
  List<CatalogImportError> get errors => throw _privateConstructorUsedError;
  List<CatalogConflict> get conflicts => throw _privateConstructorUsedError;

  /// Serializes this CatalogBulkImportResult to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of CatalogBulkImportResult
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $CatalogBulkImportResultCopyWith<CatalogBulkImportResult> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $CatalogBulkImportResultCopyWith<$Res> {
  factory $CatalogBulkImportResultCopyWith(
    CatalogBulkImportResult value,
    $Res Function(CatalogBulkImportResult) then,
  ) = _$CatalogBulkImportResultCopyWithImpl<$Res, CatalogBulkImportResult>;
  @useResult
  $Res call({
    List<CatalogImportSuccess> imported,
    List<CatalogImportSkip> skipped,
    List<CatalogImportError> errors,
    List<CatalogConflict> conflicts,
  });
}

/// @nodoc
class _$CatalogBulkImportResultCopyWithImpl<
  $Res,
  $Val extends CatalogBulkImportResult
>
    implements $CatalogBulkImportResultCopyWith<$Res> {
  _$CatalogBulkImportResultCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of CatalogBulkImportResult
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? imported = null,
    Object? skipped = null,
    Object? errors = null,
    Object? conflicts = null,
  }) {
    return _then(
      _value.copyWith(
            imported: null == imported
                ? _value.imported
                : imported // ignore: cast_nullable_to_non_nullable
                      as List<CatalogImportSuccess>,
            skipped: null == skipped
                ? _value.skipped
                : skipped // ignore: cast_nullable_to_non_nullable
                      as List<CatalogImportSkip>,
            errors: null == errors
                ? _value.errors
                : errors // ignore: cast_nullable_to_non_nullable
                      as List<CatalogImportError>,
            conflicts: null == conflicts
                ? _value.conflicts
                : conflicts // ignore: cast_nullable_to_non_nullable
                      as List<CatalogConflict>,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$CatalogBulkImportResultImplCopyWith<$Res>
    implements $CatalogBulkImportResultCopyWith<$Res> {
  factory _$$CatalogBulkImportResultImplCopyWith(
    _$CatalogBulkImportResultImpl value,
    $Res Function(_$CatalogBulkImportResultImpl) then,
  ) = __$$CatalogBulkImportResultImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    List<CatalogImportSuccess> imported,
    List<CatalogImportSkip> skipped,
    List<CatalogImportError> errors,
    List<CatalogConflict> conflicts,
  });
}

/// @nodoc
class __$$CatalogBulkImportResultImplCopyWithImpl<$Res>
    extends
        _$CatalogBulkImportResultCopyWithImpl<
          $Res,
          _$CatalogBulkImportResultImpl
        >
    implements _$$CatalogBulkImportResultImplCopyWith<$Res> {
  __$$CatalogBulkImportResultImplCopyWithImpl(
    _$CatalogBulkImportResultImpl _value,
    $Res Function(_$CatalogBulkImportResultImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of CatalogBulkImportResult
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? imported = null,
    Object? skipped = null,
    Object? errors = null,
    Object? conflicts = null,
  }) {
    return _then(
      _$CatalogBulkImportResultImpl(
        imported: null == imported
            ? _value._imported
            : imported // ignore: cast_nullable_to_non_nullable
                  as List<CatalogImportSuccess>,
        skipped: null == skipped
            ? _value._skipped
            : skipped // ignore: cast_nullable_to_non_nullable
                  as List<CatalogImportSkip>,
        errors: null == errors
            ? _value._errors
            : errors // ignore: cast_nullable_to_non_nullable
                  as List<CatalogImportError>,
        conflicts: null == conflicts
            ? _value._conflicts
            : conflicts // ignore: cast_nullable_to_non_nullable
                  as List<CatalogConflict>,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$CatalogBulkImportResultImpl implements _CatalogBulkImportResult {
  const _$CatalogBulkImportResultImpl({
    final List<CatalogImportSuccess> imported = const <CatalogImportSuccess>[],
    final List<CatalogImportSkip> skipped = const <CatalogImportSkip>[],
    final List<CatalogImportError> errors = const <CatalogImportError>[],
    final List<CatalogConflict> conflicts = const <CatalogConflict>[],
  }) : _imported = imported,
       _skipped = skipped,
       _errors = errors,
       _conflicts = conflicts;

  factory _$CatalogBulkImportResultImpl.fromJson(Map<String, dynamic> json) =>
      _$$CatalogBulkImportResultImplFromJson(json);

  final List<CatalogImportSuccess> _imported;
  @override
  @JsonKey()
  List<CatalogImportSuccess> get imported {
    if (_imported is EqualUnmodifiableListView) return _imported;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_imported);
  }

  final List<CatalogImportSkip> _skipped;
  @override
  @JsonKey()
  List<CatalogImportSkip> get skipped {
    if (_skipped is EqualUnmodifiableListView) return _skipped;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_skipped);
  }

  final List<CatalogImportError> _errors;
  @override
  @JsonKey()
  List<CatalogImportError> get errors {
    if (_errors is EqualUnmodifiableListView) return _errors;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_errors);
  }

  final List<CatalogConflict> _conflicts;
  @override
  @JsonKey()
  List<CatalogConflict> get conflicts {
    if (_conflicts is EqualUnmodifiableListView) return _conflicts;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_conflicts);
  }

  @override
  String toString() {
    return 'CatalogBulkImportResult(imported: $imported, skipped: $skipped, errors: $errors, conflicts: $conflicts)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$CatalogBulkImportResultImpl &&
            const DeepCollectionEquality().equals(other._imported, _imported) &&
            const DeepCollectionEquality().equals(other._skipped, _skipped) &&
            const DeepCollectionEquality().equals(other._errors, _errors) &&
            const DeepCollectionEquality().equals(
              other._conflicts,
              _conflicts,
            ));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    const DeepCollectionEquality().hash(_imported),
    const DeepCollectionEquality().hash(_skipped),
    const DeepCollectionEquality().hash(_errors),
    const DeepCollectionEquality().hash(_conflicts),
  );

  /// Create a copy of CatalogBulkImportResult
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$CatalogBulkImportResultImplCopyWith<_$CatalogBulkImportResultImpl>
  get copyWith =>
      __$$CatalogBulkImportResultImplCopyWithImpl<
        _$CatalogBulkImportResultImpl
      >(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$CatalogBulkImportResultImplToJson(this);
  }
}

abstract class _CatalogBulkImportResult implements CatalogBulkImportResult {
  const factory _CatalogBulkImportResult({
    final List<CatalogImportSuccess> imported,
    final List<CatalogImportSkip> skipped,
    final List<CatalogImportError> errors,
    final List<CatalogConflict> conflicts,
  }) = _$CatalogBulkImportResultImpl;

  factory _CatalogBulkImportResult.fromJson(Map<String, dynamic> json) =
      _$CatalogBulkImportResultImpl.fromJson;

  @override
  List<CatalogImportSuccess> get imported;
  @override
  List<CatalogImportSkip> get skipped;
  @override
  List<CatalogImportError> get errors;
  @override
  List<CatalogConflict> get conflicts;

  /// Create a copy of CatalogBulkImportResult
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$CatalogBulkImportResultImplCopyWith<_$CatalogBulkImportResultImpl>
  get copyWith => throw _privateConstructorUsedError;
}

CatalogImportRowError _$CatalogImportRowErrorFromJson(
  Map<String, dynamic> json,
) {
  return _CatalogImportRowError.fromJson(json);
}

/// @nodoc
mixin _$CatalogImportRowError {
  int get row => throw _privateConstructorUsedError;
  int? get family => throw _privateConstructorUsedError;
  int? get color => throw _privateConstructorUsedError;
  String get message => throw _privateConstructorUsedError;

  /// Serializes this CatalogImportRowError to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of CatalogImportRowError
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $CatalogImportRowErrorCopyWith<CatalogImportRowError> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $CatalogImportRowErrorCopyWith<$Res> {
  factory $CatalogImportRowErrorCopyWith(
    CatalogImportRowError value,
    $Res Function(CatalogImportRowError) then,
  ) = _$CatalogImportRowErrorCopyWithImpl<$Res, CatalogImportRowError>;
  @useResult
  $Res call({int row, int? family, int? color, String message});
}

/// @nodoc
class _$CatalogImportRowErrorCopyWithImpl<
  $Res,
  $Val extends CatalogImportRowError
>
    implements $CatalogImportRowErrorCopyWith<$Res> {
  _$CatalogImportRowErrorCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of CatalogImportRowError
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? row = null,
    Object? family = freezed,
    Object? color = freezed,
    Object? message = null,
  }) {
    return _then(
      _value.copyWith(
            row: null == row
                ? _value.row
                : row // ignore: cast_nullable_to_non_nullable
                      as int,
            family: freezed == family
                ? _value.family
                : family // ignore: cast_nullable_to_non_nullable
                      as int?,
            color: freezed == color
                ? _value.color
                : color // ignore: cast_nullable_to_non_nullable
                      as int?,
            message: null == message
                ? _value.message
                : message // ignore: cast_nullable_to_non_nullable
                      as String,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$CatalogImportRowErrorImplCopyWith<$Res>
    implements $CatalogImportRowErrorCopyWith<$Res> {
  factory _$$CatalogImportRowErrorImplCopyWith(
    _$CatalogImportRowErrorImpl value,
    $Res Function(_$CatalogImportRowErrorImpl) then,
  ) = __$$CatalogImportRowErrorImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({int row, int? family, int? color, String message});
}

/// @nodoc
class __$$CatalogImportRowErrorImplCopyWithImpl<$Res>
    extends
        _$CatalogImportRowErrorCopyWithImpl<$Res, _$CatalogImportRowErrorImpl>
    implements _$$CatalogImportRowErrorImplCopyWith<$Res> {
  __$$CatalogImportRowErrorImplCopyWithImpl(
    _$CatalogImportRowErrorImpl _value,
    $Res Function(_$CatalogImportRowErrorImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of CatalogImportRowError
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? row = null,
    Object? family = freezed,
    Object? color = freezed,
    Object? message = null,
  }) {
    return _then(
      _$CatalogImportRowErrorImpl(
        row: null == row
            ? _value.row
            : row // ignore: cast_nullable_to_non_nullable
                  as int,
        family: freezed == family
            ? _value.family
            : family // ignore: cast_nullable_to_non_nullable
                  as int?,
        color: freezed == color
            ? _value.color
            : color // ignore: cast_nullable_to_non_nullable
                  as int?,
        message: null == message
            ? _value.message
            : message // ignore: cast_nullable_to_non_nullable
                  as String,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$CatalogImportRowErrorImpl implements _CatalogImportRowError {
  const _$CatalogImportRowErrorImpl({
    this.row = 0,
    this.family,
    this.color,
    this.message = '',
  });

  factory _$CatalogImportRowErrorImpl.fromJson(Map<String, dynamic> json) =>
      _$$CatalogImportRowErrorImplFromJson(json);

  @override
  @JsonKey()
  final int row;
  @override
  final int? family;
  @override
  final int? color;
  @override
  @JsonKey()
  final String message;

  @override
  String toString() {
    return 'CatalogImportRowError(row: $row, family: $family, color: $color, message: $message)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$CatalogImportRowErrorImpl &&
            (identical(other.row, row) || other.row == row) &&
            (identical(other.family, family) || other.family == family) &&
            (identical(other.color, color) || other.color == color) &&
            (identical(other.message, message) || other.message == message));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, row, family, color, message);

  /// Create a copy of CatalogImportRowError
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$CatalogImportRowErrorImplCopyWith<_$CatalogImportRowErrorImpl>
  get copyWith =>
      __$$CatalogImportRowErrorImplCopyWithImpl<_$CatalogImportRowErrorImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$CatalogImportRowErrorImplToJson(this);
  }
}

abstract class _CatalogImportRowError implements CatalogImportRowError {
  const factory _CatalogImportRowError({
    final int row,
    final int? family,
    final int? color,
    final String message,
  }) = _$CatalogImportRowErrorImpl;

  factory _CatalogImportRowError.fromJson(Map<String, dynamic> json) =
      _$CatalogImportRowErrorImpl.fromJson;

  @override
  int get row;
  @override
  int? get family;
  @override
  int? get color;
  @override
  String get message;

  /// Create a copy of CatalogImportRowError
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$CatalogImportRowErrorImplCopyWith<_$CatalogImportRowErrorImpl>
  get copyWith => throw _privateConstructorUsedError;
}

CatalogSyncResult _$CatalogSyncResultFromJson(Map<String, dynamic> json) {
  return _CatalogSyncResult.fromJson(json);
}

/// @nodoc
mixin _$CatalogSyncResult {
  int get synced => throw _privateConstructorUsedError;
  int? get skipped => throw _privateConstructorUsedError;
  List<CatalogImportRowError> get errors => throw _privateConstructorUsedError;
  @JsonKey(fromJson: _dateTimeFromJson, toJson: apiDateTimeOrNull)
  DateTime get fetchedAt => throw _privateConstructorUsedError;

  /// Serializes this CatalogSyncResult to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of CatalogSyncResult
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $CatalogSyncResultCopyWith<CatalogSyncResult> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $CatalogSyncResultCopyWith<$Res> {
  factory $CatalogSyncResultCopyWith(
    CatalogSyncResult value,
    $Res Function(CatalogSyncResult) then,
  ) = _$CatalogSyncResultCopyWithImpl<$Res, CatalogSyncResult>;
  @useResult
  $Res call({
    int synced,
    int? skipped,
    List<CatalogImportRowError> errors,
    @JsonKey(fromJson: _dateTimeFromJson, toJson: apiDateTimeOrNull)
    DateTime fetchedAt,
  });
}

/// @nodoc
class _$CatalogSyncResultCopyWithImpl<$Res, $Val extends CatalogSyncResult>
    implements $CatalogSyncResultCopyWith<$Res> {
  _$CatalogSyncResultCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of CatalogSyncResult
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? synced = null,
    Object? skipped = freezed,
    Object? errors = null,
    Object? fetchedAt = null,
  }) {
    return _then(
      _value.copyWith(
            synced: null == synced
                ? _value.synced
                : synced // ignore: cast_nullable_to_non_nullable
                      as int,
            skipped: freezed == skipped
                ? _value.skipped
                : skipped // ignore: cast_nullable_to_non_nullable
                      as int?,
            errors: null == errors
                ? _value.errors
                : errors // ignore: cast_nullable_to_non_nullable
                      as List<CatalogImportRowError>,
            fetchedAt: null == fetchedAt
                ? _value.fetchedAt
                : fetchedAt // ignore: cast_nullable_to_non_nullable
                      as DateTime,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$CatalogSyncResultImplCopyWith<$Res>
    implements $CatalogSyncResultCopyWith<$Res> {
  factory _$$CatalogSyncResultImplCopyWith(
    _$CatalogSyncResultImpl value,
    $Res Function(_$CatalogSyncResultImpl) then,
  ) = __$$CatalogSyncResultImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    int synced,
    int? skipped,
    List<CatalogImportRowError> errors,
    @JsonKey(fromJson: _dateTimeFromJson, toJson: apiDateTimeOrNull)
    DateTime fetchedAt,
  });
}

/// @nodoc
class __$$CatalogSyncResultImplCopyWithImpl<$Res>
    extends _$CatalogSyncResultCopyWithImpl<$Res, _$CatalogSyncResultImpl>
    implements _$$CatalogSyncResultImplCopyWith<$Res> {
  __$$CatalogSyncResultImplCopyWithImpl(
    _$CatalogSyncResultImpl _value,
    $Res Function(_$CatalogSyncResultImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of CatalogSyncResult
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? synced = null,
    Object? skipped = freezed,
    Object? errors = null,
    Object? fetchedAt = null,
  }) {
    return _then(
      _$CatalogSyncResultImpl(
        synced: null == synced
            ? _value.synced
            : synced // ignore: cast_nullable_to_non_nullable
                  as int,
        skipped: freezed == skipped
            ? _value.skipped
            : skipped // ignore: cast_nullable_to_non_nullable
                  as int?,
        errors: null == errors
            ? _value._errors
            : errors // ignore: cast_nullable_to_non_nullable
                  as List<CatalogImportRowError>,
        fetchedAt: null == fetchedAt
            ? _value.fetchedAt
            : fetchedAt // ignore: cast_nullable_to_non_nullable
                  as DateTime,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$CatalogSyncResultImpl implements _CatalogSyncResult {
  const _$CatalogSyncResultImpl({
    this.synced = 0,
    this.skipped,
    final List<CatalogImportRowError> errors = const <CatalogImportRowError>[],
    @JsonKey(fromJson: _dateTimeFromJson, toJson: apiDateTimeOrNull)
    required this.fetchedAt,
  }) : _errors = errors;

  factory _$CatalogSyncResultImpl.fromJson(Map<String, dynamic> json) =>
      _$$CatalogSyncResultImplFromJson(json);

  @override
  @JsonKey()
  final int synced;
  @override
  final int? skipped;
  final List<CatalogImportRowError> _errors;
  @override
  @JsonKey()
  List<CatalogImportRowError> get errors {
    if (_errors is EqualUnmodifiableListView) return _errors;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_errors);
  }

  @override
  @JsonKey(fromJson: _dateTimeFromJson, toJson: apiDateTimeOrNull)
  final DateTime fetchedAt;

  @override
  String toString() {
    return 'CatalogSyncResult(synced: $synced, skipped: $skipped, errors: $errors, fetchedAt: $fetchedAt)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$CatalogSyncResultImpl &&
            (identical(other.synced, synced) || other.synced == synced) &&
            (identical(other.skipped, skipped) || other.skipped == skipped) &&
            const DeepCollectionEquality().equals(other._errors, _errors) &&
            (identical(other.fetchedAt, fetchedAt) ||
                other.fetchedAt == fetchedAt));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    synced,
    skipped,
    const DeepCollectionEquality().hash(_errors),
    fetchedAt,
  );

  /// Create a copy of CatalogSyncResult
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$CatalogSyncResultImplCopyWith<_$CatalogSyncResultImpl> get copyWith =>
      __$$CatalogSyncResultImplCopyWithImpl<_$CatalogSyncResultImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$CatalogSyncResultImplToJson(this);
  }
}

abstract class _CatalogSyncResult implements CatalogSyncResult {
  const factory _CatalogSyncResult({
    final int synced,
    final int? skipped,
    final List<CatalogImportRowError> errors,
    @JsonKey(fromJson: _dateTimeFromJson, toJson: apiDateTimeOrNull)
    required final DateTime fetchedAt,
  }) = _$CatalogSyncResultImpl;

  factory _CatalogSyncResult.fromJson(Map<String, dynamic> json) =
      _$CatalogSyncResultImpl.fromJson;

  @override
  int get synced;
  @override
  int? get skipped;
  @override
  List<CatalogImportRowError> get errors;
  @override
  @JsonKey(fromJson: _dateTimeFromJson, toJson: apiDateTimeOrNull)
  DateTime get fetchedAt;

  /// Create a copy of CatalogSyncResult
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$CatalogSyncResultImplCopyWith<_$CatalogSyncResultImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

CatalogFacets _$CatalogFacetsFromJson(Map<String, dynamic> json) {
  return _CatalogFacets.fromJson(json);
}

/// @nodoc
mixin _$CatalogFacets {
  List<String> get materials => throw _privateConstructorUsedError;
  List<String> get manufacturers => throw _privateConstructorUsedError;
  List<double> get diameters => throw _privateConstructorUsedError;
  List<String> get colors => throw _privateConstructorUsedError;
  double? get densityMin => throw _privateConstructorUsedError;
  double? get densityMax => throw _privateConstructorUsedError;

  /// Serializes this CatalogFacets to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of CatalogFacets
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $CatalogFacetsCopyWith<CatalogFacets> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $CatalogFacetsCopyWith<$Res> {
  factory $CatalogFacetsCopyWith(
    CatalogFacets value,
    $Res Function(CatalogFacets) then,
  ) = _$CatalogFacetsCopyWithImpl<$Res, CatalogFacets>;
  @useResult
  $Res call({
    List<String> materials,
    List<String> manufacturers,
    List<double> diameters,
    List<String> colors,
    double? densityMin,
    double? densityMax,
  });
}

/// @nodoc
class _$CatalogFacetsCopyWithImpl<$Res, $Val extends CatalogFacets>
    implements $CatalogFacetsCopyWith<$Res> {
  _$CatalogFacetsCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of CatalogFacets
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? materials = null,
    Object? manufacturers = null,
    Object? diameters = null,
    Object? colors = null,
    Object? densityMin = freezed,
    Object? densityMax = freezed,
  }) {
    return _then(
      _value.copyWith(
            materials: null == materials
                ? _value.materials
                : materials // ignore: cast_nullable_to_non_nullable
                      as List<String>,
            manufacturers: null == manufacturers
                ? _value.manufacturers
                : manufacturers // ignore: cast_nullable_to_non_nullable
                      as List<String>,
            diameters: null == diameters
                ? _value.diameters
                : diameters // ignore: cast_nullable_to_non_nullable
                      as List<double>,
            colors: null == colors
                ? _value.colors
                : colors // ignore: cast_nullable_to_non_nullable
                      as List<String>,
            densityMin: freezed == densityMin
                ? _value.densityMin
                : densityMin // ignore: cast_nullable_to_non_nullable
                      as double?,
            densityMax: freezed == densityMax
                ? _value.densityMax
                : densityMax // ignore: cast_nullable_to_non_nullable
                      as double?,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$CatalogFacetsImplCopyWith<$Res>
    implements $CatalogFacetsCopyWith<$Res> {
  factory _$$CatalogFacetsImplCopyWith(
    _$CatalogFacetsImpl value,
    $Res Function(_$CatalogFacetsImpl) then,
  ) = __$$CatalogFacetsImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    List<String> materials,
    List<String> manufacturers,
    List<double> diameters,
    List<String> colors,
    double? densityMin,
    double? densityMax,
  });
}

/// @nodoc
class __$$CatalogFacetsImplCopyWithImpl<$Res>
    extends _$CatalogFacetsCopyWithImpl<$Res, _$CatalogFacetsImpl>
    implements _$$CatalogFacetsImplCopyWith<$Res> {
  __$$CatalogFacetsImplCopyWithImpl(
    _$CatalogFacetsImpl _value,
    $Res Function(_$CatalogFacetsImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of CatalogFacets
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? materials = null,
    Object? manufacturers = null,
    Object? diameters = null,
    Object? colors = null,
    Object? densityMin = freezed,
    Object? densityMax = freezed,
  }) {
    return _then(
      _$CatalogFacetsImpl(
        materials: null == materials
            ? _value._materials
            : materials // ignore: cast_nullable_to_non_nullable
                  as List<String>,
        manufacturers: null == manufacturers
            ? _value._manufacturers
            : manufacturers // ignore: cast_nullable_to_non_nullable
                  as List<String>,
        diameters: null == diameters
            ? _value._diameters
            : diameters // ignore: cast_nullable_to_non_nullable
                  as List<double>,
        colors: null == colors
            ? _value._colors
            : colors // ignore: cast_nullable_to_non_nullable
                  as List<String>,
        densityMin: freezed == densityMin
            ? _value.densityMin
            : densityMin // ignore: cast_nullable_to_non_nullable
                  as double?,
        densityMax: freezed == densityMax
            ? _value.densityMax
            : densityMax // ignore: cast_nullable_to_non_nullable
                  as double?,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$CatalogFacetsImpl implements _CatalogFacets {
  const _$CatalogFacetsImpl({
    final List<String> materials = const <String>[],
    final List<String> manufacturers = const <String>[],
    final List<double> diameters = const <double>[],
    final List<String> colors = const <String>[],
    this.densityMin,
    this.densityMax,
  }) : _materials = materials,
       _manufacturers = manufacturers,
       _diameters = diameters,
       _colors = colors;

  factory _$CatalogFacetsImpl.fromJson(Map<String, dynamic> json) =>
      _$$CatalogFacetsImplFromJson(json);

  final List<String> _materials;
  @override
  @JsonKey()
  List<String> get materials {
    if (_materials is EqualUnmodifiableListView) return _materials;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_materials);
  }

  final List<String> _manufacturers;
  @override
  @JsonKey()
  List<String> get manufacturers {
    if (_manufacturers is EqualUnmodifiableListView) return _manufacturers;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_manufacturers);
  }

  final List<double> _diameters;
  @override
  @JsonKey()
  List<double> get diameters {
    if (_diameters is EqualUnmodifiableListView) return _diameters;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_diameters);
  }

  final List<String> _colors;
  @override
  @JsonKey()
  List<String> get colors {
    if (_colors is EqualUnmodifiableListView) return _colors;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_colors);
  }

  @override
  final double? densityMin;
  @override
  final double? densityMax;

  @override
  String toString() {
    return 'CatalogFacets(materials: $materials, manufacturers: $manufacturers, diameters: $diameters, colors: $colors, densityMin: $densityMin, densityMax: $densityMax)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$CatalogFacetsImpl &&
            const DeepCollectionEquality().equals(
              other._materials,
              _materials,
            ) &&
            const DeepCollectionEquality().equals(
              other._manufacturers,
              _manufacturers,
            ) &&
            const DeepCollectionEquality().equals(
              other._diameters,
              _diameters,
            ) &&
            const DeepCollectionEquality().equals(other._colors, _colors) &&
            (identical(other.densityMin, densityMin) ||
                other.densityMin == densityMin) &&
            (identical(other.densityMax, densityMax) ||
                other.densityMax == densityMax));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    const DeepCollectionEquality().hash(_materials),
    const DeepCollectionEquality().hash(_manufacturers),
    const DeepCollectionEquality().hash(_diameters),
    const DeepCollectionEquality().hash(_colors),
    densityMin,
    densityMax,
  );

  /// Create a copy of CatalogFacets
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$CatalogFacetsImplCopyWith<_$CatalogFacetsImpl> get copyWith =>
      __$$CatalogFacetsImplCopyWithImpl<_$CatalogFacetsImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$CatalogFacetsImplToJson(this);
  }
}

abstract class _CatalogFacets implements CatalogFacets {
  const factory _CatalogFacets({
    final List<String> materials,
    final List<String> manufacturers,
    final List<double> diameters,
    final List<String> colors,
    final double? densityMin,
    final double? densityMax,
  }) = _$CatalogFacetsImpl;

  factory _CatalogFacets.fromJson(Map<String, dynamic> json) =
      _$CatalogFacetsImpl.fromJson;

  @override
  List<String> get materials;
  @override
  List<String> get manufacturers;
  @override
  List<double> get diameters;
  @override
  List<String> get colors;
  @override
  double? get densityMin;
  @override
  double? get densityMax;

  /// Create a copy of CatalogFacets
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$CatalogFacetsImplCopyWith<_$CatalogFacetsImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

CatalogSource _$CatalogSourceFromJson(Map<String, dynamic> json) {
  return _CatalogSource.fromJson(json);
}

/// @nodoc
mixin _$CatalogSource {
  String get id => throw _privateConstructorUsedError;
  String get name => throw _privateConstructorUsedError;
  CatalogSourceKind get kind => throw _privateConstructorUsedError;
  String get url => throw _privateConstructorUsedError;
  String? get branch => throw _privateConstructorUsedError;
  String? get path => throw _privateConstructorUsedError;
  bool get enabled => throw _privateConstructorUsedError;
  @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
  DateTime? get fetchedAt => throw _privateConstructorUsedError;
  String? get lastError => throw _privateConstructorUsedError;
  @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
  DateTime? get createdAt => throw _privateConstructorUsedError;
  @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
  DateTime? get updatedAt => throw _privateConstructorUsedError;

  /// Serializes this CatalogSource to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of CatalogSource
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $CatalogSourceCopyWith<CatalogSource> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $CatalogSourceCopyWith<$Res> {
  factory $CatalogSourceCopyWith(
    CatalogSource value,
    $Res Function(CatalogSource) then,
  ) = _$CatalogSourceCopyWithImpl<$Res, CatalogSource>;
  @useResult
  $Res call({
    String id,
    String name,
    CatalogSourceKind kind,
    String url,
    String? branch,
    String? path,
    bool enabled,
    @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
    DateTime? fetchedAt,
    String? lastError,
    @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
    DateTime? createdAt,
    @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
    DateTime? updatedAt,
  });
}

/// @nodoc
class _$CatalogSourceCopyWithImpl<$Res, $Val extends CatalogSource>
    implements $CatalogSourceCopyWith<$Res> {
  _$CatalogSourceCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of CatalogSource
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? name = null,
    Object? kind = null,
    Object? url = null,
    Object? branch = freezed,
    Object? path = freezed,
    Object? enabled = null,
    Object? fetchedAt = freezed,
    Object? lastError = freezed,
    Object? createdAt = freezed,
    Object? updatedAt = freezed,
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
            kind: null == kind
                ? _value.kind
                : kind // ignore: cast_nullable_to_non_nullable
                      as CatalogSourceKind,
            url: null == url
                ? _value.url
                : url // ignore: cast_nullable_to_non_nullable
                      as String,
            branch: freezed == branch
                ? _value.branch
                : branch // ignore: cast_nullable_to_non_nullable
                      as String?,
            path: freezed == path
                ? _value.path
                : path // ignore: cast_nullable_to_non_nullable
                      as String?,
            enabled: null == enabled
                ? _value.enabled
                : enabled // ignore: cast_nullable_to_non_nullable
                      as bool,
            fetchedAt: freezed == fetchedAt
                ? _value.fetchedAt
                : fetchedAt // ignore: cast_nullable_to_non_nullable
                      as DateTime?,
            lastError: freezed == lastError
                ? _value.lastError
                : lastError // ignore: cast_nullable_to_non_nullable
                      as String?,
            createdAt: freezed == createdAt
                ? _value.createdAt
                : createdAt // ignore: cast_nullable_to_non_nullable
                      as DateTime?,
            updatedAt: freezed == updatedAt
                ? _value.updatedAt
                : updatedAt // ignore: cast_nullable_to_non_nullable
                      as DateTime?,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$CatalogSourceImplCopyWith<$Res>
    implements $CatalogSourceCopyWith<$Res> {
  factory _$$CatalogSourceImplCopyWith(
    _$CatalogSourceImpl value,
    $Res Function(_$CatalogSourceImpl) then,
  ) = __$$CatalogSourceImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    String id,
    String name,
    CatalogSourceKind kind,
    String url,
    String? branch,
    String? path,
    bool enabled,
    @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
    DateTime? fetchedAt,
    String? lastError,
    @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
    DateTime? createdAt,
    @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
    DateTime? updatedAt,
  });
}

/// @nodoc
class __$$CatalogSourceImplCopyWithImpl<$Res>
    extends _$CatalogSourceCopyWithImpl<$Res, _$CatalogSourceImpl>
    implements _$$CatalogSourceImplCopyWith<$Res> {
  __$$CatalogSourceImplCopyWithImpl(
    _$CatalogSourceImpl _value,
    $Res Function(_$CatalogSourceImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of CatalogSource
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? name = null,
    Object? kind = null,
    Object? url = null,
    Object? branch = freezed,
    Object? path = freezed,
    Object? enabled = null,
    Object? fetchedAt = freezed,
    Object? lastError = freezed,
    Object? createdAt = freezed,
    Object? updatedAt = freezed,
  }) {
    return _then(
      _$CatalogSourceImpl(
        id: null == id
            ? _value.id
            : id // ignore: cast_nullable_to_non_nullable
                  as String,
        name: null == name
            ? _value.name
            : name // ignore: cast_nullable_to_non_nullable
                  as String,
        kind: null == kind
            ? _value.kind
            : kind // ignore: cast_nullable_to_non_nullable
                  as CatalogSourceKind,
        url: null == url
            ? _value.url
            : url // ignore: cast_nullable_to_non_nullable
                  as String,
        branch: freezed == branch
            ? _value.branch
            : branch // ignore: cast_nullable_to_non_nullable
                  as String?,
        path: freezed == path
            ? _value.path
            : path // ignore: cast_nullable_to_non_nullable
                  as String?,
        enabled: null == enabled
            ? _value.enabled
            : enabled // ignore: cast_nullable_to_non_nullable
                  as bool,
        fetchedAt: freezed == fetchedAt
            ? _value.fetchedAt
            : fetchedAt // ignore: cast_nullable_to_non_nullable
                  as DateTime?,
        lastError: freezed == lastError
            ? _value.lastError
            : lastError // ignore: cast_nullable_to_non_nullable
                  as String?,
        createdAt: freezed == createdAt
            ? _value.createdAt
            : createdAt // ignore: cast_nullable_to_non_nullable
                  as DateTime?,
        updatedAt: freezed == updatedAt
            ? _value.updatedAt
            : updatedAt // ignore: cast_nullable_to_non_nullable
                  as DateTime?,
      ),
    );
  }
}

/// @nodoc

@JsonSerializable(explicitToJson: true)
class _$CatalogSourceImpl implements _CatalogSource {
  const _$CatalogSourceImpl({
    required this.id,
    required this.name,
    required this.kind,
    required this.url,
    this.branch,
    this.path,
    this.enabled = true,
    @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
    this.fetchedAt,
    this.lastError,
    @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
    this.createdAt,
    @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
    this.updatedAt,
  });

  factory _$CatalogSourceImpl.fromJson(Map<String, dynamic> json) =>
      _$$CatalogSourceImplFromJson(json);

  @override
  final String id;
  @override
  final String name;
  @override
  final CatalogSourceKind kind;
  @override
  final String url;
  @override
  final String? branch;
  @override
  final String? path;
  @override
  @JsonKey()
  final bool enabled;
  @override
  @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
  final DateTime? fetchedAt;
  @override
  final String? lastError;
  @override
  @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
  final DateTime? createdAt;
  @override
  @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
  final DateTime? updatedAt;

  @override
  String toString() {
    return 'CatalogSource(id: $id, name: $name, kind: $kind, url: $url, branch: $branch, path: $path, enabled: $enabled, fetchedAt: $fetchedAt, lastError: $lastError, createdAt: $createdAt, updatedAt: $updatedAt)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$CatalogSourceImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.kind, kind) || other.kind == kind) &&
            (identical(other.url, url) || other.url == url) &&
            (identical(other.branch, branch) || other.branch == branch) &&
            (identical(other.path, path) || other.path == path) &&
            (identical(other.enabled, enabled) || other.enabled == enabled) &&
            (identical(other.fetchedAt, fetchedAt) ||
                other.fetchedAt == fetchedAt) &&
            (identical(other.lastError, lastError) ||
                other.lastError == lastError) &&
            (identical(other.createdAt, createdAt) ||
                other.createdAt == createdAt) &&
            (identical(other.updatedAt, updatedAt) ||
                other.updatedAt == updatedAt));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    id,
    name,
    kind,
    url,
    branch,
    path,
    enabled,
    fetchedAt,
    lastError,
    createdAt,
    updatedAt,
  );

  /// Create a copy of CatalogSource
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$CatalogSourceImplCopyWith<_$CatalogSourceImpl> get copyWith =>
      __$$CatalogSourceImplCopyWithImpl<_$CatalogSourceImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$CatalogSourceImplToJson(this);
  }
}

abstract class _CatalogSource implements CatalogSource {
  const factory _CatalogSource({
    required final String id,
    required final String name,
    required final CatalogSourceKind kind,
    required final String url,
    final String? branch,
    final String? path,
    final bool enabled,
    @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
    final DateTime? fetchedAt,
    final String? lastError,
    @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
    final DateTime? createdAt,
    @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
    final DateTime? updatedAt,
  }) = _$CatalogSourceImpl;

  factory _CatalogSource.fromJson(Map<String, dynamic> json) =
      _$CatalogSourceImpl.fromJson;

  @override
  String get id;
  @override
  String get name;
  @override
  CatalogSourceKind get kind;
  @override
  String get url;
  @override
  String? get branch;
  @override
  String? get path;
  @override
  bool get enabled;
  @override
  @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
  DateTime? get fetchedAt;
  @override
  String? get lastError;
  @override
  @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
  DateTime? get createdAt;
  @override
  @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
  DateTime? get updatedAt;

  /// Create a copy of CatalogSource
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$CatalogSourceImplCopyWith<_$CatalogSourceImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

CatalogSourceCreate _$CatalogSourceCreateFromJson(Map<String, dynamic> json) {
  return _CatalogSourceCreate.fromJson(json);
}

/// @nodoc
mixin _$CatalogSourceCreate {
  String get name => throw _privateConstructorUsedError;
  CatalogSourceKind get kind => throw _privateConstructorUsedError;
  String get url => throw _privateConstructorUsedError;
  String? get branch => throw _privateConstructorUsedError;
  String? get path => throw _privateConstructorUsedError;

  /// Serializes this CatalogSourceCreate to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of CatalogSourceCreate
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $CatalogSourceCreateCopyWith<CatalogSourceCreate> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $CatalogSourceCreateCopyWith<$Res> {
  factory $CatalogSourceCreateCopyWith(
    CatalogSourceCreate value,
    $Res Function(CatalogSourceCreate) then,
  ) = _$CatalogSourceCreateCopyWithImpl<$Res, CatalogSourceCreate>;
  @useResult
  $Res call({
    String name,
    CatalogSourceKind kind,
    String url,
    String? branch,
    String? path,
  });
}

/// @nodoc
class _$CatalogSourceCreateCopyWithImpl<$Res, $Val extends CatalogSourceCreate>
    implements $CatalogSourceCreateCopyWith<$Res> {
  _$CatalogSourceCreateCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of CatalogSourceCreate
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? name = null,
    Object? kind = null,
    Object? url = null,
    Object? branch = freezed,
    Object? path = freezed,
  }) {
    return _then(
      _value.copyWith(
            name: null == name
                ? _value.name
                : name // ignore: cast_nullable_to_non_nullable
                      as String,
            kind: null == kind
                ? _value.kind
                : kind // ignore: cast_nullable_to_non_nullable
                      as CatalogSourceKind,
            url: null == url
                ? _value.url
                : url // ignore: cast_nullable_to_non_nullable
                      as String,
            branch: freezed == branch
                ? _value.branch
                : branch // ignore: cast_nullable_to_non_nullable
                      as String?,
            path: freezed == path
                ? _value.path
                : path // ignore: cast_nullable_to_non_nullable
                      as String?,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$CatalogSourceCreateImplCopyWith<$Res>
    implements $CatalogSourceCreateCopyWith<$Res> {
  factory _$$CatalogSourceCreateImplCopyWith(
    _$CatalogSourceCreateImpl value,
    $Res Function(_$CatalogSourceCreateImpl) then,
  ) = __$$CatalogSourceCreateImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    String name,
    CatalogSourceKind kind,
    String url,
    String? branch,
    String? path,
  });
}

/// @nodoc
class __$$CatalogSourceCreateImplCopyWithImpl<$Res>
    extends _$CatalogSourceCreateCopyWithImpl<$Res, _$CatalogSourceCreateImpl>
    implements _$$CatalogSourceCreateImplCopyWith<$Res> {
  __$$CatalogSourceCreateImplCopyWithImpl(
    _$CatalogSourceCreateImpl _value,
    $Res Function(_$CatalogSourceCreateImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of CatalogSourceCreate
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? name = null,
    Object? kind = null,
    Object? url = null,
    Object? branch = freezed,
    Object? path = freezed,
  }) {
    return _then(
      _$CatalogSourceCreateImpl(
        name: null == name
            ? _value.name
            : name // ignore: cast_nullable_to_non_nullable
                  as String,
        kind: null == kind
            ? _value.kind
            : kind // ignore: cast_nullable_to_non_nullable
                  as CatalogSourceKind,
        url: null == url
            ? _value.url
            : url // ignore: cast_nullable_to_non_nullable
                  as String,
        branch: freezed == branch
            ? _value.branch
            : branch // ignore: cast_nullable_to_non_nullable
                  as String?,
        path: freezed == path
            ? _value.path
            : path // ignore: cast_nullable_to_non_nullable
                  as String?,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$CatalogSourceCreateImpl implements _CatalogSourceCreate {
  const _$CatalogSourceCreateImpl({
    required this.name,
    required this.kind,
    required this.url,
    this.branch,
    this.path,
  });

  factory _$CatalogSourceCreateImpl.fromJson(Map<String, dynamic> json) =>
      _$$CatalogSourceCreateImplFromJson(json);

  @override
  final String name;
  @override
  final CatalogSourceKind kind;
  @override
  final String url;
  @override
  final String? branch;
  @override
  final String? path;

  @override
  String toString() {
    return 'CatalogSourceCreate(name: $name, kind: $kind, url: $url, branch: $branch, path: $path)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$CatalogSourceCreateImpl &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.kind, kind) || other.kind == kind) &&
            (identical(other.url, url) || other.url == url) &&
            (identical(other.branch, branch) || other.branch == branch) &&
            (identical(other.path, path) || other.path == path));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, name, kind, url, branch, path);

  /// Create a copy of CatalogSourceCreate
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$CatalogSourceCreateImplCopyWith<_$CatalogSourceCreateImpl> get copyWith =>
      __$$CatalogSourceCreateImplCopyWithImpl<_$CatalogSourceCreateImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$CatalogSourceCreateImplToJson(this);
  }
}

abstract class _CatalogSourceCreate implements CatalogSourceCreate {
  const factory _CatalogSourceCreate({
    required final String name,
    required final CatalogSourceKind kind,
    required final String url,
    final String? branch,
    final String? path,
  }) = _$CatalogSourceCreateImpl;

  factory _CatalogSourceCreate.fromJson(Map<String, dynamic> json) =
      _$CatalogSourceCreateImpl.fromJson;

  @override
  String get name;
  @override
  CatalogSourceKind get kind;
  @override
  String get url;
  @override
  String? get branch;
  @override
  String? get path;

  /// Create a copy of CatalogSourceCreate
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$CatalogSourceCreateImplCopyWith<_$CatalogSourceCreateImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

CatalogSourceUpdate _$CatalogSourceUpdateFromJson(Map<String, dynamic> json) {
  return _CatalogSourceUpdate.fromJson(json);
}

/// @nodoc
mixin _$CatalogSourceUpdate {
  String? get name => throw _privateConstructorUsedError;
  String? get url => throw _privateConstructorUsedError;
  String? get branch => throw _privateConstructorUsedError;
  String? get path => throw _privateConstructorUsedError;
  bool? get enabled => throw _privateConstructorUsedError;

  /// Serializes this CatalogSourceUpdate to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of CatalogSourceUpdate
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $CatalogSourceUpdateCopyWith<CatalogSourceUpdate> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $CatalogSourceUpdateCopyWith<$Res> {
  factory $CatalogSourceUpdateCopyWith(
    CatalogSourceUpdate value,
    $Res Function(CatalogSourceUpdate) then,
  ) = _$CatalogSourceUpdateCopyWithImpl<$Res, CatalogSourceUpdate>;
  @useResult
  $Res call({
    String? name,
    String? url,
    String? branch,
    String? path,
    bool? enabled,
  });
}

/// @nodoc
class _$CatalogSourceUpdateCopyWithImpl<$Res, $Val extends CatalogSourceUpdate>
    implements $CatalogSourceUpdateCopyWith<$Res> {
  _$CatalogSourceUpdateCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of CatalogSourceUpdate
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? name = freezed,
    Object? url = freezed,
    Object? branch = freezed,
    Object? path = freezed,
    Object? enabled = freezed,
  }) {
    return _then(
      _value.copyWith(
            name: freezed == name
                ? _value.name
                : name // ignore: cast_nullable_to_non_nullable
                      as String?,
            url: freezed == url
                ? _value.url
                : url // ignore: cast_nullable_to_non_nullable
                      as String?,
            branch: freezed == branch
                ? _value.branch
                : branch // ignore: cast_nullable_to_non_nullable
                      as String?,
            path: freezed == path
                ? _value.path
                : path // ignore: cast_nullable_to_non_nullable
                      as String?,
            enabled: freezed == enabled
                ? _value.enabled
                : enabled // ignore: cast_nullable_to_non_nullable
                      as bool?,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$CatalogSourceUpdateImplCopyWith<$Res>
    implements $CatalogSourceUpdateCopyWith<$Res> {
  factory _$$CatalogSourceUpdateImplCopyWith(
    _$CatalogSourceUpdateImpl value,
    $Res Function(_$CatalogSourceUpdateImpl) then,
  ) = __$$CatalogSourceUpdateImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    String? name,
    String? url,
    String? branch,
    String? path,
    bool? enabled,
  });
}

/// @nodoc
class __$$CatalogSourceUpdateImplCopyWithImpl<$Res>
    extends _$CatalogSourceUpdateCopyWithImpl<$Res, _$CatalogSourceUpdateImpl>
    implements _$$CatalogSourceUpdateImplCopyWith<$Res> {
  __$$CatalogSourceUpdateImplCopyWithImpl(
    _$CatalogSourceUpdateImpl _value,
    $Res Function(_$CatalogSourceUpdateImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of CatalogSourceUpdate
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? name = freezed,
    Object? url = freezed,
    Object? branch = freezed,
    Object? path = freezed,
    Object? enabled = freezed,
  }) {
    return _then(
      _$CatalogSourceUpdateImpl(
        name: freezed == name
            ? _value.name
            : name // ignore: cast_nullable_to_non_nullable
                  as String?,
        url: freezed == url
            ? _value.url
            : url // ignore: cast_nullable_to_non_nullable
                  as String?,
        branch: freezed == branch
            ? _value.branch
            : branch // ignore: cast_nullable_to_non_nullable
                  as String?,
        path: freezed == path
            ? _value.path
            : path // ignore: cast_nullable_to_non_nullable
                  as String?,
        enabled: freezed == enabled
            ? _value.enabled
            : enabled // ignore: cast_nullable_to_non_nullable
                  as bool?,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$CatalogSourceUpdateImpl implements _CatalogSourceUpdate {
  const _$CatalogSourceUpdateImpl({
    this.name,
    this.url,
    this.branch,
    this.path,
    this.enabled,
  });

  factory _$CatalogSourceUpdateImpl.fromJson(Map<String, dynamic> json) =>
      _$$CatalogSourceUpdateImplFromJson(json);

  @override
  final String? name;
  @override
  final String? url;
  @override
  final String? branch;
  @override
  final String? path;
  @override
  final bool? enabled;

  @override
  String toString() {
    return 'CatalogSourceUpdate(name: $name, url: $url, branch: $branch, path: $path, enabled: $enabled)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$CatalogSourceUpdateImpl &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.url, url) || other.url == url) &&
            (identical(other.branch, branch) || other.branch == branch) &&
            (identical(other.path, path) || other.path == path) &&
            (identical(other.enabled, enabled) || other.enabled == enabled));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode =>
      Object.hash(runtimeType, name, url, branch, path, enabled);

  /// Create a copy of CatalogSourceUpdate
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$CatalogSourceUpdateImplCopyWith<_$CatalogSourceUpdateImpl> get copyWith =>
      __$$CatalogSourceUpdateImplCopyWithImpl<_$CatalogSourceUpdateImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$CatalogSourceUpdateImplToJson(this);
  }
}

abstract class _CatalogSourceUpdate implements CatalogSourceUpdate {
  const factory _CatalogSourceUpdate({
    final String? name,
    final String? url,
    final String? branch,
    final String? path,
    final bool? enabled,
  }) = _$CatalogSourceUpdateImpl;

  factory _CatalogSourceUpdate.fromJson(Map<String, dynamic> json) =
      _$CatalogSourceUpdateImpl.fromJson;

  @override
  String? get name;
  @override
  String? get url;
  @override
  String? get branch;
  @override
  String? get path;
  @override
  bool? get enabled;

  /// Create a copy of CatalogSourceUpdate
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$CatalogSourceUpdateImplCopyWith<_$CatalogSourceUpdateImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

ExistingFilamentSummary _$ExistingFilamentSummaryFromJson(
  Map<String, dynamic> json,
) {
  return _ExistingFilamentSummary.fromJson(json);
}

/// @nodoc
mixin _$ExistingFilamentSummary {
  String get id => throw _privateConstructorUsedError;
  String get name => throw _privateConstructorUsedError;
  String get material => throw _privateConstructorUsedError;
  double get density => throw _privateConstructorUsedError;
  double? get diameter => throw _privateConstructorUsedError;
  List<String> get colors => throw _privateConstructorUsedError;
  String get colorName => throw _privateConstructorUsedError;
  double? get netWeight => throw _privateConstructorUsedError;
  double? get spoolWeight => throw _privateConstructorUsedError;
  Finish? get finish => throw _privateConstructorUsedError;
  int? get printTempMin => throw _privateConstructorUsedError;
  int? get printTempMax => throw _privateConstructorUsedError;

  /// Serializes this ExistingFilamentSummary to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of ExistingFilamentSummary
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $ExistingFilamentSummaryCopyWith<ExistingFilamentSummary> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $ExistingFilamentSummaryCopyWith<$Res> {
  factory $ExistingFilamentSummaryCopyWith(
    ExistingFilamentSummary value,
    $Res Function(ExistingFilamentSummary) then,
  ) = _$ExistingFilamentSummaryCopyWithImpl<$Res, ExistingFilamentSummary>;
  @useResult
  $Res call({
    String id,
    String name,
    String material,
    double density,
    double? diameter,
    List<String> colors,
    String colorName,
    double? netWeight,
    double? spoolWeight,
    Finish? finish,
    int? printTempMin,
    int? printTempMax,
  });
}

/// @nodoc
class _$ExistingFilamentSummaryCopyWithImpl<
  $Res,
  $Val extends ExistingFilamentSummary
>
    implements $ExistingFilamentSummaryCopyWith<$Res> {
  _$ExistingFilamentSummaryCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of ExistingFilamentSummary
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? name = null,
    Object? material = null,
    Object? density = null,
    Object? diameter = freezed,
    Object? colors = null,
    Object? colorName = null,
    Object? netWeight = freezed,
    Object? spoolWeight = freezed,
    Object? finish = freezed,
    Object? printTempMin = freezed,
    Object? printTempMax = freezed,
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
            material: null == material
                ? _value.material
                : material // ignore: cast_nullable_to_non_nullable
                      as String,
            density: null == density
                ? _value.density
                : density // ignore: cast_nullable_to_non_nullable
                      as double,
            diameter: freezed == diameter
                ? _value.diameter
                : diameter // ignore: cast_nullable_to_non_nullable
                      as double?,
            colors: null == colors
                ? _value.colors
                : colors // ignore: cast_nullable_to_non_nullable
                      as List<String>,
            colorName: null == colorName
                ? _value.colorName
                : colorName // ignore: cast_nullable_to_non_nullable
                      as String,
            netWeight: freezed == netWeight
                ? _value.netWeight
                : netWeight // ignore: cast_nullable_to_non_nullable
                      as double?,
            spoolWeight: freezed == spoolWeight
                ? _value.spoolWeight
                : spoolWeight // ignore: cast_nullable_to_non_nullable
                      as double?,
            finish: freezed == finish
                ? _value.finish
                : finish // ignore: cast_nullable_to_non_nullable
                      as Finish?,
            printTempMin: freezed == printTempMin
                ? _value.printTempMin
                : printTempMin // ignore: cast_nullable_to_non_nullable
                      as int?,
            printTempMax: freezed == printTempMax
                ? _value.printTempMax
                : printTempMax // ignore: cast_nullable_to_non_nullable
                      as int?,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$ExistingFilamentSummaryImplCopyWith<$Res>
    implements $ExistingFilamentSummaryCopyWith<$Res> {
  factory _$$ExistingFilamentSummaryImplCopyWith(
    _$ExistingFilamentSummaryImpl value,
    $Res Function(_$ExistingFilamentSummaryImpl) then,
  ) = __$$ExistingFilamentSummaryImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    String id,
    String name,
    String material,
    double density,
    double? diameter,
    List<String> colors,
    String colorName,
    double? netWeight,
    double? spoolWeight,
    Finish? finish,
    int? printTempMin,
    int? printTempMax,
  });
}

/// @nodoc
class __$$ExistingFilamentSummaryImplCopyWithImpl<$Res>
    extends
        _$ExistingFilamentSummaryCopyWithImpl<
          $Res,
          _$ExistingFilamentSummaryImpl
        >
    implements _$$ExistingFilamentSummaryImplCopyWith<$Res> {
  __$$ExistingFilamentSummaryImplCopyWithImpl(
    _$ExistingFilamentSummaryImpl _value,
    $Res Function(_$ExistingFilamentSummaryImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of ExistingFilamentSummary
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? name = null,
    Object? material = null,
    Object? density = null,
    Object? diameter = freezed,
    Object? colors = null,
    Object? colorName = null,
    Object? netWeight = freezed,
    Object? spoolWeight = freezed,
    Object? finish = freezed,
    Object? printTempMin = freezed,
    Object? printTempMax = freezed,
  }) {
    return _then(
      _$ExistingFilamentSummaryImpl(
        id: null == id
            ? _value.id
            : id // ignore: cast_nullable_to_non_nullable
                  as String,
        name: null == name
            ? _value.name
            : name // ignore: cast_nullable_to_non_nullable
                  as String,
        material: null == material
            ? _value.material
            : material // ignore: cast_nullable_to_non_nullable
                  as String,
        density: null == density
            ? _value.density
            : density // ignore: cast_nullable_to_non_nullable
                  as double,
        diameter: freezed == diameter
            ? _value.diameter
            : diameter // ignore: cast_nullable_to_non_nullable
                  as double?,
        colors: null == colors
            ? _value._colors
            : colors // ignore: cast_nullable_to_non_nullable
                  as List<String>,
        colorName: null == colorName
            ? _value.colorName
            : colorName // ignore: cast_nullable_to_non_nullable
                  as String,
        netWeight: freezed == netWeight
            ? _value.netWeight
            : netWeight // ignore: cast_nullable_to_non_nullable
                  as double?,
        spoolWeight: freezed == spoolWeight
            ? _value.spoolWeight
            : spoolWeight // ignore: cast_nullable_to_non_nullable
                  as double?,
        finish: freezed == finish
            ? _value.finish
            : finish // ignore: cast_nullable_to_non_nullable
                  as Finish?,
        printTempMin: freezed == printTempMin
            ? _value.printTempMin
            : printTempMin // ignore: cast_nullable_to_non_nullable
                  as int?,
        printTempMax: freezed == printTempMax
            ? _value.printTempMax
            : printTempMax // ignore: cast_nullable_to_non_nullable
                  as int?,
      ),
    );
  }
}

/// @nodoc

@JsonSerializable(explicitToJson: true)
class _$ExistingFilamentSummaryImpl implements _ExistingFilamentSummary {
  const _$ExistingFilamentSummaryImpl({
    required this.id,
    this.name = '',
    this.material = '',
    this.density = 0,
    this.diameter,
    final List<String> colors = const <String>[],
    this.colorName = '',
    this.netWeight,
    this.spoolWeight,
    this.finish,
    this.printTempMin,
    this.printTempMax,
  }) : _colors = colors;

  factory _$ExistingFilamentSummaryImpl.fromJson(Map<String, dynamic> json) =>
      _$$ExistingFilamentSummaryImplFromJson(json);

  @override
  final String id;
  @override
  @JsonKey()
  final String name;
  @override
  @JsonKey()
  final String material;
  @override
  @JsonKey()
  final double density;
  @override
  final double? diameter;
  final List<String> _colors;
  @override
  @JsonKey()
  List<String> get colors {
    if (_colors is EqualUnmodifiableListView) return _colors;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_colors);
  }

  @override
  @JsonKey()
  final String colorName;
  @override
  final double? netWeight;
  @override
  final double? spoolWeight;
  @override
  final Finish? finish;
  @override
  final int? printTempMin;
  @override
  final int? printTempMax;

  @override
  String toString() {
    return 'ExistingFilamentSummary(id: $id, name: $name, material: $material, density: $density, diameter: $diameter, colors: $colors, colorName: $colorName, netWeight: $netWeight, spoolWeight: $spoolWeight, finish: $finish, printTempMin: $printTempMin, printTempMax: $printTempMax)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ExistingFilamentSummaryImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.material, material) ||
                other.material == material) &&
            (identical(other.density, density) || other.density == density) &&
            (identical(other.diameter, diameter) ||
                other.diameter == diameter) &&
            const DeepCollectionEquality().equals(other._colors, _colors) &&
            (identical(other.colorName, colorName) ||
                other.colorName == colorName) &&
            (identical(other.netWeight, netWeight) ||
                other.netWeight == netWeight) &&
            (identical(other.spoolWeight, spoolWeight) ||
                other.spoolWeight == spoolWeight) &&
            (identical(other.finish, finish) || other.finish == finish) &&
            (identical(other.printTempMin, printTempMin) ||
                other.printTempMin == printTempMin) &&
            (identical(other.printTempMax, printTempMax) ||
                other.printTempMax == printTempMax));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    id,
    name,
    material,
    density,
    diameter,
    const DeepCollectionEquality().hash(_colors),
    colorName,
    netWeight,
    spoolWeight,
    finish,
    printTempMin,
    printTempMax,
  );

  /// Create a copy of ExistingFilamentSummary
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$ExistingFilamentSummaryImplCopyWith<_$ExistingFilamentSummaryImpl>
  get copyWith =>
      __$$ExistingFilamentSummaryImplCopyWithImpl<
        _$ExistingFilamentSummaryImpl
      >(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$ExistingFilamentSummaryImplToJson(this);
  }
}

abstract class _ExistingFilamentSummary implements ExistingFilamentSummary {
  const factory _ExistingFilamentSummary({
    required final String id,
    final String name,
    final String material,
    final double density,
    final double? diameter,
    final List<String> colors,
    final String colorName,
    final double? netWeight,
    final double? spoolWeight,
    final Finish? finish,
    final int? printTempMin,
    final int? printTempMax,
  }) = _$ExistingFilamentSummaryImpl;

  factory _ExistingFilamentSummary.fromJson(Map<String, dynamic> json) =
      _$ExistingFilamentSummaryImpl.fromJson;

  @override
  String get id;
  @override
  String get name;
  @override
  String get material;
  @override
  double get density;
  @override
  double? get diameter;
  @override
  List<String> get colors;
  @override
  String get colorName;
  @override
  double? get netWeight;
  @override
  double? get spoolWeight;
  @override
  Finish? get finish;
  @override
  int? get printTempMin;
  @override
  int? get printTempMax;

  /// Create a copy of ExistingFilamentSummary
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$ExistingFilamentSummaryImplCopyWith<_$ExistingFilamentSummaryImpl>
  get copyWith => throw _privateConstructorUsedError;
}

CatalogConflict _$CatalogConflictFromJson(Map<String, dynamic> json) {
  return _CatalogConflict.fromJson(json);
}

/// @nodoc
mixin _$CatalogConflict {
  String get externalId => throw _privateConstructorUsedError;
  ExistingFilamentSummary get existing => throw _privateConstructorUsedError;
  CatalogCandidate get candidate => throw _privateConstructorUsedError;

  /// Serializes this CatalogConflict to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of CatalogConflict
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $CatalogConflictCopyWith<CatalogConflict> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $CatalogConflictCopyWith<$Res> {
  factory $CatalogConflictCopyWith(
    CatalogConflict value,
    $Res Function(CatalogConflict) then,
  ) = _$CatalogConflictCopyWithImpl<$Res, CatalogConflict>;
  @useResult
  $Res call({
    String externalId,
    ExistingFilamentSummary existing,
    CatalogCandidate candidate,
  });

  $ExistingFilamentSummaryCopyWith<$Res> get existing;
  $CatalogCandidateCopyWith<$Res> get candidate;
}

/// @nodoc
class _$CatalogConflictCopyWithImpl<$Res, $Val extends CatalogConflict>
    implements $CatalogConflictCopyWith<$Res> {
  _$CatalogConflictCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of CatalogConflict
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? externalId = null,
    Object? existing = null,
    Object? candidate = null,
  }) {
    return _then(
      _value.copyWith(
            externalId: null == externalId
                ? _value.externalId
                : externalId // ignore: cast_nullable_to_non_nullable
                      as String,
            existing: null == existing
                ? _value.existing
                : existing // ignore: cast_nullable_to_non_nullable
                      as ExistingFilamentSummary,
            candidate: null == candidate
                ? _value.candidate
                : candidate // ignore: cast_nullable_to_non_nullable
                      as CatalogCandidate,
          )
          as $Val,
    );
  }

  /// Create a copy of CatalogConflict
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $ExistingFilamentSummaryCopyWith<$Res> get existing {
    return $ExistingFilamentSummaryCopyWith<$Res>(_value.existing, (value) {
      return _then(_value.copyWith(existing: value) as $Val);
    });
  }

  /// Create a copy of CatalogConflict
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $CatalogCandidateCopyWith<$Res> get candidate {
    return $CatalogCandidateCopyWith<$Res>(_value.candidate, (value) {
      return _then(_value.copyWith(candidate: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$CatalogConflictImplCopyWith<$Res>
    implements $CatalogConflictCopyWith<$Res> {
  factory _$$CatalogConflictImplCopyWith(
    _$CatalogConflictImpl value,
    $Res Function(_$CatalogConflictImpl) then,
  ) = __$$CatalogConflictImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    String externalId,
    ExistingFilamentSummary existing,
    CatalogCandidate candidate,
  });

  @override
  $ExistingFilamentSummaryCopyWith<$Res> get existing;
  @override
  $CatalogCandidateCopyWith<$Res> get candidate;
}

/// @nodoc
class __$$CatalogConflictImplCopyWithImpl<$Res>
    extends _$CatalogConflictCopyWithImpl<$Res, _$CatalogConflictImpl>
    implements _$$CatalogConflictImplCopyWith<$Res> {
  __$$CatalogConflictImplCopyWithImpl(
    _$CatalogConflictImpl _value,
    $Res Function(_$CatalogConflictImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of CatalogConflict
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? externalId = null,
    Object? existing = null,
    Object? candidate = null,
  }) {
    return _then(
      _$CatalogConflictImpl(
        externalId: null == externalId
            ? _value.externalId
            : externalId // ignore: cast_nullable_to_non_nullable
                  as String,
        existing: null == existing
            ? _value.existing
            : existing // ignore: cast_nullable_to_non_nullable
                  as ExistingFilamentSummary,
        candidate: null == candidate
            ? _value.candidate
            : candidate // ignore: cast_nullable_to_non_nullable
                  as CatalogCandidate,
      ),
    );
  }
}

/// @nodoc

@JsonSerializable(explicitToJson: true)
class _$CatalogConflictImpl implements _CatalogConflict {
  const _$CatalogConflictImpl({
    required this.externalId,
    required this.existing,
    required this.candidate,
  });

  factory _$CatalogConflictImpl.fromJson(Map<String, dynamic> json) =>
      _$$CatalogConflictImplFromJson(json);

  @override
  final String externalId;
  @override
  final ExistingFilamentSummary existing;
  @override
  final CatalogCandidate candidate;

  @override
  String toString() {
    return 'CatalogConflict(externalId: $externalId, existing: $existing, candidate: $candidate)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$CatalogConflictImpl &&
            (identical(other.externalId, externalId) ||
                other.externalId == externalId) &&
            (identical(other.existing, existing) ||
                other.existing == existing) &&
            (identical(other.candidate, candidate) ||
                other.candidate == candidate));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, externalId, existing, candidate);

  /// Create a copy of CatalogConflict
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$CatalogConflictImplCopyWith<_$CatalogConflictImpl> get copyWith =>
      __$$CatalogConflictImplCopyWithImpl<_$CatalogConflictImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$CatalogConflictImplToJson(this);
  }
}

abstract class _CatalogConflict implements CatalogConflict {
  const factory _CatalogConflict({
    required final String externalId,
    required final ExistingFilamentSummary existing,
    required final CatalogCandidate candidate,
  }) = _$CatalogConflictImpl;

  factory _CatalogConflict.fromJson(Map<String, dynamic> json) =
      _$CatalogConflictImpl.fromJson;

  @override
  String get externalId;
  @override
  ExistingFilamentSummary get existing;
  @override
  CatalogCandidate get candidate;

  /// Create a copy of CatalogConflict
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$CatalogConflictImplCopyWith<_$CatalogConflictImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

ConflictResolutionOut _$ConflictResolutionOutFromJson(
  Map<String, dynamic> json,
) {
  return _ConflictResolutionOut.fromJson(json);
}

/// @nodoc
mixin _$ConflictResolutionOut {
  String get externalId => throw _privateConstructorUsedError;
  CatalogCandidate get candidate => throw _privateConstructorUsedError;
  ConflictAction get action => throw _privateConstructorUsedError;
  String? get renameTo => throw _privateConstructorUsedError;
  Map<String, dynamic> get mergeFields => throw _privateConstructorUsedError;

  /// Serializes this ConflictResolutionOut to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of ConflictResolutionOut
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $ConflictResolutionOutCopyWith<ConflictResolutionOut> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $ConflictResolutionOutCopyWith<$Res> {
  factory $ConflictResolutionOutCopyWith(
    ConflictResolutionOut value,
    $Res Function(ConflictResolutionOut) then,
  ) = _$ConflictResolutionOutCopyWithImpl<$Res, ConflictResolutionOut>;
  @useResult
  $Res call({
    String externalId,
    CatalogCandidate candidate,
    ConflictAction action,
    String? renameTo,
    Map<String, dynamic> mergeFields,
  });

  $CatalogCandidateCopyWith<$Res> get candidate;
}

/// @nodoc
class _$ConflictResolutionOutCopyWithImpl<
  $Res,
  $Val extends ConflictResolutionOut
>
    implements $ConflictResolutionOutCopyWith<$Res> {
  _$ConflictResolutionOutCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of ConflictResolutionOut
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? externalId = null,
    Object? candidate = null,
    Object? action = null,
    Object? renameTo = freezed,
    Object? mergeFields = null,
  }) {
    return _then(
      _value.copyWith(
            externalId: null == externalId
                ? _value.externalId
                : externalId // ignore: cast_nullable_to_non_nullable
                      as String,
            candidate: null == candidate
                ? _value.candidate
                : candidate // ignore: cast_nullable_to_non_nullable
                      as CatalogCandidate,
            action: null == action
                ? _value.action
                : action // ignore: cast_nullable_to_non_nullable
                      as ConflictAction,
            renameTo: freezed == renameTo
                ? _value.renameTo
                : renameTo // ignore: cast_nullable_to_non_nullable
                      as String?,
            mergeFields: null == mergeFields
                ? _value.mergeFields
                : mergeFields // ignore: cast_nullable_to_non_nullable
                      as Map<String, dynamic>,
          )
          as $Val,
    );
  }

  /// Create a copy of ConflictResolutionOut
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $CatalogCandidateCopyWith<$Res> get candidate {
    return $CatalogCandidateCopyWith<$Res>(_value.candidate, (value) {
      return _then(_value.copyWith(candidate: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$ConflictResolutionOutImplCopyWith<$Res>
    implements $ConflictResolutionOutCopyWith<$Res> {
  factory _$$ConflictResolutionOutImplCopyWith(
    _$ConflictResolutionOutImpl value,
    $Res Function(_$ConflictResolutionOutImpl) then,
  ) = __$$ConflictResolutionOutImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    String externalId,
    CatalogCandidate candidate,
    ConflictAction action,
    String? renameTo,
    Map<String, dynamic> mergeFields,
  });

  @override
  $CatalogCandidateCopyWith<$Res> get candidate;
}

/// @nodoc
class __$$ConflictResolutionOutImplCopyWithImpl<$Res>
    extends
        _$ConflictResolutionOutCopyWithImpl<$Res, _$ConflictResolutionOutImpl>
    implements _$$ConflictResolutionOutImplCopyWith<$Res> {
  __$$ConflictResolutionOutImplCopyWithImpl(
    _$ConflictResolutionOutImpl _value,
    $Res Function(_$ConflictResolutionOutImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of ConflictResolutionOut
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? externalId = null,
    Object? candidate = null,
    Object? action = null,
    Object? renameTo = freezed,
    Object? mergeFields = null,
  }) {
    return _then(
      _$ConflictResolutionOutImpl(
        externalId: null == externalId
            ? _value.externalId
            : externalId // ignore: cast_nullable_to_non_nullable
                  as String,
        candidate: null == candidate
            ? _value.candidate
            : candidate // ignore: cast_nullable_to_non_nullable
                  as CatalogCandidate,
        action: null == action
            ? _value.action
            : action // ignore: cast_nullable_to_non_nullable
                  as ConflictAction,
        renameTo: freezed == renameTo
            ? _value.renameTo
            : renameTo // ignore: cast_nullable_to_non_nullable
                  as String?,
        mergeFields: null == mergeFields
            ? _value._mergeFields
            : mergeFields // ignore: cast_nullable_to_non_nullable
                  as Map<String, dynamic>,
      ),
    );
  }
}

/// @nodoc

@JsonSerializable(explicitToJson: true)
class _$ConflictResolutionOutImpl implements _ConflictResolutionOut {
  const _$ConflictResolutionOutImpl({
    required this.externalId,
    required this.candidate,
    required this.action,
    this.renameTo,
    final Map<String, dynamic> mergeFields = const <String, dynamic>{},
  }) : _mergeFields = mergeFields;

  factory _$ConflictResolutionOutImpl.fromJson(Map<String, dynamic> json) =>
      _$$ConflictResolutionOutImplFromJson(json);

  @override
  final String externalId;
  @override
  final CatalogCandidate candidate;
  @override
  final ConflictAction action;
  @override
  final String? renameTo;
  final Map<String, dynamic> _mergeFields;
  @override
  @JsonKey()
  Map<String, dynamic> get mergeFields {
    if (_mergeFields is EqualUnmodifiableMapView) return _mergeFields;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableMapView(_mergeFields);
  }

  @override
  String toString() {
    return 'ConflictResolutionOut(externalId: $externalId, candidate: $candidate, action: $action, renameTo: $renameTo, mergeFields: $mergeFields)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ConflictResolutionOutImpl &&
            (identical(other.externalId, externalId) ||
                other.externalId == externalId) &&
            (identical(other.candidate, candidate) ||
                other.candidate == candidate) &&
            (identical(other.action, action) || other.action == action) &&
            (identical(other.renameTo, renameTo) ||
                other.renameTo == renameTo) &&
            const DeepCollectionEquality().equals(
              other._mergeFields,
              _mergeFields,
            ));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    externalId,
    candidate,
    action,
    renameTo,
    const DeepCollectionEquality().hash(_mergeFields),
  );

  /// Create a copy of ConflictResolutionOut
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$ConflictResolutionOutImplCopyWith<_$ConflictResolutionOutImpl>
  get copyWith =>
      __$$ConflictResolutionOutImplCopyWithImpl<_$ConflictResolutionOutImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$ConflictResolutionOutImplToJson(this);
  }
}

abstract class _ConflictResolutionOut implements ConflictResolutionOut {
  const factory _ConflictResolutionOut({
    required final String externalId,
    required final CatalogCandidate candidate,
    required final ConflictAction action,
    final String? renameTo,
    final Map<String, dynamic> mergeFields,
  }) = _$ConflictResolutionOutImpl;

  factory _ConflictResolutionOut.fromJson(Map<String, dynamic> json) =
      _$ConflictResolutionOutImpl.fromJson;

  @override
  String get externalId;
  @override
  CatalogCandidate get candidate;
  @override
  ConflictAction get action;
  @override
  String? get renameTo;
  @override
  Map<String, dynamic> get mergeFields;

  /// Create a copy of ConflictResolutionOut
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$ConflictResolutionOutImplCopyWith<_$ConflictResolutionOutImpl>
  get copyWith => throw _privateConstructorUsedError;
}

ExternalFilament _$ExternalFilamentFromJson(Map<String, dynamic> json) {
  return _ExternalFilament.fromJson(json);
}

/// @nodoc
mixin _$ExternalFilament {
  String get id => throw _privateConstructorUsedError;

  /// Upstream SKU identifier (e.g. SpoolmanDB `3dxtech_asa_3dxmaxblack_*`).
  /// Distinct from [id], which is the catalog DB row UUID. The import
  /// endpoint at `/external/filaments/{externalId}/import` expects this
  /// SKU — passing [id] would target the wrong row. Nullable for legacy
  /// catalog rows that pre-date the upstream mirror.
  String? get externalId => throw _privateConstructorUsedError;
  String get name => throw _privateConstructorUsedError;
  String get manufacturer => throw _privateConstructorUsedError;
  String get material => throw _privateConstructorUsedError;
  double? get density => throw _privateConstructorUsedError;
  double? get diameter => throw _privateConstructorUsedError;
  List<String> get colors => throw _privateConstructorUsedError;
  String? get colorHex => throw _privateConstructorUsedError;
  @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
  DateTime? get fetchedAt => throw _privateConstructorUsedError;
  String? get sourceId => throw _privateConstructorUsedError;
  CatalogSourceKind? get sourceKind => throw _privateConstructorUsedError;

  /// Serializes this ExternalFilament to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of ExternalFilament
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $ExternalFilamentCopyWith<ExternalFilament> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $ExternalFilamentCopyWith<$Res> {
  factory $ExternalFilamentCopyWith(
    ExternalFilament value,
    $Res Function(ExternalFilament) then,
  ) = _$ExternalFilamentCopyWithImpl<$Res, ExternalFilament>;
  @useResult
  $Res call({
    String id,
    String? externalId,
    String name,
    String manufacturer,
    String material,
    double? density,
    double? diameter,
    List<String> colors,
    String? colorHex,
    @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
    DateTime? fetchedAt,
    String? sourceId,
    CatalogSourceKind? sourceKind,
  });
}

/// @nodoc
class _$ExternalFilamentCopyWithImpl<$Res, $Val extends ExternalFilament>
    implements $ExternalFilamentCopyWith<$Res> {
  _$ExternalFilamentCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of ExternalFilament
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? externalId = freezed,
    Object? name = null,
    Object? manufacturer = null,
    Object? material = null,
    Object? density = freezed,
    Object? diameter = freezed,
    Object? colors = null,
    Object? colorHex = freezed,
    Object? fetchedAt = freezed,
    Object? sourceId = freezed,
    Object? sourceKind = freezed,
  }) {
    return _then(
      _value.copyWith(
            id: null == id
                ? _value.id
                : id // ignore: cast_nullable_to_non_nullable
                      as String,
            externalId: freezed == externalId
                ? _value.externalId
                : externalId // ignore: cast_nullable_to_non_nullable
                      as String?,
            name: null == name
                ? _value.name
                : name // ignore: cast_nullable_to_non_nullable
                      as String,
            manufacturer: null == manufacturer
                ? _value.manufacturer
                : manufacturer // ignore: cast_nullable_to_non_nullable
                      as String,
            material: null == material
                ? _value.material
                : material // ignore: cast_nullable_to_non_nullable
                      as String,
            density: freezed == density
                ? _value.density
                : density // ignore: cast_nullable_to_non_nullable
                      as double?,
            diameter: freezed == diameter
                ? _value.diameter
                : diameter // ignore: cast_nullable_to_non_nullable
                      as double?,
            colors: null == colors
                ? _value.colors
                : colors // ignore: cast_nullable_to_non_nullable
                      as List<String>,
            colorHex: freezed == colorHex
                ? _value.colorHex
                : colorHex // ignore: cast_nullable_to_non_nullable
                      as String?,
            fetchedAt: freezed == fetchedAt
                ? _value.fetchedAt
                : fetchedAt // ignore: cast_nullable_to_non_nullable
                      as DateTime?,
            sourceId: freezed == sourceId
                ? _value.sourceId
                : sourceId // ignore: cast_nullable_to_non_nullable
                      as String?,
            sourceKind: freezed == sourceKind
                ? _value.sourceKind
                : sourceKind // ignore: cast_nullable_to_non_nullable
                      as CatalogSourceKind?,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$ExternalFilamentImplCopyWith<$Res>
    implements $ExternalFilamentCopyWith<$Res> {
  factory _$$ExternalFilamentImplCopyWith(
    _$ExternalFilamentImpl value,
    $Res Function(_$ExternalFilamentImpl) then,
  ) = __$$ExternalFilamentImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    String id,
    String? externalId,
    String name,
    String manufacturer,
    String material,
    double? density,
    double? diameter,
    List<String> colors,
    String? colorHex,
    @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
    DateTime? fetchedAt,
    String? sourceId,
    CatalogSourceKind? sourceKind,
  });
}

/// @nodoc
class __$$ExternalFilamentImplCopyWithImpl<$Res>
    extends _$ExternalFilamentCopyWithImpl<$Res, _$ExternalFilamentImpl>
    implements _$$ExternalFilamentImplCopyWith<$Res> {
  __$$ExternalFilamentImplCopyWithImpl(
    _$ExternalFilamentImpl _value,
    $Res Function(_$ExternalFilamentImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of ExternalFilament
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? externalId = freezed,
    Object? name = null,
    Object? manufacturer = null,
    Object? material = null,
    Object? density = freezed,
    Object? diameter = freezed,
    Object? colors = null,
    Object? colorHex = freezed,
    Object? fetchedAt = freezed,
    Object? sourceId = freezed,
    Object? sourceKind = freezed,
  }) {
    return _then(
      _$ExternalFilamentImpl(
        id: null == id
            ? _value.id
            : id // ignore: cast_nullable_to_non_nullable
                  as String,
        externalId: freezed == externalId
            ? _value.externalId
            : externalId // ignore: cast_nullable_to_non_nullable
                  as String?,
        name: null == name
            ? _value.name
            : name // ignore: cast_nullable_to_non_nullable
                  as String,
        manufacturer: null == manufacturer
            ? _value.manufacturer
            : manufacturer // ignore: cast_nullable_to_non_nullable
                  as String,
        material: null == material
            ? _value.material
            : material // ignore: cast_nullable_to_non_nullable
                  as String,
        density: freezed == density
            ? _value.density
            : density // ignore: cast_nullable_to_non_nullable
                  as double?,
        diameter: freezed == diameter
            ? _value.diameter
            : diameter // ignore: cast_nullable_to_non_nullable
                  as double?,
        colors: null == colors
            ? _value._colors
            : colors // ignore: cast_nullable_to_non_nullable
                  as List<String>,
        colorHex: freezed == colorHex
            ? _value.colorHex
            : colorHex // ignore: cast_nullable_to_non_nullable
                  as String?,
        fetchedAt: freezed == fetchedAt
            ? _value.fetchedAt
            : fetchedAt // ignore: cast_nullable_to_non_nullable
                  as DateTime?,
        sourceId: freezed == sourceId
            ? _value.sourceId
            : sourceId // ignore: cast_nullable_to_non_nullable
                  as String?,
        sourceKind: freezed == sourceKind
            ? _value.sourceKind
            : sourceKind // ignore: cast_nullable_to_non_nullable
                  as CatalogSourceKind?,
      ),
    );
  }
}

/// @nodoc

@JsonSerializable(explicitToJson: true)
class _$ExternalFilamentImpl implements _ExternalFilament {
  const _$ExternalFilamentImpl({
    required this.id,
    this.externalId,
    required this.name,
    required this.manufacturer,
    required this.material,
    this.density,
    this.diameter,
    final List<String> colors = const <String>[],
    this.colorHex,
    @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
    this.fetchedAt,
    this.sourceId,
    this.sourceKind,
  }) : _colors = colors;

  factory _$ExternalFilamentImpl.fromJson(Map<String, dynamic> json) =>
      _$$ExternalFilamentImplFromJson(json);

  @override
  final String id;

  /// Upstream SKU identifier (e.g. SpoolmanDB `3dxtech_asa_3dxmaxblack_*`).
  /// Distinct from [id], which is the catalog DB row UUID. The import
  /// endpoint at `/external/filaments/{externalId}/import` expects this
  /// SKU — passing [id] would target the wrong row. Nullable for legacy
  /// catalog rows that pre-date the upstream mirror.
  @override
  final String? externalId;
  @override
  final String name;
  @override
  final String manufacturer;
  @override
  final String material;
  @override
  final double? density;
  @override
  final double? diameter;
  final List<String> _colors;
  @override
  @JsonKey()
  List<String> get colors {
    if (_colors is EqualUnmodifiableListView) return _colors;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_colors);
  }

  @override
  final String? colorHex;
  @override
  @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
  final DateTime? fetchedAt;
  @override
  final String? sourceId;
  @override
  final CatalogSourceKind? sourceKind;

  @override
  String toString() {
    return 'ExternalFilament(id: $id, externalId: $externalId, name: $name, manufacturer: $manufacturer, material: $material, density: $density, diameter: $diameter, colors: $colors, colorHex: $colorHex, fetchedAt: $fetchedAt, sourceId: $sourceId, sourceKind: $sourceKind)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ExternalFilamentImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.externalId, externalId) ||
                other.externalId == externalId) &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.manufacturer, manufacturer) ||
                other.manufacturer == manufacturer) &&
            (identical(other.material, material) ||
                other.material == material) &&
            (identical(other.density, density) || other.density == density) &&
            (identical(other.diameter, diameter) ||
                other.diameter == diameter) &&
            const DeepCollectionEquality().equals(other._colors, _colors) &&
            (identical(other.colorHex, colorHex) ||
                other.colorHex == colorHex) &&
            (identical(other.fetchedAt, fetchedAt) ||
                other.fetchedAt == fetchedAt) &&
            (identical(other.sourceId, sourceId) ||
                other.sourceId == sourceId) &&
            (identical(other.sourceKind, sourceKind) ||
                other.sourceKind == sourceKind));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    id,
    externalId,
    name,
    manufacturer,
    material,
    density,
    diameter,
    const DeepCollectionEquality().hash(_colors),
    colorHex,
    fetchedAt,
    sourceId,
    sourceKind,
  );

  /// Create a copy of ExternalFilament
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$ExternalFilamentImplCopyWith<_$ExternalFilamentImpl> get copyWith =>
      __$$ExternalFilamentImplCopyWithImpl<_$ExternalFilamentImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$ExternalFilamentImplToJson(this);
  }
}

abstract class _ExternalFilament implements ExternalFilament {
  const factory _ExternalFilament({
    required final String id,
    final String? externalId,
    required final String name,
    required final String manufacturer,
    required final String material,
    final double? density,
    final double? diameter,
    final List<String> colors,
    final String? colorHex,
    @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
    final DateTime? fetchedAt,
    final String? sourceId,
    final CatalogSourceKind? sourceKind,
  }) = _$ExternalFilamentImpl;

  factory _ExternalFilament.fromJson(Map<String, dynamic> json) =
      _$ExternalFilamentImpl.fromJson;

  @override
  String get id;

  /// Upstream SKU identifier (e.g. SpoolmanDB `3dxtech_asa_3dxmaxblack_*`).
  /// Distinct from [id], which is the catalog DB row UUID. The import
  /// endpoint at `/external/filaments/{externalId}/import` expects this
  /// SKU — passing [id] would target the wrong row. Nullable for legacy
  /// catalog rows that pre-date the upstream mirror.
  @override
  String? get externalId;
  @override
  String get name;
  @override
  String get manufacturer;
  @override
  String get material;
  @override
  double? get density;
  @override
  double? get diameter;
  @override
  List<String> get colors;
  @override
  String? get colorHex;
  @override
  @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
  DateTime? get fetchedAt;
  @override
  String? get sourceId;
  @override
  CatalogSourceKind? get sourceKind;

  /// Create a copy of ExternalFilament
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$ExternalFilamentImplCopyWith<_$ExternalFilamentImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

ExternalFilamentPage _$ExternalFilamentPageFromJson(Map<String, dynamic> json) {
  return _ExternalFilamentPage.fromJson(json);
}

/// @nodoc
mixin _$ExternalFilamentPage {
  List<ExternalFilament> get items => throw _privateConstructorUsedError;
  int get total => throw _privateConstructorUsedError;
  int get page => throw _privateConstructorUsedError;
  int get pageSize => throw _privateConstructorUsedError;
  int get totalPages => throw _privateConstructorUsedError;

  /// Serializes this ExternalFilamentPage to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of ExternalFilamentPage
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $ExternalFilamentPageCopyWith<ExternalFilamentPage> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $ExternalFilamentPageCopyWith<$Res> {
  factory $ExternalFilamentPageCopyWith(
    ExternalFilamentPage value,
    $Res Function(ExternalFilamentPage) then,
  ) = _$ExternalFilamentPageCopyWithImpl<$Res, ExternalFilamentPage>;
  @useResult
  $Res call({
    List<ExternalFilament> items,
    int total,
    int page,
    int pageSize,
    int totalPages,
  });
}

/// @nodoc
class _$ExternalFilamentPageCopyWithImpl<
  $Res,
  $Val extends ExternalFilamentPage
>
    implements $ExternalFilamentPageCopyWith<$Res> {
  _$ExternalFilamentPageCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of ExternalFilamentPage
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? items = null,
    Object? total = null,
    Object? page = null,
    Object? pageSize = null,
    Object? totalPages = null,
  }) {
    return _then(
      _value.copyWith(
            items: null == items
                ? _value.items
                : items // ignore: cast_nullable_to_non_nullable
                      as List<ExternalFilament>,
            total: null == total
                ? _value.total
                : total // ignore: cast_nullable_to_non_nullable
                      as int,
            page: null == page
                ? _value.page
                : page // ignore: cast_nullable_to_non_nullable
                      as int,
            pageSize: null == pageSize
                ? _value.pageSize
                : pageSize // ignore: cast_nullable_to_non_nullable
                      as int,
            totalPages: null == totalPages
                ? _value.totalPages
                : totalPages // ignore: cast_nullable_to_non_nullable
                      as int,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$ExternalFilamentPageImplCopyWith<$Res>
    implements $ExternalFilamentPageCopyWith<$Res> {
  factory _$$ExternalFilamentPageImplCopyWith(
    _$ExternalFilamentPageImpl value,
    $Res Function(_$ExternalFilamentPageImpl) then,
  ) = __$$ExternalFilamentPageImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    List<ExternalFilament> items,
    int total,
    int page,
    int pageSize,
    int totalPages,
  });
}

/// @nodoc
class __$$ExternalFilamentPageImplCopyWithImpl<$Res>
    extends _$ExternalFilamentPageCopyWithImpl<$Res, _$ExternalFilamentPageImpl>
    implements _$$ExternalFilamentPageImplCopyWith<$Res> {
  __$$ExternalFilamentPageImplCopyWithImpl(
    _$ExternalFilamentPageImpl _value,
    $Res Function(_$ExternalFilamentPageImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of ExternalFilamentPage
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? items = null,
    Object? total = null,
    Object? page = null,
    Object? pageSize = null,
    Object? totalPages = null,
  }) {
    return _then(
      _$ExternalFilamentPageImpl(
        items: null == items
            ? _value._items
            : items // ignore: cast_nullable_to_non_nullable
                  as List<ExternalFilament>,
        total: null == total
            ? _value.total
            : total // ignore: cast_nullable_to_non_nullable
                  as int,
        page: null == page
            ? _value.page
            : page // ignore: cast_nullable_to_non_nullable
                  as int,
        pageSize: null == pageSize
            ? _value.pageSize
            : pageSize // ignore: cast_nullable_to_non_nullable
                  as int,
        totalPages: null == totalPages
            ? _value.totalPages
            : totalPages // ignore: cast_nullable_to_non_nullable
                  as int,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$ExternalFilamentPageImpl implements _ExternalFilamentPage {
  const _$ExternalFilamentPageImpl({
    final List<ExternalFilament> items = const <ExternalFilament>[],
    this.total = 0,
    this.page = 1,
    this.pageSize = 20,
    this.totalPages = 0,
  }) : _items = items;

  factory _$ExternalFilamentPageImpl.fromJson(Map<String, dynamic> json) =>
      _$$ExternalFilamentPageImplFromJson(json);

  final List<ExternalFilament> _items;
  @override
  @JsonKey()
  List<ExternalFilament> get items {
    if (_items is EqualUnmodifiableListView) return _items;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_items);
  }

  @override
  @JsonKey()
  final int total;
  @override
  @JsonKey()
  final int page;
  @override
  @JsonKey()
  final int pageSize;
  @override
  @JsonKey()
  final int totalPages;

  @override
  String toString() {
    return 'ExternalFilamentPage(items: $items, total: $total, page: $page, pageSize: $pageSize, totalPages: $totalPages)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ExternalFilamentPageImpl &&
            const DeepCollectionEquality().equals(other._items, _items) &&
            (identical(other.total, total) || other.total == total) &&
            (identical(other.page, page) || other.page == page) &&
            (identical(other.pageSize, pageSize) ||
                other.pageSize == pageSize) &&
            (identical(other.totalPages, totalPages) ||
                other.totalPages == totalPages));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    const DeepCollectionEquality().hash(_items),
    total,
    page,
    pageSize,
    totalPages,
  );

  /// Create a copy of ExternalFilamentPage
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$ExternalFilamentPageImplCopyWith<_$ExternalFilamentPageImpl>
  get copyWith =>
      __$$ExternalFilamentPageImplCopyWithImpl<_$ExternalFilamentPageImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$ExternalFilamentPageImplToJson(this);
  }
}

abstract class _ExternalFilamentPage implements ExternalFilamentPage {
  const factory _ExternalFilamentPage({
    final List<ExternalFilament> items,
    final int total,
    final int page,
    final int pageSize,
    final int totalPages,
  }) = _$ExternalFilamentPageImpl;

  factory _ExternalFilamentPage.fromJson(Map<String, dynamic> json) =
      _$ExternalFilamentPageImpl.fromJson;

  @override
  List<ExternalFilament> get items;
  @override
  int get total;
  @override
  int get page;
  @override
  int get pageSize;
  @override
  int get totalPages;

  /// Create a copy of ExternalFilamentPage
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$ExternalFilamentPageImplCopyWith<_$ExternalFilamentPageImpl>
  get copyWith => throw _privateConstructorUsedError;
}

ExternalFilamentImportRequest _$ExternalFilamentImportRequestFromJson(
  Map<String, dynamic> json,
) {
  return _ExternalFilamentImportRequest.fromJson(json);
}

/// @nodoc
mixin _$ExternalFilamentImportRequest {
  String? get name => throw _privateConstructorUsedError;
  String? get material => throw _privateConstructorUsedError;
  double? get density => throw _privateConstructorUsedError;
  double? get diameter => throw _privateConstructorUsedError;
  List<String> get colors => throw _privateConstructorUsedError;

  /// Serializes this ExternalFilamentImportRequest to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of ExternalFilamentImportRequest
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $ExternalFilamentImportRequestCopyWith<ExternalFilamentImportRequest>
  get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $ExternalFilamentImportRequestCopyWith<$Res> {
  factory $ExternalFilamentImportRequestCopyWith(
    ExternalFilamentImportRequest value,
    $Res Function(ExternalFilamentImportRequest) then,
  ) =
      _$ExternalFilamentImportRequestCopyWithImpl<
        $Res,
        ExternalFilamentImportRequest
      >;
  @useResult
  $Res call({
    String? name,
    String? material,
    double? density,
    double? diameter,
    List<String> colors,
  });
}

/// @nodoc
class _$ExternalFilamentImportRequestCopyWithImpl<
  $Res,
  $Val extends ExternalFilamentImportRequest
>
    implements $ExternalFilamentImportRequestCopyWith<$Res> {
  _$ExternalFilamentImportRequestCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of ExternalFilamentImportRequest
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? name = freezed,
    Object? material = freezed,
    Object? density = freezed,
    Object? diameter = freezed,
    Object? colors = null,
  }) {
    return _then(
      _value.copyWith(
            name: freezed == name
                ? _value.name
                : name // ignore: cast_nullable_to_non_nullable
                      as String?,
            material: freezed == material
                ? _value.material
                : material // ignore: cast_nullable_to_non_nullable
                      as String?,
            density: freezed == density
                ? _value.density
                : density // ignore: cast_nullable_to_non_nullable
                      as double?,
            diameter: freezed == diameter
                ? _value.diameter
                : diameter // ignore: cast_nullable_to_non_nullable
                      as double?,
            colors: null == colors
                ? _value.colors
                : colors // ignore: cast_nullable_to_non_nullable
                      as List<String>,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$ExternalFilamentImportRequestImplCopyWith<$Res>
    implements $ExternalFilamentImportRequestCopyWith<$Res> {
  factory _$$ExternalFilamentImportRequestImplCopyWith(
    _$ExternalFilamentImportRequestImpl value,
    $Res Function(_$ExternalFilamentImportRequestImpl) then,
  ) = __$$ExternalFilamentImportRequestImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    String? name,
    String? material,
    double? density,
    double? diameter,
    List<String> colors,
  });
}

/// @nodoc
class __$$ExternalFilamentImportRequestImplCopyWithImpl<$Res>
    extends
        _$ExternalFilamentImportRequestCopyWithImpl<
          $Res,
          _$ExternalFilamentImportRequestImpl
        >
    implements _$$ExternalFilamentImportRequestImplCopyWith<$Res> {
  __$$ExternalFilamentImportRequestImplCopyWithImpl(
    _$ExternalFilamentImportRequestImpl _value,
    $Res Function(_$ExternalFilamentImportRequestImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of ExternalFilamentImportRequest
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? name = freezed,
    Object? material = freezed,
    Object? density = freezed,
    Object? diameter = freezed,
    Object? colors = null,
  }) {
    return _then(
      _$ExternalFilamentImportRequestImpl(
        name: freezed == name
            ? _value.name
            : name // ignore: cast_nullable_to_non_nullable
                  as String?,
        material: freezed == material
            ? _value.material
            : material // ignore: cast_nullable_to_non_nullable
                  as String?,
        density: freezed == density
            ? _value.density
            : density // ignore: cast_nullable_to_non_nullable
                  as double?,
        diameter: freezed == diameter
            ? _value.diameter
            : diameter // ignore: cast_nullable_to_non_nullable
                  as double?,
        colors: null == colors
            ? _value._colors
            : colors // ignore: cast_nullable_to_non_nullable
                  as List<String>,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$ExternalFilamentImportRequestImpl
    implements _ExternalFilamentImportRequest {
  const _$ExternalFilamentImportRequestImpl({
    this.name,
    this.material,
    this.density,
    this.diameter,
    final List<String> colors = const <String>[],
  }) : _colors = colors;

  factory _$ExternalFilamentImportRequestImpl.fromJson(
    Map<String, dynamic> json,
  ) => _$$ExternalFilamentImportRequestImplFromJson(json);

  @override
  final String? name;
  @override
  final String? material;
  @override
  final double? density;
  @override
  final double? diameter;
  final List<String> _colors;
  @override
  @JsonKey()
  List<String> get colors {
    if (_colors is EqualUnmodifiableListView) return _colors;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_colors);
  }

  @override
  String toString() {
    return 'ExternalFilamentImportRequest(name: $name, material: $material, density: $density, diameter: $diameter, colors: $colors)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ExternalFilamentImportRequestImpl &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.material, material) ||
                other.material == material) &&
            (identical(other.density, density) || other.density == density) &&
            (identical(other.diameter, diameter) ||
                other.diameter == diameter) &&
            const DeepCollectionEquality().equals(other._colors, _colors));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    name,
    material,
    density,
    diameter,
    const DeepCollectionEquality().hash(_colors),
  );

  /// Create a copy of ExternalFilamentImportRequest
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$ExternalFilamentImportRequestImplCopyWith<
    _$ExternalFilamentImportRequestImpl
  >
  get copyWith =>
      __$$ExternalFilamentImportRequestImplCopyWithImpl<
        _$ExternalFilamentImportRequestImpl
      >(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$ExternalFilamentImportRequestImplToJson(this);
  }
}

abstract class _ExternalFilamentImportRequest
    implements ExternalFilamentImportRequest {
  const factory _ExternalFilamentImportRequest({
    final String? name,
    final String? material,
    final double? density,
    final double? diameter,
    final List<String> colors,
  }) = _$ExternalFilamentImportRequestImpl;

  factory _ExternalFilamentImportRequest.fromJson(Map<String, dynamic> json) =
      _$ExternalFilamentImportRequestImpl.fromJson;

  @override
  String? get name;
  @override
  String? get material;
  @override
  double? get density;
  @override
  double? get diameter;
  @override
  List<String> get colors;

  /// Create a copy of ExternalFilamentImportRequest
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$ExternalFilamentImportRequestImplCopyWith<
    _$ExternalFilamentImportRequestImpl
  >
  get copyWith => throw _privateConstructorUsedError;
}

WidgetConfig _$WidgetConfigFromJson(Map<String, dynamic> json) {
  return _WidgetConfig.fromJson(json);
}

/// @nodoc
mixin _$WidgetConfig {
  String get id => throw _privateConstructorUsedError;
  bool get visible => throw _privateConstructorUsedError;
  int get order => throw _privateConstructorUsedError;

  /// Serializes this WidgetConfig to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of WidgetConfig
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $WidgetConfigCopyWith<WidgetConfig> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $WidgetConfigCopyWith<$Res> {
  factory $WidgetConfigCopyWith(
    WidgetConfig value,
    $Res Function(WidgetConfig) then,
  ) = _$WidgetConfigCopyWithImpl<$Res, WidgetConfig>;
  @useResult
  $Res call({String id, bool visible, int order});
}

/// @nodoc
class _$WidgetConfigCopyWithImpl<$Res, $Val extends WidgetConfig>
    implements $WidgetConfigCopyWith<$Res> {
  _$WidgetConfigCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of WidgetConfig
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? id = null, Object? visible = null, Object? order = null}) {
    return _then(
      _value.copyWith(
            id: null == id
                ? _value.id
                : id // ignore: cast_nullable_to_non_nullable
                      as String,
            visible: null == visible
                ? _value.visible
                : visible // ignore: cast_nullable_to_non_nullable
                      as bool,
            order: null == order
                ? _value.order
                : order // ignore: cast_nullable_to_non_nullable
                      as int,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$WidgetConfigImplCopyWith<$Res>
    implements $WidgetConfigCopyWith<$Res> {
  factory _$$WidgetConfigImplCopyWith(
    _$WidgetConfigImpl value,
    $Res Function(_$WidgetConfigImpl) then,
  ) = __$$WidgetConfigImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({String id, bool visible, int order});
}

/// @nodoc
class __$$WidgetConfigImplCopyWithImpl<$Res>
    extends _$WidgetConfigCopyWithImpl<$Res, _$WidgetConfigImpl>
    implements _$$WidgetConfigImplCopyWith<$Res> {
  __$$WidgetConfigImplCopyWithImpl(
    _$WidgetConfigImpl _value,
    $Res Function(_$WidgetConfigImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of WidgetConfig
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? id = null, Object? visible = null, Object? order = null}) {
    return _then(
      _$WidgetConfigImpl(
        id: null == id
            ? _value.id
            : id // ignore: cast_nullable_to_non_nullable
                  as String,
        visible: null == visible
            ? _value.visible
            : visible // ignore: cast_nullable_to_non_nullable
                  as bool,
        order: null == order
            ? _value.order
            : order // ignore: cast_nullable_to_non_nullable
                  as int,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$WidgetConfigImpl implements _WidgetConfig {
  const _$WidgetConfigImpl({
    required this.id,
    this.visible = true,
    this.order = 0,
  });

  factory _$WidgetConfigImpl.fromJson(Map<String, dynamic> json) =>
      _$$WidgetConfigImplFromJson(json);

  @override
  final String id;
  @override
  @JsonKey()
  final bool visible;
  @override
  @JsonKey()
  final int order;

  @override
  String toString() {
    return 'WidgetConfig(id: $id, visible: $visible, order: $order)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$WidgetConfigImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.visible, visible) || other.visible == visible) &&
            (identical(other.order, order) || other.order == order));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, id, visible, order);

  /// Create a copy of WidgetConfig
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$WidgetConfigImplCopyWith<_$WidgetConfigImpl> get copyWith =>
      __$$WidgetConfigImplCopyWithImpl<_$WidgetConfigImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$WidgetConfigImplToJson(this);
  }
}

abstract class _WidgetConfig implements WidgetConfig {
  const factory _WidgetConfig({
    required final String id,
    final bool visible,
    final int order,
  }) = _$WidgetConfigImpl;

  factory _WidgetConfig.fromJson(Map<String, dynamic> json) =
      _$WidgetConfigImpl.fromJson;

  @override
  String get id;
  @override
  bool get visible;
  @override
  int get order;

  /// Create a copy of WidgetConfig
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$WidgetConfigImplCopyWith<_$WidgetConfigImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

DashboardConfigOut _$DashboardConfigOutFromJson(Map<String, dynamic> json) {
  return _DashboardConfigOut.fromJson(json);
}

/// @nodoc
mixin _$DashboardConfigOut {
  List<WidgetConfig> get widgets => throw _privateConstructorUsedError;

  /// Serializes this DashboardConfigOut to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of DashboardConfigOut
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $DashboardConfigOutCopyWith<DashboardConfigOut> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $DashboardConfigOutCopyWith<$Res> {
  factory $DashboardConfigOutCopyWith(
    DashboardConfigOut value,
    $Res Function(DashboardConfigOut) then,
  ) = _$DashboardConfigOutCopyWithImpl<$Res, DashboardConfigOut>;
  @useResult
  $Res call({List<WidgetConfig> widgets});
}

/// @nodoc
class _$DashboardConfigOutCopyWithImpl<$Res, $Val extends DashboardConfigOut>
    implements $DashboardConfigOutCopyWith<$Res> {
  _$DashboardConfigOutCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of DashboardConfigOut
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? widgets = null}) {
    return _then(
      _value.copyWith(
            widgets: null == widgets
                ? _value.widgets
                : widgets // ignore: cast_nullable_to_non_nullable
                      as List<WidgetConfig>,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$DashboardConfigOutImplCopyWith<$Res>
    implements $DashboardConfigOutCopyWith<$Res> {
  factory _$$DashboardConfigOutImplCopyWith(
    _$DashboardConfigOutImpl value,
    $Res Function(_$DashboardConfigOutImpl) then,
  ) = __$$DashboardConfigOutImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({List<WidgetConfig> widgets});
}

/// @nodoc
class __$$DashboardConfigOutImplCopyWithImpl<$Res>
    extends _$DashboardConfigOutCopyWithImpl<$Res, _$DashboardConfigOutImpl>
    implements _$$DashboardConfigOutImplCopyWith<$Res> {
  __$$DashboardConfigOutImplCopyWithImpl(
    _$DashboardConfigOutImpl _value,
    $Res Function(_$DashboardConfigOutImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of DashboardConfigOut
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? widgets = null}) {
    return _then(
      _$DashboardConfigOutImpl(
        widgets: null == widgets
            ? _value._widgets
            : widgets // ignore: cast_nullable_to_non_nullable
                  as List<WidgetConfig>,
      ),
    );
  }
}

/// @nodoc

@JsonSerializable(explicitToJson: true)
class _$DashboardConfigOutImpl implements _DashboardConfigOut {
  const _$DashboardConfigOutImpl({
    final List<WidgetConfig> widgets = const <WidgetConfig>[],
  }) : _widgets = widgets;

  factory _$DashboardConfigOutImpl.fromJson(Map<String, dynamic> json) =>
      _$$DashboardConfigOutImplFromJson(json);

  final List<WidgetConfig> _widgets;
  @override
  @JsonKey()
  List<WidgetConfig> get widgets {
    if (_widgets is EqualUnmodifiableListView) return _widgets;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_widgets);
  }

  @override
  String toString() {
    return 'DashboardConfigOut(widgets: $widgets)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$DashboardConfigOutImpl &&
            const DeepCollectionEquality().equals(other._widgets, _widgets));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode =>
      Object.hash(runtimeType, const DeepCollectionEquality().hash(_widgets));

  /// Create a copy of DashboardConfigOut
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$DashboardConfigOutImplCopyWith<_$DashboardConfigOutImpl> get copyWith =>
      __$$DashboardConfigOutImplCopyWithImpl<_$DashboardConfigOutImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$DashboardConfigOutImplToJson(this);
  }
}

abstract class _DashboardConfigOut implements DashboardConfigOut {
  const factory _DashboardConfigOut({final List<WidgetConfig> widgets}) =
      _$DashboardConfigOutImpl;

  factory _DashboardConfigOut.fromJson(Map<String, dynamic> json) =
      _$DashboardConfigOutImpl.fromJson;

  @override
  List<WidgetConfig> get widgets;

  /// Create a copy of DashboardConfigOut
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$DashboardConfigOutImplCopyWith<_$DashboardConfigOutImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

DashboardConfigUpdate _$DashboardConfigUpdateFromJson(
  Map<String, dynamic> json,
) {
  return _DashboardConfigUpdate.fromJson(json);
}

/// @nodoc
mixin _$DashboardConfigUpdate {
  List<WidgetConfig> get widgets => throw _privateConstructorUsedError;

  /// Serializes this DashboardConfigUpdate to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of DashboardConfigUpdate
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $DashboardConfigUpdateCopyWith<DashboardConfigUpdate> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $DashboardConfigUpdateCopyWith<$Res> {
  factory $DashboardConfigUpdateCopyWith(
    DashboardConfigUpdate value,
    $Res Function(DashboardConfigUpdate) then,
  ) = _$DashboardConfigUpdateCopyWithImpl<$Res, DashboardConfigUpdate>;
  @useResult
  $Res call({List<WidgetConfig> widgets});
}

/// @nodoc
class _$DashboardConfigUpdateCopyWithImpl<
  $Res,
  $Val extends DashboardConfigUpdate
>
    implements $DashboardConfigUpdateCopyWith<$Res> {
  _$DashboardConfigUpdateCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of DashboardConfigUpdate
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? widgets = null}) {
    return _then(
      _value.copyWith(
            widgets: null == widgets
                ? _value.widgets
                : widgets // ignore: cast_nullable_to_non_nullable
                      as List<WidgetConfig>,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$DashboardConfigUpdateImplCopyWith<$Res>
    implements $DashboardConfigUpdateCopyWith<$Res> {
  factory _$$DashboardConfigUpdateImplCopyWith(
    _$DashboardConfigUpdateImpl value,
    $Res Function(_$DashboardConfigUpdateImpl) then,
  ) = __$$DashboardConfigUpdateImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({List<WidgetConfig> widgets});
}

/// @nodoc
class __$$DashboardConfigUpdateImplCopyWithImpl<$Res>
    extends
        _$DashboardConfigUpdateCopyWithImpl<$Res, _$DashboardConfigUpdateImpl>
    implements _$$DashboardConfigUpdateImplCopyWith<$Res> {
  __$$DashboardConfigUpdateImplCopyWithImpl(
    _$DashboardConfigUpdateImpl _value,
    $Res Function(_$DashboardConfigUpdateImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of DashboardConfigUpdate
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? widgets = null}) {
    return _then(
      _$DashboardConfigUpdateImpl(
        widgets: null == widgets
            ? _value._widgets
            : widgets // ignore: cast_nullable_to_non_nullable
                  as List<WidgetConfig>,
      ),
    );
  }
}

/// @nodoc

@JsonSerializable(explicitToJson: true)
class _$DashboardConfigUpdateImpl implements _DashboardConfigUpdate {
  const _$DashboardConfigUpdateImpl({required final List<WidgetConfig> widgets})
    : _widgets = widgets;

  factory _$DashboardConfigUpdateImpl.fromJson(Map<String, dynamic> json) =>
      _$$DashboardConfigUpdateImplFromJson(json);

  final List<WidgetConfig> _widgets;
  @override
  List<WidgetConfig> get widgets {
    if (_widgets is EqualUnmodifiableListView) return _widgets;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_widgets);
  }

  @override
  String toString() {
    return 'DashboardConfigUpdate(widgets: $widgets)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$DashboardConfigUpdateImpl &&
            const DeepCollectionEquality().equals(other._widgets, _widgets));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode =>
      Object.hash(runtimeType, const DeepCollectionEquality().hash(_widgets));

  /// Create a copy of DashboardConfigUpdate
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$DashboardConfigUpdateImplCopyWith<_$DashboardConfigUpdateImpl>
  get copyWith =>
      __$$DashboardConfigUpdateImplCopyWithImpl<_$DashboardConfigUpdateImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$DashboardConfigUpdateImplToJson(this);
  }
}

abstract class _DashboardConfigUpdate implements DashboardConfigUpdate {
  const factory _DashboardConfigUpdate({
    required final List<WidgetConfig> widgets,
  }) = _$DashboardConfigUpdateImpl;

  factory _DashboardConfigUpdate.fromJson(Map<String, dynamic> json) =
      _$DashboardConfigUpdateImpl.fromJson;

  @override
  List<WidgetConfig> get widgets;

  /// Create a copy of DashboardConfigUpdate
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$DashboardConfigUpdateImplCopyWith<_$DashboardConfigUpdateImpl>
  get copyWith => throw _privateConstructorUsedError;
}

WeightHistoryEntry _$WeightHistoryEntryFromJson(Map<String, dynamic> json) {
  return _WeightHistoryEntry.fromJson(json);
}

/// @nodoc
mixin _$WeightHistoryEntry {
  String get id => throw _privateConstructorUsedError;
  String get source => throw _privateConstructorUsedError;
  @JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson)
  double get delta => throw _privateConstructorUsedError;
  @JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson)
  double get resultingWeight => throw _privateConstructorUsedError;
  String? get printJobId => throw _privateConstructorUsedError;
  @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
  DateTime? get createdAt => throw _privateConstructorUsedError;

  /// Serializes this WeightHistoryEntry to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of WeightHistoryEntry
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $WeightHistoryEntryCopyWith<WeightHistoryEntry> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $WeightHistoryEntryCopyWith<$Res> {
  factory $WeightHistoryEntryCopyWith(
    WeightHistoryEntry value,
    $Res Function(WeightHistoryEntry) then,
  ) = _$WeightHistoryEntryCopyWithImpl<$Res, WeightHistoryEntry>;
  @useResult
  $Res call({
    String id,
    String source,
    @JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson) double delta,
    @JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson)
    double resultingWeight,
    String? printJobId,
    @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
    DateTime? createdAt,
  });
}

/// @nodoc
class _$WeightHistoryEntryCopyWithImpl<$Res, $Val extends WeightHistoryEntry>
    implements $WeightHistoryEntryCopyWith<$Res> {
  _$WeightHistoryEntryCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of WeightHistoryEntry
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? source = null,
    Object? delta = null,
    Object? resultingWeight = null,
    Object? printJobId = freezed,
    Object? createdAt = freezed,
  }) {
    return _then(
      _value.copyWith(
            id: null == id
                ? _value.id
                : id // ignore: cast_nullable_to_non_nullable
                      as String,
            source: null == source
                ? _value.source
                : source // ignore: cast_nullable_to_non_nullable
                      as String,
            delta: null == delta
                ? _value.delta
                : delta // ignore: cast_nullable_to_non_nullable
                      as double,
            resultingWeight: null == resultingWeight
                ? _value.resultingWeight
                : resultingWeight // ignore: cast_nullable_to_non_nullable
                      as double,
            printJobId: freezed == printJobId
                ? _value.printJobId
                : printJobId // ignore: cast_nullable_to_non_nullable
                      as String?,
            createdAt: freezed == createdAt
                ? _value.createdAt
                : createdAt // ignore: cast_nullable_to_non_nullable
                      as DateTime?,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$WeightHistoryEntryImplCopyWith<$Res>
    implements $WeightHistoryEntryCopyWith<$Res> {
  factory _$$WeightHistoryEntryImplCopyWith(
    _$WeightHistoryEntryImpl value,
    $Res Function(_$WeightHistoryEntryImpl) then,
  ) = __$$WeightHistoryEntryImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    String id,
    String source,
    @JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson) double delta,
    @JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson)
    double resultingWeight,
    String? printJobId,
    @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
    DateTime? createdAt,
  });
}

/// @nodoc
class __$$WeightHistoryEntryImplCopyWithImpl<$Res>
    extends _$WeightHistoryEntryCopyWithImpl<$Res, _$WeightHistoryEntryImpl>
    implements _$$WeightHistoryEntryImplCopyWith<$Res> {
  __$$WeightHistoryEntryImplCopyWithImpl(
    _$WeightHistoryEntryImpl _value,
    $Res Function(_$WeightHistoryEntryImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of WeightHistoryEntry
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? source = null,
    Object? delta = null,
    Object? resultingWeight = null,
    Object? printJobId = freezed,
    Object? createdAt = freezed,
  }) {
    return _then(
      _$WeightHistoryEntryImpl(
        id: null == id
            ? _value.id
            : id // ignore: cast_nullable_to_non_nullable
                  as String,
        source: null == source
            ? _value.source
            : source // ignore: cast_nullable_to_non_nullable
                  as String,
        delta: null == delta
            ? _value.delta
            : delta // ignore: cast_nullable_to_non_nullable
                  as double,
        resultingWeight: null == resultingWeight
            ? _value.resultingWeight
            : resultingWeight // ignore: cast_nullable_to_non_nullable
                  as double,
        printJobId: freezed == printJobId
            ? _value.printJobId
            : printJobId // ignore: cast_nullable_to_non_nullable
                  as String?,
        createdAt: freezed == createdAt
            ? _value.createdAt
            : createdAt // ignore: cast_nullable_to_non_nullable
                  as DateTime?,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$WeightHistoryEntryImpl implements _WeightHistoryEntry {
  const _$WeightHistoryEntryImpl({
    required this.id,
    this.source = 'manual',
    @JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson) this.delta = 0,
    @JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson)
    this.resultingWeight = 0,
    this.printJobId,
    @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
    this.createdAt,
  });

  factory _$WeightHistoryEntryImpl.fromJson(Map<String, dynamic> json) =>
      _$$WeightHistoryEntryImplFromJson(json);

  @override
  final String id;
  @override
  @JsonKey()
  final String source;
  @override
  @JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson)
  final double delta;
  @override
  @JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson)
  final double resultingWeight;
  @override
  final String? printJobId;
  @override
  @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
  final DateTime? createdAt;

  @override
  String toString() {
    return 'WeightHistoryEntry(id: $id, source: $source, delta: $delta, resultingWeight: $resultingWeight, printJobId: $printJobId, createdAt: $createdAt)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$WeightHistoryEntryImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.source, source) || other.source == source) &&
            (identical(other.delta, delta) || other.delta == delta) &&
            (identical(other.resultingWeight, resultingWeight) ||
                other.resultingWeight == resultingWeight) &&
            (identical(other.printJobId, printJobId) ||
                other.printJobId == printJobId) &&
            (identical(other.createdAt, createdAt) ||
                other.createdAt == createdAt));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    id,
    source,
    delta,
    resultingWeight,
    printJobId,
    createdAt,
  );

  /// Create a copy of WeightHistoryEntry
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$WeightHistoryEntryImplCopyWith<_$WeightHistoryEntryImpl> get copyWith =>
      __$$WeightHistoryEntryImplCopyWithImpl<_$WeightHistoryEntryImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$WeightHistoryEntryImplToJson(this);
  }
}

abstract class _WeightHistoryEntry implements WeightHistoryEntry {
  const factory _WeightHistoryEntry({
    required final String id,
    final String source,
    @JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson)
    final double delta,
    @JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson)
    final double resultingWeight,
    final String? printJobId,
    @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
    final DateTime? createdAt,
  }) = _$WeightHistoryEntryImpl;

  factory _WeightHistoryEntry.fromJson(Map<String, dynamic> json) =
      _$WeightHistoryEntryImpl.fromJson;

  @override
  String get id;
  @override
  String get source;
  @override
  @JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson)
  double get delta;
  @override
  @JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson)
  double get resultingWeight;
  @override
  String? get printJobId;
  @override
  @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
  DateTime? get createdAt;

  /// Create a copy of WeightHistoryEntry
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$WeightHistoryEntryImplCopyWith<_$WeightHistoryEntryImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

PaginatedResult<T> _$PaginatedResultFromJson<T>(
  Map<String, dynamic> json,
  T Function(Object?) fromJsonT,
) {
  return _PaginatedResult<T>.fromJson(json, fromJsonT);
}

/// @nodoc
mixin _$PaginatedResult<T> {
  List<T> get items => throw _privateConstructorUsedError;
  int? get total => throw _privateConstructorUsedError;
  int? get page => throw _privateConstructorUsedError;
  int? get pageSize => throw _privateConstructorUsedError;

  /// Serializes this PaginatedResult to a JSON map.
  Map<String, dynamic> toJson(Object? Function(T) toJsonT) =>
      throw _privateConstructorUsedError;

  /// Create a copy of PaginatedResult
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $PaginatedResultCopyWith<T, PaginatedResult<T>> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $PaginatedResultCopyWith<T, $Res> {
  factory $PaginatedResultCopyWith(
    PaginatedResult<T> value,
    $Res Function(PaginatedResult<T>) then,
  ) = _$PaginatedResultCopyWithImpl<T, $Res, PaginatedResult<T>>;
  @useResult
  $Res call({List<T> items, int? total, int? page, int? pageSize});
}

/// @nodoc
class _$PaginatedResultCopyWithImpl<T, $Res, $Val extends PaginatedResult<T>>
    implements $PaginatedResultCopyWith<T, $Res> {
  _$PaginatedResultCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of PaginatedResult
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? items = null,
    Object? total = freezed,
    Object? page = freezed,
    Object? pageSize = freezed,
  }) {
    return _then(
      _value.copyWith(
            items: null == items
                ? _value.items
                : items // ignore: cast_nullable_to_non_nullable
                      as List<T>,
            total: freezed == total
                ? _value.total
                : total // ignore: cast_nullable_to_non_nullable
                      as int?,
            page: freezed == page
                ? _value.page
                : page // ignore: cast_nullable_to_non_nullable
                      as int?,
            pageSize: freezed == pageSize
                ? _value.pageSize
                : pageSize // ignore: cast_nullable_to_non_nullable
                      as int?,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$PaginatedResultImplCopyWith<T, $Res>
    implements $PaginatedResultCopyWith<T, $Res> {
  factory _$$PaginatedResultImplCopyWith(
    _$PaginatedResultImpl<T> value,
    $Res Function(_$PaginatedResultImpl<T>) then,
  ) = __$$PaginatedResultImplCopyWithImpl<T, $Res>;
  @override
  @useResult
  $Res call({List<T> items, int? total, int? page, int? pageSize});
}

/// @nodoc
class __$$PaginatedResultImplCopyWithImpl<T, $Res>
    extends _$PaginatedResultCopyWithImpl<T, $Res, _$PaginatedResultImpl<T>>
    implements _$$PaginatedResultImplCopyWith<T, $Res> {
  __$$PaginatedResultImplCopyWithImpl(
    _$PaginatedResultImpl<T> _value,
    $Res Function(_$PaginatedResultImpl<T>) _then,
  ) : super(_value, _then);

  /// Create a copy of PaginatedResult
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? items = null,
    Object? total = freezed,
    Object? page = freezed,
    Object? pageSize = freezed,
  }) {
    return _then(
      _$PaginatedResultImpl<T>(
        items: null == items
            ? _value._items
            : items // ignore: cast_nullable_to_non_nullable
                  as List<T>,
        total: freezed == total
            ? _value.total
            : total // ignore: cast_nullable_to_non_nullable
                  as int?,
        page: freezed == page
            ? _value.page
            : page // ignore: cast_nullable_to_non_nullable
                  as int?,
        pageSize: freezed == pageSize
            ? _value.pageSize
            : pageSize // ignore: cast_nullable_to_non_nullable
                  as int?,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable(genericArgumentFactories: true)
class _$PaginatedResultImpl<T> implements _PaginatedResult<T> {
  const _$PaginatedResultImpl({
    required final List<T> items,
    this.total,
    this.page,
    this.pageSize,
  }) : _items = items;

  factory _$PaginatedResultImpl.fromJson(
    Map<String, dynamic> json,
    T Function(Object?) fromJsonT,
  ) => _$$PaginatedResultImplFromJson(json, fromJsonT);

  final List<T> _items;
  @override
  List<T> get items {
    if (_items is EqualUnmodifiableListView) return _items;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_items);
  }

  @override
  final int? total;
  @override
  final int? page;
  @override
  final int? pageSize;

  @override
  String toString() {
    return 'PaginatedResult<$T>(items: $items, total: $total, page: $page, pageSize: $pageSize)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$PaginatedResultImpl<T> &&
            const DeepCollectionEquality().equals(other._items, _items) &&
            (identical(other.total, total) || other.total == total) &&
            (identical(other.page, page) || other.page == page) &&
            (identical(other.pageSize, pageSize) ||
                other.pageSize == pageSize));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    const DeepCollectionEquality().hash(_items),
    total,
    page,
    pageSize,
  );

  /// Create a copy of PaginatedResult
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$PaginatedResultImplCopyWith<T, _$PaginatedResultImpl<T>> get copyWith =>
      __$$PaginatedResultImplCopyWithImpl<T, _$PaginatedResultImpl<T>>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson(Object? Function(T) toJsonT) {
    return _$$PaginatedResultImplToJson<T>(this, toJsonT);
  }
}

abstract class _PaginatedResult<T> implements PaginatedResult<T> {
  const factory _PaginatedResult({
    required final List<T> items,
    final int? total,
    final int? page,
    final int? pageSize,
  }) = _$PaginatedResultImpl<T>;

  factory _PaginatedResult.fromJson(
    Map<String, dynamic> json,
    T Function(Object?) fromJsonT,
  ) = _$PaginatedResultImpl<T>.fromJson;

  @override
  List<T> get items;
  @override
  int? get total;
  @override
  int? get page;
  @override
  int? get pageSize;

  /// Create a copy of PaginatedResult
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$PaginatedResultImplCopyWith<T, _$PaginatedResultImpl<T>> get copyWith =>
      throw _privateConstructorUsedError;
}

WeightHistoryList _$WeightHistoryListFromJson(Map<String, dynamic> json) {
  return _WeightHistoryList.fromJson(json);
}

/// @nodoc
mixin _$WeightHistoryList {
  List<WeightHistoryEntry> get entries => throw _privateConstructorUsedError;

  /// Serializes this WeightHistoryList to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of WeightHistoryList
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $WeightHistoryListCopyWith<WeightHistoryList> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $WeightHistoryListCopyWith<$Res> {
  factory $WeightHistoryListCopyWith(
    WeightHistoryList value,
    $Res Function(WeightHistoryList) then,
  ) = _$WeightHistoryListCopyWithImpl<$Res, WeightHistoryList>;
  @useResult
  $Res call({List<WeightHistoryEntry> entries});
}

/// @nodoc
class _$WeightHistoryListCopyWithImpl<$Res, $Val extends WeightHistoryList>
    implements $WeightHistoryListCopyWith<$Res> {
  _$WeightHistoryListCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of WeightHistoryList
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? entries = null}) {
    return _then(
      _value.copyWith(
            entries: null == entries
                ? _value.entries
                : entries // ignore: cast_nullable_to_non_nullable
                      as List<WeightHistoryEntry>,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$WeightHistoryListImplCopyWith<$Res>
    implements $WeightHistoryListCopyWith<$Res> {
  factory _$$WeightHistoryListImplCopyWith(
    _$WeightHistoryListImpl value,
    $Res Function(_$WeightHistoryListImpl) then,
  ) = __$$WeightHistoryListImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({List<WeightHistoryEntry> entries});
}

/// @nodoc
class __$$WeightHistoryListImplCopyWithImpl<$Res>
    extends _$WeightHistoryListCopyWithImpl<$Res, _$WeightHistoryListImpl>
    implements _$$WeightHistoryListImplCopyWith<$Res> {
  __$$WeightHistoryListImplCopyWithImpl(
    _$WeightHistoryListImpl _value,
    $Res Function(_$WeightHistoryListImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of WeightHistoryList
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? entries = null}) {
    return _then(
      _$WeightHistoryListImpl(
        entries: null == entries
            ? _value._entries
            : entries // ignore: cast_nullable_to_non_nullable
                  as List<WeightHistoryEntry>,
      ),
    );
  }
}

/// @nodoc

@JsonSerializable(explicitToJson: true)
class _$WeightHistoryListImpl implements _WeightHistoryList {
  const _$WeightHistoryListImpl({
    final List<WeightHistoryEntry> entries = const <WeightHistoryEntry>[],
  }) : _entries = entries;

  factory _$WeightHistoryListImpl.fromJson(Map<String, dynamic> json) =>
      _$$WeightHistoryListImplFromJson(json);

  final List<WeightHistoryEntry> _entries;
  @override
  @JsonKey()
  List<WeightHistoryEntry> get entries {
    if (_entries is EqualUnmodifiableListView) return _entries;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_entries);
  }

  @override
  String toString() {
    return 'WeightHistoryList(entries: $entries)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$WeightHistoryListImpl &&
            const DeepCollectionEquality().equals(other._entries, _entries));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode =>
      Object.hash(runtimeType, const DeepCollectionEquality().hash(_entries));

  /// Create a copy of WeightHistoryList
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$WeightHistoryListImplCopyWith<_$WeightHistoryListImpl> get copyWith =>
      __$$WeightHistoryListImplCopyWithImpl<_$WeightHistoryListImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$WeightHistoryListImplToJson(this);
  }
}

abstract class _WeightHistoryList implements WeightHistoryList {
  const factory _WeightHistoryList({final List<WeightHistoryEntry> entries}) =
      _$WeightHistoryListImpl;

  factory _WeightHistoryList.fromJson(Map<String, dynamic> json) =
      _$WeightHistoryListImpl.fromJson;

  @override
  List<WeightHistoryEntry> get entries;

  /// Create a copy of WeightHistoryList
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$WeightHistoryListImplCopyWith<_$WeightHistoryListImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

BulkSpoolRequest _$BulkSpoolRequestFromJson(Map<String, dynamic> json) {
  return _BulkSpoolRequest.fromJson(json);
}

/// @nodoc
mixin _$BulkSpoolRequest {
  String get action => throw _privateConstructorUsedError;
  List<String> get ids => throw _privateConstructorUsedError;

  /// Serializes this BulkSpoolRequest to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of BulkSpoolRequest
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $BulkSpoolRequestCopyWith<BulkSpoolRequest> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $BulkSpoolRequestCopyWith<$Res> {
  factory $BulkSpoolRequestCopyWith(
    BulkSpoolRequest value,
    $Res Function(BulkSpoolRequest) then,
  ) = _$BulkSpoolRequestCopyWithImpl<$Res, BulkSpoolRequest>;
  @useResult
  $Res call({String action, List<String> ids});
}

/// @nodoc
class _$BulkSpoolRequestCopyWithImpl<$Res, $Val extends BulkSpoolRequest>
    implements $BulkSpoolRequestCopyWith<$Res> {
  _$BulkSpoolRequestCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of BulkSpoolRequest
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? action = null, Object? ids = null}) {
    return _then(
      _value.copyWith(
            action: null == action
                ? _value.action
                : action // ignore: cast_nullable_to_non_nullable
                      as String,
            ids: null == ids
                ? _value.ids
                : ids // ignore: cast_nullable_to_non_nullable
                      as List<String>,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$BulkSpoolRequestImplCopyWith<$Res>
    implements $BulkSpoolRequestCopyWith<$Res> {
  factory _$$BulkSpoolRequestImplCopyWith(
    _$BulkSpoolRequestImpl value,
    $Res Function(_$BulkSpoolRequestImpl) then,
  ) = __$$BulkSpoolRequestImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({String action, List<String> ids});
}

/// @nodoc
class __$$BulkSpoolRequestImplCopyWithImpl<$Res>
    extends _$BulkSpoolRequestCopyWithImpl<$Res, _$BulkSpoolRequestImpl>
    implements _$$BulkSpoolRequestImplCopyWith<$Res> {
  __$$BulkSpoolRequestImplCopyWithImpl(
    _$BulkSpoolRequestImpl _value,
    $Res Function(_$BulkSpoolRequestImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of BulkSpoolRequest
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? action = null, Object? ids = null}) {
    return _then(
      _$BulkSpoolRequestImpl(
        action: null == action
            ? _value.action
            : action // ignore: cast_nullable_to_non_nullable
                  as String,
        ids: null == ids
            ? _value._ids
            : ids // ignore: cast_nullable_to_non_nullable
                  as List<String>,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$BulkSpoolRequestImpl implements _BulkSpoolRequest {
  const _$BulkSpoolRequestImpl({
    required this.action,
    final List<String> ids = const <String>[],
  }) : _ids = ids;

  factory _$BulkSpoolRequestImpl.fromJson(Map<String, dynamic> json) =>
      _$$BulkSpoolRequestImplFromJson(json);

  @override
  final String action;
  final List<String> _ids;
  @override
  @JsonKey()
  List<String> get ids {
    if (_ids is EqualUnmodifiableListView) return _ids;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_ids);
  }

  @override
  String toString() {
    return 'BulkSpoolRequest(action: $action, ids: $ids)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$BulkSpoolRequestImpl &&
            (identical(other.action, action) || other.action == action) &&
            const DeepCollectionEquality().equals(other._ids, _ids));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    action,
    const DeepCollectionEquality().hash(_ids),
  );

  /// Create a copy of BulkSpoolRequest
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$BulkSpoolRequestImplCopyWith<_$BulkSpoolRequestImpl> get copyWith =>
      __$$BulkSpoolRequestImplCopyWithImpl<_$BulkSpoolRequestImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$BulkSpoolRequestImplToJson(this);
  }
}

abstract class _BulkSpoolRequest implements BulkSpoolRequest {
  const factory _BulkSpoolRequest({
    required final String action,
    final List<String> ids,
  }) = _$BulkSpoolRequestImpl;

  factory _BulkSpoolRequest.fromJson(Map<String, dynamic> json) =
      _$BulkSpoolRequestImpl.fromJson;

  @override
  String get action;
  @override
  List<String> get ids;

  /// Create a copy of BulkSpoolRequest
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$BulkSpoolRequestImplCopyWith<_$BulkSpoolRequestImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

BulkSpoolAction _$BulkSpoolActionFromJson(Map<String, dynamic> json) {
  return _BulkSpoolAction.fromJson(json);
}

/// @nodoc
mixin _$BulkSpoolAction {
  /// One of `delete`, `archive`, `unarchive`.
  String get action => throw _privateConstructorUsedError;

  /// Serializes this BulkSpoolAction to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of BulkSpoolAction
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $BulkSpoolActionCopyWith<BulkSpoolAction> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $BulkSpoolActionCopyWith<$Res> {
  factory $BulkSpoolActionCopyWith(
    BulkSpoolAction value,
    $Res Function(BulkSpoolAction) then,
  ) = _$BulkSpoolActionCopyWithImpl<$Res, BulkSpoolAction>;
  @useResult
  $Res call({String action});
}

/// @nodoc
class _$BulkSpoolActionCopyWithImpl<$Res, $Val extends BulkSpoolAction>
    implements $BulkSpoolActionCopyWith<$Res> {
  _$BulkSpoolActionCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of BulkSpoolAction
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? action = null}) {
    return _then(
      _value.copyWith(
            action: null == action
                ? _value.action
                : action // ignore: cast_nullable_to_non_nullable
                      as String,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$BulkSpoolActionImplCopyWith<$Res>
    implements $BulkSpoolActionCopyWith<$Res> {
  factory _$$BulkSpoolActionImplCopyWith(
    _$BulkSpoolActionImpl value,
    $Res Function(_$BulkSpoolActionImpl) then,
  ) = __$$BulkSpoolActionImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({String action});
}

/// @nodoc
class __$$BulkSpoolActionImplCopyWithImpl<$Res>
    extends _$BulkSpoolActionCopyWithImpl<$Res, _$BulkSpoolActionImpl>
    implements _$$BulkSpoolActionImplCopyWith<$Res> {
  __$$BulkSpoolActionImplCopyWithImpl(
    _$BulkSpoolActionImpl _value,
    $Res Function(_$BulkSpoolActionImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of BulkSpoolAction
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? action = null}) {
    return _then(
      _$BulkSpoolActionImpl(
        action: null == action
            ? _value.action
            : action // ignore: cast_nullable_to_non_nullable
                  as String,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$BulkSpoolActionImpl implements _BulkSpoolAction {
  const _$BulkSpoolActionImpl({required this.action});

  factory _$BulkSpoolActionImpl.fromJson(Map<String, dynamic> json) =>
      _$$BulkSpoolActionImplFromJson(json);

  /// One of `delete`, `archive`, `unarchive`.
  @override
  final String action;

  @override
  String toString() {
    return 'BulkSpoolAction(action: $action)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$BulkSpoolActionImpl &&
            (identical(other.action, action) || other.action == action));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, action);

  /// Create a copy of BulkSpoolAction
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$BulkSpoolActionImplCopyWith<_$BulkSpoolActionImpl> get copyWith =>
      __$$BulkSpoolActionImplCopyWithImpl<_$BulkSpoolActionImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$BulkSpoolActionImplToJson(this);
  }
}

abstract class _BulkSpoolAction implements BulkSpoolAction {
  const factory _BulkSpoolAction({required final String action}) =
      _$BulkSpoolActionImpl;

  factory _BulkSpoolAction.fromJson(Map<String, dynamic> json) =
      _$BulkSpoolActionImpl.fromJson;

  /// One of `delete`, `archive`, `unarchive`.
  @override
  String get action;

  /// Create a copy of BulkSpoolAction
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$BulkSpoolActionImplCopyWith<_$BulkSpoolActionImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

BulkOperationResult _$BulkOperationResultFromJson(Map<String, dynamic> json) {
  return _BulkOperationResult.fromJson(json);
}

/// @nodoc
mixin _$BulkOperationResult {
  int get affected => throw _privateConstructorUsedError;
  int get requested => throw _privateConstructorUsedError;

  /// Serializes this BulkOperationResult to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of BulkOperationResult
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $BulkOperationResultCopyWith<BulkOperationResult> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $BulkOperationResultCopyWith<$Res> {
  factory $BulkOperationResultCopyWith(
    BulkOperationResult value,
    $Res Function(BulkOperationResult) then,
  ) = _$BulkOperationResultCopyWithImpl<$Res, BulkOperationResult>;
  @useResult
  $Res call({int affected, int requested});
}

/// @nodoc
class _$BulkOperationResultCopyWithImpl<$Res, $Val extends BulkOperationResult>
    implements $BulkOperationResultCopyWith<$Res> {
  _$BulkOperationResultCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of BulkOperationResult
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? affected = null, Object? requested = null}) {
    return _then(
      _value.copyWith(
            affected: null == affected
                ? _value.affected
                : affected // ignore: cast_nullable_to_non_nullable
                      as int,
            requested: null == requested
                ? _value.requested
                : requested // ignore: cast_nullable_to_non_nullable
                      as int,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$BulkOperationResultImplCopyWith<$Res>
    implements $BulkOperationResultCopyWith<$Res> {
  factory _$$BulkOperationResultImplCopyWith(
    _$BulkOperationResultImpl value,
    $Res Function(_$BulkOperationResultImpl) then,
  ) = __$$BulkOperationResultImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({int affected, int requested});
}

/// @nodoc
class __$$BulkOperationResultImplCopyWithImpl<$Res>
    extends _$BulkOperationResultCopyWithImpl<$Res, _$BulkOperationResultImpl>
    implements _$$BulkOperationResultImplCopyWith<$Res> {
  __$$BulkOperationResultImplCopyWithImpl(
    _$BulkOperationResultImpl _value,
    $Res Function(_$BulkOperationResultImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of BulkOperationResult
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? affected = null, Object? requested = null}) {
    return _then(
      _$BulkOperationResultImpl(
        affected: null == affected
            ? _value.affected
            : affected // ignore: cast_nullable_to_non_nullable
                  as int,
        requested: null == requested
            ? _value.requested
            : requested // ignore: cast_nullable_to_non_nullable
                  as int,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$BulkOperationResultImpl implements _BulkOperationResult {
  const _$BulkOperationResultImpl({this.affected = 0, this.requested = 0});

  factory _$BulkOperationResultImpl.fromJson(Map<String, dynamic> json) =>
      _$$BulkOperationResultImplFromJson(json);

  @override
  @JsonKey()
  final int affected;
  @override
  @JsonKey()
  final int requested;

  @override
  String toString() {
    return 'BulkOperationResult(affected: $affected, requested: $requested)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$BulkOperationResultImpl &&
            (identical(other.affected, affected) ||
                other.affected == affected) &&
            (identical(other.requested, requested) ||
                other.requested == requested));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, affected, requested);

  /// Create a copy of BulkOperationResult
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$BulkOperationResultImplCopyWith<_$BulkOperationResultImpl> get copyWith =>
      __$$BulkOperationResultImplCopyWithImpl<_$BulkOperationResultImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$BulkOperationResultImplToJson(this);
  }
}

abstract class _BulkOperationResult implements BulkOperationResult {
  const factory _BulkOperationResult({
    final int affected,
    final int requested,
  }) = _$BulkOperationResultImpl;

  factory _BulkOperationResult.fromJson(Map<String, dynamic> json) =
      _$BulkOperationResultImpl.fromJson;

  @override
  int get affected;
  @override
  int get requested;

  /// Create a copy of BulkOperationResult
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$BulkOperationResultImplCopyWith<_$BulkOperationResultImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

PrinterCreate _$PrinterCreateFromJson(Map<String, dynamic> json) {
  return _PrinterCreate.fromJson(json);
}

/// @nodoc
mixin _$PrinterCreate {
  String get name => throw _privateConstructorUsedError;
  String get moonrakerUrl => throw _privateConstructorUsedError;
  String get apiKey => throw _privateConstructorUsedError;
  String? get activeSpoolId => throw _privateConstructorUsedError;
  bool get enabled => throw _privateConstructorUsedError;

  /// Serializes this PrinterCreate to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of PrinterCreate
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $PrinterCreateCopyWith<PrinterCreate> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $PrinterCreateCopyWith<$Res> {
  factory $PrinterCreateCopyWith(
    PrinterCreate value,
    $Res Function(PrinterCreate) then,
  ) = _$PrinterCreateCopyWithImpl<$Res, PrinterCreate>;
  @useResult
  $Res call({
    String name,
    String moonrakerUrl,
    String apiKey,
    String? activeSpoolId,
    bool enabled,
  });
}

/// @nodoc
class _$PrinterCreateCopyWithImpl<$Res, $Val extends PrinterCreate>
    implements $PrinterCreateCopyWith<$Res> {
  _$PrinterCreateCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of PrinterCreate
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? name = null,
    Object? moonrakerUrl = null,
    Object? apiKey = null,
    Object? activeSpoolId = freezed,
    Object? enabled = null,
  }) {
    return _then(
      _value.copyWith(
            name: null == name
                ? _value.name
                : name // ignore: cast_nullable_to_non_nullable
                      as String,
            moonrakerUrl: null == moonrakerUrl
                ? _value.moonrakerUrl
                : moonrakerUrl // ignore: cast_nullable_to_non_nullable
                      as String,
            apiKey: null == apiKey
                ? _value.apiKey
                : apiKey // ignore: cast_nullable_to_non_nullable
                      as String,
            activeSpoolId: freezed == activeSpoolId
                ? _value.activeSpoolId
                : activeSpoolId // ignore: cast_nullable_to_non_nullable
                      as String?,
            enabled: null == enabled
                ? _value.enabled
                : enabled // ignore: cast_nullable_to_non_nullable
                      as bool,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$PrinterCreateImplCopyWith<$Res>
    implements $PrinterCreateCopyWith<$Res> {
  factory _$$PrinterCreateImplCopyWith(
    _$PrinterCreateImpl value,
    $Res Function(_$PrinterCreateImpl) then,
  ) = __$$PrinterCreateImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    String name,
    String moonrakerUrl,
    String apiKey,
    String? activeSpoolId,
    bool enabled,
  });
}

/// @nodoc
class __$$PrinterCreateImplCopyWithImpl<$Res>
    extends _$PrinterCreateCopyWithImpl<$Res, _$PrinterCreateImpl>
    implements _$$PrinterCreateImplCopyWith<$Res> {
  __$$PrinterCreateImplCopyWithImpl(
    _$PrinterCreateImpl _value,
    $Res Function(_$PrinterCreateImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of PrinterCreate
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? name = null,
    Object? moonrakerUrl = null,
    Object? apiKey = null,
    Object? activeSpoolId = freezed,
    Object? enabled = null,
  }) {
    return _then(
      _$PrinterCreateImpl(
        name: null == name
            ? _value.name
            : name // ignore: cast_nullable_to_non_nullable
                  as String,
        moonrakerUrl: null == moonrakerUrl
            ? _value.moonrakerUrl
            : moonrakerUrl // ignore: cast_nullable_to_non_nullable
                  as String,
        apiKey: null == apiKey
            ? _value.apiKey
            : apiKey // ignore: cast_nullable_to_non_nullable
                  as String,
        activeSpoolId: freezed == activeSpoolId
            ? _value.activeSpoolId
            : activeSpoolId // ignore: cast_nullable_to_non_nullable
                  as String?,
        enabled: null == enabled
            ? _value.enabled
            : enabled // ignore: cast_nullable_to_non_nullable
                  as bool,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$PrinterCreateImpl implements _PrinterCreate {
  const _$PrinterCreateImpl({
    required this.name,
    required this.moonrakerUrl,
    this.apiKey = '',
    this.activeSpoolId,
    this.enabled = true,
  });

  factory _$PrinterCreateImpl.fromJson(Map<String, dynamic> json) =>
      _$$PrinterCreateImplFromJson(json);

  @override
  final String name;
  @override
  final String moonrakerUrl;
  @override
  @JsonKey()
  final String apiKey;
  @override
  final String? activeSpoolId;
  @override
  @JsonKey()
  final bool enabled;

  @override
  String toString() {
    return 'PrinterCreate(name: $name, moonrakerUrl: $moonrakerUrl, apiKey: $apiKey, activeSpoolId: $activeSpoolId, enabled: $enabled)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$PrinterCreateImpl &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.moonrakerUrl, moonrakerUrl) ||
                other.moonrakerUrl == moonrakerUrl) &&
            (identical(other.apiKey, apiKey) || other.apiKey == apiKey) &&
            (identical(other.activeSpoolId, activeSpoolId) ||
                other.activeSpoolId == activeSpoolId) &&
            (identical(other.enabled, enabled) || other.enabled == enabled));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    name,
    moonrakerUrl,
    apiKey,
    activeSpoolId,
    enabled,
  );

  /// Create a copy of PrinterCreate
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$PrinterCreateImplCopyWith<_$PrinterCreateImpl> get copyWith =>
      __$$PrinterCreateImplCopyWithImpl<_$PrinterCreateImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$PrinterCreateImplToJson(this);
  }
}

abstract class _PrinterCreate implements PrinterCreate {
  const factory _PrinterCreate({
    required final String name,
    required final String moonrakerUrl,
    final String apiKey,
    final String? activeSpoolId,
    final bool enabled,
  }) = _$PrinterCreateImpl;

  factory _PrinterCreate.fromJson(Map<String, dynamic> json) =
      _$PrinterCreateImpl.fromJson;

  @override
  String get name;
  @override
  String get moonrakerUrl;
  @override
  String get apiKey;
  @override
  String? get activeSpoolId;
  @override
  bool get enabled;

  /// Create a copy of PrinterCreate
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$PrinterCreateImplCopyWith<_$PrinterCreateImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

PrinterUpdate _$PrinterUpdateFromJson(Map<String, dynamic> json) {
  return _PrinterUpdate.fromJson(json);
}

/// @nodoc
mixin _$PrinterUpdate {
  String get name => throw _privateConstructorUsedError;
  String get moonrakerUrl => throw _privateConstructorUsedError;

  /// Three-state apiKey discriminator (divergence #5):
  /// - empty + [clearApiKey] = false → omit from request (keep existing)
  /// - empty + [clearApiKey] = true → emit `apiKey: ""` (clear)
  /// - non-empty → emit value (set new)
  /// The repository wraps this in `printerUpdateToJson` below so callers
  /// never have to interact with `clearApiKey` themselves.
  String get apiKey => throw _privateConstructorUsedError;
  String? get activeSpoolId => throw _privateConstructorUsedError;
  bool get clearApiKey => throw _privateConstructorUsedError;

  /// Explicit unassign flag (divergence #6). When true, the serialization
  /// helper emits `activeSpoolId: null` + `clearActiveSpool: true`.
  bool get clearActiveSpool => throw _privateConstructorUsedError;
  bool? get enabled => throw _privateConstructorUsedError;

  /// Serializes this PrinterUpdate to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of PrinterUpdate
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $PrinterUpdateCopyWith<PrinterUpdate> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $PrinterUpdateCopyWith<$Res> {
  factory $PrinterUpdateCopyWith(
    PrinterUpdate value,
    $Res Function(PrinterUpdate) then,
  ) = _$PrinterUpdateCopyWithImpl<$Res, PrinterUpdate>;
  @useResult
  $Res call({
    String name,
    String moonrakerUrl,
    String apiKey,
    String? activeSpoolId,
    bool clearApiKey,
    bool clearActiveSpool,
    bool? enabled,
  });
}

/// @nodoc
class _$PrinterUpdateCopyWithImpl<$Res, $Val extends PrinterUpdate>
    implements $PrinterUpdateCopyWith<$Res> {
  _$PrinterUpdateCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of PrinterUpdate
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? name = null,
    Object? moonrakerUrl = null,
    Object? apiKey = null,
    Object? activeSpoolId = freezed,
    Object? clearApiKey = null,
    Object? clearActiveSpool = null,
    Object? enabled = freezed,
  }) {
    return _then(
      _value.copyWith(
            name: null == name
                ? _value.name
                : name // ignore: cast_nullable_to_non_nullable
                      as String,
            moonrakerUrl: null == moonrakerUrl
                ? _value.moonrakerUrl
                : moonrakerUrl // ignore: cast_nullable_to_non_nullable
                      as String,
            apiKey: null == apiKey
                ? _value.apiKey
                : apiKey // ignore: cast_nullable_to_non_nullable
                      as String,
            activeSpoolId: freezed == activeSpoolId
                ? _value.activeSpoolId
                : activeSpoolId // ignore: cast_nullable_to_non_nullable
                      as String?,
            clearApiKey: null == clearApiKey
                ? _value.clearApiKey
                : clearApiKey // ignore: cast_nullable_to_non_nullable
                      as bool,
            clearActiveSpool: null == clearActiveSpool
                ? _value.clearActiveSpool
                : clearActiveSpool // ignore: cast_nullable_to_non_nullable
                      as bool,
            enabled: freezed == enabled
                ? _value.enabled
                : enabled // ignore: cast_nullable_to_non_nullable
                      as bool?,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$PrinterUpdateImplCopyWith<$Res>
    implements $PrinterUpdateCopyWith<$Res> {
  factory _$$PrinterUpdateImplCopyWith(
    _$PrinterUpdateImpl value,
    $Res Function(_$PrinterUpdateImpl) then,
  ) = __$$PrinterUpdateImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    String name,
    String moonrakerUrl,
    String apiKey,
    String? activeSpoolId,
    bool clearApiKey,
    bool clearActiveSpool,
    bool? enabled,
  });
}

/// @nodoc
class __$$PrinterUpdateImplCopyWithImpl<$Res>
    extends _$PrinterUpdateCopyWithImpl<$Res, _$PrinterUpdateImpl>
    implements _$$PrinterUpdateImplCopyWith<$Res> {
  __$$PrinterUpdateImplCopyWithImpl(
    _$PrinterUpdateImpl _value,
    $Res Function(_$PrinterUpdateImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of PrinterUpdate
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? name = null,
    Object? moonrakerUrl = null,
    Object? apiKey = null,
    Object? activeSpoolId = freezed,
    Object? clearApiKey = null,
    Object? clearActiveSpool = null,
    Object? enabled = freezed,
  }) {
    return _then(
      _$PrinterUpdateImpl(
        name: null == name
            ? _value.name
            : name // ignore: cast_nullable_to_non_nullable
                  as String,
        moonrakerUrl: null == moonrakerUrl
            ? _value.moonrakerUrl
            : moonrakerUrl // ignore: cast_nullable_to_non_nullable
                  as String,
        apiKey: null == apiKey
            ? _value.apiKey
            : apiKey // ignore: cast_nullable_to_non_nullable
                  as String,
        activeSpoolId: freezed == activeSpoolId
            ? _value.activeSpoolId
            : activeSpoolId // ignore: cast_nullable_to_non_nullable
                  as String?,
        clearApiKey: null == clearApiKey
            ? _value.clearApiKey
            : clearApiKey // ignore: cast_nullable_to_non_nullable
                  as bool,
        clearActiveSpool: null == clearActiveSpool
            ? _value.clearActiveSpool
            : clearActiveSpool // ignore: cast_nullable_to_non_nullable
                  as bool,
        enabled: freezed == enabled
            ? _value.enabled
            : enabled // ignore: cast_nullable_to_non_nullable
                  as bool?,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$PrinterUpdateImpl implements _PrinterUpdate {
  const _$PrinterUpdateImpl({
    this.name = '',
    this.moonrakerUrl = '',
    this.apiKey = '',
    this.activeSpoolId,
    this.clearApiKey = false,
    this.clearActiveSpool = false,
    this.enabled,
  });

  factory _$PrinterUpdateImpl.fromJson(Map<String, dynamic> json) =>
      _$$PrinterUpdateImplFromJson(json);

  @override
  @JsonKey()
  final String name;
  @override
  @JsonKey()
  final String moonrakerUrl;

  /// Three-state apiKey discriminator (divergence #5):
  /// - empty + [clearApiKey] = false → omit from request (keep existing)
  /// - empty + [clearApiKey] = true → emit `apiKey: ""` (clear)
  /// - non-empty → emit value (set new)
  /// The repository wraps this in `printerUpdateToJson` below so callers
  /// never have to interact with `clearApiKey` themselves.
  @override
  @JsonKey()
  final String apiKey;
  @override
  final String? activeSpoolId;
  @override
  @JsonKey()
  final bool clearApiKey;

  /// Explicit unassign flag (divergence #6). When true, the serialization
  /// helper emits `activeSpoolId: null` + `clearActiveSpool: true`.
  @override
  @JsonKey()
  final bool clearActiveSpool;
  @override
  final bool? enabled;

  @override
  String toString() {
    return 'PrinterUpdate(name: $name, moonrakerUrl: $moonrakerUrl, apiKey: $apiKey, activeSpoolId: $activeSpoolId, clearApiKey: $clearApiKey, clearActiveSpool: $clearActiveSpool, enabled: $enabled)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$PrinterUpdateImpl &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.moonrakerUrl, moonrakerUrl) ||
                other.moonrakerUrl == moonrakerUrl) &&
            (identical(other.apiKey, apiKey) || other.apiKey == apiKey) &&
            (identical(other.activeSpoolId, activeSpoolId) ||
                other.activeSpoolId == activeSpoolId) &&
            (identical(other.clearApiKey, clearApiKey) ||
                other.clearApiKey == clearApiKey) &&
            (identical(other.clearActiveSpool, clearActiveSpool) ||
                other.clearActiveSpool == clearActiveSpool) &&
            (identical(other.enabled, enabled) || other.enabled == enabled));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    name,
    moonrakerUrl,
    apiKey,
    activeSpoolId,
    clearApiKey,
    clearActiveSpool,
    enabled,
  );

  /// Create a copy of PrinterUpdate
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$PrinterUpdateImplCopyWith<_$PrinterUpdateImpl> get copyWith =>
      __$$PrinterUpdateImplCopyWithImpl<_$PrinterUpdateImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$PrinterUpdateImplToJson(this);
  }
}

abstract class _PrinterUpdate implements PrinterUpdate {
  const factory _PrinterUpdate({
    final String name,
    final String moonrakerUrl,
    final String apiKey,
    final String? activeSpoolId,
    final bool clearApiKey,
    final bool clearActiveSpool,
    final bool? enabled,
  }) = _$PrinterUpdateImpl;

  factory _PrinterUpdate.fromJson(Map<String, dynamic> json) =
      _$PrinterUpdateImpl.fromJson;

  @override
  String get name;
  @override
  String get moonrakerUrl;

  /// Three-state apiKey discriminator (divergence #5):
  /// - empty + [clearApiKey] = false → omit from request (keep existing)
  /// - empty + [clearApiKey] = true → emit `apiKey: ""` (clear)
  /// - non-empty → emit value (set new)
  /// The repository wraps this in `printerUpdateToJson` below so callers
  /// never have to interact with `clearApiKey` themselves.
  @override
  String get apiKey;
  @override
  String? get activeSpoolId;
  @override
  bool get clearApiKey;

  /// Explicit unassign flag (divergence #6). When true, the serialization
  /// helper emits `activeSpoolId: null` + `clearActiveSpool: true`.
  @override
  bool get clearActiveSpool;
  @override
  bool? get enabled;

  /// Create a copy of PrinterUpdate
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$PrinterUpdateImplCopyWith<_$PrinterUpdateImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

PrinterOut _$PrinterOutFromJson(Map<String, dynamic> json) {
  return _PrinterOut.fromJson(json);
}

/// @nodoc
mixin _$PrinterOut {
  String get id => throw _privateConstructorUsedError;
  String get name => throw _privateConstructorUsedError;
  String get moonrakerUrl => throw _privateConstructorUsedError;

  /// True iff an API key is stored. The key itself is NEVER returned by
  /// the server (divergence #5 — Sensitive flag). Editing the printer uses
  /// the three-state picker driven by [PrinterUpdate.clearApiKey].
  bool get hasApiKey => throw _privateConstructorUsedError;
  bool get enabled => throw _privateConstructorUsedError;

  /// One of: disconnected, connecting, ready, printing, paused, error.
  /// `status` and `lastError` are overlaid from the live PrinterManager on
  /// every GET (divergence #8) so they may briefly read `disconnected`
  /// after a host restart until the WebSocket reconnects.
  String get status => throw _privateConstructorUsedError;
  String get lastError => throw _privateConstructorUsedError;
  String? get activeSpoolId => throw _privateConstructorUsedError;
  String get activeSpoolName => throw _privateConstructorUsedError;
  @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
  DateTime? get createdAt => throw _privateConstructorUsedError;
  @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
  DateTime? get updatedAt => throw _privateConstructorUsedError;

  /// Serializes this PrinterOut to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of PrinterOut
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $PrinterOutCopyWith<PrinterOut> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $PrinterOutCopyWith<$Res> {
  factory $PrinterOutCopyWith(
    PrinterOut value,
    $Res Function(PrinterOut) then,
  ) = _$PrinterOutCopyWithImpl<$Res, PrinterOut>;
  @useResult
  $Res call({
    String id,
    String name,
    String moonrakerUrl,
    bool hasApiKey,
    bool enabled,
    String status,
    String lastError,
    String? activeSpoolId,
    String activeSpoolName,
    @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
    DateTime? createdAt,
    @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
    DateTime? updatedAt,
  });
}

/// @nodoc
class _$PrinterOutCopyWithImpl<$Res, $Val extends PrinterOut>
    implements $PrinterOutCopyWith<$Res> {
  _$PrinterOutCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of PrinterOut
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? name = null,
    Object? moonrakerUrl = null,
    Object? hasApiKey = null,
    Object? enabled = null,
    Object? status = null,
    Object? lastError = null,
    Object? activeSpoolId = freezed,
    Object? activeSpoolName = null,
    Object? createdAt = freezed,
    Object? updatedAt = freezed,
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
            moonrakerUrl: null == moonrakerUrl
                ? _value.moonrakerUrl
                : moonrakerUrl // ignore: cast_nullable_to_non_nullable
                      as String,
            hasApiKey: null == hasApiKey
                ? _value.hasApiKey
                : hasApiKey // ignore: cast_nullable_to_non_nullable
                      as bool,
            enabled: null == enabled
                ? _value.enabled
                : enabled // ignore: cast_nullable_to_non_nullable
                      as bool,
            status: null == status
                ? _value.status
                : status // ignore: cast_nullable_to_non_nullable
                      as String,
            lastError: null == lastError
                ? _value.lastError
                : lastError // ignore: cast_nullable_to_non_nullable
                      as String,
            activeSpoolId: freezed == activeSpoolId
                ? _value.activeSpoolId
                : activeSpoolId // ignore: cast_nullable_to_non_nullable
                      as String?,
            activeSpoolName: null == activeSpoolName
                ? _value.activeSpoolName
                : activeSpoolName // ignore: cast_nullable_to_non_nullable
                      as String,
            createdAt: freezed == createdAt
                ? _value.createdAt
                : createdAt // ignore: cast_nullable_to_non_nullable
                      as DateTime?,
            updatedAt: freezed == updatedAt
                ? _value.updatedAt
                : updatedAt // ignore: cast_nullable_to_non_nullable
                      as DateTime?,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$PrinterOutImplCopyWith<$Res>
    implements $PrinterOutCopyWith<$Res> {
  factory _$$PrinterOutImplCopyWith(
    _$PrinterOutImpl value,
    $Res Function(_$PrinterOutImpl) then,
  ) = __$$PrinterOutImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    String id,
    String name,
    String moonrakerUrl,
    bool hasApiKey,
    bool enabled,
    String status,
    String lastError,
    String? activeSpoolId,
    String activeSpoolName,
    @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
    DateTime? createdAt,
    @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
    DateTime? updatedAt,
  });
}

/// @nodoc
class __$$PrinterOutImplCopyWithImpl<$Res>
    extends _$PrinterOutCopyWithImpl<$Res, _$PrinterOutImpl>
    implements _$$PrinterOutImplCopyWith<$Res> {
  __$$PrinterOutImplCopyWithImpl(
    _$PrinterOutImpl _value,
    $Res Function(_$PrinterOutImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of PrinterOut
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? name = null,
    Object? moonrakerUrl = null,
    Object? hasApiKey = null,
    Object? enabled = null,
    Object? status = null,
    Object? lastError = null,
    Object? activeSpoolId = freezed,
    Object? activeSpoolName = null,
    Object? createdAt = freezed,
    Object? updatedAt = freezed,
  }) {
    return _then(
      _$PrinterOutImpl(
        id: null == id
            ? _value.id
            : id // ignore: cast_nullable_to_non_nullable
                  as String,
        name: null == name
            ? _value.name
            : name // ignore: cast_nullable_to_non_nullable
                  as String,
        moonrakerUrl: null == moonrakerUrl
            ? _value.moonrakerUrl
            : moonrakerUrl // ignore: cast_nullable_to_non_nullable
                  as String,
        hasApiKey: null == hasApiKey
            ? _value.hasApiKey
            : hasApiKey // ignore: cast_nullable_to_non_nullable
                  as bool,
        enabled: null == enabled
            ? _value.enabled
            : enabled // ignore: cast_nullable_to_non_nullable
                  as bool,
        status: null == status
            ? _value.status
            : status // ignore: cast_nullable_to_non_nullable
                  as String,
        lastError: null == lastError
            ? _value.lastError
            : lastError // ignore: cast_nullable_to_non_nullable
                  as String,
        activeSpoolId: freezed == activeSpoolId
            ? _value.activeSpoolId
            : activeSpoolId // ignore: cast_nullable_to_non_nullable
                  as String?,
        activeSpoolName: null == activeSpoolName
            ? _value.activeSpoolName
            : activeSpoolName // ignore: cast_nullable_to_non_nullable
                  as String,
        createdAt: freezed == createdAt
            ? _value.createdAt
            : createdAt // ignore: cast_nullable_to_non_nullable
                  as DateTime?,
        updatedAt: freezed == updatedAt
            ? _value.updatedAt
            : updatedAt // ignore: cast_nullable_to_non_nullable
                  as DateTime?,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$PrinterOutImpl implements _PrinterOut {
  const _$PrinterOutImpl({
    required this.id,
    this.name = '',
    this.moonrakerUrl = '',
    this.hasApiKey = false,
    this.enabled = true,
    this.status = 'disconnected',
    this.lastError = '',
    this.activeSpoolId,
    this.activeSpoolName = '',
    @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
    this.createdAt,
    @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
    this.updatedAt,
  });

  factory _$PrinterOutImpl.fromJson(Map<String, dynamic> json) =>
      _$$PrinterOutImplFromJson(json);

  @override
  final String id;
  @override
  @JsonKey()
  final String name;
  @override
  @JsonKey()
  final String moonrakerUrl;

  /// True iff an API key is stored. The key itself is NEVER returned by
  /// the server (divergence #5 — Sensitive flag). Editing the printer uses
  /// the three-state picker driven by [PrinterUpdate.clearApiKey].
  @override
  @JsonKey()
  final bool hasApiKey;
  @override
  @JsonKey()
  final bool enabled;

  /// One of: disconnected, connecting, ready, printing, paused, error.
  /// `status` and `lastError` are overlaid from the live PrinterManager on
  /// every GET (divergence #8) so they may briefly read `disconnected`
  /// after a host restart until the WebSocket reconnects.
  @override
  @JsonKey()
  final String status;
  @override
  @JsonKey()
  final String lastError;
  @override
  final String? activeSpoolId;
  @override
  @JsonKey()
  final String activeSpoolName;
  @override
  @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
  final DateTime? createdAt;
  @override
  @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
  final DateTime? updatedAt;

  @override
  String toString() {
    return 'PrinterOut(id: $id, name: $name, moonrakerUrl: $moonrakerUrl, hasApiKey: $hasApiKey, enabled: $enabled, status: $status, lastError: $lastError, activeSpoolId: $activeSpoolId, activeSpoolName: $activeSpoolName, createdAt: $createdAt, updatedAt: $updatedAt)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$PrinterOutImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.moonrakerUrl, moonrakerUrl) ||
                other.moonrakerUrl == moonrakerUrl) &&
            (identical(other.hasApiKey, hasApiKey) ||
                other.hasApiKey == hasApiKey) &&
            (identical(other.enabled, enabled) || other.enabled == enabled) &&
            (identical(other.status, status) || other.status == status) &&
            (identical(other.lastError, lastError) ||
                other.lastError == lastError) &&
            (identical(other.activeSpoolId, activeSpoolId) ||
                other.activeSpoolId == activeSpoolId) &&
            (identical(other.activeSpoolName, activeSpoolName) ||
                other.activeSpoolName == activeSpoolName) &&
            (identical(other.createdAt, createdAt) ||
                other.createdAt == createdAt) &&
            (identical(other.updatedAt, updatedAt) ||
                other.updatedAt == updatedAt));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    id,
    name,
    moonrakerUrl,
    hasApiKey,
    enabled,
    status,
    lastError,
    activeSpoolId,
    activeSpoolName,
    createdAt,
    updatedAt,
  );

  /// Create a copy of PrinterOut
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$PrinterOutImplCopyWith<_$PrinterOutImpl> get copyWith =>
      __$$PrinterOutImplCopyWithImpl<_$PrinterOutImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$PrinterOutImplToJson(this);
  }
}

abstract class _PrinterOut implements PrinterOut {
  const factory _PrinterOut({
    required final String id,
    final String name,
    final String moonrakerUrl,
    final bool hasApiKey,
    final bool enabled,
    final String status,
    final String lastError,
    final String? activeSpoolId,
    final String activeSpoolName,
    @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
    final DateTime? createdAt,
    @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
    final DateTime? updatedAt,
  }) = _$PrinterOutImpl;

  factory _PrinterOut.fromJson(Map<String, dynamic> json) =
      _$PrinterOutImpl.fromJson;

  @override
  String get id;
  @override
  String get name;
  @override
  String get moonrakerUrl;

  /// True iff an API key is stored. The key itself is NEVER returned by
  /// the server (divergence #5 — Sensitive flag). Editing the printer uses
  /// the three-state picker driven by [PrinterUpdate.clearApiKey].
  @override
  bool get hasApiKey;
  @override
  bool get enabled;

  /// One of: disconnected, connecting, ready, printing, paused, error.
  /// `status` and `lastError` are overlaid from the live PrinterManager on
  /// every GET (divergence #8) so they may briefly read `disconnected`
  /// after a host restart until the WebSocket reconnects.
  @override
  String get status;
  @override
  String get lastError;
  @override
  String? get activeSpoolId;
  @override
  String get activeSpoolName;
  @override
  @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
  DateTime? get createdAt;
  @override
  @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
  DateTime? get updatedAt;

  /// Create a copy of PrinterOut
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$PrinterOutImplCopyWith<_$PrinterOutImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

PrinterTestResult _$PrinterTestResultFromJson(Map<String, dynamic> json) {
  return _PrinterTestResult.fromJson(json);
}

/// @nodoc
mixin _$PrinterTestResult {
  bool get success => throw _privateConstructorUsedError;
  String get message => throw _privateConstructorUsedError;
  String get version => throw _privateConstructorUsedError;

  /// Serializes this PrinterTestResult to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of PrinterTestResult
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $PrinterTestResultCopyWith<PrinterTestResult> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $PrinterTestResultCopyWith<$Res> {
  factory $PrinterTestResultCopyWith(
    PrinterTestResult value,
    $Res Function(PrinterTestResult) then,
  ) = _$PrinterTestResultCopyWithImpl<$Res, PrinterTestResult>;
  @useResult
  $Res call({bool success, String message, String version});
}

/// @nodoc
class _$PrinterTestResultCopyWithImpl<$Res, $Val extends PrinterTestResult>
    implements $PrinterTestResultCopyWith<$Res> {
  _$PrinterTestResultCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of PrinterTestResult
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? success = null,
    Object? message = null,
    Object? version = null,
  }) {
    return _then(
      _value.copyWith(
            success: null == success
                ? _value.success
                : success // ignore: cast_nullable_to_non_nullable
                      as bool,
            message: null == message
                ? _value.message
                : message // ignore: cast_nullable_to_non_nullable
                      as String,
            version: null == version
                ? _value.version
                : version // ignore: cast_nullable_to_non_nullable
                      as String,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$PrinterTestResultImplCopyWith<$Res>
    implements $PrinterTestResultCopyWith<$Res> {
  factory _$$PrinterTestResultImplCopyWith(
    _$PrinterTestResultImpl value,
    $Res Function(_$PrinterTestResultImpl) then,
  ) = __$$PrinterTestResultImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({bool success, String message, String version});
}

/// @nodoc
class __$$PrinterTestResultImplCopyWithImpl<$Res>
    extends _$PrinterTestResultCopyWithImpl<$Res, _$PrinterTestResultImpl>
    implements _$$PrinterTestResultImplCopyWith<$Res> {
  __$$PrinterTestResultImplCopyWithImpl(
    _$PrinterTestResultImpl _value,
    $Res Function(_$PrinterTestResultImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of PrinterTestResult
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? success = null,
    Object? message = null,
    Object? version = null,
  }) {
    return _then(
      _$PrinterTestResultImpl(
        success: null == success
            ? _value.success
            : success // ignore: cast_nullable_to_non_nullable
                  as bool,
        message: null == message
            ? _value.message
            : message // ignore: cast_nullable_to_non_nullable
                  as String,
        version: null == version
            ? _value.version
            : version // ignore: cast_nullable_to_non_nullable
                  as String,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$PrinterTestResultImpl implements _PrinterTestResult {
  const _$PrinterTestResultImpl({
    this.success = false,
    this.message = '',
    this.version = '',
  });

  factory _$PrinterTestResultImpl.fromJson(Map<String, dynamic> json) =>
      _$$PrinterTestResultImplFromJson(json);

  @override
  @JsonKey()
  final bool success;
  @override
  @JsonKey()
  final String message;
  @override
  @JsonKey()
  final String version;

  @override
  String toString() {
    return 'PrinterTestResult(success: $success, message: $message, version: $version)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$PrinterTestResultImpl &&
            (identical(other.success, success) || other.success == success) &&
            (identical(other.message, message) || other.message == message) &&
            (identical(other.version, version) || other.version == version));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, success, message, version);

  /// Create a copy of PrinterTestResult
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$PrinterTestResultImplCopyWith<_$PrinterTestResultImpl> get copyWith =>
      __$$PrinterTestResultImplCopyWithImpl<_$PrinterTestResultImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$PrinterTestResultImplToJson(this);
  }
}

abstract class _PrinterTestResult implements PrinterTestResult {
  const factory _PrinterTestResult({
    final bool success,
    final String message,
    final String version,
  }) = _$PrinterTestResultImpl;

  factory _PrinterTestResult.fromJson(Map<String, dynamic> json) =
      _$PrinterTestResultImpl.fromJson;

  @override
  bool get success;
  @override
  String get message;
  @override
  String get version;

  /// Create a copy of PrinterTestResult
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$PrinterTestResultImplCopyWith<_$PrinterTestResultImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

BackupExportResponse _$BackupExportResponseFromJson(Map<String, dynamic> json) {
  return _BackupExportResponse.fromJson(json);
}

/// @nodoc
mixin _$BackupExportResponse {
  int get version => throw _privateConstructorUsedError;
  @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
  DateTime? get exportedAt => throw _privateConstructorUsedError;
  List<dynamic> get filaments => throw _privateConstructorUsedError;
  List<dynamic> get spools => throw _privateConstructorUsedError;
  List<dynamic> get printJobs => throw _privateConstructorUsedError;
  List<dynamic> get manufacturers => throw _privateConstructorUsedError;
  Map<String, dynamic> get settings => throw _privateConstructorUsedError;
  List<dynamic> get extraFieldDefs => throw _privateConstructorUsedError;

  /// Serializes this BackupExportResponse to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of BackupExportResponse
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $BackupExportResponseCopyWith<BackupExportResponse> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $BackupExportResponseCopyWith<$Res> {
  factory $BackupExportResponseCopyWith(
    BackupExportResponse value,
    $Res Function(BackupExportResponse) then,
  ) = _$BackupExportResponseCopyWithImpl<$Res, BackupExportResponse>;
  @useResult
  $Res call({
    int version,
    @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
    DateTime? exportedAt,
    List<dynamic> filaments,
    List<dynamic> spools,
    List<dynamic> printJobs,
    List<dynamic> manufacturers,
    Map<String, dynamic> settings,
    List<dynamic> extraFieldDefs,
  });
}

/// @nodoc
class _$BackupExportResponseCopyWithImpl<
  $Res,
  $Val extends BackupExportResponse
>
    implements $BackupExportResponseCopyWith<$Res> {
  _$BackupExportResponseCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of BackupExportResponse
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? version = null,
    Object? exportedAt = freezed,
    Object? filaments = null,
    Object? spools = null,
    Object? printJobs = null,
    Object? manufacturers = null,
    Object? settings = null,
    Object? extraFieldDefs = null,
  }) {
    return _then(
      _value.copyWith(
            version: null == version
                ? _value.version
                : version // ignore: cast_nullable_to_non_nullable
                      as int,
            exportedAt: freezed == exportedAt
                ? _value.exportedAt
                : exportedAt // ignore: cast_nullable_to_non_nullable
                      as DateTime?,
            filaments: null == filaments
                ? _value.filaments
                : filaments // ignore: cast_nullable_to_non_nullable
                      as List<dynamic>,
            spools: null == spools
                ? _value.spools
                : spools // ignore: cast_nullable_to_non_nullable
                      as List<dynamic>,
            printJobs: null == printJobs
                ? _value.printJobs
                : printJobs // ignore: cast_nullable_to_non_nullable
                      as List<dynamic>,
            manufacturers: null == manufacturers
                ? _value.manufacturers
                : manufacturers // ignore: cast_nullable_to_non_nullable
                      as List<dynamic>,
            settings: null == settings
                ? _value.settings
                : settings // ignore: cast_nullable_to_non_nullable
                      as Map<String, dynamic>,
            extraFieldDefs: null == extraFieldDefs
                ? _value.extraFieldDefs
                : extraFieldDefs // ignore: cast_nullable_to_non_nullable
                      as List<dynamic>,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$BackupExportResponseImplCopyWith<$Res>
    implements $BackupExportResponseCopyWith<$Res> {
  factory _$$BackupExportResponseImplCopyWith(
    _$BackupExportResponseImpl value,
    $Res Function(_$BackupExportResponseImpl) then,
  ) = __$$BackupExportResponseImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    int version,
    @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
    DateTime? exportedAt,
    List<dynamic> filaments,
    List<dynamic> spools,
    List<dynamic> printJobs,
    List<dynamic> manufacturers,
    Map<String, dynamic> settings,
    List<dynamic> extraFieldDefs,
  });
}

/// @nodoc
class __$$BackupExportResponseImplCopyWithImpl<$Res>
    extends _$BackupExportResponseCopyWithImpl<$Res, _$BackupExportResponseImpl>
    implements _$$BackupExportResponseImplCopyWith<$Res> {
  __$$BackupExportResponseImplCopyWithImpl(
    _$BackupExportResponseImpl _value,
    $Res Function(_$BackupExportResponseImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of BackupExportResponse
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? version = null,
    Object? exportedAt = freezed,
    Object? filaments = null,
    Object? spools = null,
    Object? printJobs = null,
    Object? manufacturers = null,
    Object? settings = null,
    Object? extraFieldDefs = null,
  }) {
    return _then(
      _$BackupExportResponseImpl(
        version: null == version
            ? _value.version
            : version // ignore: cast_nullable_to_non_nullable
                  as int,
        exportedAt: freezed == exportedAt
            ? _value.exportedAt
            : exportedAt // ignore: cast_nullable_to_non_nullable
                  as DateTime?,
        filaments: null == filaments
            ? _value._filaments
            : filaments // ignore: cast_nullable_to_non_nullable
                  as List<dynamic>,
        spools: null == spools
            ? _value._spools
            : spools // ignore: cast_nullable_to_non_nullable
                  as List<dynamic>,
        printJobs: null == printJobs
            ? _value._printJobs
            : printJobs // ignore: cast_nullable_to_non_nullable
                  as List<dynamic>,
        manufacturers: null == manufacturers
            ? _value._manufacturers
            : manufacturers // ignore: cast_nullable_to_non_nullable
                  as List<dynamic>,
        settings: null == settings
            ? _value._settings
            : settings // ignore: cast_nullable_to_non_nullable
                  as Map<String, dynamic>,
        extraFieldDefs: null == extraFieldDefs
            ? _value._extraFieldDefs
            : extraFieldDefs // ignore: cast_nullable_to_non_nullable
                  as List<dynamic>,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$BackupExportResponseImpl implements _BackupExportResponse {
  const _$BackupExportResponseImpl({
    this.version = 1,
    @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
    this.exportedAt,
    final List<dynamic> filaments = const <dynamic>[],
    final List<dynamic> spools = const <dynamic>[],
    final List<dynamic> printJobs = const <dynamic>[],
    final List<dynamic> manufacturers = const <dynamic>[],
    final Map<String, dynamic> settings = const <String, dynamic>{},
    final List<dynamic> extraFieldDefs = const <dynamic>[],
  }) : _filaments = filaments,
       _spools = spools,
       _printJobs = printJobs,
       _manufacturers = manufacturers,
       _settings = settings,
       _extraFieldDefs = extraFieldDefs;

  factory _$BackupExportResponseImpl.fromJson(Map<String, dynamic> json) =>
      _$$BackupExportResponseImplFromJson(json);

  @override
  @JsonKey()
  final int version;
  @override
  @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
  final DateTime? exportedAt;
  final List<dynamic> _filaments;
  @override
  @JsonKey()
  List<dynamic> get filaments {
    if (_filaments is EqualUnmodifiableListView) return _filaments;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_filaments);
  }

  final List<dynamic> _spools;
  @override
  @JsonKey()
  List<dynamic> get spools {
    if (_spools is EqualUnmodifiableListView) return _spools;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_spools);
  }

  final List<dynamic> _printJobs;
  @override
  @JsonKey()
  List<dynamic> get printJobs {
    if (_printJobs is EqualUnmodifiableListView) return _printJobs;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_printJobs);
  }

  final List<dynamic> _manufacturers;
  @override
  @JsonKey()
  List<dynamic> get manufacturers {
    if (_manufacturers is EqualUnmodifiableListView) return _manufacturers;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_manufacturers);
  }

  final Map<String, dynamic> _settings;
  @override
  @JsonKey()
  Map<String, dynamic> get settings {
    if (_settings is EqualUnmodifiableMapView) return _settings;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableMapView(_settings);
  }

  final List<dynamic> _extraFieldDefs;
  @override
  @JsonKey()
  List<dynamic> get extraFieldDefs {
    if (_extraFieldDefs is EqualUnmodifiableListView) return _extraFieldDefs;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_extraFieldDefs);
  }

  @override
  String toString() {
    return 'BackupExportResponse(version: $version, exportedAt: $exportedAt, filaments: $filaments, spools: $spools, printJobs: $printJobs, manufacturers: $manufacturers, settings: $settings, extraFieldDefs: $extraFieldDefs)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$BackupExportResponseImpl &&
            (identical(other.version, version) || other.version == version) &&
            (identical(other.exportedAt, exportedAt) ||
                other.exportedAt == exportedAt) &&
            const DeepCollectionEquality().equals(
              other._filaments,
              _filaments,
            ) &&
            const DeepCollectionEquality().equals(other._spools, _spools) &&
            const DeepCollectionEquality().equals(
              other._printJobs,
              _printJobs,
            ) &&
            const DeepCollectionEquality().equals(
              other._manufacturers,
              _manufacturers,
            ) &&
            const DeepCollectionEquality().equals(other._settings, _settings) &&
            const DeepCollectionEquality().equals(
              other._extraFieldDefs,
              _extraFieldDefs,
            ));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    version,
    exportedAt,
    const DeepCollectionEquality().hash(_filaments),
    const DeepCollectionEquality().hash(_spools),
    const DeepCollectionEquality().hash(_printJobs),
    const DeepCollectionEquality().hash(_manufacturers),
    const DeepCollectionEquality().hash(_settings),
    const DeepCollectionEquality().hash(_extraFieldDefs),
  );

  /// Create a copy of BackupExportResponse
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$BackupExportResponseImplCopyWith<_$BackupExportResponseImpl>
  get copyWith =>
      __$$BackupExportResponseImplCopyWithImpl<_$BackupExportResponseImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$BackupExportResponseImplToJson(this);
  }
}

abstract class _BackupExportResponse implements BackupExportResponse {
  const factory _BackupExportResponse({
    final int version,
    @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
    final DateTime? exportedAt,
    final List<dynamic> filaments,
    final List<dynamic> spools,
    final List<dynamic> printJobs,
    final List<dynamic> manufacturers,
    final Map<String, dynamic> settings,
    final List<dynamic> extraFieldDefs,
  }) = _$BackupExportResponseImpl;

  factory _BackupExportResponse.fromJson(Map<String, dynamic> json) =
      _$BackupExportResponseImpl.fromJson;

  @override
  int get version;
  @override
  @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
  DateTime? get exportedAt;
  @override
  List<dynamic> get filaments;
  @override
  List<dynamic> get spools;
  @override
  List<dynamic> get printJobs;
  @override
  List<dynamic> get manufacturers;
  @override
  Map<String, dynamic> get settings;
  @override
  List<dynamic> get extraFieldDefs;

  /// Create a copy of BackupExportResponse
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$BackupExportResponseImplCopyWith<_$BackupExportResponseImpl>
  get copyWith => throw _privateConstructorUsedError;
}

BackupImportResult _$BackupImportResultFromJson(Map<String, dynamic> json) {
  return _BackupImportResult.fromJson(json);
}

/// @nodoc
mixin _$BackupImportResult {
  int get imported => throw _privateConstructorUsedError;
  int get skipped => throw _privateConstructorUsedError;
  List<String> get errors => throw _privateConstructorUsedError;

  /// Serializes this BackupImportResult to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of BackupImportResult
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $BackupImportResultCopyWith<BackupImportResult> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $BackupImportResultCopyWith<$Res> {
  factory $BackupImportResultCopyWith(
    BackupImportResult value,
    $Res Function(BackupImportResult) then,
  ) = _$BackupImportResultCopyWithImpl<$Res, BackupImportResult>;
  @useResult
  $Res call({int imported, int skipped, List<String> errors});
}

/// @nodoc
class _$BackupImportResultCopyWithImpl<$Res, $Val extends BackupImportResult>
    implements $BackupImportResultCopyWith<$Res> {
  _$BackupImportResultCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of BackupImportResult
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? imported = null,
    Object? skipped = null,
    Object? errors = null,
  }) {
    return _then(
      _value.copyWith(
            imported: null == imported
                ? _value.imported
                : imported // ignore: cast_nullable_to_non_nullable
                      as int,
            skipped: null == skipped
                ? _value.skipped
                : skipped // ignore: cast_nullable_to_non_nullable
                      as int,
            errors: null == errors
                ? _value.errors
                : errors // ignore: cast_nullable_to_non_nullable
                      as List<String>,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$BackupImportResultImplCopyWith<$Res>
    implements $BackupImportResultCopyWith<$Res> {
  factory _$$BackupImportResultImplCopyWith(
    _$BackupImportResultImpl value,
    $Res Function(_$BackupImportResultImpl) then,
  ) = __$$BackupImportResultImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({int imported, int skipped, List<String> errors});
}

/// @nodoc
class __$$BackupImportResultImplCopyWithImpl<$Res>
    extends _$BackupImportResultCopyWithImpl<$Res, _$BackupImportResultImpl>
    implements _$$BackupImportResultImplCopyWith<$Res> {
  __$$BackupImportResultImplCopyWithImpl(
    _$BackupImportResultImpl _value,
    $Res Function(_$BackupImportResultImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of BackupImportResult
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? imported = null,
    Object? skipped = null,
    Object? errors = null,
  }) {
    return _then(
      _$BackupImportResultImpl(
        imported: null == imported
            ? _value.imported
            : imported // ignore: cast_nullable_to_non_nullable
                  as int,
        skipped: null == skipped
            ? _value.skipped
            : skipped // ignore: cast_nullable_to_non_nullable
                  as int,
        errors: null == errors
            ? _value._errors
            : errors // ignore: cast_nullable_to_non_nullable
                  as List<String>,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$BackupImportResultImpl implements _BackupImportResult {
  const _$BackupImportResultImpl({
    this.imported = 0,
    this.skipped = 0,
    final List<String> errors = const <String>[],
  }) : _errors = errors;

  factory _$BackupImportResultImpl.fromJson(Map<String, dynamic> json) =>
      _$$BackupImportResultImplFromJson(json);

  @override
  @JsonKey()
  final int imported;
  @override
  @JsonKey()
  final int skipped;
  final List<String> _errors;
  @override
  @JsonKey()
  List<String> get errors {
    if (_errors is EqualUnmodifiableListView) return _errors;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_errors);
  }

  @override
  String toString() {
    return 'BackupImportResult(imported: $imported, skipped: $skipped, errors: $errors)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$BackupImportResultImpl &&
            (identical(other.imported, imported) ||
                other.imported == imported) &&
            (identical(other.skipped, skipped) || other.skipped == skipped) &&
            const DeepCollectionEquality().equals(other._errors, _errors));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    imported,
    skipped,
    const DeepCollectionEquality().hash(_errors),
  );

  /// Create a copy of BackupImportResult
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$BackupImportResultImplCopyWith<_$BackupImportResultImpl> get copyWith =>
      __$$BackupImportResultImplCopyWithImpl<_$BackupImportResultImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$BackupImportResultImplToJson(this);
  }
}

abstract class _BackupImportResult implements BackupImportResult {
  const factory _BackupImportResult({
    final int imported,
    final int skipped,
    final List<String> errors,
  }) = _$BackupImportResultImpl;

  factory _BackupImportResult.fromJson(Map<String, dynamic> json) =
      _$BackupImportResultImpl.fromJson;

  @override
  int get imported;
  @override
  int get skipped;
  @override
  List<String> get errors;

  /// Create a copy of BackupImportResult
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$BackupImportResultImplCopyWith<_$BackupImportResultImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

ExtraFieldDefCreate _$ExtraFieldDefCreateFromJson(Map<String, dynamic> json) {
  return _ExtraFieldDefCreate.fromJson(json);
}

/// @nodoc
mixin _$ExtraFieldDefCreate {
  @JsonKey(name: 'entityType')
  String get entityType => throw _privateConstructorUsedError;
  String get name => throw _privateConstructorUsedError;
  @JsonKey(name: 'fieldType')
  String get fieldType => throw _privateConstructorUsedError;
  String? get unit => throw _privateConstructorUsedError;
  @JsonKey(name: 'defaultValue')
  String? get defaultValue => throw _privateConstructorUsedError;
  List<String> get choices => throw _privateConstructorUsedError;
  bool get multiChoice => throw _privateConstructorUsedError;
  @JsonKey(name: 'sortOrder')
  int get sortOrder => throw _privateConstructorUsedError;

  /// Serializes this ExtraFieldDefCreate to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of ExtraFieldDefCreate
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $ExtraFieldDefCreateCopyWith<ExtraFieldDefCreate> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $ExtraFieldDefCreateCopyWith<$Res> {
  factory $ExtraFieldDefCreateCopyWith(
    ExtraFieldDefCreate value,
    $Res Function(ExtraFieldDefCreate) then,
  ) = _$ExtraFieldDefCreateCopyWithImpl<$Res, ExtraFieldDefCreate>;
  @useResult
  $Res call({
    @JsonKey(name: 'entityType') String entityType,
    String name,
    @JsonKey(name: 'fieldType') String fieldType,
    String? unit,
    @JsonKey(name: 'defaultValue') String? defaultValue,
    List<String> choices,
    bool multiChoice,
    @JsonKey(name: 'sortOrder') int sortOrder,
  });
}

/// @nodoc
class _$ExtraFieldDefCreateCopyWithImpl<$Res, $Val extends ExtraFieldDefCreate>
    implements $ExtraFieldDefCreateCopyWith<$Res> {
  _$ExtraFieldDefCreateCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of ExtraFieldDefCreate
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? entityType = null,
    Object? name = null,
    Object? fieldType = null,
    Object? unit = freezed,
    Object? defaultValue = freezed,
    Object? choices = null,
    Object? multiChoice = null,
    Object? sortOrder = null,
  }) {
    return _then(
      _value.copyWith(
            entityType: null == entityType
                ? _value.entityType
                : entityType // ignore: cast_nullable_to_non_nullable
                      as String,
            name: null == name
                ? _value.name
                : name // ignore: cast_nullable_to_non_nullable
                      as String,
            fieldType: null == fieldType
                ? _value.fieldType
                : fieldType // ignore: cast_nullable_to_non_nullable
                      as String,
            unit: freezed == unit
                ? _value.unit
                : unit // ignore: cast_nullable_to_non_nullable
                      as String?,
            defaultValue: freezed == defaultValue
                ? _value.defaultValue
                : defaultValue // ignore: cast_nullable_to_non_nullable
                      as String?,
            choices: null == choices
                ? _value.choices
                : choices // ignore: cast_nullable_to_non_nullable
                      as List<String>,
            multiChoice: null == multiChoice
                ? _value.multiChoice
                : multiChoice // ignore: cast_nullable_to_non_nullable
                      as bool,
            sortOrder: null == sortOrder
                ? _value.sortOrder
                : sortOrder // ignore: cast_nullable_to_non_nullable
                      as int,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$ExtraFieldDefCreateImplCopyWith<$Res>
    implements $ExtraFieldDefCreateCopyWith<$Res> {
  factory _$$ExtraFieldDefCreateImplCopyWith(
    _$ExtraFieldDefCreateImpl value,
    $Res Function(_$ExtraFieldDefCreateImpl) then,
  ) = __$$ExtraFieldDefCreateImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    @JsonKey(name: 'entityType') String entityType,
    String name,
    @JsonKey(name: 'fieldType') String fieldType,
    String? unit,
    @JsonKey(name: 'defaultValue') String? defaultValue,
    List<String> choices,
    bool multiChoice,
    @JsonKey(name: 'sortOrder') int sortOrder,
  });
}

/// @nodoc
class __$$ExtraFieldDefCreateImplCopyWithImpl<$Res>
    extends _$ExtraFieldDefCreateCopyWithImpl<$Res, _$ExtraFieldDefCreateImpl>
    implements _$$ExtraFieldDefCreateImplCopyWith<$Res> {
  __$$ExtraFieldDefCreateImplCopyWithImpl(
    _$ExtraFieldDefCreateImpl _value,
    $Res Function(_$ExtraFieldDefCreateImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of ExtraFieldDefCreate
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? entityType = null,
    Object? name = null,
    Object? fieldType = null,
    Object? unit = freezed,
    Object? defaultValue = freezed,
    Object? choices = null,
    Object? multiChoice = null,
    Object? sortOrder = null,
  }) {
    return _then(
      _$ExtraFieldDefCreateImpl(
        entityType: null == entityType
            ? _value.entityType
            : entityType // ignore: cast_nullable_to_non_nullable
                  as String,
        name: null == name
            ? _value.name
            : name // ignore: cast_nullable_to_non_nullable
                  as String,
        fieldType: null == fieldType
            ? _value.fieldType
            : fieldType // ignore: cast_nullable_to_non_nullable
                  as String,
        unit: freezed == unit
            ? _value.unit
            : unit // ignore: cast_nullable_to_non_nullable
                  as String?,
        defaultValue: freezed == defaultValue
            ? _value.defaultValue
            : defaultValue // ignore: cast_nullable_to_non_nullable
                  as String?,
        choices: null == choices
            ? _value._choices
            : choices // ignore: cast_nullable_to_non_nullable
                  as List<String>,
        multiChoice: null == multiChoice
            ? _value.multiChoice
            : multiChoice // ignore: cast_nullable_to_non_nullable
                  as bool,
        sortOrder: null == sortOrder
            ? _value.sortOrder
            : sortOrder // ignore: cast_nullable_to_non_nullable
                  as int,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$ExtraFieldDefCreateImpl implements _ExtraFieldDefCreate {
  const _$ExtraFieldDefCreateImpl({
    @JsonKey(name: 'entityType') required this.entityType,
    required this.name,
    @JsonKey(name: 'fieldType') required this.fieldType,
    this.unit,
    @JsonKey(name: 'defaultValue') this.defaultValue,
    final List<String> choices = const <String>[],
    this.multiChoice = false,
    @JsonKey(name: 'sortOrder') this.sortOrder = 0,
  }) : _choices = choices;

  factory _$ExtraFieldDefCreateImpl.fromJson(Map<String, dynamic> json) =>
      _$$ExtraFieldDefCreateImplFromJson(json);

  @override
  @JsonKey(name: 'entityType')
  final String entityType;
  @override
  final String name;
  @override
  @JsonKey(name: 'fieldType')
  final String fieldType;
  @override
  final String? unit;
  @override
  @JsonKey(name: 'defaultValue')
  final String? defaultValue;
  final List<String> _choices;
  @override
  @JsonKey()
  List<String> get choices {
    if (_choices is EqualUnmodifiableListView) return _choices;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_choices);
  }

  @override
  @JsonKey()
  final bool multiChoice;
  @override
  @JsonKey(name: 'sortOrder')
  final int sortOrder;

  @override
  String toString() {
    return 'ExtraFieldDefCreate(entityType: $entityType, name: $name, fieldType: $fieldType, unit: $unit, defaultValue: $defaultValue, choices: $choices, multiChoice: $multiChoice, sortOrder: $sortOrder)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ExtraFieldDefCreateImpl &&
            (identical(other.entityType, entityType) ||
                other.entityType == entityType) &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.fieldType, fieldType) ||
                other.fieldType == fieldType) &&
            (identical(other.unit, unit) || other.unit == unit) &&
            (identical(other.defaultValue, defaultValue) ||
                other.defaultValue == defaultValue) &&
            const DeepCollectionEquality().equals(other._choices, _choices) &&
            (identical(other.multiChoice, multiChoice) ||
                other.multiChoice == multiChoice) &&
            (identical(other.sortOrder, sortOrder) ||
                other.sortOrder == sortOrder));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    entityType,
    name,
    fieldType,
    unit,
    defaultValue,
    const DeepCollectionEquality().hash(_choices),
    multiChoice,
    sortOrder,
  );

  /// Create a copy of ExtraFieldDefCreate
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$ExtraFieldDefCreateImplCopyWith<_$ExtraFieldDefCreateImpl> get copyWith =>
      __$$ExtraFieldDefCreateImplCopyWithImpl<_$ExtraFieldDefCreateImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$ExtraFieldDefCreateImplToJson(this);
  }
}

abstract class _ExtraFieldDefCreate implements ExtraFieldDefCreate {
  const factory _ExtraFieldDefCreate({
    @JsonKey(name: 'entityType') required final String entityType,
    required final String name,
    @JsonKey(name: 'fieldType') required final String fieldType,
    final String? unit,
    @JsonKey(name: 'defaultValue') final String? defaultValue,
    final List<String> choices,
    final bool multiChoice,
    @JsonKey(name: 'sortOrder') final int sortOrder,
  }) = _$ExtraFieldDefCreateImpl;

  factory _ExtraFieldDefCreate.fromJson(Map<String, dynamic> json) =
      _$ExtraFieldDefCreateImpl.fromJson;

  @override
  @JsonKey(name: 'entityType')
  String get entityType;
  @override
  String get name;
  @override
  @JsonKey(name: 'fieldType')
  String get fieldType;
  @override
  String? get unit;
  @override
  @JsonKey(name: 'defaultValue')
  String? get defaultValue;
  @override
  List<String> get choices;
  @override
  bool get multiChoice;
  @override
  @JsonKey(name: 'sortOrder')
  int get sortOrder;

  /// Create a copy of ExtraFieldDefCreate
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$ExtraFieldDefCreateImplCopyWith<_$ExtraFieldDefCreateImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

ExtraFieldDefUpdate _$ExtraFieldDefUpdateFromJson(Map<String, dynamic> json) {
  return _ExtraFieldDefUpdate.fromJson(json);
}

/// @nodoc
mixin _$ExtraFieldDefUpdate {
  String get name => throw _privateConstructorUsedError;
  @JsonKey(name: 'fieldType')
  String get fieldType => throw _privateConstructorUsedError;
  String? get unit => throw _privateConstructorUsedError;
  @JsonKey(name: 'defaultValue')
  String? get defaultValue => throw _privateConstructorUsedError;
  List<String> get choices => throw _privateConstructorUsedError;
  bool get multiChoice => throw _privateConstructorUsedError;
  @JsonKey(name: 'sortOrder')
  int get sortOrder => throw _privateConstructorUsedError;

  /// Serializes this ExtraFieldDefUpdate to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of ExtraFieldDefUpdate
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $ExtraFieldDefUpdateCopyWith<ExtraFieldDefUpdate> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $ExtraFieldDefUpdateCopyWith<$Res> {
  factory $ExtraFieldDefUpdateCopyWith(
    ExtraFieldDefUpdate value,
    $Res Function(ExtraFieldDefUpdate) then,
  ) = _$ExtraFieldDefUpdateCopyWithImpl<$Res, ExtraFieldDefUpdate>;
  @useResult
  $Res call({
    String name,
    @JsonKey(name: 'fieldType') String fieldType,
    String? unit,
    @JsonKey(name: 'defaultValue') String? defaultValue,
    List<String> choices,
    bool multiChoice,
    @JsonKey(name: 'sortOrder') int sortOrder,
  });
}

/// @nodoc
class _$ExtraFieldDefUpdateCopyWithImpl<$Res, $Val extends ExtraFieldDefUpdate>
    implements $ExtraFieldDefUpdateCopyWith<$Res> {
  _$ExtraFieldDefUpdateCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of ExtraFieldDefUpdate
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? name = null,
    Object? fieldType = null,
    Object? unit = freezed,
    Object? defaultValue = freezed,
    Object? choices = null,
    Object? multiChoice = null,
    Object? sortOrder = null,
  }) {
    return _then(
      _value.copyWith(
            name: null == name
                ? _value.name
                : name // ignore: cast_nullable_to_non_nullable
                      as String,
            fieldType: null == fieldType
                ? _value.fieldType
                : fieldType // ignore: cast_nullable_to_non_nullable
                      as String,
            unit: freezed == unit
                ? _value.unit
                : unit // ignore: cast_nullable_to_non_nullable
                      as String?,
            defaultValue: freezed == defaultValue
                ? _value.defaultValue
                : defaultValue // ignore: cast_nullable_to_non_nullable
                      as String?,
            choices: null == choices
                ? _value.choices
                : choices // ignore: cast_nullable_to_non_nullable
                      as List<String>,
            multiChoice: null == multiChoice
                ? _value.multiChoice
                : multiChoice // ignore: cast_nullable_to_non_nullable
                      as bool,
            sortOrder: null == sortOrder
                ? _value.sortOrder
                : sortOrder // ignore: cast_nullable_to_non_nullable
                      as int,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$ExtraFieldDefUpdateImplCopyWith<$Res>
    implements $ExtraFieldDefUpdateCopyWith<$Res> {
  factory _$$ExtraFieldDefUpdateImplCopyWith(
    _$ExtraFieldDefUpdateImpl value,
    $Res Function(_$ExtraFieldDefUpdateImpl) then,
  ) = __$$ExtraFieldDefUpdateImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    String name,
    @JsonKey(name: 'fieldType') String fieldType,
    String? unit,
    @JsonKey(name: 'defaultValue') String? defaultValue,
    List<String> choices,
    bool multiChoice,
    @JsonKey(name: 'sortOrder') int sortOrder,
  });
}

/// @nodoc
class __$$ExtraFieldDefUpdateImplCopyWithImpl<$Res>
    extends _$ExtraFieldDefUpdateCopyWithImpl<$Res, _$ExtraFieldDefUpdateImpl>
    implements _$$ExtraFieldDefUpdateImplCopyWith<$Res> {
  __$$ExtraFieldDefUpdateImplCopyWithImpl(
    _$ExtraFieldDefUpdateImpl _value,
    $Res Function(_$ExtraFieldDefUpdateImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of ExtraFieldDefUpdate
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? name = null,
    Object? fieldType = null,
    Object? unit = freezed,
    Object? defaultValue = freezed,
    Object? choices = null,
    Object? multiChoice = null,
    Object? sortOrder = null,
  }) {
    return _then(
      _$ExtraFieldDefUpdateImpl(
        name: null == name
            ? _value.name
            : name // ignore: cast_nullable_to_non_nullable
                  as String,
        fieldType: null == fieldType
            ? _value.fieldType
            : fieldType // ignore: cast_nullable_to_non_nullable
                  as String,
        unit: freezed == unit
            ? _value.unit
            : unit // ignore: cast_nullable_to_non_nullable
                  as String?,
        defaultValue: freezed == defaultValue
            ? _value.defaultValue
            : defaultValue // ignore: cast_nullable_to_non_nullable
                  as String?,
        choices: null == choices
            ? _value._choices
            : choices // ignore: cast_nullable_to_non_nullable
                  as List<String>,
        multiChoice: null == multiChoice
            ? _value.multiChoice
            : multiChoice // ignore: cast_nullable_to_non_nullable
                  as bool,
        sortOrder: null == sortOrder
            ? _value.sortOrder
            : sortOrder // ignore: cast_nullable_to_non_nullable
                  as int,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$ExtraFieldDefUpdateImpl implements _ExtraFieldDefUpdate {
  const _$ExtraFieldDefUpdateImpl({
    required this.name,
    @JsonKey(name: 'fieldType') required this.fieldType,
    this.unit,
    @JsonKey(name: 'defaultValue') this.defaultValue,
    final List<String> choices = const <String>[],
    this.multiChoice = false,
    @JsonKey(name: 'sortOrder') this.sortOrder = 0,
  }) : _choices = choices;

  factory _$ExtraFieldDefUpdateImpl.fromJson(Map<String, dynamic> json) =>
      _$$ExtraFieldDefUpdateImplFromJson(json);

  @override
  final String name;
  @override
  @JsonKey(name: 'fieldType')
  final String fieldType;
  @override
  final String? unit;
  @override
  @JsonKey(name: 'defaultValue')
  final String? defaultValue;
  final List<String> _choices;
  @override
  @JsonKey()
  List<String> get choices {
    if (_choices is EqualUnmodifiableListView) return _choices;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_choices);
  }

  @override
  @JsonKey()
  final bool multiChoice;
  @override
  @JsonKey(name: 'sortOrder')
  final int sortOrder;

  @override
  String toString() {
    return 'ExtraFieldDefUpdate(name: $name, fieldType: $fieldType, unit: $unit, defaultValue: $defaultValue, choices: $choices, multiChoice: $multiChoice, sortOrder: $sortOrder)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ExtraFieldDefUpdateImpl &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.fieldType, fieldType) ||
                other.fieldType == fieldType) &&
            (identical(other.unit, unit) || other.unit == unit) &&
            (identical(other.defaultValue, defaultValue) ||
                other.defaultValue == defaultValue) &&
            const DeepCollectionEquality().equals(other._choices, _choices) &&
            (identical(other.multiChoice, multiChoice) ||
                other.multiChoice == multiChoice) &&
            (identical(other.sortOrder, sortOrder) ||
                other.sortOrder == sortOrder));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    name,
    fieldType,
    unit,
    defaultValue,
    const DeepCollectionEquality().hash(_choices),
    multiChoice,
    sortOrder,
  );

  /// Create a copy of ExtraFieldDefUpdate
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$ExtraFieldDefUpdateImplCopyWith<_$ExtraFieldDefUpdateImpl> get copyWith =>
      __$$ExtraFieldDefUpdateImplCopyWithImpl<_$ExtraFieldDefUpdateImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$ExtraFieldDefUpdateImplToJson(this);
  }
}

abstract class _ExtraFieldDefUpdate implements ExtraFieldDefUpdate {
  const factory _ExtraFieldDefUpdate({
    required final String name,
    @JsonKey(name: 'fieldType') required final String fieldType,
    final String? unit,
    @JsonKey(name: 'defaultValue') final String? defaultValue,
    final List<String> choices,
    final bool multiChoice,
    @JsonKey(name: 'sortOrder') final int sortOrder,
  }) = _$ExtraFieldDefUpdateImpl;

  factory _ExtraFieldDefUpdate.fromJson(Map<String, dynamic> json) =
      _$ExtraFieldDefUpdateImpl.fromJson;

  @override
  String get name;
  @override
  @JsonKey(name: 'fieldType')
  String get fieldType;
  @override
  String? get unit;
  @override
  @JsonKey(name: 'defaultValue')
  String? get defaultValue;
  @override
  List<String> get choices;
  @override
  bool get multiChoice;
  @override
  @JsonKey(name: 'sortOrder')
  int get sortOrder;

  /// Create a copy of ExtraFieldDefUpdate
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$ExtraFieldDefUpdateImplCopyWith<_$ExtraFieldDefUpdateImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

ExtraFieldDefOut _$ExtraFieldDefOutFromJson(Map<String, dynamic> json) {
  return _ExtraFieldDefOut.fromJson(json);
}

/// @nodoc
mixin _$ExtraFieldDefOut {
  String get id => throw _privateConstructorUsedError;
  @JsonKey(name: 'entityType')
  String get entityType => throw _privateConstructorUsedError;
  String get name => throw _privateConstructorUsedError;
  @JsonKey(name: 'fieldType')
  String get fieldType => throw _privateConstructorUsedError;
  String? get unit => throw _privateConstructorUsedError;
  @JsonKey(name: 'defaultValue')
  String? get defaultValue => throw _privateConstructorUsedError;
  List<String> get choices => throw _privateConstructorUsedError;
  bool get multiChoice => throw _privateConstructorUsedError;
  @JsonKey(name: 'sortOrder')
  int get sortOrder => throw _privateConstructorUsedError;
  @JsonKey(name: 'createdAt')
  DateTime get createdAt => throw _privateConstructorUsedError;
  @JsonKey(name: 'updatedAt')
  DateTime get updatedAt => throw _privateConstructorUsedError;

  /// Serializes this ExtraFieldDefOut to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of ExtraFieldDefOut
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $ExtraFieldDefOutCopyWith<ExtraFieldDefOut> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $ExtraFieldDefOutCopyWith<$Res> {
  factory $ExtraFieldDefOutCopyWith(
    ExtraFieldDefOut value,
    $Res Function(ExtraFieldDefOut) then,
  ) = _$ExtraFieldDefOutCopyWithImpl<$Res, ExtraFieldDefOut>;
  @useResult
  $Res call({
    String id,
    @JsonKey(name: 'entityType') String entityType,
    String name,
    @JsonKey(name: 'fieldType') String fieldType,
    String? unit,
    @JsonKey(name: 'defaultValue') String? defaultValue,
    List<String> choices,
    bool multiChoice,
    @JsonKey(name: 'sortOrder') int sortOrder,
    @JsonKey(name: 'createdAt') DateTime createdAt,
    @JsonKey(name: 'updatedAt') DateTime updatedAt,
  });
}

/// @nodoc
class _$ExtraFieldDefOutCopyWithImpl<$Res, $Val extends ExtraFieldDefOut>
    implements $ExtraFieldDefOutCopyWith<$Res> {
  _$ExtraFieldDefOutCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of ExtraFieldDefOut
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? entityType = null,
    Object? name = null,
    Object? fieldType = null,
    Object? unit = freezed,
    Object? defaultValue = freezed,
    Object? choices = null,
    Object? multiChoice = null,
    Object? sortOrder = null,
    Object? createdAt = null,
    Object? updatedAt = null,
  }) {
    return _then(
      _value.copyWith(
            id: null == id
                ? _value.id
                : id // ignore: cast_nullable_to_non_nullable
                      as String,
            entityType: null == entityType
                ? _value.entityType
                : entityType // ignore: cast_nullable_to_non_nullable
                      as String,
            name: null == name
                ? _value.name
                : name // ignore: cast_nullable_to_non_nullable
                      as String,
            fieldType: null == fieldType
                ? _value.fieldType
                : fieldType // ignore: cast_nullable_to_non_nullable
                      as String,
            unit: freezed == unit
                ? _value.unit
                : unit // ignore: cast_nullable_to_non_nullable
                      as String?,
            defaultValue: freezed == defaultValue
                ? _value.defaultValue
                : defaultValue // ignore: cast_nullable_to_non_nullable
                      as String?,
            choices: null == choices
                ? _value.choices
                : choices // ignore: cast_nullable_to_non_nullable
                      as List<String>,
            multiChoice: null == multiChoice
                ? _value.multiChoice
                : multiChoice // ignore: cast_nullable_to_non_nullable
                      as bool,
            sortOrder: null == sortOrder
                ? _value.sortOrder
                : sortOrder // ignore: cast_nullable_to_non_nullable
                      as int,
            createdAt: null == createdAt
                ? _value.createdAt
                : createdAt // ignore: cast_nullable_to_non_nullable
                      as DateTime,
            updatedAt: null == updatedAt
                ? _value.updatedAt
                : updatedAt // ignore: cast_nullable_to_non_nullable
                      as DateTime,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$ExtraFieldDefOutImplCopyWith<$Res>
    implements $ExtraFieldDefOutCopyWith<$Res> {
  factory _$$ExtraFieldDefOutImplCopyWith(
    _$ExtraFieldDefOutImpl value,
    $Res Function(_$ExtraFieldDefOutImpl) then,
  ) = __$$ExtraFieldDefOutImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    String id,
    @JsonKey(name: 'entityType') String entityType,
    String name,
    @JsonKey(name: 'fieldType') String fieldType,
    String? unit,
    @JsonKey(name: 'defaultValue') String? defaultValue,
    List<String> choices,
    bool multiChoice,
    @JsonKey(name: 'sortOrder') int sortOrder,
    @JsonKey(name: 'createdAt') DateTime createdAt,
    @JsonKey(name: 'updatedAt') DateTime updatedAt,
  });
}

/// @nodoc
class __$$ExtraFieldDefOutImplCopyWithImpl<$Res>
    extends _$ExtraFieldDefOutCopyWithImpl<$Res, _$ExtraFieldDefOutImpl>
    implements _$$ExtraFieldDefOutImplCopyWith<$Res> {
  __$$ExtraFieldDefOutImplCopyWithImpl(
    _$ExtraFieldDefOutImpl _value,
    $Res Function(_$ExtraFieldDefOutImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of ExtraFieldDefOut
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? entityType = null,
    Object? name = null,
    Object? fieldType = null,
    Object? unit = freezed,
    Object? defaultValue = freezed,
    Object? choices = null,
    Object? multiChoice = null,
    Object? sortOrder = null,
    Object? createdAt = null,
    Object? updatedAt = null,
  }) {
    return _then(
      _$ExtraFieldDefOutImpl(
        id: null == id
            ? _value.id
            : id // ignore: cast_nullable_to_non_nullable
                  as String,
        entityType: null == entityType
            ? _value.entityType
            : entityType // ignore: cast_nullable_to_non_nullable
                  as String,
        name: null == name
            ? _value.name
            : name // ignore: cast_nullable_to_non_nullable
                  as String,
        fieldType: null == fieldType
            ? _value.fieldType
            : fieldType // ignore: cast_nullable_to_non_nullable
                  as String,
        unit: freezed == unit
            ? _value.unit
            : unit // ignore: cast_nullable_to_non_nullable
                  as String?,
        defaultValue: freezed == defaultValue
            ? _value.defaultValue
            : defaultValue // ignore: cast_nullable_to_non_nullable
                  as String?,
        choices: null == choices
            ? _value._choices
            : choices // ignore: cast_nullable_to_non_nullable
                  as List<String>,
        multiChoice: null == multiChoice
            ? _value.multiChoice
            : multiChoice // ignore: cast_nullable_to_non_nullable
                  as bool,
        sortOrder: null == sortOrder
            ? _value.sortOrder
            : sortOrder // ignore: cast_nullable_to_non_nullable
                  as int,
        createdAt: null == createdAt
            ? _value.createdAt
            : createdAt // ignore: cast_nullable_to_non_nullable
                  as DateTime,
        updatedAt: null == updatedAt
            ? _value.updatedAt
            : updatedAt // ignore: cast_nullable_to_non_nullable
                  as DateTime,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$ExtraFieldDefOutImpl implements _ExtraFieldDefOut {
  const _$ExtraFieldDefOutImpl({
    required this.id,
    @JsonKey(name: 'entityType') required this.entityType,
    required this.name,
    @JsonKey(name: 'fieldType') required this.fieldType,
    this.unit,
    @JsonKey(name: 'defaultValue') this.defaultValue,
    final List<String> choices = const <String>[],
    this.multiChoice = false,
    @JsonKey(name: 'sortOrder') this.sortOrder = 0,
    @JsonKey(name: 'createdAt') required this.createdAt,
    @JsonKey(name: 'updatedAt') required this.updatedAt,
  }) : _choices = choices;

  factory _$ExtraFieldDefOutImpl.fromJson(Map<String, dynamic> json) =>
      _$$ExtraFieldDefOutImplFromJson(json);

  @override
  final String id;
  @override
  @JsonKey(name: 'entityType')
  final String entityType;
  @override
  final String name;
  @override
  @JsonKey(name: 'fieldType')
  final String fieldType;
  @override
  final String? unit;
  @override
  @JsonKey(name: 'defaultValue')
  final String? defaultValue;
  final List<String> _choices;
  @override
  @JsonKey()
  List<String> get choices {
    if (_choices is EqualUnmodifiableListView) return _choices;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_choices);
  }

  @override
  @JsonKey()
  final bool multiChoice;
  @override
  @JsonKey(name: 'sortOrder')
  final int sortOrder;
  @override
  @JsonKey(name: 'createdAt')
  final DateTime createdAt;
  @override
  @JsonKey(name: 'updatedAt')
  final DateTime updatedAt;

  @override
  String toString() {
    return 'ExtraFieldDefOut(id: $id, entityType: $entityType, name: $name, fieldType: $fieldType, unit: $unit, defaultValue: $defaultValue, choices: $choices, multiChoice: $multiChoice, sortOrder: $sortOrder, createdAt: $createdAt, updatedAt: $updatedAt)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ExtraFieldDefOutImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.entityType, entityType) ||
                other.entityType == entityType) &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.fieldType, fieldType) ||
                other.fieldType == fieldType) &&
            (identical(other.unit, unit) || other.unit == unit) &&
            (identical(other.defaultValue, defaultValue) ||
                other.defaultValue == defaultValue) &&
            const DeepCollectionEquality().equals(other._choices, _choices) &&
            (identical(other.multiChoice, multiChoice) ||
                other.multiChoice == multiChoice) &&
            (identical(other.sortOrder, sortOrder) ||
                other.sortOrder == sortOrder) &&
            (identical(other.createdAt, createdAt) ||
                other.createdAt == createdAt) &&
            (identical(other.updatedAt, updatedAt) ||
                other.updatedAt == updatedAt));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    id,
    entityType,
    name,
    fieldType,
    unit,
    defaultValue,
    const DeepCollectionEquality().hash(_choices),
    multiChoice,
    sortOrder,
    createdAt,
    updatedAt,
  );

  /// Create a copy of ExtraFieldDefOut
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$ExtraFieldDefOutImplCopyWith<_$ExtraFieldDefOutImpl> get copyWith =>
      __$$ExtraFieldDefOutImplCopyWithImpl<_$ExtraFieldDefOutImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$ExtraFieldDefOutImplToJson(this);
  }
}

abstract class _ExtraFieldDefOut implements ExtraFieldDefOut {
  const factory _ExtraFieldDefOut({
    required final String id,
    @JsonKey(name: 'entityType') required final String entityType,
    required final String name,
    @JsonKey(name: 'fieldType') required final String fieldType,
    final String? unit,
    @JsonKey(name: 'defaultValue') final String? defaultValue,
    final List<String> choices,
    final bool multiChoice,
    @JsonKey(name: 'sortOrder') final int sortOrder,
    @JsonKey(name: 'createdAt') required final DateTime createdAt,
    @JsonKey(name: 'updatedAt') required final DateTime updatedAt,
  }) = _$ExtraFieldDefOutImpl;

  factory _ExtraFieldDefOut.fromJson(Map<String, dynamic> json) =
      _$ExtraFieldDefOutImpl.fromJson;

  @override
  String get id;
  @override
  @JsonKey(name: 'entityType')
  String get entityType;
  @override
  String get name;
  @override
  @JsonKey(name: 'fieldType')
  String get fieldType;
  @override
  String? get unit;
  @override
  @JsonKey(name: 'defaultValue')
  String? get defaultValue;
  @override
  List<String> get choices;
  @override
  bool get multiChoice;
  @override
  @JsonKey(name: 'sortOrder')
  int get sortOrder;
  @override
  @JsonKey(name: 'createdAt')
  DateTime get createdAt;
  @override
  @JsonKey(name: 'updatedAt')
  DateTime get updatedAt;

  /// Create a copy of ExtraFieldDefOut
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$ExtraFieldDefOutImplCopyWith<_$ExtraFieldDefOutImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

LabelPresetCreate _$LabelPresetCreateFromJson(Map<String, dynamic> json) {
  return _LabelPresetCreate.fromJson(json);
}

/// @nodoc
mixin _$LabelPresetCreate {
  String get name => throw _privateConstructorUsedError;
  PaperSize get paperSize => throw _privateConstructorUsedError;
  double? get widthMm => throw _privateConstructorUsedError;
  double? get heightMm => throw _privateConstructorUsedError;
  int get columns => throw _privateConstructorUsedError;
  int get rows => throw _privateConstructorUsedError;
  double get marginTopMm => throw _privateConstructorUsedError;
  double get marginRightMm => throw _privateConstructorUsedError;
  double get marginBottomMm => throw _privateConstructorUsedError;
  double get marginLeftMm => throw _privateConstructorUsedError;
  int get perItemCopies => throw _privateConstructorUsedError;
  String get template => throw _privateConstructorUsedError;
  QRDisplayMode get qrDisplayMode => throw _privateConstructorUsedError;

  /// Serializes this LabelPresetCreate to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of LabelPresetCreate
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $LabelPresetCreateCopyWith<LabelPresetCreate> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $LabelPresetCreateCopyWith<$Res> {
  factory $LabelPresetCreateCopyWith(
    LabelPresetCreate value,
    $Res Function(LabelPresetCreate) then,
  ) = _$LabelPresetCreateCopyWithImpl<$Res, LabelPresetCreate>;
  @useResult
  $Res call({
    String name,
    PaperSize paperSize,
    double? widthMm,
    double? heightMm,
    int columns,
    int rows,
    double marginTopMm,
    double marginRightMm,
    double marginBottomMm,
    double marginLeftMm,
    int perItemCopies,
    String template,
    QRDisplayMode qrDisplayMode,
  });
}

/// @nodoc
class _$LabelPresetCreateCopyWithImpl<$Res, $Val extends LabelPresetCreate>
    implements $LabelPresetCreateCopyWith<$Res> {
  _$LabelPresetCreateCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of LabelPresetCreate
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? name = null,
    Object? paperSize = null,
    Object? widthMm = freezed,
    Object? heightMm = freezed,
    Object? columns = null,
    Object? rows = null,
    Object? marginTopMm = null,
    Object? marginRightMm = null,
    Object? marginBottomMm = null,
    Object? marginLeftMm = null,
    Object? perItemCopies = null,
    Object? template = null,
    Object? qrDisplayMode = null,
  }) {
    return _then(
      _value.copyWith(
            name: null == name
                ? _value.name
                : name // ignore: cast_nullable_to_non_nullable
                      as String,
            paperSize: null == paperSize
                ? _value.paperSize
                : paperSize // ignore: cast_nullable_to_non_nullable
                      as PaperSize,
            widthMm: freezed == widthMm
                ? _value.widthMm
                : widthMm // ignore: cast_nullable_to_non_nullable
                      as double?,
            heightMm: freezed == heightMm
                ? _value.heightMm
                : heightMm // ignore: cast_nullable_to_non_nullable
                      as double?,
            columns: null == columns
                ? _value.columns
                : columns // ignore: cast_nullable_to_non_nullable
                      as int,
            rows: null == rows
                ? _value.rows
                : rows // ignore: cast_nullable_to_non_nullable
                      as int,
            marginTopMm: null == marginTopMm
                ? _value.marginTopMm
                : marginTopMm // ignore: cast_nullable_to_non_nullable
                      as double,
            marginRightMm: null == marginRightMm
                ? _value.marginRightMm
                : marginRightMm // ignore: cast_nullable_to_non_nullable
                      as double,
            marginBottomMm: null == marginBottomMm
                ? _value.marginBottomMm
                : marginBottomMm // ignore: cast_nullable_to_non_nullable
                      as double,
            marginLeftMm: null == marginLeftMm
                ? _value.marginLeftMm
                : marginLeftMm // ignore: cast_nullable_to_non_nullable
                      as double,
            perItemCopies: null == perItemCopies
                ? _value.perItemCopies
                : perItemCopies // ignore: cast_nullable_to_non_nullable
                      as int,
            template: null == template
                ? _value.template
                : template // ignore: cast_nullable_to_non_nullable
                      as String,
            qrDisplayMode: null == qrDisplayMode
                ? _value.qrDisplayMode
                : qrDisplayMode // ignore: cast_nullable_to_non_nullable
                      as QRDisplayMode,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$LabelPresetCreateImplCopyWith<$Res>
    implements $LabelPresetCreateCopyWith<$Res> {
  factory _$$LabelPresetCreateImplCopyWith(
    _$LabelPresetCreateImpl value,
    $Res Function(_$LabelPresetCreateImpl) then,
  ) = __$$LabelPresetCreateImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    String name,
    PaperSize paperSize,
    double? widthMm,
    double? heightMm,
    int columns,
    int rows,
    double marginTopMm,
    double marginRightMm,
    double marginBottomMm,
    double marginLeftMm,
    int perItemCopies,
    String template,
    QRDisplayMode qrDisplayMode,
  });
}

/// @nodoc
class __$$LabelPresetCreateImplCopyWithImpl<$Res>
    extends _$LabelPresetCreateCopyWithImpl<$Res, _$LabelPresetCreateImpl>
    implements _$$LabelPresetCreateImplCopyWith<$Res> {
  __$$LabelPresetCreateImplCopyWithImpl(
    _$LabelPresetCreateImpl _value,
    $Res Function(_$LabelPresetCreateImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of LabelPresetCreate
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? name = null,
    Object? paperSize = null,
    Object? widthMm = freezed,
    Object? heightMm = freezed,
    Object? columns = null,
    Object? rows = null,
    Object? marginTopMm = null,
    Object? marginRightMm = null,
    Object? marginBottomMm = null,
    Object? marginLeftMm = null,
    Object? perItemCopies = null,
    Object? template = null,
    Object? qrDisplayMode = null,
  }) {
    return _then(
      _$LabelPresetCreateImpl(
        name: null == name
            ? _value.name
            : name // ignore: cast_nullable_to_non_nullable
                  as String,
        paperSize: null == paperSize
            ? _value.paperSize
            : paperSize // ignore: cast_nullable_to_non_nullable
                  as PaperSize,
        widthMm: freezed == widthMm
            ? _value.widthMm
            : widthMm // ignore: cast_nullable_to_non_nullable
                  as double?,
        heightMm: freezed == heightMm
            ? _value.heightMm
            : heightMm // ignore: cast_nullable_to_non_nullable
                  as double?,
        columns: null == columns
            ? _value.columns
            : columns // ignore: cast_nullable_to_non_nullable
                  as int,
        rows: null == rows
            ? _value.rows
            : rows // ignore: cast_nullable_to_non_nullable
                  as int,
        marginTopMm: null == marginTopMm
            ? _value.marginTopMm
            : marginTopMm // ignore: cast_nullable_to_non_nullable
                  as double,
        marginRightMm: null == marginRightMm
            ? _value.marginRightMm
            : marginRightMm // ignore: cast_nullable_to_non_nullable
                  as double,
        marginBottomMm: null == marginBottomMm
            ? _value.marginBottomMm
            : marginBottomMm // ignore: cast_nullable_to_non_nullable
                  as double,
        marginLeftMm: null == marginLeftMm
            ? _value.marginLeftMm
            : marginLeftMm // ignore: cast_nullable_to_non_nullable
                  as double,
        perItemCopies: null == perItemCopies
            ? _value.perItemCopies
            : perItemCopies // ignore: cast_nullable_to_non_nullable
                  as int,
        template: null == template
            ? _value.template
            : template // ignore: cast_nullable_to_non_nullable
                  as String,
        qrDisplayMode: null == qrDisplayMode
            ? _value.qrDisplayMode
            : qrDisplayMode // ignore: cast_nullable_to_non_nullable
                  as QRDisplayMode,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$LabelPresetCreateImpl implements _LabelPresetCreate {
  const _$LabelPresetCreateImpl({
    required this.name,
    this.paperSize = PaperSize.a4,
    this.widthMm,
    this.heightMm,
    this.columns = 1,
    this.rows = 8,
    this.marginTopMm = 5.0,
    this.marginRightMm = 5.0,
    this.marginBottomMm = 5.0,
    this.marginLeftMm = 5.0,
    this.perItemCopies = 1,
    this.template = 'default',
    this.qrDisplayMode = QRDisplayMode.both,
  });

  factory _$LabelPresetCreateImpl.fromJson(Map<String, dynamic> json) =>
      _$$LabelPresetCreateImplFromJson(json);

  @override
  final String name;
  @override
  @JsonKey()
  final PaperSize paperSize;
  @override
  final double? widthMm;
  @override
  final double? heightMm;
  @override
  @JsonKey()
  final int columns;
  @override
  @JsonKey()
  final int rows;
  @override
  @JsonKey()
  final double marginTopMm;
  @override
  @JsonKey()
  final double marginRightMm;
  @override
  @JsonKey()
  final double marginBottomMm;
  @override
  @JsonKey()
  final double marginLeftMm;
  @override
  @JsonKey()
  final int perItemCopies;
  @override
  @JsonKey()
  final String template;
  @override
  @JsonKey()
  final QRDisplayMode qrDisplayMode;

  @override
  String toString() {
    return 'LabelPresetCreate(name: $name, paperSize: $paperSize, widthMm: $widthMm, heightMm: $heightMm, columns: $columns, rows: $rows, marginTopMm: $marginTopMm, marginRightMm: $marginRightMm, marginBottomMm: $marginBottomMm, marginLeftMm: $marginLeftMm, perItemCopies: $perItemCopies, template: $template, qrDisplayMode: $qrDisplayMode)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$LabelPresetCreateImpl &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.paperSize, paperSize) ||
                other.paperSize == paperSize) &&
            (identical(other.widthMm, widthMm) || other.widthMm == widthMm) &&
            (identical(other.heightMm, heightMm) ||
                other.heightMm == heightMm) &&
            (identical(other.columns, columns) || other.columns == columns) &&
            (identical(other.rows, rows) || other.rows == rows) &&
            (identical(other.marginTopMm, marginTopMm) ||
                other.marginTopMm == marginTopMm) &&
            (identical(other.marginRightMm, marginRightMm) ||
                other.marginRightMm == marginRightMm) &&
            (identical(other.marginBottomMm, marginBottomMm) ||
                other.marginBottomMm == marginBottomMm) &&
            (identical(other.marginLeftMm, marginLeftMm) ||
                other.marginLeftMm == marginLeftMm) &&
            (identical(other.perItemCopies, perItemCopies) ||
                other.perItemCopies == perItemCopies) &&
            (identical(other.template, template) ||
                other.template == template) &&
            (identical(other.qrDisplayMode, qrDisplayMode) ||
                other.qrDisplayMode == qrDisplayMode));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    name,
    paperSize,
    widthMm,
    heightMm,
    columns,
    rows,
    marginTopMm,
    marginRightMm,
    marginBottomMm,
    marginLeftMm,
    perItemCopies,
    template,
    qrDisplayMode,
  );

  /// Create a copy of LabelPresetCreate
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$LabelPresetCreateImplCopyWith<_$LabelPresetCreateImpl> get copyWith =>
      __$$LabelPresetCreateImplCopyWithImpl<_$LabelPresetCreateImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$LabelPresetCreateImplToJson(this);
  }
}

abstract class _LabelPresetCreate implements LabelPresetCreate {
  const factory _LabelPresetCreate({
    required final String name,
    final PaperSize paperSize,
    final double? widthMm,
    final double? heightMm,
    final int columns,
    final int rows,
    final double marginTopMm,
    final double marginRightMm,
    final double marginBottomMm,
    final double marginLeftMm,
    final int perItemCopies,
    final String template,
    final QRDisplayMode qrDisplayMode,
  }) = _$LabelPresetCreateImpl;

  factory _LabelPresetCreate.fromJson(Map<String, dynamic> json) =
      _$LabelPresetCreateImpl.fromJson;

  @override
  String get name;
  @override
  PaperSize get paperSize;
  @override
  double? get widthMm;
  @override
  double? get heightMm;
  @override
  int get columns;
  @override
  int get rows;
  @override
  double get marginTopMm;
  @override
  double get marginRightMm;
  @override
  double get marginBottomMm;
  @override
  double get marginLeftMm;
  @override
  int get perItemCopies;
  @override
  String get template;
  @override
  QRDisplayMode get qrDisplayMode;

  /// Create a copy of LabelPresetCreate
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$LabelPresetCreateImplCopyWith<_$LabelPresetCreateImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

LabelPresetUpdate _$LabelPresetUpdateFromJson(Map<String, dynamic> json) {
  return _LabelPresetUpdate.fromJson(json);
}

/// @nodoc
mixin _$LabelPresetUpdate {
  String get name => throw _privateConstructorUsedError;
  PaperSize get paperSize => throw _privateConstructorUsedError;
  double? get widthMm => throw _privateConstructorUsedError;
  double? get heightMm => throw _privateConstructorUsedError;
  int get columns => throw _privateConstructorUsedError;
  int get rows => throw _privateConstructorUsedError;
  double get marginTopMm => throw _privateConstructorUsedError;
  double get marginRightMm => throw _privateConstructorUsedError;
  double get marginBottomMm => throw _privateConstructorUsedError;
  double get marginLeftMm => throw _privateConstructorUsedError;
  int get perItemCopies => throw _privateConstructorUsedError;
  String get template => throw _privateConstructorUsedError;
  QRDisplayMode get qrDisplayMode => throw _privateConstructorUsedError;

  /// Serializes this LabelPresetUpdate to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of LabelPresetUpdate
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $LabelPresetUpdateCopyWith<LabelPresetUpdate> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $LabelPresetUpdateCopyWith<$Res> {
  factory $LabelPresetUpdateCopyWith(
    LabelPresetUpdate value,
    $Res Function(LabelPresetUpdate) then,
  ) = _$LabelPresetUpdateCopyWithImpl<$Res, LabelPresetUpdate>;
  @useResult
  $Res call({
    String name,
    PaperSize paperSize,
    double? widthMm,
    double? heightMm,
    int columns,
    int rows,
    double marginTopMm,
    double marginRightMm,
    double marginBottomMm,
    double marginLeftMm,
    int perItemCopies,
    String template,
    QRDisplayMode qrDisplayMode,
  });
}

/// @nodoc
class _$LabelPresetUpdateCopyWithImpl<$Res, $Val extends LabelPresetUpdate>
    implements $LabelPresetUpdateCopyWith<$Res> {
  _$LabelPresetUpdateCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of LabelPresetUpdate
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? name = null,
    Object? paperSize = null,
    Object? widthMm = freezed,
    Object? heightMm = freezed,
    Object? columns = null,
    Object? rows = null,
    Object? marginTopMm = null,
    Object? marginRightMm = null,
    Object? marginBottomMm = null,
    Object? marginLeftMm = null,
    Object? perItemCopies = null,
    Object? template = null,
    Object? qrDisplayMode = null,
  }) {
    return _then(
      _value.copyWith(
            name: null == name
                ? _value.name
                : name // ignore: cast_nullable_to_non_nullable
                      as String,
            paperSize: null == paperSize
                ? _value.paperSize
                : paperSize // ignore: cast_nullable_to_non_nullable
                      as PaperSize,
            widthMm: freezed == widthMm
                ? _value.widthMm
                : widthMm // ignore: cast_nullable_to_non_nullable
                      as double?,
            heightMm: freezed == heightMm
                ? _value.heightMm
                : heightMm // ignore: cast_nullable_to_non_nullable
                      as double?,
            columns: null == columns
                ? _value.columns
                : columns // ignore: cast_nullable_to_non_nullable
                      as int,
            rows: null == rows
                ? _value.rows
                : rows // ignore: cast_nullable_to_non_nullable
                      as int,
            marginTopMm: null == marginTopMm
                ? _value.marginTopMm
                : marginTopMm // ignore: cast_nullable_to_non_nullable
                      as double,
            marginRightMm: null == marginRightMm
                ? _value.marginRightMm
                : marginRightMm // ignore: cast_nullable_to_non_nullable
                      as double,
            marginBottomMm: null == marginBottomMm
                ? _value.marginBottomMm
                : marginBottomMm // ignore: cast_nullable_to_non_nullable
                      as double,
            marginLeftMm: null == marginLeftMm
                ? _value.marginLeftMm
                : marginLeftMm // ignore: cast_nullable_to_non_nullable
                      as double,
            perItemCopies: null == perItemCopies
                ? _value.perItemCopies
                : perItemCopies // ignore: cast_nullable_to_non_nullable
                      as int,
            template: null == template
                ? _value.template
                : template // ignore: cast_nullable_to_non_nullable
                      as String,
            qrDisplayMode: null == qrDisplayMode
                ? _value.qrDisplayMode
                : qrDisplayMode // ignore: cast_nullable_to_non_nullable
                      as QRDisplayMode,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$LabelPresetUpdateImplCopyWith<$Res>
    implements $LabelPresetUpdateCopyWith<$Res> {
  factory _$$LabelPresetUpdateImplCopyWith(
    _$LabelPresetUpdateImpl value,
    $Res Function(_$LabelPresetUpdateImpl) then,
  ) = __$$LabelPresetUpdateImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    String name,
    PaperSize paperSize,
    double? widthMm,
    double? heightMm,
    int columns,
    int rows,
    double marginTopMm,
    double marginRightMm,
    double marginBottomMm,
    double marginLeftMm,
    int perItemCopies,
    String template,
    QRDisplayMode qrDisplayMode,
  });
}

/// @nodoc
class __$$LabelPresetUpdateImplCopyWithImpl<$Res>
    extends _$LabelPresetUpdateCopyWithImpl<$Res, _$LabelPresetUpdateImpl>
    implements _$$LabelPresetUpdateImplCopyWith<$Res> {
  __$$LabelPresetUpdateImplCopyWithImpl(
    _$LabelPresetUpdateImpl _value,
    $Res Function(_$LabelPresetUpdateImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of LabelPresetUpdate
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? name = null,
    Object? paperSize = null,
    Object? widthMm = freezed,
    Object? heightMm = freezed,
    Object? columns = null,
    Object? rows = null,
    Object? marginTopMm = null,
    Object? marginRightMm = null,
    Object? marginBottomMm = null,
    Object? marginLeftMm = null,
    Object? perItemCopies = null,
    Object? template = null,
    Object? qrDisplayMode = null,
  }) {
    return _then(
      _$LabelPresetUpdateImpl(
        name: null == name
            ? _value.name
            : name // ignore: cast_nullable_to_non_nullable
                  as String,
        paperSize: null == paperSize
            ? _value.paperSize
            : paperSize // ignore: cast_nullable_to_non_nullable
                  as PaperSize,
        widthMm: freezed == widthMm
            ? _value.widthMm
            : widthMm // ignore: cast_nullable_to_non_nullable
                  as double?,
        heightMm: freezed == heightMm
            ? _value.heightMm
            : heightMm // ignore: cast_nullable_to_non_nullable
                  as double?,
        columns: null == columns
            ? _value.columns
            : columns // ignore: cast_nullable_to_non_nullable
                  as int,
        rows: null == rows
            ? _value.rows
            : rows // ignore: cast_nullable_to_non_nullable
                  as int,
        marginTopMm: null == marginTopMm
            ? _value.marginTopMm
            : marginTopMm // ignore: cast_nullable_to_non_nullable
                  as double,
        marginRightMm: null == marginRightMm
            ? _value.marginRightMm
            : marginRightMm // ignore: cast_nullable_to_non_nullable
                  as double,
        marginBottomMm: null == marginBottomMm
            ? _value.marginBottomMm
            : marginBottomMm // ignore: cast_nullable_to_non_nullable
                  as double,
        marginLeftMm: null == marginLeftMm
            ? _value.marginLeftMm
            : marginLeftMm // ignore: cast_nullable_to_non_nullable
                  as double,
        perItemCopies: null == perItemCopies
            ? _value.perItemCopies
            : perItemCopies // ignore: cast_nullable_to_non_nullable
                  as int,
        template: null == template
            ? _value.template
            : template // ignore: cast_nullable_to_non_nullable
                  as String,
        qrDisplayMode: null == qrDisplayMode
            ? _value.qrDisplayMode
            : qrDisplayMode // ignore: cast_nullable_to_non_nullable
                  as QRDisplayMode,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$LabelPresetUpdateImpl implements _LabelPresetUpdate {
  const _$LabelPresetUpdateImpl({
    required this.name,
    this.paperSize = PaperSize.a4,
    this.widthMm,
    this.heightMm,
    this.columns = 1,
    this.rows = 8,
    this.marginTopMm = 5.0,
    this.marginRightMm = 5.0,
    this.marginBottomMm = 5.0,
    this.marginLeftMm = 5.0,
    this.perItemCopies = 1,
    this.template = 'default',
    this.qrDisplayMode = QRDisplayMode.both,
  });

  factory _$LabelPresetUpdateImpl.fromJson(Map<String, dynamic> json) =>
      _$$LabelPresetUpdateImplFromJson(json);

  @override
  final String name;
  @override
  @JsonKey()
  final PaperSize paperSize;
  @override
  final double? widthMm;
  @override
  final double? heightMm;
  @override
  @JsonKey()
  final int columns;
  @override
  @JsonKey()
  final int rows;
  @override
  @JsonKey()
  final double marginTopMm;
  @override
  @JsonKey()
  final double marginRightMm;
  @override
  @JsonKey()
  final double marginBottomMm;
  @override
  @JsonKey()
  final double marginLeftMm;
  @override
  @JsonKey()
  final int perItemCopies;
  @override
  @JsonKey()
  final String template;
  @override
  @JsonKey()
  final QRDisplayMode qrDisplayMode;

  @override
  String toString() {
    return 'LabelPresetUpdate(name: $name, paperSize: $paperSize, widthMm: $widthMm, heightMm: $heightMm, columns: $columns, rows: $rows, marginTopMm: $marginTopMm, marginRightMm: $marginRightMm, marginBottomMm: $marginBottomMm, marginLeftMm: $marginLeftMm, perItemCopies: $perItemCopies, template: $template, qrDisplayMode: $qrDisplayMode)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$LabelPresetUpdateImpl &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.paperSize, paperSize) ||
                other.paperSize == paperSize) &&
            (identical(other.widthMm, widthMm) || other.widthMm == widthMm) &&
            (identical(other.heightMm, heightMm) ||
                other.heightMm == heightMm) &&
            (identical(other.columns, columns) || other.columns == columns) &&
            (identical(other.rows, rows) || other.rows == rows) &&
            (identical(other.marginTopMm, marginTopMm) ||
                other.marginTopMm == marginTopMm) &&
            (identical(other.marginRightMm, marginRightMm) ||
                other.marginRightMm == marginRightMm) &&
            (identical(other.marginBottomMm, marginBottomMm) ||
                other.marginBottomMm == marginBottomMm) &&
            (identical(other.marginLeftMm, marginLeftMm) ||
                other.marginLeftMm == marginLeftMm) &&
            (identical(other.perItemCopies, perItemCopies) ||
                other.perItemCopies == perItemCopies) &&
            (identical(other.template, template) ||
                other.template == template) &&
            (identical(other.qrDisplayMode, qrDisplayMode) ||
                other.qrDisplayMode == qrDisplayMode));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    name,
    paperSize,
    widthMm,
    heightMm,
    columns,
    rows,
    marginTopMm,
    marginRightMm,
    marginBottomMm,
    marginLeftMm,
    perItemCopies,
    template,
    qrDisplayMode,
  );

  /// Create a copy of LabelPresetUpdate
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$LabelPresetUpdateImplCopyWith<_$LabelPresetUpdateImpl> get copyWith =>
      __$$LabelPresetUpdateImplCopyWithImpl<_$LabelPresetUpdateImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$LabelPresetUpdateImplToJson(this);
  }
}

abstract class _LabelPresetUpdate implements LabelPresetUpdate {
  const factory _LabelPresetUpdate({
    required final String name,
    final PaperSize paperSize,
    final double? widthMm,
    final double? heightMm,
    final int columns,
    final int rows,
    final double marginTopMm,
    final double marginRightMm,
    final double marginBottomMm,
    final double marginLeftMm,
    final int perItemCopies,
    final String template,
    final QRDisplayMode qrDisplayMode,
  }) = _$LabelPresetUpdateImpl;

  factory _LabelPresetUpdate.fromJson(Map<String, dynamic> json) =
      _$LabelPresetUpdateImpl.fromJson;

  @override
  String get name;
  @override
  PaperSize get paperSize;
  @override
  double? get widthMm;
  @override
  double? get heightMm;
  @override
  int get columns;
  @override
  int get rows;
  @override
  double get marginTopMm;
  @override
  double get marginRightMm;
  @override
  double get marginBottomMm;
  @override
  double get marginLeftMm;
  @override
  int get perItemCopies;
  @override
  String get template;
  @override
  QRDisplayMode get qrDisplayMode;

  /// Create a copy of LabelPresetUpdate
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$LabelPresetUpdateImplCopyWith<_$LabelPresetUpdateImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

LabelPreset _$LabelPresetFromJson(Map<String, dynamic> json) {
  return _LabelPreset.fromJson(json);
}

/// @nodoc
mixin _$LabelPreset {
  String get id => throw _privateConstructorUsedError;
  String get name => throw _privateConstructorUsedError;
  PaperSize get paperSize => throw _privateConstructorUsedError;
  double? get widthMm => throw _privateConstructorUsedError;
  double? get heightMm => throw _privateConstructorUsedError;
  int get columns => throw _privateConstructorUsedError;
  int get rows => throw _privateConstructorUsedError;
  double get marginTopMm => throw _privateConstructorUsedError;
  double get marginRightMm => throw _privateConstructorUsedError;
  double get marginBottomMm => throw _privateConstructorUsedError;
  double get marginLeftMm => throw _privateConstructorUsedError;
  int get perItemCopies => throw _privateConstructorUsedError;
  String get template => throw _privateConstructorUsedError;
  QRDisplayMode get qrDisplayMode => throw _privateConstructorUsedError;
  DateTime get createdAt => throw _privateConstructorUsedError;
  DateTime get updatedAt => throw _privateConstructorUsedError;

  /// Serializes this LabelPreset to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of LabelPreset
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $LabelPresetCopyWith<LabelPreset> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $LabelPresetCopyWith<$Res> {
  factory $LabelPresetCopyWith(
    LabelPreset value,
    $Res Function(LabelPreset) then,
  ) = _$LabelPresetCopyWithImpl<$Res, LabelPreset>;
  @useResult
  $Res call({
    String id,
    String name,
    PaperSize paperSize,
    double? widthMm,
    double? heightMm,
    int columns,
    int rows,
    double marginTopMm,
    double marginRightMm,
    double marginBottomMm,
    double marginLeftMm,
    int perItemCopies,
    String template,
    QRDisplayMode qrDisplayMode,
    DateTime createdAt,
    DateTime updatedAt,
  });
}

/// @nodoc
class _$LabelPresetCopyWithImpl<$Res, $Val extends LabelPreset>
    implements $LabelPresetCopyWith<$Res> {
  _$LabelPresetCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of LabelPreset
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? name = null,
    Object? paperSize = null,
    Object? widthMm = freezed,
    Object? heightMm = freezed,
    Object? columns = null,
    Object? rows = null,
    Object? marginTopMm = null,
    Object? marginRightMm = null,
    Object? marginBottomMm = null,
    Object? marginLeftMm = null,
    Object? perItemCopies = null,
    Object? template = null,
    Object? qrDisplayMode = null,
    Object? createdAt = null,
    Object? updatedAt = null,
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
            paperSize: null == paperSize
                ? _value.paperSize
                : paperSize // ignore: cast_nullable_to_non_nullable
                      as PaperSize,
            widthMm: freezed == widthMm
                ? _value.widthMm
                : widthMm // ignore: cast_nullable_to_non_nullable
                      as double?,
            heightMm: freezed == heightMm
                ? _value.heightMm
                : heightMm // ignore: cast_nullable_to_non_nullable
                      as double?,
            columns: null == columns
                ? _value.columns
                : columns // ignore: cast_nullable_to_non_nullable
                      as int,
            rows: null == rows
                ? _value.rows
                : rows // ignore: cast_nullable_to_non_nullable
                      as int,
            marginTopMm: null == marginTopMm
                ? _value.marginTopMm
                : marginTopMm // ignore: cast_nullable_to_non_nullable
                      as double,
            marginRightMm: null == marginRightMm
                ? _value.marginRightMm
                : marginRightMm // ignore: cast_nullable_to_non_nullable
                      as double,
            marginBottomMm: null == marginBottomMm
                ? _value.marginBottomMm
                : marginBottomMm // ignore: cast_nullable_to_non_nullable
                      as double,
            marginLeftMm: null == marginLeftMm
                ? _value.marginLeftMm
                : marginLeftMm // ignore: cast_nullable_to_non_nullable
                      as double,
            perItemCopies: null == perItemCopies
                ? _value.perItemCopies
                : perItemCopies // ignore: cast_nullable_to_non_nullable
                      as int,
            template: null == template
                ? _value.template
                : template // ignore: cast_nullable_to_non_nullable
                      as String,
            qrDisplayMode: null == qrDisplayMode
                ? _value.qrDisplayMode
                : qrDisplayMode // ignore: cast_nullable_to_non_nullable
                      as QRDisplayMode,
            createdAt: null == createdAt
                ? _value.createdAt
                : createdAt // ignore: cast_nullable_to_non_nullable
                      as DateTime,
            updatedAt: null == updatedAt
                ? _value.updatedAt
                : updatedAt // ignore: cast_nullable_to_non_nullable
                      as DateTime,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$LabelPresetImplCopyWith<$Res>
    implements $LabelPresetCopyWith<$Res> {
  factory _$$LabelPresetImplCopyWith(
    _$LabelPresetImpl value,
    $Res Function(_$LabelPresetImpl) then,
  ) = __$$LabelPresetImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    String id,
    String name,
    PaperSize paperSize,
    double? widthMm,
    double? heightMm,
    int columns,
    int rows,
    double marginTopMm,
    double marginRightMm,
    double marginBottomMm,
    double marginLeftMm,
    int perItemCopies,
    String template,
    QRDisplayMode qrDisplayMode,
    DateTime createdAt,
    DateTime updatedAt,
  });
}

/// @nodoc
class __$$LabelPresetImplCopyWithImpl<$Res>
    extends _$LabelPresetCopyWithImpl<$Res, _$LabelPresetImpl>
    implements _$$LabelPresetImplCopyWith<$Res> {
  __$$LabelPresetImplCopyWithImpl(
    _$LabelPresetImpl _value,
    $Res Function(_$LabelPresetImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of LabelPreset
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? name = null,
    Object? paperSize = null,
    Object? widthMm = freezed,
    Object? heightMm = freezed,
    Object? columns = null,
    Object? rows = null,
    Object? marginTopMm = null,
    Object? marginRightMm = null,
    Object? marginBottomMm = null,
    Object? marginLeftMm = null,
    Object? perItemCopies = null,
    Object? template = null,
    Object? qrDisplayMode = null,
    Object? createdAt = null,
    Object? updatedAt = null,
  }) {
    return _then(
      _$LabelPresetImpl(
        id: null == id
            ? _value.id
            : id // ignore: cast_nullable_to_non_nullable
                  as String,
        name: null == name
            ? _value.name
            : name // ignore: cast_nullable_to_non_nullable
                  as String,
        paperSize: null == paperSize
            ? _value.paperSize
            : paperSize // ignore: cast_nullable_to_non_nullable
                  as PaperSize,
        widthMm: freezed == widthMm
            ? _value.widthMm
            : widthMm // ignore: cast_nullable_to_non_nullable
                  as double?,
        heightMm: freezed == heightMm
            ? _value.heightMm
            : heightMm // ignore: cast_nullable_to_non_nullable
                  as double?,
        columns: null == columns
            ? _value.columns
            : columns // ignore: cast_nullable_to_non_nullable
                  as int,
        rows: null == rows
            ? _value.rows
            : rows // ignore: cast_nullable_to_non_nullable
                  as int,
        marginTopMm: null == marginTopMm
            ? _value.marginTopMm
            : marginTopMm // ignore: cast_nullable_to_non_nullable
                  as double,
        marginRightMm: null == marginRightMm
            ? _value.marginRightMm
            : marginRightMm // ignore: cast_nullable_to_non_nullable
                  as double,
        marginBottomMm: null == marginBottomMm
            ? _value.marginBottomMm
            : marginBottomMm // ignore: cast_nullable_to_non_nullable
                  as double,
        marginLeftMm: null == marginLeftMm
            ? _value.marginLeftMm
            : marginLeftMm // ignore: cast_nullable_to_non_nullable
                  as double,
        perItemCopies: null == perItemCopies
            ? _value.perItemCopies
            : perItemCopies // ignore: cast_nullable_to_non_nullable
                  as int,
        template: null == template
            ? _value.template
            : template // ignore: cast_nullable_to_non_nullable
                  as String,
        qrDisplayMode: null == qrDisplayMode
            ? _value.qrDisplayMode
            : qrDisplayMode // ignore: cast_nullable_to_non_nullable
                  as QRDisplayMode,
        createdAt: null == createdAt
            ? _value.createdAt
            : createdAt // ignore: cast_nullable_to_non_nullable
                  as DateTime,
        updatedAt: null == updatedAt
            ? _value.updatedAt
            : updatedAt // ignore: cast_nullable_to_non_nullable
                  as DateTime,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$LabelPresetImpl implements _LabelPreset {
  const _$LabelPresetImpl({
    required this.id,
    required this.name,
    this.paperSize = PaperSize.a4,
    this.widthMm,
    this.heightMm,
    this.columns = 1,
    this.rows = 8,
    this.marginTopMm = 5.0,
    this.marginRightMm = 5.0,
    this.marginBottomMm = 5.0,
    this.marginLeftMm = 5.0,
    this.perItemCopies = 1,
    this.template = 'default',
    this.qrDisplayMode = QRDisplayMode.both,
    required this.createdAt,
    required this.updatedAt,
  });

  factory _$LabelPresetImpl.fromJson(Map<String, dynamic> json) =>
      _$$LabelPresetImplFromJson(json);

  @override
  final String id;
  @override
  final String name;
  @override
  @JsonKey()
  final PaperSize paperSize;
  @override
  final double? widthMm;
  @override
  final double? heightMm;
  @override
  @JsonKey()
  final int columns;
  @override
  @JsonKey()
  final int rows;
  @override
  @JsonKey()
  final double marginTopMm;
  @override
  @JsonKey()
  final double marginRightMm;
  @override
  @JsonKey()
  final double marginBottomMm;
  @override
  @JsonKey()
  final double marginLeftMm;
  @override
  @JsonKey()
  final int perItemCopies;
  @override
  @JsonKey()
  final String template;
  @override
  @JsonKey()
  final QRDisplayMode qrDisplayMode;
  @override
  final DateTime createdAt;
  @override
  final DateTime updatedAt;

  @override
  String toString() {
    return 'LabelPreset(id: $id, name: $name, paperSize: $paperSize, widthMm: $widthMm, heightMm: $heightMm, columns: $columns, rows: $rows, marginTopMm: $marginTopMm, marginRightMm: $marginRightMm, marginBottomMm: $marginBottomMm, marginLeftMm: $marginLeftMm, perItemCopies: $perItemCopies, template: $template, qrDisplayMode: $qrDisplayMode, createdAt: $createdAt, updatedAt: $updatedAt)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$LabelPresetImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.paperSize, paperSize) ||
                other.paperSize == paperSize) &&
            (identical(other.widthMm, widthMm) || other.widthMm == widthMm) &&
            (identical(other.heightMm, heightMm) ||
                other.heightMm == heightMm) &&
            (identical(other.columns, columns) || other.columns == columns) &&
            (identical(other.rows, rows) || other.rows == rows) &&
            (identical(other.marginTopMm, marginTopMm) ||
                other.marginTopMm == marginTopMm) &&
            (identical(other.marginRightMm, marginRightMm) ||
                other.marginRightMm == marginRightMm) &&
            (identical(other.marginBottomMm, marginBottomMm) ||
                other.marginBottomMm == marginBottomMm) &&
            (identical(other.marginLeftMm, marginLeftMm) ||
                other.marginLeftMm == marginLeftMm) &&
            (identical(other.perItemCopies, perItemCopies) ||
                other.perItemCopies == perItemCopies) &&
            (identical(other.template, template) ||
                other.template == template) &&
            (identical(other.qrDisplayMode, qrDisplayMode) ||
                other.qrDisplayMode == qrDisplayMode) &&
            (identical(other.createdAt, createdAt) ||
                other.createdAt == createdAt) &&
            (identical(other.updatedAt, updatedAt) ||
                other.updatedAt == updatedAt));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    id,
    name,
    paperSize,
    widthMm,
    heightMm,
    columns,
    rows,
    marginTopMm,
    marginRightMm,
    marginBottomMm,
    marginLeftMm,
    perItemCopies,
    template,
    qrDisplayMode,
    createdAt,
    updatedAt,
  );

  /// Create a copy of LabelPreset
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$LabelPresetImplCopyWith<_$LabelPresetImpl> get copyWith =>
      __$$LabelPresetImplCopyWithImpl<_$LabelPresetImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$LabelPresetImplToJson(this);
  }
}

abstract class _LabelPreset implements LabelPreset {
  const factory _LabelPreset({
    required final String id,
    required final String name,
    final PaperSize paperSize,
    final double? widthMm,
    final double? heightMm,
    final int columns,
    final int rows,
    final double marginTopMm,
    final double marginRightMm,
    final double marginBottomMm,
    final double marginLeftMm,
    final int perItemCopies,
    final String template,
    final QRDisplayMode qrDisplayMode,
    required final DateTime createdAt,
    required final DateTime updatedAt,
  }) = _$LabelPresetImpl;

  factory _LabelPreset.fromJson(Map<String, dynamic> json) =
      _$LabelPresetImpl.fromJson;

  @override
  String get id;
  @override
  String get name;
  @override
  PaperSize get paperSize;
  @override
  double? get widthMm;
  @override
  double? get heightMm;
  @override
  int get columns;
  @override
  int get rows;
  @override
  double get marginTopMm;
  @override
  double get marginRightMm;
  @override
  double get marginBottomMm;
  @override
  double get marginLeftMm;
  @override
  int get perItemCopies;
  @override
  String get template;
  @override
  QRDisplayMode get qrDisplayMode;
  @override
  DateTime get createdAt;
  @override
  DateTime get updatedAt;

  /// Create a copy of LabelPreset
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$LabelPresetImplCopyWith<_$LabelPresetImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
