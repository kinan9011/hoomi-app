// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'wardrobe_core_models.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
  'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models',
);

WardrobeItemAttributes _$WardrobeItemAttributesFromJson(
  Map<String, dynamic> json,
) {
  return _WardrobeItemAttributes.fromJson(json);
}

/// @nodoc
mixin _$WardrobeItemAttributes {
  String get wardrobeType => throw _privateConstructorUsedError;
  String? get category => throw _privateConstructorUsedError;
  String? get categoryOther => throw _privateConstructorUsedError;
  String? get primaryColor => throw _privateConstructorUsedError;
  List<String> get secondaryColors => throw _privateConstructorUsedError;
  String? get pattern => throw _privateConstructorUsedError;
  String? get patternOther => throw _privateConstructorUsedError;
  List<String> get materials => throw _privateConstructorUsedError;
  String? get sizeLabel => throw _privateConstructorUsedError;
  String? get sizeSystem => throw _privateConstructorUsedError;
  String? get fit => throw _privateConstructorUsedError;
  String? get fitOther => throw _privateConstructorUsedError;
  String? get usageFrequency =>
      throw _privateConstructorUsedError; // Backend wire key is `usage_other` (itemsvc Attributes), not the
  // snake-cased `usage_frequency_other`.
  @JsonKey(name: 'usage_other')
  String? get usageFrequencyOther => throw _privateConstructorUsedError;
  List<String> get seasons => throw _privateConstructorUsedError;
  List<String> get occasions => throw _privateConstructorUsedError;
  List<String> get styleTags => throw _privateConstructorUsedError;

  /// Serializes this WardrobeItemAttributes to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of WardrobeItemAttributes
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $WardrobeItemAttributesCopyWith<WardrobeItemAttributes> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $WardrobeItemAttributesCopyWith<$Res> {
  factory $WardrobeItemAttributesCopyWith(
    WardrobeItemAttributes value,
    $Res Function(WardrobeItemAttributes) then,
  ) = _$WardrobeItemAttributesCopyWithImpl<$Res, WardrobeItemAttributes>;
  @useResult
  $Res call({
    String wardrobeType,
    String? category,
    String? categoryOther,
    String? primaryColor,
    List<String> secondaryColors,
    String? pattern,
    String? patternOther,
    List<String> materials,
    String? sizeLabel,
    String? sizeSystem,
    String? fit,
    String? fitOther,
    String? usageFrequency,
    @JsonKey(name: 'usage_other') String? usageFrequencyOther,
    List<String> seasons,
    List<String> occasions,
    List<String> styleTags,
  });
}

/// @nodoc
class _$WardrobeItemAttributesCopyWithImpl<
  $Res,
  $Val extends WardrobeItemAttributes
>
    implements $WardrobeItemAttributesCopyWith<$Res> {
  _$WardrobeItemAttributesCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of WardrobeItemAttributes
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? wardrobeType = null,
    Object? category = freezed,
    Object? categoryOther = freezed,
    Object? primaryColor = freezed,
    Object? secondaryColors = null,
    Object? pattern = freezed,
    Object? patternOther = freezed,
    Object? materials = null,
    Object? sizeLabel = freezed,
    Object? sizeSystem = freezed,
    Object? fit = freezed,
    Object? fitOther = freezed,
    Object? usageFrequency = freezed,
    Object? usageFrequencyOther = freezed,
    Object? seasons = null,
    Object? occasions = null,
    Object? styleTags = null,
  }) {
    return _then(
      _value.copyWith(
            wardrobeType: null == wardrobeType
                ? _value.wardrobeType
                : wardrobeType // ignore: cast_nullable_to_non_nullable
                      as String,
            category: freezed == category
                ? _value.category
                : category // ignore: cast_nullable_to_non_nullable
                      as String?,
            categoryOther: freezed == categoryOther
                ? _value.categoryOther
                : categoryOther // ignore: cast_nullable_to_non_nullable
                      as String?,
            primaryColor: freezed == primaryColor
                ? _value.primaryColor
                : primaryColor // ignore: cast_nullable_to_non_nullable
                      as String?,
            secondaryColors: null == secondaryColors
                ? _value.secondaryColors
                : secondaryColors // ignore: cast_nullable_to_non_nullable
                      as List<String>,
            pattern: freezed == pattern
                ? _value.pattern
                : pattern // ignore: cast_nullable_to_non_nullable
                      as String?,
            patternOther: freezed == patternOther
                ? _value.patternOther
                : patternOther // ignore: cast_nullable_to_non_nullable
                      as String?,
            materials: null == materials
                ? _value.materials
                : materials // ignore: cast_nullable_to_non_nullable
                      as List<String>,
            sizeLabel: freezed == sizeLabel
                ? _value.sizeLabel
                : sizeLabel // ignore: cast_nullable_to_non_nullable
                      as String?,
            sizeSystem: freezed == sizeSystem
                ? _value.sizeSystem
                : sizeSystem // ignore: cast_nullable_to_non_nullable
                      as String?,
            fit: freezed == fit
                ? _value.fit
                : fit // ignore: cast_nullable_to_non_nullable
                      as String?,
            fitOther: freezed == fitOther
                ? _value.fitOther
                : fitOther // ignore: cast_nullable_to_non_nullable
                      as String?,
            usageFrequency: freezed == usageFrequency
                ? _value.usageFrequency
                : usageFrequency // ignore: cast_nullable_to_non_nullable
                      as String?,
            usageFrequencyOther: freezed == usageFrequencyOther
                ? _value.usageFrequencyOther
                : usageFrequencyOther // ignore: cast_nullable_to_non_nullable
                      as String?,
            seasons: null == seasons
                ? _value.seasons
                : seasons // ignore: cast_nullable_to_non_nullable
                      as List<String>,
            occasions: null == occasions
                ? _value.occasions
                : occasions // ignore: cast_nullable_to_non_nullable
                      as List<String>,
            styleTags: null == styleTags
                ? _value.styleTags
                : styleTags // ignore: cast_nullable_to_non_nullable
                      as List<String>,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$WardrobeItemAttributesImplCopyWith<$Res>
    implements $WardrobeItemAttributesCopyWith<$Res> {
  factory _$$WardrobeItemAttributesImplCopyWith(
    _$WardrobeItemAttributesImpl value,
    $Res Function(_$WardrobeItemAttributesImpl) then,
  ) = __$$WardrobeItemAttributesImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    String wardrobeType,
    String? category,
    String? categoryOther,
    String? primaryColor,
    List<String> secondaryColors,
    String? pattern,
    String? patternOther,
    List<String> materials,
    String? sizeLabel,
    String? sizeSystem,
    String? fit,
    String? fitOther,
    String? usageFrequency,
    @JsonKey(name: 'usage_other') String? usageFrequencyOther,
    List<String> seasons,
    List<String> occasions,
    List<String> styleTags,
  });
}

/// @nodoc
class __$$WardrobeItemAttributesImplCopyWithImpl<$Res>
    extends
        _$WardrobeItemAttributesCopyWithImpl<$Res, _$WardrobeItemAttributesImpl>
    implements _$$WardrobeItemAttributesImplCopyWith<$Res> {
  __$$WardrobeItemAttributesImplCopyWithImpl(
    _$WardrobeItemAttributesImpl _value,
    $Res Function(_$WardrobeItemAttributesImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of WardrobeItemAttributes
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? wardrobeType = null,
    Object? category = freezed,
    Object? categoryOther = freezed,
    Object? primaryColor = freezed,
    Object? secondaryColors = null,
    Object? pattern = freezed,
    Object? patternOther = freezed,
    Object? materials = null,
    Object? sizeLabel = freezed,
    Object? sizeSystem = freezed,
    Object? fit = freezed,
    Object? fitOther = freezed,
    Object? usageFrequency = freezed,
    Object? usageFrequencyOther = freezed,
    Object? seasons = null,
    Object? occasions = null,
    Object? styleTags = null,
  }) {
    return _then(
      _$WardrobeItemAttributesImpl(
        wardrobeType: null == wardrobeType
            ? _value.wardrobeType
            : wardrobeType // ignore: cast_nullable_to_non_nullable
                  as String,
        category: freezed == category
            ? _value.category
            : category // ignore: cast_nullable_to_non_nullable
                  as String?,
        categoryOther: freezed == categoryOther
            ? _value.categoryOther
            : categoryOther // ignore: cast_nullable_to_non_nullable
                  as String?,
        primaryColor: freezed == primaryColor
            ? _value.primaryColor
            : primaryColor // ignore: cast_nullable_to_non_nullable
                  as String?,
        secondaryColors: null == secondaryColors
            ? _value._secondaryColors
            : secondaryColors // ignore: cast_nullable_to_non_nullable
                  as List<String>,
        pattern: freezed == pattern
            ? _value.pattern
            : pattern // ignore: cast_nullable_to_non_nullable
                  as String?,
        patternOther: freezed == patternOther
            ? _value.patternOther
            : patternOther // ignore: cast_nullable_to_non_nullable
                  as String?,
        materials: null == materials
            ? _value._materials
            : materials // ignore: cast_nullable_to_non_nullable
                  as List<String>,
        sizeLabel: freezed == sizeLabel
            ? _value.sizeLabel
            : sizeLabel // ignore: cast_nullable_to_non_nullable
                  as String?,
        sizeSystem: freezed == sizeSystem
            ? _value.sizeSystem
            : sizeSystem // ignore: cast_nullable_to_non_nullable
                  as String?,
        fit: freezed == fit
            ? _value.fit
            : fit // ignore: cast_nullable_to_non_nullable
                  as String?,
        fitOther: freezed == fitOther
            ? _value.fitOther
            : fitOther // ignore: cast_nullable_to_non_nullable
                  as String?,
        usageFrequency: freezed == usageFrequency
            ? _value.usageFrequency
            : usageFrequency // ignore: cast_nullable_to_non_nullable
                  as String?,
        usageFrequencyOther: freezed == usageFrequencyOther
            ? _value.usageFrequencyOther
            : usageFrequencyOther // ignore: cast_nullable_to_non_nullable
                  as String?,
        seasons: null == seasons
            ? _value._seasons
            : seasons // ignore: cast_nullable_to_non_nullable
                  as List<String>,
        occasions: null == occasions
            ? _value._occasions
            : occasions // ignore: cast_nullable_to_non_nullable
                  as List<String>,
        styleTags: null == styleTags
            ? _value._styleTags
            : styleTags // ignore: cast_nullable_to_non_nullable
                  as List<String>,
      ),
    );
  }
}

/// @nodoc

@JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
class _$WardrobeItemAttributesImpl implements _WardrobeItemAttributes {
  const _$WardrobeItemAttributesImpl({
    required this.wardrobeType,
    this.category,
    this.categoryOther,
    this.primaryColor,
    final List<String> secondaryColors = const <String>[],
    this.pattern,
    this.patternOther,
    final List<String> materials = const <String>[],
    this.sizeLabel,
    this.sizeSystem,
    this.fit,
    this.fitOther,
    this.usageFrequency,
    @JsonKey(name: 'usage_other') this.usageFrequencyOther,
    final List<String> seasons = const <String>[],
    final List<String> occasions = const <String>[],
    final List<String> styleTags = const <String>[],
  }) : _secondaryColors = secondaryColors,
       _materials = materials,
       _seasons = seasons,
       _occasions = occasions,
       _styleTags = styleTags;

  factory _$WardrobeItemAttributesImpl.fromJson(Map<String, dynamic> json) =>
      _$$WardrobeItemAttributesImplFromJson(json);

  @override
  final String wardrobeType;
  @override
  final String? category;
  @override
  final String? categoryOther;
  @override
  final String? primaryColor;
  final List<String> _secondaryColors;
  @override
  @JsonKey()
  List<String> get secondaryColors {
    if (_secondaryColors is EqualUnmodifiableListView) return _secondaryColors;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_secondaryColors);
  }

  @override
  final String? pattern;
  @override
  final String? patternOther;
  final List<String> _materials;
  @override
  @JsonKey()
  List<String> get materials {
    if (_materials is EqualUnmodifiableListView) return _materials;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_materials);
  }

  @override
  final String? sizeLabel;
  @override
  final String? sizeSystem;
  @override
  final String? fit;
  @override
  final String? fitOther;
  @override
  final String? usageFrequency;
  // Backend wire key is `usage_other` (itemsvc Attributes), not the
  // snake-cased `usage_frequency_other`.
  @override
  @JsonKey(name: 'usage_other')
  final String? usageFrequencyOther;
  final List<String> _seasons;
  @override
  @JsonKey()
  List<String> get seasons {
    if (_seasons is EqualUnmodifiableListView) return _seasons;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_seasons);
  }

  final List<String> _occasions;
  @override
  @JsonKey()
  List<String> get occasions {
    if (_occasions is EqualUnmodifiableListView) return _occasions;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_occasions);
  }

  final List<String> _styleTags;
  @override
  @JsonKey()
  List<String> get styleTags {
    if (_styleTags is EqualUnmodifiableListView) return _styleTags;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_styleTags);
  }

  @override
  String toString() {
    return 'WardrobeItemAttributes(wardrobeType: $wardrobeType, category: $category, categoryOther: $categoryOther, primaryColor: $primaryColor, secondaryColors: $secondaryColors, pattern: $pattern, patternOther: $patternOther, materials: $materials, sizeLabel: $sizeLabel, sizeSystem: $sizeSystem, fit: $fit, fitOther: $fitOther, usageFrequency: $usageFrequency, usageFrequencyOther: $usageFrequencyOther, seasons: $seasons, occasions: $occasions, styleTags: $styleTags)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$WardrobeItemAttributesImpl &&
            (identical(other.wardrobeType, wardrobeType) ||
                other.wardrobeType == wardrobeType) &&
            (identical(other.category, category) ||
                other.category == category) &&
            (identical(other.categoryOther, categoryOther) ||
                other.categoryOther == categoryOther) &&
            (identical(other.primaryColor, primaryColor) ||
                other.primaryColor == primaryColor) &&
            const DeepCollectionEquality().equals(
              other._secondaryColors,
              _secondaryColors,
            ) &&
            (identical(other.pattern, pattern) || other.pattern == pattern) &&
            (identical(other.patternOther, patternOther) ||
                other.patternOther == patternOther) &&
            const DeepCollectionEquality().equals(
              other._materials,
              _materials,
            ) &&
            (identical(other.sizeLabel, sizeLabel) ||
                other.sizeLabel == sizeLabel) &&
            (identical(other.sizeSystem, sizeSystem) ||
                other.sizeSystem == sizeSystem) &&
            (identical(other.fit, fit) || other.fit == fit) &&
            (identical(other.fitOther, fitOther) ||
                other.fitOther == fitOther) &&
            (identical(other.usageFrequency, usageFrequency) ||
                other.usageFrequency == usageFrequency) &&
            (identical(other.usageFrequencyOther, usageFrequencyOther) ||
                other.usageFrequencyOther == usageFrequencyOther) &&
            const DeepCollectionEquality().equals(other._seasons, _seasons) &&
            const DeepCollectionEquality().equals(
              other._occasions,
              _occasions,
            ) &&
            const DeepCollectionEquality().equals(
              other._styleTags,
              _styleTags,
            ));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    wardrobeType,
    category,
    categoryOther,
    primaryColor,
    const DeepCollectionEquality().hash(_secondaryColors),
    pattern,
    patternOther,
    const DeepCollectionEquality().hash(_materials),
    sizeLabel,
    sizeSystem,
    fit,
    fitOther,
    usageFrequency,
    usageFrequencyOther,
    const DeepCollectionEquality().hash(_seasons),
    const DeepCollectionEquality().hash(_occasions),
    const DeepCollectionEquality().hash(_styleTags),
  );

  /// Create a copy of WardrobeItemAttributes
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$WardrobeItemAttributesImplCopyWith<_$WardrobeItemAttributesImpl>
  get copyWith =>
      __$$WardrobeItemAttributesImplCopyWithImpl<_$WardrobeItemAttributesImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$WardrobeItemAttributesImplToJson(this);
  }
}

abstract class _WardrobeItemAttributes implements WardrobeItemAttributes {
  const factory _WardrobeItemAttributes({
    required final String wardrobeType,
    final String? category,
    final String? categoryOther,
    final String? primaryColor,
    final List<String> secondaryColors,
    final String? pattern,
    final String? patternOther,
    final List<String> materials,
    final String? sizeLabel,
    final String? sizeSystem,
    final String? fit,
    final String? fitOther,
    final String? usageFrequency,
    @JsonKey(name: 'usage_other') final String? usageFrequencyOther,
    final List<String> seasons,
    final List<String> occasions,
    final List<String> styleTags,
  }) = _$WardrobeItemAttributesImpl;

  factory _WardrobeItemAttributes.fromJson(Map<String, dynamic> json) =
      _$WardrobeItemAttributesImpl.fromJson;

  @override
  String get wardrobeType;
  @override
  String? get category;
  @override
  String? get categoryOther;
  @override
  String? get primaryColor;
  @override
  List<String> get secondaryColors;
  @override
  String? get pattern;
  @override
  String? get patternOther;
  @override
  List<String> get materials;
  @override
  String? get sizeLabel;
  @override
  String? get sizeSystem;
  @override
  String? get fit;
  @override
  String? get fitOther;
  @override
  String? get usageFrequency; // Backend wire key is `usage_other` (itemsvc Attributes), not the
  // snake-cased `usage_frequency_other`.
  @override
  @JsonKey(name: 'usage_other')
  String? get usageFrequencyOther;
  @override
  List<String> get seasons;
  @override
  List<String> get occasions;
  @override
  List<String> get styleTags;

  /// Create a copy of WardrobeItemAttributes
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$WardrobeItemAttributesImplCopyWith<_$WardrobeItemAttributesImpl>
  get copyWith => throw _privateConstructorUsedError;
}

WardrobeItemAttributesInput _$WardrobeItemAttributesInputFromJson(
  Map<String, dynamic> json,
) {
  return _WardrobeItemAttributesInput.fromJson(json);
}

/// @nodoc
mixin _$WardrobeItemAttributesInput {
  String? get category => throw _privateConstructorUsedError;
  String? get categoryOther => throw _privateConstructorUsedError;
  String? get primaryColor => throw _privateConstructorUsedError;
  List<String>? get secondaryColors => throw _privateConstructorUsedError;
  String? get pattern => throw _privateConstructorUsedError;
  String? get patternOther => throw _privateConstructorUsedError;
  List<String>? get materials => throw _privateConstructorUsedError;
  String? get sizeLabel => throw _privateConstructorUsedError;
  String? get sizeSystem => throw _privateConstructorUsedError;
  String? get fit => throw _privateConstructorUsedError;
  String? get fitOther => throw _privateConstructorUsedError;
  String? get usageFrequency =>
      throw _privateConstructorUsedError; // Backend wire key is `usage_other` (handler attributesBody).
  @JsonKey(name: 'usage_other')
  String? get usageFrequencyOther => throw _privateConstructorUsedError;
  List<String>? get seasons => throw _privateConstructorUsedError;
  List<String>? get occasions => throw _privateConstructorUsedError;
  List<String>? get styleTags => throw _privateConstructorUsedError;

  /// Serializes this WardrobeItemAttributesInput to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of WardrobeItemAttributesInput
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $WardrobeItemAttributesInputCopyWith<WardrobeItemAttributesInput>
  get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $WardrobeItemAttributesInputCopyWith<$Res> {
  factory $WardrobeItemAttributesInputCopyWith(
    WardrobeItemAttributesInput value,
    $Res Function(WardrobeItemAttributesInput) then,
  ) =
      _$WardrobeItemAttributesInputCopyWithImpl<
        $Res,
        WardrobeItemAttributesInput
      >;
  @useResult
  $Res call({
    String? category,
    String? categoryOther,
    String? primaryColor,
    List<String>? secondaryColors,
    String? pattern,
    String? patternOther,
    List<String>? materials,
    String? sizeLabel,
    String? sizeSystem,
    String? fit,
    String? fitOther,
    String? usageFrequency,
    @JsonKey(name: 'usage_other') String? usageFrequencyOther,
    List<String>? seasons,
    List<String>? occasions,
    List<String>? styleTags,
  });
}

/// @nodoc
class _$WardrobeItemAttributesInputCopyWithImpl<
  $Res,
  $Val extends WardrobeItemAttributesInput
>
    implements $WardrobeItemAttributesInputCopyWith<$Res> {
  _$WardrobeItemAttributesInputCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of WardrobeItemAttributesInput
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? category = freezed,
    Object? categoryOther = freezed,
    Object? primaryColor = freezed,
    Object? secondaryColors = freezed,
    Object? pattern = freezed,
    Object? patternOther = freezed,
    Object? materials = freezed,
    Object? sizeLabel = freezed,
    Object? sizeSystem = freezed,
    Object? fit = freezed,
    Object? fitOther = freezed,
    Object? usageFrequency = freezed,
    Object? usageFrequencyOther = freezed,
    Object? seasons = freezed,
    Object? occasions = freezed,
    Object? styleTags = freezed,
  }) {
    return _then(
      _value.copyWith(
            category: freezed == category
                ? _value.category
                : category // ignore: cast_nullable_to_non_nullable
                      as String?,
            categoryOther: freezed == categoryOther
                ? _value.categoryOther
                : categoryOther // ignore: cast_nullable_to_non_nullable
                      as String?,
            primaryColor: freezed == primaryColor
                ? _value.primaryColor
                : primaryColor // ignore: cast_nullable_to_non_nullable
                      as String?,
            secondaryColors: freezed == secondaryColors
                ? _value.secondaryColors
                : secondaryColors // ignore: cast_nullable_to_non_nullable
                      as List<String>?,
            pattern: freezed == pattern
                ? _value.pattern
                : pattern // ignore: cast_nullable_to_non_nullable
                      as String?,
            patternOther: freezed == patternOther
                ? _value.patternOther
                : patternOther // ignore: cast_nullable_to_non_nullable
                      as String?,
            materials: freezed == materials
                ? _value.materials
                : materials // ignore: cast_nullable_to_non_nullable
                      as List<String>?,
            sizeLabel: freezed == sizeLabel
                ? _value.sizeLabel
                : sizeLabel // ignore: cast_nullable_to_non_nullable
                      as String?,
            sizeSystem: freezed == sizeSystem
                ? _value.sizeSystem
                : sizeSystem // ignore: cast_nullable_to_non_nullable
                      as String?,
            fit: freezed == fit
                ? _value.fit
                : fit // ignore: cast_nullable_to_non_nullable
                      as String?,
            fitOther: freezed == fitOther
                ? _value.fitOther
                : fitOther // ignore: cast_nullable_to_non_nullable
                      as String?,
            usageFrequency: freezed == usageFrequency
                ? _value.usageFrequency
                : usageFrequency // ignore: cast_nullable_to_non_nullable
                      as String?,
            usageFrequencyOther: freezed == usageFrequencyOther
                ? _value.usageFrequencyOther
                : usageFrequencyOther // ignore: cast_nullable_to_non_nullable
                      as String?,
            seasons: freezed == seasons
                ? _value.seasons
                : seasons // ignore: cast_nullable_to_non_nullable
                      as List<String>?,
            occasions: freezed == occasions
                ? _value.occasions
                : occasions // ignore: cast_nullable_to_non_nullable
                      as List<String>?,
            styleTags: freezed == styleTags
                ? _value.styleTags
                : styleTags // ignore: cast_nullable_to_non_nullable
                      as List<String>?,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$WardrobeItemAttributesInputImplCopyWith<$Res>
    implements $WardrobeItemAttributesInputCopyWith<$Res> {
  factory _$$WardrobeItemAttributesInputImplCopyWith(
    _$WardrobeItemAttributesInputImpl value,
    $Res Function(_$WardrobeItemAttributesInputImpl) then,
  ) = __$$WardrobeItemAttributesInputImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    String? category,
    String? categoryOther,
    String? primaryColor,
    List<String>? secondaryColors,
    String? pattern,
    String? patternOther,
    List<String>? materials,
    String? sizeLabel,
    String? sizeSystem,
    String? fit,
    String? fitOther,
    String? usageFrequency,
    @JsonKey(name: 'usage_other') String? usageFrequencyOther,
    List<String>? seasons,
    List<String>? occasions,
    List<String>? styleTags,
  });
}

/// @nodoc
class __$$WardrobeItemAttributesInputImplCopyWithImpl<$Res>
    extends
        _$WardrobeItemAttributesInputCopyWithImpl<
          $Res,
          _$WardrobeItemAttributesInputImpl
        >
    implements _$$WardrobeItemAttributesInputImplCopyWith<$Res> {
  __$$WardrobeItemAttributesInputImplCopyWithImpl(
    _$WardrobeItemAttributesInputImpl _value,
    $Res Function(_$WardrobeItemAttributesInputImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of WardrobeItemAttributesInput
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? category = freezed,
    Object? categoryOther = freezed,
    Object? primaryColor = freezed,
    Object? secondaryColors = freezed,
    Object? pattern = freezed,
    Object? patternOther = freezed,
    Object? materials = freezed,
    Object? sizeLabel = freezed,
    Object? sizeSystem = freezed,
    Object? fit = freezed,
    Object? fitOther = freezed,
    Object? usageFrequency = freezed,
    Object? usageFrequencyOther = freezed,
    Object? seasons = freezed,
    Object? occasions = freezed,
    Object? styleTags = freezed,
  }) {
    return _then(
      _$WardrobeItemAttributesInputImpl(
        category: freezed == category
            ? _value.category
            : category // ignore: cast_nullable_to_non_nullable
                  as String?,
        categoryOther: freezed == categoryOther
            ? _value.categoryOther
            : categoryOther // ignore: cast_nullable_to_non_nullable
                  as String?,
        primaryColor: freezed == primaryColor
            ? _value.primaryColor
            : primaryColor // ignore: cast_nullable_to_non_nullable
                  as String?,
        secondaryColors: freezed == secondaryColors
            ? _value._secondaryColors
            : secondaryColors // ignore: cast_nullable_to_non_nullable
                  as List<String>?,
        pattern: freezed == pattern
            ? _value.pattern
            : pattern // ignore: cast_nullable_to_non_nullable
                  as String?,
        patternOther: freezed == patternOther
            ? _value.patternOther
            : patternOther // ignore: cast_nullable_to_non_nullable
                  as String?,
        materials: freezed == materials
            ? _value._materials
            : materials // ignore: cast_nullable_to_non_nullable
                  as List<String>?,
        sizeLabel: freezed == sizeLabel
            ? _value.sizeLabel
            : sizeLabel // ignore: cast_nullable_to_non_nullable
                  as String?,
        sizeSystem: freezed == sizeSystem
            ? _value.sizeSystem
            : sizeSystem // ignore: cast_nullable_to_non_nullable
                  as String?,
        fit: freezed == fit
            ? _value.fit
            : fit // ignore: cast_nullable_to_non_nullable
                  as String?,
        fitOther: freezed == fitOther
            ? _value.fitOther
            : fitOther // ignore: cast_nullable_to_non_nullable
                  as String?,
        usageFrequency: freezed == usageFrequency
            ? _value.usageFrequency
            : usageFrequency // ignore: cast_nullable_to_non_nullable
                  as String?,
        usageFrequencyOther: freezed == usageFrequencyOther
            ? _value.usageFrequencyOther
            : usageFrequencyOther // ignore: cast_nullable_to_non_nullable
                  as String?,
        seasons: freezed == seasons
            ? _value._seasons
            : seasons // ignore: cast_nullable_to_non_nullable
                  as List<String>?,
        occasions: freezed == occasions
            ? _value._occasions
            : occasions // ignore: cast_nullable_to_non_nullable
                  as List<String>?,
        styleTags: freezed == styleTags
            ? _value._styleTags
            : styleTags // ignore: cast_nullable_to_non_nullable
                  as List<String>?,
      ),
    );
  }
}

/// @nodoc

@JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
class _$WardrobeItemAttributesInputImpl
    implements _WardrobeItemAttributesInput {
  const _$WardrobeItemAttributesInputImpl({
    this.category,
    this.categoryOther,
    this.primaryColor,
    final List<String>? secondaryColors,
    this.pattern,
    this.patternOther,
    final List<String>? materials,
    this.sizeLabel,
    this.sizeSystem,
    this.fit,
    this.fitOther,
    this.usageFrequency,
    @JsonKey(name: 'usage_other') this.usageFrequencyOther,
    final List<String>? seasons,
    final List<String>? occasions,
    final List<String>? styleTags,
  }) : _secondaryColors = secondaryColors,
       _materials = materials,
       _seasons = seasons,
       _occasions = occasions,
       _styleTags = styleTags;

  factory _$WardrobeItemAttributesInputImpl.fromJson(
    Map<String, dynamic> json,
  ) => _$$WardrobeItemAttributesInputImplFromJson(json);

  @override
  final String? category;
  @override
  final String? categoryOther;
  @override
  final String? primaryColor;
  final List<String>? _secondaryColors;
  @override
  List<String>? get secondaryColors {
    final value = _secondaryColors;
    if (value == null) return null;
    if (_secondaryColors is EqualUnmodifiableListView) return _secondaryColors;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(value);
  }

  @override
  final String? pattern;
  @override
  final String? patternOther;
  final List<String>? _materials;
  @override
  List<String>? get materials {
    final value = _materials;
    if (value == null) return null;
    if (_materials is EqualUnmodifiableListView) return _materials;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(value);
  }

  @override
  final String? sizeLabel;
  @override
  final String? sizeSystem;
  @override
  final String? fit;
  @override
  final String? fitOther;
  @override
  final String? usageFrequency;
  // Backend wire key is `usage_other` (handler attributesBody).
  @override
  @JsonKey(name: 'usage_other')
  final String? usageFrequencyOther;
  final List<String>? _seasons;
  @override
  List<String>? get seasons {
    final value = _seasons;
    if (value == null) return null;
    if (_seasons is EqualUnmodifiableListView) return _seasons;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(value);
  }

  final List<String>? _occasions;
  @override
  List<String>? get occasions {
    final value = _occasions;
    if (value == null) return null;
    if (_occasions is EqualUnmodifiableListView) return _occasions;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(value);
  }

  final List<String>? _styleTags;
  @override
  List<String>? get styleTags {
    final value = _styleTags;
    if (value == null) return null;
    if (_styleTags is EqualUnmodifiableListView) return _styleTags;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(value);
  }

  @override
  String toString() {
    return 'WardrobeItemAttributesInput(category: $category, categoryOther: $categoryOther, primaryColor: $primaryColor, secondaryColors: $secondaryColors, pattern: $pattern, patternOther: $patternOther, materials: $materials, sizeLabel: $sizeLabel, sizeSystem: $sizeSystem, fit: $fit, fitOther: $fitOther, usageFrequency: $usageFrequency, usageFrequencyOther: $usageFrequencyOther, seasons: $seasons, occasions: $occasions, styleTags: $styleTags)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$WardrobeItemAttributesInputImpl &&
            (identical(other.category, category) ||
                other.category == category) &&
            (identical(other.categoryOther, categoryOther) ||
                other.categoryOther == categoryOther) &&
            (identical(other.primaryColor, primaryColor) ||
                other.primaryColor == primaryColor) &&
            const DeepCollectionEquality().equals(
              other._secondaryColors,
              _secondaryColors,
            ) &&
            (identical(other.pattern, pattern) || other.pattern == pattern) &&
            (identical(other.patternOther, patternOther) ||
                other.patternOther == patternOther) &&
            const DeepCollectionEquality().equals(
              other._materials,
              _materials,
            ) &&
            (identical(other.sizeLabel, sizeLabel) ||
                other.sizeLabel == sizeLabel) &&
            (identical(other.sizeSystem, sizeSystem) ||
                other.sizeSystem == sizeSystem) &&
            (identical(other.fit, fit) || other.fit == fit) &&
            (identical(other.fitOther, fitOther) ||
                other.fitOther == fitOther) &&
            (identical(other.usageFrequency, usageFrequency) ||
                other.usageFrequency == usageFrequency) &&
            (identical(other.usageFrequencyOther, usageFrequencyOther) ||
                other.usageFrequencyOther == usageFrequencyOther) &&
            const DeepCollectionEquality().equals(other._seasons, _seasons) &&
            const DeepCollectionEquality().equals(
              other._occasions,
              _occasions,
            ) &&
            const DeepCollectionEquality().equals(
              other._styleTags,
              _styleTags,
            ));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    category,
    categoryOther,
    primaryColor,
    const DeepCollectionEquality().hash(_secondaryColors),
    pattern,
    patternOther,
    const DeepCollectionEquality().hash(_materials),
    sizeLabel,
    sizeSystem,
    fit,
    fitOther,
    usageFrequency,
    usageFrequencyOther,
    const DeepCollectionEquality().hash(_seasons),
    const DeepCollectionEquality().hash(_occasions),
    const DeepCollectionEquality().hash(_styleTags),
  );

  /// Create a copy of WardrobeItemAttributesInput
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$WardrobeItemAttributesInputImplCopyWith<_$WardrobeItemAttributesInputImpl>
  get copyWith =>
      __$$WardrobeItemAttributesInputImplCopyWithImpl<
        _$WardrobeItemAttributesInputImpl
      >(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$WardrobeItemAttributesInputImplToJson(this);
  }
}

abstract class _WardrobeItemAttributesInput
    implements WardrobeItemAttributesInput {
  const factory _WardrobeItemAttributesInput({
    final String? category,
    final String? categoryOther,
    final String? primaryColor,
    final List<String>? secondaryColors,
    final String? pattern,
    final String? patternOther,
    final List<String>? materials,
    final String? sizeLabel,
    final String? sizeSystem,
    final String? fit,
    final String? fitOther,
    final String? usageFrequency,
    @JsonKey(name: 'usage_other') final String? usageFrequencyOther,
    final List<String>? seasons,
    final List<String>? occasions,
    final List<String>? styleTags,
  }) = _$WardrobeItemAttributesInputImpl;

  factory _WardrobeItemAttributesInput.fromJson(Map<String, dynamic> json) =
      _$WardrobeItemAttributesInputImpl.fromJson;

  @override
  String? get category;
  @override
  String? get categoryOther;
  @override
  String? get primaryColor;
  @override
  List<String>? get secondaryColors;
  @override
  String? get pattern;
  @override
  String? get patternOther;
  @override
  List<String>? get materials;
  @override
  String? get sizeLabel;
  @override
  String? get sizeSystem;
  @override
  String? get fit;
  @override
  String? get fitOther;
  @override
  String? get usageFrequency; // Backend wire key is `usage_other` (handler attributesBody).
  @override
  @JsonKey(name: 'usage_other')
  String? get usageFrequencyOther;
  @override
  List<String>? get seasons;
  @override
  List<String>? get occasions;
  @override
  List<String>? get styleTags;

  /// Create a copy of WardrobeItemAttributesInput
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$WardrobeItemAttributesInputImplCopyWith<_$WardrobeItemAttributesInputImpl>
  get copyWith => throw _privateConstructorUsedError;
}

WardrobeItemPurchase _$WardrobeItemPurchaseFromJson(Map<String, dynamic> json) {
  return _WardrobeItemPurchase.fromJson(json);
}

/// @nodoc
mixin _$WardrobeItemPurchase {
  @JsonKey(fromJson: _nullableDateOnlyFromJson, toJson: _dateOnlyToJson)
  DateTime? get purchaseDate => throw _privateConstructorUsedError;
  int? get priceMinor => throw _privateConstructorUsedError;
  String get currency => throw _privateConstructorUsedError;
  int? get discountMinor => throw _privateConstructorUsedError;
  int? get taxMinor => throw _privateConstructorUsedError;
  int? get shippingMinor => throw _privateConstructorUsedError;
  String? get store => throw _privateConstructorUsedError;
  String? get paymentMethod => throw _privateConstructorUsedError;
  String? get orderNumber => throw _privateConstructorUsedError;
  @JsonKey(fromJson: _nullableDateOnlyFromJson, toJson: _dateOnlyToJson)
  DateTime? get returnDeadline => throw _privateConstructorUsedError;
  @JsonKey(fromJson: _nullableDateOnlyFromJson, toJson: _dateOnlyToJson)
  DateTime? get warrantyExpires => throw _privateConstructorUsedError;
  String get returnStatus => throw _privateConstructorUsedError;
  int? get refundMinor => throw _privateConstructorUsedError;

  /// Serializes this WardrobeItemPurchase to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of WardrobeItemPurchase
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $WardrobeItemPurchaseCopyWith<WardrobeItemPurchase> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $WardrobeItemPurchaseCopyWith<$Res> {
  factory $WardrobeItemPurchaseCopyWith(
    WardrobeItemPurchase value,
    $Res Function(WardrobeItemPurchase) then,
  ) = _$WardrobeItemPurchaseCopyWithImpl<$Res, WardrobeItemPurchase>;
  @useResult
  $Res call({
    @JsonKey(fromJson: _nullableDateOnlyFromJson, toJson: _dateOnlyToJson)
    DateTime? purchaseDate,
    int? priceMinor,
    String currency,
    int? discountMinor,
    int? taxMinor,
    int? shippingMinor,
    String? store,
    String? paymentMethod,
    String? orderNumber,
    @JsonKey(fromJson: _nullableDateOnlyFromJson, toJson: _dateOnlyToJson)
    DateTime? returnDeadline,
    @JsonKey(fromJson: _nullableDateOnlyFromJson, toJson: _dateOnlyToJson)
    DateTime? warrantyExpires,
    String returnStatus,
    int? refundMinor,
  });
}

/// @nodoc
class _$WardrobeItemPurchaseCopyWithImpl<
  $Res,
  $Val extends WardrobeItemPurchase
>
    implements $WardrobeItemPurchaseCopyWith<$Res> {
  _$WardrobeItemPurchaseCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of WardrobeItemPurchase
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? purchaseDate = freezed,
    Object? priceMinor = freezed,
    Object? currency = null,
    Object? discountMinor = freezed,
    Object? taxMinor = freezed,
    Object? shippingMinor = freezed,
    Object? store = freezed,
    Object? paymentMethod = freezed,
    Object? orderNumber = freezed,
    Object? returnDeadline = freezed,
    Object? warrantyExpires = freezed,
    Object? returnStatus = null,
    Object? refundMinor = freezed,
  }) {
    return _then(
      _value.copyWith(
            purchaseDate: freezed == purchaseDate
                ? _value.purchaseDate
                : purchaseDate // ignore: cast_nullable_to_non_nullable
                      as DateTime?,
            priceMinor: freezed == priceMinor
                ? _value.priceMinor
                : priceMinor // ignore: cast_nullable_to_non_nullable
                      as int?,
            currency: null == currency
                ? _value.currency
                : currency // ignore: cast_nullable_to_non_nullable
                      as String,
            discountMinor: freezed == discountMinor
                ? _value.discountMinor
                : discountMinor // ignore: cast_nullable_to_non_nullable
                      as int?,
            taxMinor: freezed == taxMinor
                ? _value.taxMinor
                : taxMinor // ignore: cast_nullable_to_non_nullable
                      as int?,
            shippingMinor: freezed == shippingMinor
                ? _value.shippingMinor
                : shippingMinor // ignore: cast_nullable_to_non_nullable
                      as int?,
            store: freezed == store
                ? _value.store
                : store // ignore: cast_nullable_to_non_nullable
                      as String?,
            paymentMethod: freezed == paymentMethod
                ? _value.paymentMethod
                : paymentMethod // ignore: cast_nullable_to_non_nullable
                      as String?,
            orderNumber: freezed == orderNumber
                ? _value.orderNumber
                : orderNumber // ignore: cast_nullable_to_non_nullable
                      as String?,
            returnDeadline: freezed == returnDeadline
                ? _value.returnDeadline
                : returnDeadline // ignore: cast_nullable_to_non_nullable
                      as DateTime?,
            warrantyExpires: freezed == warrantyExpires
                ? _value.warrantyExpires
                : warrantyExpires // ignore: cast_nullable_to_non_nullable
                      as DateTime?,
            returnStatus: null == returnStatus
                ? _value.returnStatus
                : returnStatus // ignore: cast_nullable_to_non_nullable
                      as String,
            refundMinor: freezed == refundMinor
                ? _value.refundMinor
                : refundMinor // ignore: cast_nullable_to_non_nullable
                      as int?,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$WardrobeItemPurchaseImplCopyWith<$Res>
    implements $WardrobeItemPurchaseCopyWith<$Res> {
  factory _$$WardrobeItemPurchaseImplCopyWith(
    _$WardrobeItemPurchaseImpl value,
    $Res Function(_$WardrobeItemPurchaseImpl) then,
  ) = __$$WardrobeItemPurchaseImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    @JsonKey(fromJson: _nullableDateOnlyFromJson, toJson: _dateOnlyToJson)
    DateTime? purchaseDate,
    int? priceMinor,
    String currency,
    int? discountMinor,
    int? taxMinor,
    int? shippingMinor,
    String? store,
    String? paymentMethod,
    String? orderNumber,
    @JsonKey(fromJson: _nullableDateOnlyFromJson, toJson: _dateOnlyToJson)
    DateTime? returnDeadline,
    @JsonKey(fromJson: _nullableDateOnlyFromJson, toJson: _dateOnlyToJson)
    DateTime? warrantyExpires,
    String returnStatus,
    int? refundMinor,
  });
}

/// @nodoc
class __$$WardrobeItemPurchaseImplCopyWithImpl<$Res>
    extends _$WardrobeItemPurchaseCopyWithImpl<$Res, _$WardrobeItemPurchaseImpl>
    implements _$$WardrobeItemPurchaseImplCopyWith<$Res> {
  __$$WardrobeItemPurchaseImplCopyWithImpl(
    _$WardrobeItemPurchaseImpl _value,
    $Res Function(_$WardrobeItemPurchaseImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of WardrobeItemPurchase
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? purchaseDate = freezed,
    Object? priceMinor = freezed,
    Object? currency = null,
    Object? discountMinor = freezed,
    Object? taxMinor = freezed,
    Object? shippingMinor = freezed,
    Object? store = freezed,
    Object? paymentMethod = freezed,
    Object? orderNumber = freezed,
    Object? returnDeadline = freezed,
    Object? warrantyExpires = freezed,
    Object? returnStatus = null,
    Object? refundMinor = freezed,
  }) {
    return _then(
      _$WardrobeItemPurchaseImpl(
        purchaseDate: freezed == purchaseDate
            ? _value.purchaseDate
            : purchaseDate // ignore: cast_nullable_to_non_nullable
                  as DateTime?,
        priceMinor: freezed == priceMinor
            ? _value.priceMinor
            : priceMinor // ignore: cast_nullable_to_non_nullable
                  as int?,
        currency: null == currency
            ? _value.currency
            : currency // ignore: cast_nullable_to_non_nullable
                  as String,
        discountMinor: freezed == discountMinor
            ? _value.discountMinor
            : discountMinor // ignore: cast_nullable_to_non_nullable
                  as int?,
        taxMinor: freezed == taxMinor
            ? _value.taxMinor
            : taxMinor // ignore: cast_nullable_to_non_nullable
                  as int?,
        shippingMinor: freezed == shippingMinor
            ? _value.shippingMinor
            : shippingMinor // ignore: cast_nullable_to_non_nullable
                  as int?,
        store: freezed == store
            ? _value.store
            : store // ignore: cast_nullable_to_non_nullable
                  as String?,
        paymentMethod: freezed == paymentMethod
            ? _value.paymentMethod
            : paymentMethod // ignore: cast_nullable_to_non_nullable
                  as String?,
        orderNumber: freezed == orderNumber
            ? _value.orderNumber
            : orderNumber // ignore: cast_nullable_to_non_nullable
                  as String?,
        returnDeadline: freezed == returnDeadline
            ? _value.returnDeadline
            : returnDeadline // ignore: cast_nullable_to_non_nullable
                  as DateTime?,
        warrantyExpires: freezed == warrantyExpires
            ? _value.warrantyExpires
            : warrantyExpires // ignore: cast_nullable_to_non_nullable
                  as DateTime?,
        returnStatus: null == returnStatus
            ? _value.returnStatus
            : returnStatus // ignore: cast_nullable_to_non_nullable
                  as String,
        refundMinor: freezed == refundMinor
            ? _value.refundMinor
            : refundMinor // ignore: cast_nullable_to_non_nullable
                  as int?,
      ),
    );
  }
}

/// @nodoc

@JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
class _$WardrobeItemPurchaseImpl implements _WardrobeItemPurchase {
  const _$WardrobeItemPurchaseImpl({
    @JsonKey(fromJson: _nullableDateOnlyFromJson, toJson: _dateOnlyToJson)
    this.purchaseDate,
    this.priceMinor,
    required this.currency,
    this.discountMinor,
    this.taxMinor,
    this.shippingMinor,
    this.store,
    this.paymentMethod,
    this.orderNumber,
    @JsonKey(fromJson: _nullableDateOnlyFromJson, toJson: _dateOnlyToJson)
    this.returnDeadline,
    @JsonKey(fromJson: _nullableDateOnlyFromJson, toJson: _dateOnlyToJson)
    this.warrantyExpires,
    required this.returnStatus,
    this.refundMinor,
  });

  factory _$WardrobeItemPurchaseImpl.fromJson(Map<String, dynamic> json) =>
      _$$WardrobeItemPurchaseImplFromJson(json);

  @override
  @JsonKey(fromJson: _nullableDateOnlyFromJson, toJson: _dateOnlyToJson)
  final DateTime? purchaseDate;
  @override
  final int? priceMinor;
  @override
  final String currency;
  @override
  final int? discountMinor;
  @override
  final int? taxMinor;
  @override
  final int? shippingMinor;
  @override
  final String? store;
  @override
  final String? paymentMethod;
  @override
  final String? orderNumber;
  @override
  @JsonKey(fromJson: _nullableDateOnlyFromJson, toJson: _dateOnlyToJson)
  final DateTime? returnDeadline;
  @override
  @JsonKey(fromJson: _nullableDateOnlyFromJson, toJson: _dateOnlyToJson)
  final DateTime? warrantyExpires;
  @override
  final String returnStatus;
  @override
  final int? refundMinor;

  @override
  String toString() {
    return 'WardrobeItemPurchase(purchaseDate: $purchaseDate, priceMinor: $priceMinor, currency: $currency, discountMinor: $discountMinor, taxMinor: $taxMinor, shippingMinor: $shippingMinor, store: $store, paymentMethod: $paymentMethod, orderNumber: $orderNumber, returnDeadline: $returnDeadline, warrantyExpires: $warrantyExpires, returnStatus: $returnStatus, refundMinor: $refundMinor)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$WardrobeItemPurchaseImpl &&
            (identical(other.purchaseDate, purchaseDate) ||
                other.purchaseDate == purchaseDate) &&
            (identical(other.priceMinor, priceMinor) ||
                other.priceMinor == priceMinor) &&
            (identical(other.currency, currency) ||
                other.currency == currency) &&
            (identical(other.discountMinor, discountMinor) ||
                other.discountMinor == discountMinor) &&
            (identical(other.taxMinor, taxMinor) ||
                other.taxMinor == taxMinor) &&
            (identical(other.shippingMinor, shippingMinor) ||
                other.shippingMinor == shippingMinor) &&
            (identical(other.store, store) || other.store == store) &&
            (identical(other.paymentMethod, paymentMethod) ||
                other.paymentMethod == paymentMethod) &&
            (identical(other.orderNumber, orderNumber) ||
                other.orderNumber == orderNumber) &&
            (identical(other.returnDeadline, returnDeadline) ||
                other.returnDeadline == returnDeadline) &&
            (identical(other.warrantyExpires, warrantyExpires) ||
                other.warrantyExpires == warrantyExpires) &&
            (identical(other.returnStatus, returnStatus) ||
                other.returnStatus == returnStatus) &&
            (identical(other.refundMinor, refundMinor) ||
                other.refundMinor == refundMinor));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    purchaseDate,
    priceMinor,
    currency,
    discountMinor,
    taxMinor,
    shippingMinor,
    store,
    paymentMethod,
    orderNumber,
    returnDeadline,
    warrantyExpires,
    returnStatus,
    refundMinor,
  );

  /// Create a copy of WardrobeItemPurchase
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$WardrobeItemPurchaseImplCopyWith<_$WardrobeItemPurchaseImpl>
  get copyWith =>
      __$$WardrobeItemPurchaseImplCopyWithImpl<_$WardrobeItemPurchaseImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$WardrobeItemPurchaseImplToJson(this);
  }
}

abstract class _WardrobeItemPurchase implements WardrobeItemPurchase {
  const factory _WardrobeItemPurchase({
    @JsonKey(fromJson: _nullableDateOnlyFromJson, toJson: _dateOnlyToJson)
    final DateTime? purchaseDate,
    final int? priceMinor,
    required final String currency,
    final int? discountMinor,
    final int? taxMinor,
    final int? shippingMinor,
    final String? store,
    final String? paymentMethod,
    final String? orderNumber,
    @JsonKey(fromJson: _nullableDateOnlyFromJson, toJson: _dateOnlyToJson)
    final DateTime? returnDeadline,
    @JsonKey(fromJson: _nullableDateOnlyFromJson, toJson: _dateOnlyToJson)
    final DateTime? warrantyExpires,
    required final String returnStatus,
    final int? refundMinor,
  }) = _$WardrobeItemPurchaseImpl;

  factory _WardrobeItemPurchase.fromJson(Map<String, dynamic> json) =
      _$WardrobeItemPurchaseImpl.fromJson;

  @override
  @JsonKey(fromJson: _nullableDateOnlyFromJson, toJson: _dateOnlyToJson)
  DateTime? get purchaseDate;
  @override
  int? get priceMinor;
  @override
  String get currency;
  @override
  int? get discountMinor;
  @override
  int? get taxMinor;
  @override
  int? get shippingMinor;
  @override
  String? get store;
  @override
  String? get paymentMethod;
  @override
  String? get orderNumber;
  @override
  @JsonKey(fromJson: _nullableDateOnlyFromJson, toJson: _dateOnlyToJson)
  DateTime? get returnDeadline;
  @override
  @JsonKey(fromJson: _nullableDateOnlyFromJson, toJson: _dateOnlyToJson)
  DateTime? get warrantyExpires;
  @override
  String get returnStatus;
  @override
  int? get refundMinor;

  /// Create a copy of WardrobeItemPurchase
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$WardrobeItemPurchaseImplCopyWith<_$WardrobeItemPurchaseImpl>
  get copyWith => throw _privateConstructorUsedError;
}

WardrobeItemPurchaseInput _$WardrobeItemPurchaseInputFromJson(
  Map<String, dynamic> json,
) {
  return _WardrobeItemPurchaseInput.fromJson(json);
}

/// @nodoc
mixin _$WardrobeItemPurchaseInput {
  @JsonKey(fromJson: _nullableDateOnlyFromJson, toJson: _dateOnlyToJson)
  DateTime? get purchaseDate => throw _privateConstructorUsedError;
  int? get priceMinor => throw _privateConstructorUsedError;
  String? get currency => throw _privateConstructorUsedError;
  int? get discountMinor => throw _privateConstructorUsedError;
  int? get taxMinor => throw _privateConstructorUsedError;
  int? get shippingMinor => throw _privateConstructorUsedError;
  String? get store => throw _privateConstructorUsedError;
  String? get paymentMethod => throw _privateConstructorUsedError;
  String? get orderNumber => throw _privateConstructorUsedError;
  @JsonKey(fromJson: _nullableDateOnlyFromJson, toJson: _dateOnlyToJson)
  DateTime? get returnDeadline => throw _privateConstructorUsedError;
  @JsonKey(fromJson: _nullableDateOnlyFromJson, toJson: _dateOnlyToJson)
  DateTime? get warrantyExpires => throw _privateConstructorUsedError;
  String? get returnStatus => throw _privateConstructorUsedError;
  int? get refundMinor => throw _privateConstructorUsedError;

  /// Serializes this WardrobeItemPurchaseInput to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of WardrobeItemPurchaseInput
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $WardrobeItemPurchaseInputCopyWith<WardrobeItemPurchaseInput> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $WardrobeItemPurchaseInputCopyWith<$Res> {
  factory $WardrobeItemPurchaseInputCopyWith(
    WardrobeItemPurchaseInput value,
    $Res Function(WardrobeItemPurchaseInput) then,
  ) = _$WardrobeItemPurchaseInputCopyWithImpl<$Res, WardrobeItemPurchaseInput>;
  @useResult
  $Res call({
    @JsonKey(fromJson: _nullableDateOnlyFromJson, toJson: _dateOnlyToJson)
    DateTime? purchaseDate,
    int? priceMinor,
    String? currency,
    int? discountMinor,
    int? taxMinor,
    int? shippingMinor,
    String? store,
    String? paymentMethod,
    String? orderNumber,
    @JsonKey(fromJson: _nullableDateOnlyFromJson, toJson: _dateOnlyToJson)
    DateTime? returnDeadline,
    @JsonKey(fromJson: _nullableDateOnlyFromJson, toJson: _dateOnlyToJson)
    DateTime? warrantyExpires,
    String? returnStatus,
    int? refundMinor,
  });
}

/// @nodoc
class _$WardrobeItemPurchaseInputCopyWithImpl<
  $Res,
  $Val extends WardrobeItemPurchaseInput
>
    implements $WardrobeItemPurchaseInputCopyWith<$Res> {
  _$WardrobeItemPurchaseInputCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of WardrobeItemPurchaseInput
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? purchaseDate = freezed,
    Object? priceMinor = freezed,
    Object? currency = freezed,
    Object? discountMinor = freezed,
    Object? taxMinor = freezed,
    Object? shippingMinor = freezed,
    Object? store = freezed,
    Object? paymentMethod = freezed,
    Object? orderNumber = freezed,
    Object? returnDeadline = freezed,
    Object? warrantyExpires = freezed,
    Object? returnStatus = freezed,
    Object? refundMinor = freezed,
  }) {
    return _then(
      _value.copyWith(
            purchaseDate: freezed == purchaseDate
                ? _value.purchaseDate
                : purchaseDate // ignore: cast_nullable_to_non_nullable
                      as DateTime?,
            priceMinor: freezed == priceMinor
                ? _value.priceMinor
                : priceMinor // ignore: cast_nullable_to_non_nullable
                      as int?,
            currency: freezed == currency
                ? _value.currency
                : currency // ignore: cast_nullable_to_non_nullable
                      as String?,
            discountMinor: freezed == discountMinor
                ? _value.discountMinor
                : discountMinor // ignore: cast_nullable_to_non_nullable
                      as int?,
            taxMinor: freezed == taxMinor
                ? _value.taxMinor
                : taxMinor // ignore: cast_nullable_to_non_nullable
                      as int?,
            shippingMinor: freezed == shippingMinor
                ? _value.shippingMinor
                : shippingMinor // ignore: cast_nullable_to_non_nullable
                      as int?,
            store: freezed == store
                ? _value.store
                : store // ignore: cast_nullable_to_non_nullable
                      as String?,
            paymentMethod: freezed == paymentMethod
                ? _value.paymentMethod
                : paymentMethod // ignore: cast_nullable_to_non_nullable
                      as String?,
            orderNumber: freezed == orderNumber
                ? _value.orderNumber
                : orderNumber // ignore: cast_nullable_to_non_nullable
                      as String?,
            returnDeadline: freezed == returnDeadline
                ? _value.returnDeadline
                : returnDeadline // ignore: cast_nullable_to_non_nullable
                      as DateTime?,
            warrantyExpires: freezed == warrantyExpires
                ? _value.warrantyExpires
                : warrantyExpires // ignore: cast_nullable_to_non_nullable
                      as DateTime?,
            returnStatus: freezed == returnStatus
                ? _value.returnStatus
                : returnStatus // ignore: cast_nullable_to_non_nullable
                      as String?,
            refundMinor: freezed == refundMinor
                ? _value.refundMinor
                : refundMinor // ignore: cast_nullable_to_non_nullable
                      as int?,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$WardrobeItemPurchaseInputImplCopyWith<$Res>
    implements $WardrobeItemPurchaseInputCopyWith<$Res> {
  factory _$$WardrobeItemPurchaseInputImplCopyWith(
    _$WardrobeItemPurchaseInputImpl value,
    $Res Function(_$WardrobeItemPurchaseInputImpl) then,
  ) = __$$WardrobeItemPurchaseInputImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    @JsonKey(fromJson: _nullableDateOnlyFromJson, toJson: _dateOnlyToJson)
    DateTime? purchaseDate,
    int? priceMinor,
    String? currency,
    int? discountMinor,
    int? taxMinor,
    int? shippingMinor,
    String? store,
    String? paymentMethod,
    String? orderNumber,
    @JsonKey(fromJson: _nullableDateOnlyFromJson, toJson: _dateOnlyToJson)
    DateTime? returnDeadline,
    @JsonKey(fromJson: _nullableDateOnlyFromJson, toJson: _dateOnlyToJson)
    DateTime? warrantyExpires,
    String? returnStatus,
    int? refundMinor,
  });
}

/// @nodoc
class __$$WardrobeItemPurchaseInputImplCopyWithImpl<$Res>
    extends
        _$WardrobeItemPurchaseInputCopyWithImpl<
          $Res,
          _$WardrobeItemPurchaseInputImpl
        >
    implements _$$WardrobeItemPurchaseInputImplCopyWith<$Res> {
  __$$WardrobeItemPurchaseInputImplCopyWithImpl(
    _$WardrobeItemPurchaseInputImpl _value,
    $Res Function(_$WardrobeItemPurchaseInputImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of WardrobeItemPurchaseInput
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? purchaseDate = freezed,
    Object? priceMinor = freezed,
    Object? currency = freezed,
    Object? discountMinor = freezed,
    Object? taxMinor = freezed,
    Object? shippingMinor = freezed,
    Object? store = freezed,
    Object? paymentMethod = freezed,
    Object? orderNumber = freezed,
    Object? returnDeadline = freezed,
    Object? warrantyExpires = freezed,
    Object? returnStatus = freezed,
    Object? refundMinor = freezed,
  }) {
    return _then(
      _$WardrobeItemPurchaseInputImpl(
        purchaseDate: freezed == purchaseDate
            ? _value.purchaseDate
            : purchaseDate // ignore: cast_nullable_to_non_nullable
                  as DateTime?,
        priceMinor: freezed == priceMinor
            ? _value.priceMinor
            : priceMinor // ignore: cast_nullable_to_non_nullable
                  as int?,
        currency: freezed == currency
            ? _value.currency
            : currency // ignore: cast_nullable_to_non_nullable
                  as String?,
        discountMinor: freezed == discountMinor
            ? _value.discountMinor
            : discountMinor // ignore: cast_nullable_to_non_nullable
                  as int?,
        taxMinor: freezed == taxMinor
            ? _value.taxMinor
            : taxMinor // ignore: cast_nullable_to_non_nullable
                  as int?,
        shippingMinor: freezed == shippingMinor
            ? _value.shippingMinor
            : shippingMinor // ignore: cast_nullable_to_non_nullable
                  as int?,
        store: freezed == store
            ? _value.store
            : store // ignore: cast_nullable_to_non_nullable
                  as String?,
        paymentMethod: freezed == paymentMethod
            ? _value.paymentMethod
            : paymentMethod // ignore: cast_nullable_to_non_nullable
                  as String?,
        orderNumber: freezed == orderNumber
            ? _value.orderNumber
            : orderNumber // ignore: cast_nullable_to_non_nullable
                  as String?,
        returnDeadline: freezed == returnDeadline
            ? _value.returnDeadline
            : returnDeadline // ignore: cast_nullable_to_non_nullable
                  as DateTime?,
        warrantyExpires: freezed == warrantyExpires
            ? _value.warrantyExpires
            : warrantyExpires // ignore: cast_nullable_to_non_nullable
                  as DateTime?,
        returnStatus: freezed == returnStatus
            ? _value.returnStatus
            : returnStatus // ignore: cast_nullable_to_non_nullable
                  as String?,
        refundMinor: freezed == refundMinor
            ? _value.refundMinor
            : refundMinor // ignore: cast_nullable_to_non_nullable
                  as int?,
      ),
    );
  }
}

/// @nodoc

@JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
class _$WardrobeItemPurchaseInputImpl implements _WardrobeItemPurchaseInput {
  const _$WardrobeItemPurchaseInputImpl({
    @JsonKey(fromJson: _nullableDateOnlyFromJson, toJson: _dateOnlyToJson)
    this.purchaseDate,
    this.priceMinor,
    this.currency,
    this.discountMinor,
    this.taxMinor,
    this.shippingMinor,
    this.store,
    this.paymentMethod,
    this.orderNumber,
    @JsonKey(fromJson: _nullableDateOnlyFromJson, toJson: _dateOnlyToJson)
    this.returnDeadline,
    @JsonKey(fromJson: _nullableDateOnlyFromJson, toJson: _dateOnlyToJson)
    this.warrantyExpires,
    this.returnStatus,
    this.refundMinor,
  });

  factory _$WardrobeItemPurchaseInputImpl.fromJson(Map<String, dynamic> json) =>
      _$$WardrobeItemPurchaseInputImplFromJson(json);

  @override
  @JsonKey(fromJson: _nullableDateOnlyFromJson, toJson: _dateOnlyToJson)
  final DateTime? purchaseDate;
  @override
  final int? priceMinor;
  @override
  final String? currency;
  @override
  final int? discountMinor;
  @override
  final int? taxMinor;
  @override
  final int? shippingMinor;
  @override
  final String? store;
  @override
  final String? paymentMethod;
  @override
  final String? orderNumber;
  @override
  @JsonKey(fromJson: _nullableDateOnlyFromJson, toJson: _dateOnlyToJson)
  final DateTime? returnDeadline;
  @override
  @JsonKey(fromJson: _nullableDateOnlyFromJson, toJson: _dateOnlyToJson)
  final DateTime? warrantyExpires;
  @override
  final String? returnStatus;
  @override
  final int? refundMinor;

  @override
  String toString() {
    return 'WardrobeItemPurchaseInput(purchaseDate: $purchaseDate, priceMinor: $priceMinor, currency: $currency, discountMinor: $discountMinor, taxMinor: $taxMinor, shippingMinor: $shippingMinor, store: $store, paymentMethod: $paymentMethod, orderNumber: $orderNumber, returnDeadline: $returnDeadline, warrantyExpires: $warrantyExpires, returnStatus: $returnStatus, refundMinor: $refundMinor)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$WardrobeItemPurchaseInputImpl &&
            (identical(other.purchaseDate, purchaseDate) ||
                other.purchaseDate == purchaseDate) &&
            (identical(other.priceMinor, priceMinor) ||
                other.priceMinor == priceMinor) &&
            (identical(other.currency, currency) ||
                other.currency == currency) &&
            (identical(other.discountMinor, discountMinor) ||
                other.discountMinor == discountMinor) &&
            (identical(other.taxMinor, taxMinor) ||
                other.taxMinor == taxMinor) &&
            (identical(other.shippingMinor, shippingMinor) ||
                other.shippingMinor == shippingMinor) &&
            (identical(other.store, store) || other.store == store) &&
            (identical(other.paymentMethod, paymentMethod) ||
                other.paymentMethod == paymentMethod) &&
            (identical(other.orderNumber, orderNumber) ||
                other.orderNumber == orderNumber) &&
            (identical(other.returnDeadline, returnDeadline) ||
                other.returnDeadline == returnDeadline) &&
            (identical(other.warrantyExpires, warrantyExpires) ||
                other.warrantyExpires == warrantyExpires) &&
            (identical(other.returnStatus, returnStatus) ||
                other.returnStatus == returnStatus) &&
            (identical(other.refundMinor, refundMinor) ||
                other.refundMinor == refundMinor));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    purchaseDate,
    priceMinor,
    currency,
    discountMinor,
    taxMinor,
    shippingMinor,
    store,
    paymentMethod,
    orderNumber,
    returnDeadline,
    warrantyExpires,
    returnStatus,
    refundMinor,
  );

  /// Create a copy of WardrobeItemPurchaseInput
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$WardrobeItemPurchaseInputImplCopyWith<_$WardrobeItemPurchaseInputImpl>
  get copyWith =>
      __$$WardrobeItemPurchaseInputImplCopyWithImpl<
        _$WardrobeItemPurchaseInputImpl
      >(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$WardrobeItemPurchaseInputImplToJson(this);
  }
}

abstract class _WardrobeItemPurchaseInput implements WardrobeItemPurchaseInput {
  const factory _WardrobeItemPurchaseInput({
    @JsonKey(fromJson: _nullableDateOnlyFromJson, toJson: _dateOnlyToJson)
    final DateTime? purchaseDate,
    final int? priceMinor,
    final String? currency,
    final int? discountMinor,
    final int? taxMinor,
    final int? shippingMinor,
    final String? store,
    final String? paymentMethod,
    final String? orderNumber,
    @JsonKey(fromJson: _nullableDateOnlyFromJson, toJson: _dateOnlyToJson)
    final DateTime? returnDeadline,
    @JsonKey(fromJson: _nullableDateOnlyFromJson, toJson: _dateOnlyToJson)
    final DateTime? warrantyExpires,
    final String? returnStatus,
    final int? refundMinor,
  }) = _$WardrobeItemPurchaseInputImpl;

  factory _WardrobeItemPurchaseInput.fromJson(Map<String, dynamic> json) =
      _$WardrobeItemPurchaseInputImpl.fromJson;

  @override
  @JsonKey(fromJson: _nullableDateOnlyFromJson, toJson: _dateOnlyToJson)
  DateTime? get purchaseDate;
  @override
  int? get priceMinor;
  @override
  String? get currency;
  @override
  int? get discountMinor;
  @override
  int? get taxMinor;
  @override
  int? get shippingMinor;
  @override
  String? get store;
  @override
  String? get paymentMethod;
  @override
  String? get orderNumber;
  @override
  @JsonKey(fromJson: _nullableDateOnlyFromJson, toJson: _dateOnlyToJson)
  DateTime? get returnDeadline;
  @override
  @JsonKey(fromJson: _nullableDateOnlyFromJson, toJson: _dateOnlyToJson)
  DateTime? get warrantyExpires;
  @override
  String? get returnStatus;
  @override
  int? get refundMinor;

  /// Create a copy of WardrobeItemPurchaseInput
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$WardrobeItemPurchaseInputImplCopyWith<_$WardrobeItemPurchaseInputImpl>
  get copyWith => throw _privateConstructorUsedError;
}

WardrobeItem _$WardrobeItemFromJson(Map<String, dynamic> json) {
  return _WardrobeItem.fromJson(json);
}

/// @nodoc
mixin _$WardrobeItem {
  String get id => throw _privateConstructorUsedError;
  String get groupId => throw _privateConstructorUsedError;
  String get name => throw _privateConstructorUsedError;
  String? get description => throw _privateConstructorUsedError;

  /// Read-only host item manufacturer (written by import apply, WR57).
  String? get brand => throw _privateConstructorUsedError;
  WardrobeItemAttributes get attributes => throw _privateConstructorUsedError;
  Map<String, dynamic> get longTail => throw _privateConstructorUsedError;
  WardrobeItemPurchase? get purchase => throw _privateConstructorUsedError;
  @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: _nullableDateTimeToJson)
  DateTime? get createdAt => throw _privateConstructorUsedError;
  @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: _nullableDateTimeToJson)
  DateTime? get updatedAt => throw _privateConstructorUsedError;

  /// Row version for optimistic concurrency (`If-Match`). Null from a
  /// backend that predates versions.
  int? get version => throw _privateConstructorUsedError;

  /// Serializes this WardrobeItem to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of WardrobeItem
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $WardrobeItemCopyWith<WardrobeItem> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $WardrobeItemCopyWith<$Res> {
  factory $WardrobeItemCopyWith(
    WardrobeItem value,
    $Res Function(WardrobeItem) then,
  ) = _$WardrobeItemCopyWithImpl<$Res, WardrobeItem>;
  @useResult
  $Res call({
    String id,
    String groupId,
    String name,
    String? description,
    String? brand,
    WardrobeItemAttributes attributes,
    Map<String, dynamic> longTail,
    WardrobeItemPurchase? purchase,
    @JsonKey(
      fromJson: _nullableDateTimeFromJson,
      toJson: _nullableDateTimeToJson,
    )
    DateTime? createdAt,
    @JsonKey(
      fromJson: _nullableDateTimeFromJson,
      toJson: _nullableDateTimeToJson,
    )
    DateTime? updatedAt,
    int? version,
  });

  $WardrobeItemAttributesCopyWith<$Res> get attributes;
  $WardrobeItemPurchaseCopyWith<$Res>? get purchase;
}

/// @nodoc
class _$WardrobeItemCopyWithImpl<$Res, $Val extends WardrobeItem>
    implements $WardrobeItemCopyWith<$Res> {
  _$WardrobeItemCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of WardrobeItem
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? groupId = null,
    Object? name = null,
    Object? description = freezed,
    Object? brand = freezed,
    Object? attributes = null,
    Object? longTail = null,
    Object? purchase = freezed,
    Object? createdAt = freezed,
    Object? updatedAt = freezed,
    Object? version = freezed,
  }) {
    return _then(
      _value.copyWith(
            id: null == id
                ? _value.id
                : id // ignore: cast_nullable_to_non_nullable
                      as String,
            groupId: null == groupId
                ? _value.groupId
                : groupId // ignore: cast_nullable_to_non_nullable
                      as String,
            name: null == name
                ? _value.name
                : name // ignore: cast_nullable_to_non_nullable
                      as String,
            description: freezed == description
                ? _value.description
                : description // ignore: cast_nullable_to_non_nullable
                      as String?,
            brand: freezed == brand
                ? _value.brand
                : brand // ignore: cast_nullable_to_non_nullable
                      as String?,
            attributes: null == attributes
                ? _value.attributes
                : attributes // ignore: cast_nullable_to_non_nullable
                      as WardrobeItemAttributes,
            longTail: null == longTail
                ? _value.longTail
                : longTail // ignore: cast_nullable_to_non_nullable
                      as Map<String, dynamic>,
            purchase: freezed == purchase
                ? _value.purchase
                : purchase // ignore: cast_nullable_to_non_nullable
                      as WardrobeItemPurchase?,
            createdAt: freezed == createdAt
                ? _value.createdAt
                : createdAt // ignore: cast_nullable_to_non_nullable
                      as DateTime?,
            updatedAt: freezed == updatedAt
                ? _value.updatedAt
                : updatedAt // ignore: cast_nullable_to_non_nullable
                      as DateTime?,
            version: freezed == version
                ? _value.version
                : version // ignore: cast_nullable_to_non_nullable
                      as int?,
          )
          as $Val,
    );
  }

  /// Create a copy of WardrobeItem
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $WardrobeItemAttributesCopyWith<$Res> get attributes {
    return $WardrobeItemAttributesCopyWith<$Res>(_value.attributes, (value) {
      return _then(_value.copyWith(attributes: value) as $Val);
    });
  }

  /// Create a copy of WardrobeItem
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $WardrobeItemPurchaseCopyWith<$Res>? get purchase {
    if (_value.purchase == null) {
      return null;
    }

    return $WardrobeItemPurchaseCopyWith<$Res>(_value.purchase!, (value) {
      return _then(_value.copyWith(purchase: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$WardrobeItemImplCopyWith<$Res>
    implements $WardrobeItemCopyWith<$Res> {
  factory _$$WardrobeItemImplCopyWith(
    _$WardrobeItemImpl value,
    $Res Function(_$WardrobeItemImpl) then,
  ) = __$$WardrobeItemImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    String id,
    String groupId,
    String name,
    String? description,
    String? brand,
    WardrobeItemAttributes attributes,
    Map<String, dynamic> longTail,
    WardrobeItemPurchase? purchase,
    @JsonKey(
      fromJson: _nullableDateTimeFromJson,
      toJson: _nullableDateTimeToJson,
    )
    DateTime? createdAt,
    @JsonKey(
      fromJson: _nullableDateTimeFromJson,
      toJson: _nullableDateTimeToJson,
    )
    DateTime? updatedAt,
    int? version,
  });

  @override
  $WardrobeItemAttributesCopyWith<$Res> get attributes;
  @override
  $WardrobeItemPurchaseCopyWith<$Res>? get purchase;
}

/// @nodoc
class __$$WardrobeItemImplCopyWithImpl<$Res>
    extends _$WardrobeItemCopyWithImpl<$Res, _$WardrobeItemImpl>
    implements _$$WardrobeItemImplCopyWith<$Res> {
  __$$WardrobeItemImplCopyWithImpl(
    _$WardrobeItemImpl _value,
    $Res Function(_$WardrobeItemImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of WardrobeItem
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? groupId = null,
    Object? name = null,
    Object? description = freezed,
    Object? brand = freezed,
    Object? attributes = null,
    Object? longTail = null,
    Object? purchase = freezed,
    Object? createdAt = freezed,
    Object? updatedAt = freezed,
    Object? version = freezed,
  }) {
    return _then(
      _$WardrobeItemImpl(
        id: null == id
            ? _value.id
            : id // ignore: cast_nullable_to_non_nullable
                  as String,
        groupId: null == groupId
            ? _value.groupId
            : groupId // ignore: cast_nullable_to_non_nullable
                  as String,
        name: null == name
            ? _value.name
            : name // ignore: cast_nullable_to_non_nullable
                  as String,
        description: freezed == description
            ? _value.description
            : description // ignore: cast_nullable_to_non_nullable
                  as String?,
        brand: freezed == brand
            ? _value.brand
            : brand // ignore: cast_nullable_to_non_nullable
                  as String?,
        attributes: null == attributes
            ? _value.attributes
            : attributes // ignore: cast_nullable_to_non_nullable
                  as WardrobeItemAttributes,
        longTail: null == longTail
            ? _value._longTail
            : longTail // ignore: cast_nullable_to_non_nullable
                  as Map<String, dynamic>,
        purchase: freezed == purchase
            ? _value.purchase
            : purchase // ignore: cast_nullable_to_non_nullable
                  as WardrobeItemPurchase?,
        createdAt: freezed == createdAt
            ? _value.createdAt
            : createdAt // ignore: cast_nullable_to_non_nullable
                  as DateTime?,
        updatedAt: freezed == updatedAt
            ? _value.updatedAt
            : updatedAt // ignore: cast_nullable_to_non_nullable
                  as DateTime?,
        version: freezed == version
            ? _value.version
            : version // ignore: cast_nullable_to_non_nullable
                  as int?,
      ),
    );
  }
}

/// @nodoc

@JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
class _$WardrobeItemImpl implements _WardrobeItem {
  const _$WardrobeItemImpl({
    required this.id,
    required this.groupId,
    required this.name,
    this.description,
    this.brand,
    required this.attributes,
    final Map<String, dynamic> longTail = const <String, dynamic>{},
    this.purchase,
    @JsonKey(
      fromJson: _nullableDateTimeFromJson,
      toJson: _nullableDateTimeToJson,
    )
    this.createdAt,
    @JsonKey(
      fromJson: _nullableDateTimeFromJson,
      toJson: _nullableDateTimeToJson,
    )
    this.updatedAt,
    this.version,
  }) : _longTail = longTail;

  factory _$WardrobeItemImpl.fromJson(Map<String, dynamic> json) =>
      _$$WardrobeItemImplFromJson(json);

  @override
  final String id;
  @override
  final String groupId;
  @override
  final String name;
  @override
  final String? description;

  /// Read-only host item manufacturer (written by import apply, WR57).
  @override
  final String? brand;
  @override
  final WardrobeItemAttributes attributes;
  final Map<String, dynamic> _longTail;
  @override
  @JsonKey()
  Map<String, dynamic> get longTail {
    if (_longTail is EqualUnmodifiableMapView) return _longTail;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableMapView(_longTail);
  }

  @override
  final WardrobeItemPurchase? purchase;
  @override
  @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: _nullableDateTimeToJson)
  final DateTime? createdAt;
  @override
  @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: _nullableDateTimeToJson)
  final DateTime? updatedAt;

  /// Row version for optimistic concurrency (`If-Match`). Null from a
  /// backend that predates versions.
  @override
  final int? version;

  @override
  String toString() {
    return 'WardrobeItem(id: $id, groupId: $groupId, name: $name, description: $description, brand: $brand, attributes: $attributes, longTail: $longTail, purchase: $purchase, createdAt: $createdAt, updatedAt: $updatedAt, version: $version)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$WardrobeItemImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.groupId, groupId) || other.groupId == groupId) &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.description, description) ||
                other.description == description) &&
            (identical(other.brand, brand) || other.brand == brand) &&
            (identical(other.attributes, attributes) ||
                other.attributes == attributes) &&
            const DeepCollectionEquality().equals(other._longTail, _longTail) &&
            (identical(other.purchase, purchase) ||
                other.purchase == purchase) &&
            (identical(other.createdAt, createdAt) ||
                other.createdAt == createdAt) &&
            (identical(other.updatedAt, updatedAt) ||
                other.updatedAt == updatedAt) &&
            (identical(other.version, version) || other.version == version));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    id,
    groupId,
    name,
    description,
    brand,
    attributes,
    const DeepCollectionEquality().hash(_longTail),
    purchase,
    createdAt,
    updatedAt,
    version,
  );

  /// Create a copy of WardrobeItem
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$WardrobeItemImplCopyWith<_$WardrobeItemImpl> get copyWith =>
      __$$WardrobeItemImplCopyWithImpl<_$WardrobeItemImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$WardrobeItemImplToJson(this);
  }
}

abstract class _WardrobeItem implements WardrobeItem {
  const factory _WardrobeItem({
    required final String id,
    required final String groupId,
    required final String name,
    final String? description,
    final String? brand,
    required final WardrobeItemAttributes attributes,
    final Map<String, dynamic> longTail,
    final WardrobeItemPurchase? purchase,
    @JsonKey(
      fromJson: _nullableDateTimeFromJson,
      toJson: _nullableDateTimeToJson,
    )
    final DateTime? createdAt,
    @JsonKey(
      fromJson: _nullableDateTimeFromJson,
      toJson: _nullableDateTimeToJson,
    )
    final DateTime? updatedAt,
    final int? version,
  }) = _$WardrobeItemImpl;

  factory _WardrobeItem.fromJson(Map<String, dynamic> json) =
      _$WardrobeItemImpl.fromJson;

  @override
  String get id;
  @override
  String get groupId;
  @override
  String get name;
  @override
  String? get description;

  /// Read-only host item manufacturer (written by import apply, WR57).
  @override
  String? get brand;
  @override
  WardrobeItemAttributes get attributes;
  @override
  Map<String, dynamic> get longTail;
  @override
  WardrobeItemPurchase? get purchase;
  @override
  @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: _nullableDateTimeToJson)
  DateTime? get createdAt;
  @override
  @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: _nullableDateTimeToJson)
  DateTime? get updatedAt;

  /// Row version for optimistic concurrency (`If-Match`). Null from a
  /// backend that predates versions.
  @override
  int? get version;

  /// Create a copy of WardrobeItem
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$WardrobeItemImplCopyWith<_$WardrobeItemImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

WardrobeItemWriteRequest _$WardrobeItemWriteRequestFromJson(
  Map<String, dynamic> json,
) {
  return _WardrobeItemWriteRequest.fromJson(json);
}

/// @nodoc
mixin _$WardrobeItemWriteRequest {
  String get name => throw _privateConstructorUsedError;
  String? get description => throw _privateConstructorUsedError;
  String get wardrobeType => throw _privateConstructorUsedError;
  WardrobeItemAttributesInput? get attributes =>
      throw _privateConstructorUsedError;
  Map<String, dynamic>? get longTail => throw _privateConstructorUsedError;

  /// PUT: a sent `purchase` fully replaces the stored one (null amounts and
  /// dates clear them); omitted leaves it unchanged.
  WardrobeItemPurchaseInput? get purchase => throw _privateConstructorUsedError;

  /// PUT only: `true` deletes the purchase record (WR15).
  @JsonKey(includeIfNull: false)
  bool? get clearPurchase => throw _privateConstructorUsedError;

  /// Serializes this WardrobeItemWriteRequest to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of WardrobeItemWriteRequest
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $WardrobeItemWriteRequestCopyWith<WardrobeItemWriteRequest> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $WardrobeItemWriteRequestCopyWith<$Res> {
  factory $WardrobeItemWriteRequestCopyWith(
    WardrobeItemWriteRequest value,
    $Res Function(WardrobeItemWriteRequest) then,
  ) = _$WardrobeItemWriteRequestCopyWithImpl<$Res, WardrobeItemWriteRequest>;
  @useResult
  $Res call({
    String name,
    String? description,
    String wardrobeType,
    WardrobeItemAttributesInput? attributes,
    Map<String, dynamic>? longTail,
    WardrobeItemPurchaseInput? purchase,
    @JsonKey(includeIfNull: false) bool? clearPurchase,
  });

  $WardrobeItemAttributesInputCopyWith<$Res>? get attributes;
  $WardrobeItemPurchaseInputCopyWith<$Res>? get purchase;
}

/// @nodoc
class _$WardrobeItemWriteRequestCopyWithImpl<
  $Res,
  $Val extends WardrobeItemWriteRequest
>
    implements $WardrobeItemWriteRequestCopyWith<$Res> {
  _$WardrobeItemWriteRequestCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of WardrobeItemWriteRequest
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? name = null,
    Object? description = freezed,
    Object? wardrobeType = null,
    Object? attributes = freezed,
    Object? longTail = freezed,
    Object? purchase = freezed,
    Object? clearPurchase = freezed,
  }) {
    return _then(
      _value.copyWith(
            name: null == name
                ? _value.name
                : name // ignore: cast_nullable_to_non_nullable
                      as String,
            description: freezed == description
                ? _value.description
                : description // ignore: cast_nullable_to_non_nullable
                      as String?,
            wardrobeType: null == wardrobeType
                ? _value.wardrobeType
                : wardrobeType // ignore: cast_nullable_to_non_nullable
                      as String,
            attributes: freezed == attributes
                ? _value.attributes
                : attributes // ignore: cast_nullable_to_non_nullable
                      as WardrobeItemAttributesInput?,
            longTail: freezed == longTail
                ? _value.longTail
                : longTail // ignore: cast_nullable_to_non_nullable
                      as Map<String, dynamic>?,
            purchase: freezed == purchase
                ? _value.purchase
                : purchase // ignore: cast_nullable_to_non_nullable
                      as WardrobeItemPurchaseInput?,
            clearPurchase: freezed == clearPurchase
                ? _value.clearPurchase
                : clearPurchase // ignore: cast_nullable_to_non_nullable
                      as bool?,
          )
          as $Val,
    );
  }

  /// Create a copy of WardrobeItemWriteRequest
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $WardrobeItemAttributesInputCopyWith<$Res>? get attributes {
    if (_value.attributes == null) {
      return null;
    }

    return $WardrobeItemAttributesInputCopyWith<$Res>(_value.attributes!, (
      value,
    ) {
      return _then(_value.copyWith(attributes: value) as $Val);
    });
  }

  /// Create a copy of WardrobeItemWriteRequest
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $WardrobeItemPurchaseInputCopyWith<$Res>? get purchase {
    if (_value.purchase == null) {
      return null;
    }

    return $WardrobeItemPurchaseInputCopyWith<$Res>(_value.purchase!, (value) {
      return _then(_value.copyWith(purchase: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$WardrobeItemWriteRequestImplCopyWith<$Res>
    implements $WardrobeItemWriteRequestCopyWith<$Res> {
  factory _$$WardrobeItemWriteRequestImplCopyWith(
    _$WardrobeItemWriteRequestImpl value,
    $Res Function(_$WardrobeItemWriteRequestImpl) then,
  ) = __$$WardrobeItemWriteRequestImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    String name,
    String? description,
    String wardrobeType,
    WardrobeItemAttributesInput? attributes,
    Map<String, dynamic>? longTail,
    WardrobeItemPurchaseInput? purchase,
    @JsonKey(includeIfNull: false) bool? clearPurchase,
  });

  @override
  $WardrobeItemAttributesInputCopyWith<$Res>? get attributes;
  @override
  $WardrobeItemPurchaseInputCopyWith<$Res>? get purchase;
}

/// @nodoc
class __$$WardrobeItemWriteRequestImplCopyWithImpl<$Res>
    extends
        _$WardrobeItemWriteRequestCopyWithImpl<
          $Res,
          _$WardrobeItemWriteRequestImpl
        >
    implements _$$WardrobeItemWriteRequestImplCopyWith<$Res> {
  __$$WardrobeItemWriteRequestImplCopyWithImpl(
    _$WardrobeItemWriteRequestImpl _value,
    $Res Function(_$WardrobeItemWriteRequestImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of WardrobeItemWriteRequest
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? name = null,
    Object? description = freezed,
    Object? wardrobeType = null,
    Object? attributes = freezed,
    Object? longTail = freezed,
    Object? purchase = freezed,
    Object? clearPurchase = freezed,
  }) {
    return _then(
      _$WardrobeItemWriteRequestImpl(
        name: null == name
            ? _value.name
            : name // ignore: cast_nullable_to_non_nullable
                  as String,
        description: freezed == description
            ? _value.description
            : description // ignore: cast_nullable_to_non_nullable
                  as String?,
        wardrobeType: null == wardrobeType
            ? _value.wardrobeType
            : wardrobeType // ignore: cast_nullable_to_non_nullable
                  as String,
        attributes: freezed == attributes
            ? _value.attributes
            : attributes // ignore: cast_nullable_to_non_nullable
                  as WardrobeItemAttributesInput?,
        longTail: freezed == longTail
            ? _value._longTail
            : longTail // ignore: cast_nullable_to_non_nullable
                  as Map<String, dynamic>?,
        purchase: freezed == purchase
            ? _value.purchase
            : purchase // ignore: cast_nullable_to_non_nullable
                  as WardrobeItemPurchaseInput?,
        clearPurchase: freezed == clearPurchase
            ? _value.clearPurchase
            : clearPurchase // ignore: cast_nullable_to_non_nullable
                  as bool?,
      ),
    );
  }
}

/// @nodoc

@JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
class _$WardrobeItemWriteRequestImpl implements _WardrobeItemWriteRequest {
  const _$WardrobeItemWriteRequestImpl({
    required this.name,
    this.description,
    required this.wardrobeType,
    this.attributes,
    final Map<String, dynamic>? longTail,
    this.purchase,
    @JsonKey(includeIfNull: false) this.clearPurchase,
  }) : _longTail = longTail;

  factory _$WardrobeItemWriteRequestImpl.fromJson(Map<String, dynamic> json) =>
      _$$WardrobeItemWriteRequestImplFromJson(json);

  @override
  final String name;
  @override
  final String? description;
  @override
  final String wardrobeType;
  @override
  final WardrobeItemAttributesInput? attributes;
  final Map<String, dynamic>? _longTail;
  @override
  Map<String, dynamic>? get longTail {
    final value = _longTail;
    if (value == null) return null;
    if (_longTail is EqualUnmodifiableMapView) return _longTail;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableMapView(value);
  }

  /// PUT: a sent `purchase` fully replaces the stored one (null amounts and
  /// dates clear them); omitted leaves it unchanged.
  @override
  final WardrobeItemPurchaseInput? purchase;

  /// PUT only: `true` deletes the purchase record (WR15).
  @override
  @JsonKey(includeIfNull: false)
  final bool? clearPurchase;

  @override
  String toString() {
    return 'WardrobeItemWriteRequest(name: $name, description: $description, wardrobeType: $wardrobeType, attributes: $attributes, longTail: $longTail, purchase: $purchase, clearPurchase: $clearPurchase)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$WardrobeItemWriteRequestImpl &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.description, description) ||
                other.description == description) &&
            (identical(other.wardrobeType, wardrobeType) ||
                other.wardrobeType == wardrobeType) &&
            (identical(other.attributes, attributes) ||
                other.attributes == attributes) &&
            const DeepCollectionEquality().equals(other._longTail, _longTail) &&
            (identical(other.purchase, purchase) ||
                other.purchase == purchase) &&
            (identical(other.clearPurchase, clearPurchase) ||
                other.clearPurchase == clearPurchase));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    name,
    description,
    wardrobeType,
    attributes,
    const DeepCollectionEquality().hash(_longTail),
    purchase,
    clearPurchase,
  );

  /// Create a copy of WardrobeItemWriteRequest
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$WardrobeItemWriteRequestImplCopyWith<_$WardrobeItemWriteRequestImpl>
  get copyWith =>
      __$$WardrobeItemWriteRequestImplCopyWithImpl<
        _$WardrobeItemWriteRequestImpl
      >(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$WardrobeItemWriteRequestImplToJson(this);
  }
}

abstract class _WardrobeItemWriteRequest implements WardrobeItemWriteRequest {
  const factory _WardrobeItemWriteRequest({
    required final String name,
    final String? description,
    required final String wardrobeType,
    final WardrobeItemAttributesInput? attributes,
    final Map<String, dynamic>? longTail,
    final WardrobeItemPurchaseInput? purchase,
    @JsonKey(includeIfNull: false) final bool? clearPurchase,
  }) = _$WardrobeItemWriteRequestImpl;

  factory _WardrobeItemWriteRequest.fromJson(Map<String, dynamic> json) =
      _$WardrobeItemWriteRequestImpl.fromJson;

  @override
  String get name;
  @override
  String? get description;
  @override
  String get wardrobeType;
  @override
  WardrobeItemAttributesInput? get attributes;
  @override
  Map<String, dynamic>? get longTail;

  /// PUT: a sent `purchase` fully replaces the stored one (null amounts and
  /// dates clear them); omitted leaves it unchanged.
  @override
  WardrobeItemPurchaseInput? get purchase;

  /// PUT only: `true` deletes the purchase record (WR15).
  @override
  @JsonKey(includeIfNull: false)
  bool? get clearPurchase;

  /// Create a copy of WardrobeItemWriteRequest
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$WardrobeItemWriteRequestImplCopyWith<_$WardrobeItemWriteRequestImpl>
  get copyWith => throw _privateConstructorUsedError;
}

WardrobePhoto _$WardrobePhotoFromJson(Map<String, dynamic> json) {
  return _WardrobePhoto.fromJson(json);
}

/// @nodoc
mixin _$WardrobePhoto {
  String get id => throw _privateConstructorUsedError;
  String get attachmentId => throw _privateConstructorUsedError;
  String get photoType => throw _privateConstructorUsedError;
  bool get aiShareable => throw _privateConstructorUsedError;
  bool get private => throw _privateConstructorUsedError;
  bool get exportable => throw _privateConstructorUsedError;
  bool get isCover => throw _privateConstructorUsedError;
  int get sortOrder => throw _privateConstructorUsedError;
  bool get hasCutout => throw _privateConstructorUsedError;
  bool get cutoutDiscarded => throw _privateConstructorUsedError;

  /// Serializes this WardrobePhoto to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of WardrobePhoto
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $WardrobePhotoCopyWith<WardrobePhoto> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $WardrobePhotoCopyWith<$Res> {
  factory $WardrobePhotoCopyWith(
    WardrobePhoto value,
    $Res Function(WardrobePhoto) then,
  ) = _$WardrobePhotoCopyWithImpl<$Res, WardrobePhoto>;
  @useResult
  $Res call({
    String id,
    String attachmentId,
    String photoType,
    bool aiShareable,
    bool private,
    bool exportable,
    bool isCover,
    int sortOrder,
    bool hasCutout,
    bool cutoutDiscarded,
  });
}

/// @nodoc
class _$WardrobePhotoCopyWithImpl<$Res, $Val extends WardrobePhoto>
    implements $WardrobePhotoCopyWith<$Res> {
  _$WardrobePhotoCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of WardrobePhoto
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? attachmentId = null,
    Object? photoType = null,
    Object? aiShareable = null,
    Object? private = null,
    Object? exportable = null,
    Object? isCover = null,
    Object? sortOrder = null,
    Object? hasCutout = null,
    Object? cutoutDiscarded = null,
  }) {
    return _then(
      _value.copyWith(
            id: null == id
                ? _value.id
                : id // ignore: cast_nullable_to_non_nullable
                      as String,
            attachmentId: null == attachmentId
                ? _value.attachmentId
                : attachmentId // ignore: cast_nullable_to_non_nullable
                      as String,
            photoType: null == photoType
                ? _value.photoType
                : photoType // ignore: cast_nullable_to_non_nullable
                      as String,
            aiShareable: null == aiShareable
                ? _value.aiShareable
                : aiShareable // ignore: cast_nullable_to_non_nullable
                      as bool,
            private: null == private
                ? _value.private
                : private // ignore: cast_nullable_to_non_nullable
                      as bool,
            exportable: null == exportable
                ? _value.exportable
                : exportable // ignore: cast_nullable_to_non_nullable
                      as bool,
            isCover: null == isCover
                ? _value.isCover
                : isCover // ignore: cast_nullable_to_non_nullable
                      as bool,
            sortOrder: null == sortOrder
                ? _value.sortOrder
                : sortOrder // ignore: cast_nullable_to_non_nullable
                      as int,
            hasCutout: null == hasCutout
                ? _value.hasCutout
                : hasCutout // ignore: cast_nullable_to_non_nullable
                      as bool,
            cutoutDiscarded: null == cutoutDiscarded
                ? _value.cutoutDiscarded
                : cutoutDiscarded // ignore: cast_nullable_to_non_nullable
                      as bool,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$WardrobePhotoImplCopyWith<$Res>
    implements $WardrobePhotoCopyWith<$Res> {
  factory _$$WardrobePhotoImplCopyWith(
    _$WardrobePhotoImpl value,
    $Res Function(_$WardrobePhotoImpl) then,
  ) = __$$WardrobePhotoImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    String id,
    String attachmentId,
    String photoType,
    bool aiShareable,
    bool private,
    bool exportable,
    bool isCover,
    int sortOrder,
    bool hasCutout,
    bool cutoutDiscarded,
  });
}

/// @nodoc
class __$$WardrobePhotoImplCopyWithImpl<$Res>
    extends _$WardrobePhotoCopyWithImpl<$Res, _$WardrobePhotoImpl>
    implements _$$WardrobePhotoImplCopyWith<$Res> {
  __$$WardrobePhotoImplCopyWithImpl(
    _$WardrobePhotoImpl _value,
    $Res Function(_$WardrobePhotoImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of WardrobePhoto
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? attachmentId = null,
    Object? photoType = null,
    Object? aiShareable = null,
    Object? private = null,
    Object? exportable = null,
    Object? isCover = null,
    Object? sortOrder = null,
    Object? hasCutout = null,
    Object? cutoutDiscarded = null,
  }) {
    return _then(
      _$WardrobePhotoImpl(
        id: null == id
            ? _value.id
            : id // ignore: cast_nullable_to_non_nullable
                  as String,
        attachmentId: null == attachmentId
            ? _value.attachmentId
            : attachmentId // ignore: cast_nullable_to_non_nullable
                  as String,
        photoType: null == photoType
            ? _value.photoType
            : photoType // ignore: cast_nullable_to_non_nullable
                  as String,
        aiShareable: null == aiShareable
            ? _value.aiShareable
            : aiShareable // ignore: cast_nullable_to_non_nullable
                  as bool,
        private: null == private
            ? _value.private
            : private // ignore: cast_nullable_to_non_nullable
                  as bool,
        exportable: null == exportable
            ? _value.exportable
            : exportable // ignore: cast_nullable_to_non_nullable
                  as bool,
        isCover: null == isCover
            ? _value.isCover
            : isCover // ignore: cast_nullable_to_non_nullable
                  as bool,
        sortOrder: null == sortOrder
            ? _value.sortOrder
            : sortOrder // ignore: cast_nullable_to_non_nullable
                  as int,
        hasCutout: null == hasCutout
            ? _value.hasCutout
            : hasCutout // ignore: cast_nullable_to_non_nullable
                  as bool,
        cutoutDiscarded: null == cutoutDiscarded
            ? _value.cutoutDiscarded
            : cutoutDiscarded // ignore: cast_nullable_to_non_nullable
                  as bool,
      ),
    );
  }
}

/// @nodoc

@JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
class _$WardrobePhotoImpl implements _WardrobePhoto {
  const _$WardrobePhotoImpl({
    required this.id,
    required this.attachmentId,
    required this.photoType,
    this.aiShareable = false,
    this.private = false,
    this.exportable = true,
    this.isCover = false,
    this.sortOrder = 0,
    this.hasCutout = false,
    this.cutoutDiscarded = false,
  });

  factory _$WardrobePhotoImpl.fromJson(Map<String, dynamic> json) =>
      _$$WardrobePhotoImplFromJson(json);

  @override
  final String id;
  @override
  final String attachmentId;
  @override
  final String photoType;
  @override
  @JsonKey()
  final bool aiShareable;
  @override
  @JsonKey()
  final bool private;
  @override
  @JsonKey()
  final bool exportable;
  @override
  @JsonKey()
  final bool isCover;
  @override
  @JsonKey()
  final int sortOrder;
  @override
  @JsonKey()
  final bool hasCutout;
  @override
  @JsonKey()
  final bool cutoutDiscarded;

  @override
  String toString() {
    return 'WardrobePhoto(id: $id, attachmentId: $attachmentId, photoType: $photoType, aiShareable: $aiShareable, private: $private, exportable: $exportable, isCover: $isCover, sortOrder: $sortOrder, hasCutout: $hasCutout, cutoutDiscarded: $cutoutDiscarded)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$WardrobePhotoImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.attachmentId, attachmentId) ||
                other.attachmentId == attachmentId) &&
            (identical(other.photoType, photoType) ||
                other.photoType == photoType) &&
            (identical(other.aiShareable, aiShareable) ||
                other.aiShareable == aiShareable) &&
            (identical(other.private, private) || other.private == private) &&
            (identical(other.exportable, exportable) ||
                other.exportable == exportable) &&
            (identical(other.isCover, isCover) || other.isCover == isCover) &&
            (identical(other.sortOrder, sortOrder) ||
                other.sortOrder == sortOrder) &&
            (identical(other.hasCutout, hasCutout) ||
                other.hasCutout == hasCutout) &&
            (identical(other.cutoutDiscarded, cutoutDiscarded) ||
                other.cutoutDiscarded == cutoutDiscarded));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    id,
    attachmentId,
    photoType,
    aiShareable,
    private,
    exportable,
    isCover,
    sortOrder,
    hasCutout,
    cutoutDiscarded,
  );

  /// Create a copy of WardrobePhoto
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$WardrobePhotoImplCopyWith<_$WardrobePhotoImpl> get copyWith =>
      __$$WardrobePhotoImplCopyWithImpl<_$WardrobePhotoImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$WardrobePhotoImplToJson(this);
  }
}

abstract class _WardrobePhoto implements WardrobePhoto {
  const factory _WardrobePhoto({
    required final String id,
    required final String attachmentId,
    required final String photoType,
    final bool aiShareable,
    final bool private,
    final bool exportable,
    final bool isCover,
    final int sortOrder,
    final bool hasCutout,
    final bool cutoutDiscarded,
  }) = _$WardrobePhotoImpl;

  factory _WardrobePhoto.fromJson(Map<String, dynamic> json) =
      _$WardrobePhotoImpl.fromJson;

  @override
  String get id;
  @override
  String get attachmentId;
  @override
  String get photoType;
  @override
  bool get aiShareable;
  @override
  bool get private;
  @override
  bool get exportable;
  @override
  bool get isCover;
  @override
  int get sortOrder;
  @override
  bool get hasCutout;
  @override
  bool get cutoutDiscarded;

  /// Create a copy of WardrobePhoto
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$WardrobePhotoImplCopyWith<_$WardrobePhotoImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

WardrobePhotosResponse _$WardrobePhotosResponseFromJson(
  Map<String, dynamic> json,
) {
  return _WardrobePhotosResponse.fromJson(json);
}

/// @nodoc
mixin _$WardrobePhotosResponse {
  List<WardrobePhoto> get photos => throw _privateConstructorUsedError;

  /// Serializes this WardrobePhotosResponse to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of WardrobePhotosResponse
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $WardrobePhotosResponseCopyWith<WardrobePhotosResponse> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $WardrobePhotosResponseCopyWith<$Res> {
  factory $WardrobePhotosResponseCopyWith(
    WardrobePhotosResponse value,
    $Res Function(WardrobePhotosResponse) then,
  ) = _$WardrobePhotosResponseCopyWithImpl<$Res, WardrobePhotosResponse>;
  @useResult
  $Res call({List<WardrobePhoto> photos});
}

/// @nodoc
class _$WardrobePhotosResponseCopyWithImpl<
  $Res,
  $Val extends WardrobePhotosResponse
>
    implements $WardrobePhotosResponseCopyWith<$Res> {
  _$WardrobePhotosResponseCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of WardrobePhotosResponse
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? photos = null}) {
    return _then(
      _value.copyWith(
            photos: null == photos
                ? _value.photos
                : photos // ignore: cast_nullable_to_non_nullable
                      as List<WardrobePhoto>,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$WardrobePhotosResponseImplCopyWith<$Res>
    implements $WardrobePhotosResponseCopyWith<$Res> {
  factory _$$WardrobePhotosResponseImplCopyWith(
    _$WardrobePhotosResponseImpl value,
    $Res Function(_$WardrobePhotosResponseImpl) then,
  ) = __$$WardrobePhotosResponseImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({List<WardrobePhoto> photos});
}

/// @nodoc
class __$$WardrobePhotosResponseImplCopyWithImpl<$Res>
    extends
        _$WardrobePhotosResponseCopyWithImpl<$Res, _$WardrobePhotosResponseImpl>
    implements _$$WardrobePhotosResponseImplCopyWith<$Res> {
  __$$WardrobePhotosResponseImplCopyWithImpl(
    _$WardrobePhotosResponseImpl _value,
    $Res Function(_$WardrobePhotosResponseImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of WardrobePhotosResponse
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? photos = null}) {
    return _then(
      _$WardrobePhotosResponseImpl(
        photos: null == photos
            ? _value._photos
            : photos // ignore: cast_nullable_to_non_nullable
                  as List<WardrobePhoto>,
      ),
    );
  }
}

/// @nodoc

@JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
class _$WardrobePhotosResponseImpl implements _WardrobePhotosResponse {
  const _$WardrobePhotosResponseImpl({
    final List<WardrobePhoto> photos = const <WardrobePhoto>[],
  }) : _photos = photos;

  factory _$WardrobePhotosResponseImpl.fromJson(Map<String, dynamic> json) =>
      _$$WardrobePhotosResponseImplFromJson(json);

  final List<WardrobePhoto> _photos;
  @override
  @JsonKey()
  List<WardrobePhoto> get photos {
    if (_photos is EqualUnmodifiableListView) return _photos;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_photos);
  }

  @override
  String toString() {
    return 'WardrobePhotosResponse(photos: $photos)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$WardrobePhotosResponseImpl &&
            const DeepCollectionEquality().equals(other._photos, _photos));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode =>
      Object.hash(runtimeType, const DeepCollectionEquality().hash(_photos));

  /// Create a copy of WardrobePhotosResponse
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$WardrobePhotosResponseImplCopyWith<_$WardrobePhotosResponseImpl>
  get copyWith =>
      __$$WardrobePhotosResponseImplCopyWithImpl<_$WardrobePhotosResponseImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$WardrobePhotosResponseImplToJson(this);
  }
}

abstract class _WardrobePhotosResponse implements WardrobePhotosResponse {
  const factory _WardrobePhotosResponse({final List<WardrobePhoto> photos}) =
      _$WardrobePhotosResponseImpl;

  factory _WardrobePhotosResponse.fromJson(Map<String, dynamic> json) =
      _$WardrobePhotosResponseImpl.fromJson;

  @override
  List<WardrobePhoto> get photos;

  /// Create a copy of WardrobePhotosResponse
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$WardrobePhotosResponseImplCopyWith<_$WardrobePhotosResponseImpl>
  get copyWith => throw _privateConstructorUsedError;
}

WardrobePhotoPatchRequest _$WardrobePhotoPatchRequestFromJson(
  Map<String, dynamic> json,
) {
  return _WardrobePhotoPatchRequest.fromJson(json);
}

/// @nodoc
mixin _$WardrobePhotoPatchRequest {
  bool? get cover => throw _privateConstructorUsedError;
  String? get photoType => throw _privateConstructorUsedError;
  bool? get private => throw _privateConstructorUsedError;
  bool? get exportable => throw _privateConstructorUsedError;
  bool? get aiShareable => throw _privateConstructorUsedError;

  /// Serializes this WardrobePhotoPatchRequest to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of WardrobePhotoPatchRequest
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $WardrobePhotoPatchRequestCopyWith<WardrobePhotoPatchRequest> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $WardrobePhotoPatchRequestCopyWith<$Res> {
  factory $WardrobePhotoPatchRequestCopyWith(
    WardrobePhotoPatchRequest value,
    $Res Function(WardrobePhotoPatchRequest) then,
  ) = _$WardrobePhotoPatchRequestCopyWithImpl<$Res, WardrobePhotoPatchRequest>;
  @useResult
  $Res call({
    bool? cover,
    String? photoType,
    bool? private,
    bool? exportable,
    bool? aiShareable,
  });
}

/// @nodoc
class _$WardrobePhotoPatchRequestCopyWithImpl<
  $Res,
  $Val extends WardrobePhotoPatchRequest
>
    implements $WardrobePhotoPatchRequestCopyWith<$Res> {
  _$WardrobePhotoPatchRequestCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of WardrobePhotoPatchRequest
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? cover = freezed,
    Object? photoType = freezed,
    Object? private = freezed,
    Object? exportable = freezed,
    Object? aiShareable = freezed,
  }) {
    return _then(
      _value.copyWith(
            cover: freezed == cover
                ? _value.cover
                : cover // ignore: cast_nullable_to_non_nullable
                      as bool?,
            photoType: freezed == photoType
                ? _value.photoType
                : photoType // ignore: cast_nullable_to_non_nullable
                      as String?,
            private: freezed == private
                ? _value.private
                : private // ignore: cast_nullable_to_non_nullable
                      as bool?,
            exportable: freezed == exportable
                ? _value.exportable
                : exportable // ignore: cast_nullable_to_non_nullable
                      as bool?,
            aiShareable: freezed == aiShareable
                ? _value.aiShareable
                : aiShareable // ignore: cast_nullable_to_non_nullable
                      as bool?,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$WardrobePhotoPatchRequestImplCopyWith<$Res>
    implements $WardrobePhotoPatchRequestCopyWith<$Res> {
  factory _$$WardrobePhotoPatchRequestImplCopyWith(
    _$WardrobePhotoPatchRequestImpl value,
    $Res Function(_$WardrobePhotoPatchRequestImpl) then,
  ) = __$$WardrobePhotoPatchRequestImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    bool? cover,
    String? photoType,
    bool? private,
    bool? exportable,
    bool? aiShareable,
  });
}

/// @nodoc
class __$$WardrobePhotoPatchRequestImplCopyWithImpl<$Res>
    extends
        _$WardrobePhotoPatchRequestCopyWithImpl<
          $Res,
          _$WardrobePhotoPatchRequestImpl
        >
    implements _$$WardrobePhotoPatchRequestImplCopyWith<$Res> {
  __$$WardrobePhotoPatchRequestImplCopyWithImpl(
    _$WardrobePhotoPatchRequestImpl _value,
    $Res Function(_$WardrobePhotoPatchRequestImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of WardrobePhotoPatchRequest
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? cover = freezed,
    Object? photoType = freezed,
    Object? private = freezed,
    Object? exportable = freezed,
    Object? aiShareable = freezed,
  }) {
    return _then(
      _$WardrobePhotoPatchRequestImpl(
        cover: freezed == cover
            ? _value.cover
            : cover // ignore: cast_nullable_to_non_nullable
                  as bool?,
        photoType: freezed == photoType
            ? _value.photoType
            : photoType // ignore: cast_nullable_to_non_nullable
                  as String?,
        private: freezed == private
            ? _value.private
            : private // ignore: cast_nullable_to_non_nullable
                  as bool?,
        exportable: freezed == exportable
            ? _value.exportable
            : exportable // ignore: cast_nullable_to_non_nullable
                  as bool?,
        aiShareable: freezed == aiShareable
            ? _value.aiShareable
            : aiShareable // ignore: cast_nullable_to_non_nullable
                  as bool?,
      ),
    );
  }
}

/// @nodoc

@JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
class _$WardrobePhotoPatchRequestImpl implements _WardrobePhotoPatchRequest {
  const _$WardrobePhotoPatchRequestImpl({
    this.cover,
    this.photoType,
    this.private,
    this.exportable,
    this.aiShareable,
  });

  factory _$WardrobePhotoPatchRequestImpl.fromJson(Map<String, dynamic> json) =>
      _$$WardrobePhotoPatchRequestImplFromJson(json);

  @override
  final bool? cover;
  @override
  final String? photoType;
  @override
  final bool? private;
  @override
  final bool? exportable;
  @override
  final bool? aiShareable;

  @override
  String toString() {
    return 'WardrobePhotoPatchRequest(cover: $cover, photoType: $photoType, private: $private, exportable: $exportable, aiShareable: $aiShareable)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$WardrobePhotoPatchRequestImpl &&
            (identical(other.cover, cover) || other.cover == cover) &&
            (identical(other.photoType, photoType) ||
                other.photoType == photoType) &&
            (identical(other.private, private) || other.private == private) &&
            (identical(other.exportable, exportable) ||
                other.exportable == exportable) &&
            (identical(other.aiShareable, aiShareable) ||
                other.aiShareable == aiShareable));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    cover,
    photoType,
    private,
    exportable,
    aiShareable,
  );

  /// Create a copy of WardrobePhotoPatchRequest
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$WardrobePhotoPatchRequestImplCopyWith<_$WardrobePhotoPatchRequestImpl>
  get copyWith =>
      __$$WardrobePhotoPatchRequestImplCopyWithImpl<
        _$WardrobePhotoPatchRequestImpl
      >(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$WardrobePhotoPatchRequestImplToJson(this);
  }
}

abstract class _WardrobePhotoPatchRequest implements WardrobePhotoPatchRequest {
  const factory _WardrobePhotoPatchRequest({
    final bool? cover,
    final String? photoType,
    final bool? private,
    final bool? exportable,
    final bool? aiShareable,
  }) = _$WardrobePhotoPatchRequestImpl;

  factory _WardrobePhotoPatchRequest.fromJson(Map<String, dynamic> json) =
      _$WardrobePhotoPatchRequestImpl.fromJson;

  @override
  bool? get cover;
  @override
  String? get photoType;
  @override
  bool? get private;
  @override
  bool? get exportable;
  @override
  bool? get aiShareable;

  /// Create a copy of WardrobePhotoPatchRequest
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$WardrobePhotoPatchRequestImplCopyWith<_$WardrobePhotoPatchRequestImpl>
  get copyWith => throw _privateConstructorUsedError;
}

WardrobeLocationCurrent _$WardrobeLocationCurrentFromJson(
  Map<String, dynamic> json,
) {
  return _WardrobeLocationCurrent.fromJson(json);
}

/// @nodoc
mixin _$WardrobeLocationCurrent {
  String get wardrobeProfileId => throw _privateConstructorUsedError;
  bool get placed => throw _privateConstructorUsedError;
  String? get locationId => throw _privateConstructorUsedError;
  String? get pseudoLocation => throw _privateConstructorUsedError;
  String? get note => throw _privateConstructorUsedError;
  @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: _nullableDateTimeToJson)
  DateTime? get movedAt => throw _privateConstructorUsedError;

  /// Serializes this WardrobeLocationCurrent to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of WardrobeLocationCurrent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $WardrobeLocationCurrentCopyWith<WardrobeLocationCurrent> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $WardrobeLocationCurrentCopyWith<$Res> {
  factory $WardrobeLocationCurrentCopyWith(
    WardrobeLocationCurrent value,
    $Res Function(WardrobeLocationCurrent) then,
  ) = _$WardrobeLocationCurrentCopyWithImpl<$Res, WardrobeLocationCurrent>;
  @useResult
  $Res call({
    String wardrobeProfileId,
    bool placed,
    String? locationId,
    String? pseudoLocation,
    String? note,
    @JsonKey(
      fromJson: _nullableDateTimeFromJson,
      toJson: _nullableDateTimeToJson,
    )
    DateTime? movedAt,
  });
}

/// @nodoc
class _$WardrobeLocationCurrentCopyWithImpl<
  $Res,
  $Val extends WardrobeLocationCurrent
>
    implements $WardrobeLocationCurrentCopyWith<$Res> {
  _$WardrobeLocationCurrentCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of WardrobeLocationCurrent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? wardrobeProfileId = null,
    Object? placed = null,
    Object? locationId = freezed,
    Object? pseudoLocation = freezed,
    Object? note = freezed,
    Object? movedAt = freezed,
  }) {
    return _then(
      _value.copyWith(
            wardrobeProfileId: null == wardrobeProfileId
                ? _value.wardrobeProfileId
                : wardrobeProfileId // ignore: cast_nullable_to_non_nullable
                      as String,
            placed: null == placed
                ? _value.placed
                : placed // ignore: cast_nullable_to_non_nullable
                      as bool,
            locationId: freezed == locationId
                ? _value.locationId
                : locationId // ignore: cast_nullable_to_non_nullable
                      as String?,
            pseudoLocation: freezed == pseudoLocation
                ? _value.pseudoLocation
                : pseudoLocation // ignore: cast_nullable_to_non_nullable
                      as String?,
            note: freezed == note
                ? _value.note
                : note // ignore: cast_nullable_to_non_nullable
                      as String?,
            movedAt: freezed == movedAt
                ? _value.movedAt
                : movedAt // ignore: cast_nullable_to_non_nullable
                      as DateTime?,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$WardrobeLocationCurrentImplCopyWith<$Res>
    implements $WardrobeLocationCurrentCopyWith<$Res> {
  factory _$$WardrobeLocationCurrentImplCopyWith(
    _$WardrobeLocationCurrentImpl value,
    $Res Function(_$WardrobeLocationCurrentImpl) then,
  ) = __$$WardrobeLocationCurrentImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    String wardrobeProfileId,
    bool placed,
    String? locationId,
    String? pseudoLocation,
    String? note,
    @JsonKey(
      fromJson: _nullableDateTimeFromJson,
      toJson: _nullableDateTimeToJson,
    )
    DateTime? movedAt,
  });
}

/// @nodoc
class __$$WardrobeLocationCurrentImplCopyWithImpl<$Res>
    extends
        _$WardrobeLocationCurrentCopyWithImpl<
          $Res,
          _$WardrobeLocationCurrentImpl
        >
    implements _$$WardrobeLocationCurrentImplCopyWith<$Res> {
  __$$WardrobeLocationCurrentImplCopyWithImpl(
    _$WardrobeLocationCurrentImpl _value,
    $Res Function(_$WardrobeLocationCurrentImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of WardrobeLocationCurrent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? wardrobeProfileId = null,
    Object? placed = null,
    Object? locationId = freezed,
    Object? pseudoLocation = freezed,
    Object? note = freezed,
    Object? movedAt = freezed,
  }) {
    return _then(
      _$WardrobeLocationCurrentImpl(
        wardrobeProfileId: null == wardrobeProfileId
            ? _value.wardrobeProfileId
            : wardrobeProfileId // ignore: cast_nullable_to_non_nullable
                  as String,
        placed: null == placed
            ? _value.placed
            : placed // ignore: cast_nullable_to_non_nullable
                  as bool,
        locationId: freezed == locationId
            ? _value.locationId
            : locationId // ignore: cast_nullable_to_non_nullable
                  as String?,
        pseudoLocation: freezed == pseudoLocation
            ? _value.pseudoLocation
            : pseudoLocation // ignore: cast_nullable_to_non_nullable
                  as String?,
        note: freezed == note
            ? _value.note
            : note // ignore: cast_nullable_to_non_nullable
                  as String?,
        movedAt: freezed == movedAt
            ? _value.movedAt
            : movedAt // ignore: cast_nullable_to_non_nullable
                  as DateTime?,
      ),
    );
  }
}

/// @nodoc

@JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
class _$WardrobeLocationCurrentImpl implements _WardrobeLocationCurrent {
  const _$WardrobeLocationCurrentImpl({
    required this.wardrobeProfileId,
    this.placed = true,
    this.locationId,
    this.pseudoLocation,
    this.note,
    @JsonKey(
      fromJson: _nullableDateTimeFromJson,
      toJson: _nullableDateTimeToJson,
    )
    this.movedAt,
  });

  factory _$WardrobeLocationCurrentImpl.fromJson(Map<String, dynamic> json) =>
      _$$WardrobeLocationCurrentImplFromJson(json);

  @override
  final String wardrobeProfileId;
  @override
  @JsonKey()
  final bool placed;
  @override
  final String? locationId;
  @override
  final String? pseudoLocation;
  @override
  final String? note;
  @override
  @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: _nullableDateTimeToJson)
  final DateTime? movedAt;

  @override
  String toString() {
    return 'WardrobeLocationCurrent(wardrobeProfileId: $wardrobeProfileId, placed: $placed, locationId: $locationId, pseudoLocation: $pseudoLocation, note: $note, movedAt: $movedAt)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$WardrobeLocationCurrentImpl &&
            (identical(other.wardrobeProfileId, wardrobeProfileId) ||
                other.wardrobeProfileId == wardrobeProfileId) &&
            (identical(other.placed, placed) || other.placed == placed) &&
            (identical(other.locationId, locationId) ||
                other.locationId == locationId) &&
            (identical(other.pseudoLocation, pseudoLocation) ||
                other.pseudoLocation == pseudoLocation) &&
            (identical(other.note, note) || other.note == note) &&
            (identical(other.movedAt, movedAt) || other.movedAt == movedAt));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    wardrobeProfileId,
    placed,
    locationId,
    pseudoLocation,
    note,
    movedAt,
  );

  /// Create a copy of WardrobeLocationCurrent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$WardrobeLocationCurrentImplCopyWith<_$WardrobeLocationCurrentImpl>
  get copyWith =>
      __$$WardrobeLocationCurrentImplCopyWithImpl<
        _$WardrobeLocationCurrentImpl
      >(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$WardrobeLocationCurrentImplToJson(this);
  }
}

abstract class _WardrobeLocationCurrent implements WardrobeLocationCurrent {
  const factory _WardrobeLocationCurrent({
    required final String wardrobeProfileId,
    final bool placed,
    final String? locationId,
    final String? pseudoLocation,
    final String? note,
    @JsonKey(
      fromJson: _nullableDateTimeFromJson,
      toJson: _nullableDateTimeToJson,
    )
    final DateTime? movedAt,
  }) = _$WardrobeLocationCurrentImpl;

  factory _WardrobeLocationCurrent.fromJson(Map<String, dynamic> json) =
      _$WardrobeLocationCurrentImpl.fromJson;

  @override
  String get wardrobeProfileId;
  @override
  bool get placed;
  @override
  String? get locationId;
  @override
  String? get pseudoLocation;
  @override
  String? get note;
  @override
  @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: _nullableDateTimeToJson)
  DateTime? get movedAt;

  /// Create a copy of WardrobeLocationCurrent
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$WardrobeLocationCurrentImplCopyWith<_$WardrobeLocationCurrentImpl>
  get copyWith => throw _privateConstructorUsedError;
}

WardrobeMoveRequest _$WardrobeMoveRequestFromJson(Map<String, dynamic> json) {
  return _WardrobeMoveRequest.fromJson(json);
}

/// @nodoc
mixin _$WardrobeMoveRequest {
  String? get locationId => throw _privateConstructorUsedError;
  String get pseudoLocation => throw _privateConstructorUsedError;
  String? get note => throw _privateConstructorUsedError;

  /// Serializes this WardrobeMoveRequest to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of WardrobeMoveRequest
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $WardrobeMoveRequestCopyWith<WardrobeMoveRequest> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $WardrobeMoveRequestCopyWith<$Res> {
  factory $WardrobeMoveRequestCopyWith(
    WardrobeMoveRequest value,
    $Res Function(WardrobeMoveRequest) then,
  ) = _$WardrobeMoveRequestCopyWithImpl<$Res, WardrobeMoveRequest>;
  @useResult
  $Res call({String? locationId, String pseudoLocation, String? note});
}

/// @nodoc
class _$WardrobeMoveRequestCopyWithImpl<$Res, $Val extends WardrobeMoveRequest>
    implements $WardrobeMoveRequestCopyWith<$Res> {
  _$WardrobeMoveRequestCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of WardrobeMoveRequest
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? locationId = freezed,
    Object? pseudoLocation = null,
    Object? note = freezed,
  }) {
    return _then(
      _value.copyWith(
            locationId: freezed == locationId
                ? _value.locationId
                : locationId // ignore: cast_nullable_to_non_nullable
                      as String?,
            pseudoLocation: null == pseudoLocation
                ? _value.pseudoLocation
                : pseudoLocation // ignore: cast_nullable_to_non_nullable
                      as String,
            note: freezed == note
                ? _value.note
                : note // ignore: cast_nullable_to_non_nullable
                      as String?,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$WardrobeMoveRequestImplCopyWith<$Res>
    implements $WardrobeMoveRequestCopyWith<$Res> {
  factory _$$WardrobeMoveRequestImplCopyWith(
    _$WardrobeMoveRequestImpl value,
    $Res Function(_$WardrobeMoveRequestImpl) then,
  ) = __$$WardrobeMoveRequestImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({String? locationId, String pseudoLocation, String? note});
}

/// @nodoc
class __$$WardrobeMoveRequestImplCopyWithImpl<$Res>
    extends _$WardrobeMoveRequestCopyWithImpl<$Res, _$WardrobeMoveRequestImpl>
    implements _$$WardrobeMoveRequestImplCopyWith<$Res> {
  __$$WardrobeMoveRequestImplCopyWithImpl(
    _$WardrobeMoveRequestImpl _value,
    $Res Function(_$WardrobeMoveRequestImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of WardrobeMoveRequest
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? locationId = freezed,
    Object? pseudoLocation = null,
    Object? note = freezed,
  }) {
    return _then(
      _$WardrobeMoveRequestImpl(
        locationId: freezed == locationId
            ? _value.locationId
            : locationId // ignore: cast_nullable_to_non_nullable
                  as String?,
        pseudoLocation: null == pseudoLocation
            ? _value.pseudoLocation
            : pseudoLocation // ignore: cast_nullable_to_non_nullable
                  as String,
        note: freezed == note
            ? _value.note
            : note // ignore: cast_nullable_to_non_nullable
                  as String?,
      ),
    );
  }
}

/// @nodoc

@JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
class _$WardrobeMoveRequestImpl implements _WardrobeMoveRequest {
  const _$WardrobeMoveRequestImpl({
    this.locationId,
    required this.pseudoLocation,
    this.note,
  });

  factory _$WardrobeMoveRequestImpl.fromJson(Map<String, dynamic> json) =>
      _$$WardrobeMoveRequestImplFromJson(json);

  @override
  final String? locationId;
  @override
  final String pseudoLocation;
  @override
  final String? note;

  @override
  String toString() {
    return 'WardrobeMoveRequest(locationId: $locationId, pseudoLocation: $pseudoLocation, note: $note)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$WardrobeMoveRequestImpl &&
            (identical(other.locationId, locationId) ||
                other.locationId == locationId) &&
            (identical(other.pseudoLocation, pseudoLocation) ||
                other.pseudoLocation == pseudoLocation) &&
            (identical(other.note, note) || other.note == note));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode =>
      Object.hash(runtimeType, locationId, pseudoLocation, note);

  /// Create a copy of WardrobeMoveRequest
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$WardrobeMoveRequestImplCopyWith<_$WardrobeMoveRequestImpl> get copyWith =>
      __$$WardrobeMoveRequestImplCopyWithImpl<_$WardrobeMoveRequestImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$WardrobeMoveRequestImplToJson(this);
  }
}

abstract class _WardrobeMoveRequest implements WardrobeMoveRequest {
  const factory _WardrobeMoveRequest({
    final String? locationId,
    required final String pseudoLocation,
    final String? note,
  }) = _$WardrobeMoveRequestImpl;

  factory _WardrobeMoveRequest.fromJson(Map<String, dynamic> json) =
      _$WardrobeMoveRequestImpl.fromJson;

  @override
  String? get locationId;
  @override
  String get pseudoLocation;
  @override
  String? get note;

  /// Create a copy of WardrobeMoveRequest
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$WardrobeMoveRequestImplCopyWith<_$WardrobeMoveRequestImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

WardrobeUnknownLocationItem _$WardrobeUnknownLocationItemFromJson(
  Map<String, dynamic> json,
) {
  return _WardrobeUnknownLocationItem.fromJson(json);
}

/// @nodoc
mixin _$WardrobeUnknownLocationItem {
  String get itemId => throw _privateConstructorUsedError;
  String? get profileId => throw _privateConstructorUsedError;
  String get name => throw _privateConstructorUsedError;
  String? get wardrobeType => throw _privateConstructorUsedError;

  /// Serializes this WardrobeUnknownLocationItem to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of WardrobeUnknownLocationItem
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $WardrobeUnknownLocationItemCopyWith<WardrobeUnknownLocationItem>
  get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $WardrobeUnknownLocationItemCopyWith<$Res> {
  factory $WardrobeUnknownLocationItemCopyWith(
    WardrobeUnknownLocationItem value,
    $Res Function(WardrobeUnknownLocationItem) then,
  ) =
      _$WardrobeUnknownLocationItemCopyWithImpl<
        $Res,
        WardrobeUnknownLocationItem
      >;
  @useResult
  $Res call({
    String itemId,
    String? profileId,
    String name,
    String? wardrobeType,
  });
}

/// @nodoc
class _$WardrobeUnknownLocationItemCopyWithImpl<
  $Res,
  $Val extends WardrobeUnknownLocationItem
>
    implements $WardrobeUnknownLocationItemCopyWith<$Res> {
  _$WardrobeUnknownLocationItemCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of WardrobeUnknownLocationItem
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? itemId = null,
    Object? profileId = freezed,
    Object? name = null,
    Object? wardrobeType = freezed,
  }) {
    return _then(
      _value.copyWith(
            itemId: null == itemId
                ? _value.itemId
                : itemId // ignore: cast_nullable_to_non_nullable
                      as String,
            profileId: freezed == profileId
                ? _value.profileId
                : profileId // ignore: cast_nullable_to_non_nullable
                      as String?,
            name: null == name
                ? _value.name
                : name // ignore: cast_nullable_to_non_nullable
                      as String,
            wardrobeType: freezed == wardrobeType
                ? _value.wardrobeType
                : wardrobeType // ignore: cast_nullable_to_non_nullable
                      as String?,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$WardrobeUnknownLocationItemImplCopyWith<$Res>
    implements $WardrobeUnknownLocationItemCopyWith<$Res> {
  factory _$$WardrobeUnknownLocationItemImplCopyWith(
    _$WardrobeUnknownLocationItemImpl value,
    $Res Function(_$WardrobeUnknownLocationItemImpl) then,
  ) = __$$WardrobeUnknownLocationItemImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    String itemId,
    String? profileId,
    String name,
    String? wardrobeType,
  });
}

/// @nodoc
class __$$WardrobeUnknownLocationItemImplCopyWithImpl<$Res>
    extends
        _$WardrobeUnknownLocationItemCopyWithImpl<
          $Res,
          _$WardrobeUnknownLocationItemImpl
        >
    implements _$$WardrobeUnknownLocationItemImplCopyWith<$Res> {
  __$$WardrobeUnknownLocationItemImplCopyWithImpl(
    _$WardrobeUnknownLocationItemImpl _value,
    $Res Function(_$WardrobeUnknownLocationItemImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of WardrobeUnknownLocationItem
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? itemId = null,
    Object? profileId = freezed,
    Object? name = null,
    Object? wardrobeType = freezed,
  }) {
    return _then(
      _$WardrobeUnknownLocationItemImpl(
        itemId: null == itemId
            ? _value.itemId
            : itemId // ignore: cast_nullable_to_non_nullable
                  as String,
        profileId: freezed == profileId
            ? _value.profileId
            : profileId // ignore: cast_nullable_to_non_nullable
                  as String?,
        name: null == name
            ? _value.name
            : name // ignore: cast_nullable_to_non_nullable
                  as String,
        wardrobeType: freezed == wardrobeType
            ? _value.wardrobeType
            : wardrobeType // ignore: cast_nullable_to_non_nullable
                  as String?,
      ),
    );
  }
}

/// @nodoc

@JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
class _$WardrobeUnknownLocationItemImpl
    implements _WardrobeUnknownLocationItem {
  const _$WardrobeUnknownLocationItemImpl({
    required this.itemId,
    this.profileId,
    required this.name,
    this.wardrobeType,
  });

  factory _$WardrobeUnknownLocationItemImpl.fromJson(
    Map<String, dynamic> json,
  ) => _$$WardrobeUnknownLocationItemImplFromJson(json);

  @override
  final String itemId;
  @override
  final String? profileId;
  @override
  final String name;
  @override
  final String? wardrobeType;

  @override
  String toString() {
    return 'WardrobeUnknownLocationItem(itemId: $itemId, profileId: $profileId, name: $name, wardrobeType: $wardrobeType)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$WardrobeUnknownLocationItemImpl &&
            (identical(other.itemId, itemId) || other.itemId == itemId) &&
            (identical(other.profileId, profileId) ||
                other.profileId == profileId) &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.wardrobeType, wardrobeType) ||
                other.wardrobeType == wardrobeType));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode =>
      Object.hash(runtimeType, itemId, profileId, name, wardrobeType);

  /// Create a copy of WardrobeUnknownLocationItem
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$WardrobeUnknownLocationItemImplCopyWith<_$WardrobeUnknownLocationItemImpl>
  get copyWith =>
      __$$WardrobeUnknownLocationItemImplCopyWithImpl<
        _$WardrobeUnknownLocationItemImpl
      >(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$WardrobeUnknownLocationItemImplToJson(this);
  }
}

abstract class _WardrobeUnknownLocationItem
    implements WardrobeUnknownLocationItem {
  const factory _WardrobeUnknownLocationItem({
    required final String itemId,
    final String? profileId,
    required final String name,
    final String? wardrobeType,
  }) = _$WardrobeUnknownLocationItemImpl;

  factory _WardrobeUnknownLocationItem.fromJson(Map<String, dynamic> json) =
      _$WardrobeUnknownLocationItemImpl.fromJson;

  @override
  String get itemId;
  @override
  String? get profileId;
  @override
  String get name;
  @override
  String? get wardrobeType;

  /// Create a copy of WardrobeUnknownLocationItem
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$WardrobeUnknownLocationItemImplCopyWith<_$WardrobeUnknownLocationItemImpl>
  get copyWith => throw _privateConstructorUsedError;
}

WardrobeUnknownLocationsResponse _$WardrobeUnknownLocationsResponseFromJson(
  Map<String, dynamic> json,
) {
  return _WardrobeUnknownLocationsResponse.fromJson(json);
}

/// @nodoc
mixin _$WardrobeUnknownLocationsResponse {
  List<WardrobeUnknownLocationItem> get items =>
      throw _privateConstructorUsedError;
  List<String> get itemIds => throw _privateConstructorUsedError;
  List<String> get profileIds => throw _privateConstructorUsedError;

  /// Serializes this WardrobeUnknownLocationsResponse to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of WardrobeUnknownLocationsResponse
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $WardrobeUnknownLocationsResponseCopyWith<WardrobeUnknownLocationsResponse>
  get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $WardrobeUnknownLocationsResponseCopyWith<$Res> {
  factory $WardrobeUnknownLocationsResponseCopyWith(
    WardrobeUnknownLocationsResponse value,
    $Res Function(WardrobeUnknownLocationsResponse) then,
  ) =
      _$WardrobeUnknownLocationsResponseCopyWithImpl<
        $Res,
        WardrobeUnknownLocationsResponse
      >;
  @useResult
  $Res call({
    List<WardrobeUnknownLocationItem> items,
    List<String> itemIds,
    List<String> profileIds,
  });
}

/// @nodoc
class _$WardrobeUnknownLocationsResponseCopyWithImpl<
  $Res,
  $Val extends WardrobeUnknownLocationsResponse
>
    implements $WardrobeUnknownLocationsResponseCopyWith<$Res> {
  _$WardrobeUnknownLocationsResponseCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of WardrobeUnknownLocationsResponse
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? items = null,
    Object? itemIds = null,
    Object? profileIds = null,
  }) {
    return _then(
      _value.copyWith(
            items: null == items
                ? _value.items
                : items // ignore: cast_nullable_to_non_nullable
                      as List<WardrobeUnknownLocationItem>,
            itemIds: null == itemIds
                ? _value.itemIds
                : itemIds // ignore: cast_nullable_to_non_nullable
                      as List<String>,
            profileIds: null == profileIds
                ? _value.profileIds
                : profileIds // ignore: cast_nullable_to_non_nullable
                      as List<String>,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$WardrobeUnknownLocationsResponseImplCopyWith<$Res>
    implements $WardrobeUnknownLocationsResponseCopyWith<$Res> {
  factory _$$WardrobeUnknownLocationsResponseImplCopyWith(
    _$WardrobeUnknownLocationsResponseImpl value,
    $Res Function(_$WardrobeUnknownLocationsResponseImpl) then,
  ) = __$$WardrobeUnknownLocationsResponseImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    List<WardrobeUnknownLocationItem> items,
    List<String> itemIds,
    List<String> profileIds,
  });
}

/// @nodoc
class __$$WardrobeUnknownLocationsResponseImplCopyWithImpl<$Res>
    extends
        _$WardrobeUnknownLocationsResponseCopyWithImpl<
          $Res,
          _$WardrobeUnknownLocationsResponseImpl
        >
    implements _$$WardrobeUnknownLocationsResponseImplCopyWith<$Res> {
  __$$WardrobeUnknownLocationsResponseImplCopyWithImpl(
    _$WardrobeUnknownLocationsResponseImpl _value,
    $Res Function(_$WardrobeUnknownLocationsResponseImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of WardrobeUnknownLocationsResponse
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? items = null,
    Object? itemIds = null,
    Object? profileIds = null,
  }) {
    return _then(
      _$WardrobeUnknownLocationsResponseImpl(
        items: null == items
            ? _value._items
            : items // ignore: cast_nullable_to_non_nullable
                  as List<WardrobeUnknownLocationItem>,
        itemIds: null == itemIds
            ? _value._itemIds
            : itemIds // ignore: cast_nullable_to_non_nullable
                  as List<String>,
        profileIds: null == profileIds
            ? _value._profileIds
            : profileIds // ignore: cast_nullable_to_non_nullable
                  as List<String>,
      ),
    );
  }
}

/// @nodoc

@JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
class _$WardrobeUnknownLocationsResponseImpl
    implements _WardrobeUnknownLocationsResponse {
  const _$WardrobeUnknownLocationsResponseImpl({
    final List<WardrobeUnknownLocationItem> items =
        const <WardrobeUnknownLocationItem>[],
    final List<String> itemIds = const <String>[],
    final List<String> profileIds = const <String>[],
  }) : _items = items,
       _itemIds = itemIds,
       _profileIds = profileIds;

  factory _$WardrobeUnknownLocationsResponseImpl.fromJson(
    Map<String, dynamic> json,
  ) => _$$WardrobeUnknownLocationsResponseImplFromJson(json);

  final List<WardrobeUnknownLocationItem> _items;
  @override
  @JsonKey()
  List<WardrobeUnknownLocationItem> get items {
    if (_items is EqualUnmodifiableListView) return _items;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_items);
  }

  final List<String> _itemIds;
  @override
  @JsonKey()
  List<String> get itemIds {
    if (_itemIds is EqualUnmodifiableListView) return _itemIds;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_itemIds);
  }

  final List<String> _profileIds;
  @override
  @JsonKey()
  List<String> get profileIds {
    if (_profileIds is EqualUnmodifiableListView) return _profileIds;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_profileIds);
  }

  @override
  String toString() {
    return 'WardrobeUnknownLocationsResponse(items: $items, itemIds: $itemIds, profileIds: $profileIds)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$WardrobeUnknownLocationsResponseImpl &&
            const DeepCollectionEquality().equals(other._items, _items) &&
            const DeepCollectionEquality().equals(other._itemIds, _itemIds) &&
            const DeepCollectionEquality().equals(
              other._profileIds,
              _profileIds,
            ));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    const DeepCollectionEquality().hash(_items),
    const DeepCollectionEquality().hash(_itemIds),
    const DeepCollectionEquality().hash(_profileIds),
  );

  /// Create a copy of WardrobeUnknownLocationsResponse
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$WardrobeUnknownLocationsResponseImplCopyWith<
    _$WardrobeUnknownLocationsResponseImpl
  >
  get copyWith =>
      __$$WardrobeUnknownLocationsResponseImplCopyWithImpl<
        _$WardrobeUnknownLocationsResponseImpl
      >(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$WardrobeUnknownLocationsResponseImplToJson(this);
  }
}

abstract class _WardrobeUnknownLocationsResponse
    implements WardrobeUnknownLocationsResponse {
  const factory _WardrobeUnknownLocationsResponse({
    final List<WardrobeUnknownLocationItem> items,
    final List<String> itemIds,
    final List<String> profileIds,
  }) = _$WardrobeUnknownLocationsResponseImpl;

  factory _WardrobeUnknownLocationsResponse.fromJson(
    Map<String, dynamic> json,
  ) = _$WardrobeUnknownLocationsResponseImpl.fromJson;

  @override
  List<WardrobeUnknownLocationItem> get items;
  @override
  List<String> get itemIds;
  @override
  List<String> get profileIds;

  /// Create a copy of WardrobeUnknownLocationsResponse
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$WardrobeUnknownLocationsResponseImplCopyWith<
    _$WardrobeUnknownLocationsResponseImpl
  >
  get copyWith => throw _privateConstructorUsedError;
}

WardrobeBulkRequest _$WardrobeBulkRequestFromJson(Map<String, dynamic> json) {
  return _WardrobeBulkRequest.fromJson(json);
}

/// @nodoc
mixin _$WardrobeBulkRequest {
  String get op => throw _privateConstructorUsedError;
  List<String> get itemIds => throw _privateConstructorUsedError;
  Map<String, dynamic>? get args => throw _privateConstructorUsedError;

  /// Serializes this WardrobeBulkRequest to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of WardrobeBulkRequest
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $WardrobeBulkRequestCopyWith<WardrobeBulkRequest> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $WardrobeBulkRequestCopyWith<$Res> {
  factory $WardrobeBulkRequestCopyWith(
    WardrobeBulkRequest value,
    $Res Function(WardrobeBulkRequest) then,
  ) = _$WardrobeBulkRequestCopyWithImpl<$Res, WardrobeBulkRequest>;
  @useResult
  $Res call({String op, List<String> itemIds, Map<String, dynamic>? args});
}

/// @nodoc
class _$WardrobeBulkRequestCopyWithImpl<$Res, $Val extends WardrobeBulkRequest>
    implements $WardrobeBulkRequestCopyWith<$Res> {
  _$WardrobeBulkRequestCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of WardrobeBulkRequest
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? op = null,
    Object? itemIds = null,
    Object? args = freezed,
  }) {
    return _then(
      _value.copyWith(
            op: null == op
                ? _value.op
                : op // ignore: cast_nullable_to_non_nullable
                      as String,
            itemIds: null == itemIds
                ? _value.itemIds
                : itemIds // ignore: cast_nullable_to_non_nullable
                      as List<String>,
            args: freezed == args
                ? _value.args
                : args // ignore: cast_nullable_to_non_nullable
                      as Map<String, dynamic>?,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$WardrobeBulkRequestImplCopyWith<$Res>
    implements $WardrobeBulkRequestCopyWith<$Res> {
  factory _$$WardrobeBulkRequestImplCopyWith(
    _$WardrobeBulkRequestImpl value,
    $Res Function(_$WardrobeBulkRequestImpl) then,
  ) = __$$WardrobeBulkRequestImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({String op, List<String> itemIds, Map<String, dynamic>? args});
}

/// @nodoc
class __$$WardrobeBulkRequestImplCopyWithImpl<$Res>
    extends _$WardrobeBulkRequestCopyWithImpl<$Res, _$WardrobeBulkRequestImpl>
    implements _$$WardrobeBulkRequestImplCopyWith<$Res> {
  __$$WardrobeBulkRequestImplCopyWithImpl(
    _$WardrobeBulkRequestImpl _value,
    $Res Function(_$WardrobeBulkRequestImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of WardrobeBulkRequest
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? op = null,
    Object? itemIds = null,
    Object? args = freezed,
  }) {
    return _then(
      _$WardrobeBulkRequestImpl(
        op: null == op
            ? _value.op
            : op // ignore: cast_nullable_to_non_nullable
                  as String,
        itemIds: null == itemIds
            ? _value._itemIds
            : itemIds // ignore: cast_nullable_to_non_nullable
                  as List<String>,
        args: freezed == args
            ? _value._args
            : args // ignore: cast_nullable_to_non_nullable
                  as Map<String, dynamic>?,
      ),
    );
  }
}

/// @nodoc

@JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
class _$WardrobeBulkRequestImpl implements _WardrobeBulkRequest {
  const _$WardrobeBulkRequestImpl({
    required this.op,
    required final List<String> itemIds,
    final Map<String, dynamic>? args,
  }) : _itemIds = itemIds,
       _args = args;

  factory _$WardrobeBulkRequestImpl.fromJson(Map<String, dynamic> json) =>
      _$$WardrobeBulkRequestImplFromJson(json);

  @override
  final String op;
  final List<String> _itemIds;
  @override
  List<String> get itemIds {
    if (_itemIds is EqualUnmodifiableListView) return _itemIds;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_itemIds);
  }

  final Map<String, dynamic>? _args;
  @override
  Map<String, dynamic>? get args {
    final value = _args;
    if (value == null) return null;
    if (_args is EqualUnmodifiableMapView) return _args;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableMapView(value);
  }

  @override
  String toString() {
    return 'WardrobeBulkRequest(op: $op, itemIds: $itemIds, args: $args)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$WardrobeBulkRequestImpl &&
            (identical(other.op, op) || other.op == op) &&
            const DeepCollectionEquality().equals(other._itemIds, _itemIds) &&
            const DeepCollectionEquality().equals(other._args, _args));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    op,
    const DeepCollectionEquality().hash(_itemIds),
    const DeepCollectionEquality().hash(_args),
  );

  /// Create a copy of WardrobeBulkRequest
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$WardrobeBulkRequestImplCopyWith<_$WardrobeBulkRequestImpl> get copyWith =>
      __$$WardrobeBulkRequestImplCopyWithImpl<_$WardrobeBulkRequestImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$WardrobeBulkRequestImplToJson(this);
  }
}

abstract class _WardrobeBulkRequest implements WardrobeBulkRequest {
  const factory _WardrobeBulkRequest({
    required final String op,
    required final List<String> itemIds,
    final Map<String, dynamic>? args,
  }) = _$WardrobeBulkRequestImpl;

  factory _WardrobeBulkRequest.fromJson(Map<String, dynamic> json) =
      _$WardrobeBulkRequestImpl.fromJson;

  @override
  String get op;
  @override
  List<String> get itemIds;
  @override
  Map<String, dynamic>? get args;

  /// Create a copy of WardrobeBulkRequest
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$WardrobeBulkRequestImplCopyWith<_$WardrobeBulkRequestImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

WardrobeBulkIssue _$WardrobeBulkIssueFromJson(Map<String, dynamic> json) {
  return _WardrobeBulkIssue.fromJson(json);
}

/// @nodoc
mixin _$WardrobeBulkIssue {
  String get itemId => throw _privateConstructorUsedError;
  String get reason => throw _privateConstructorUsedError;

  /// Serializes this WardrobeBulkIssue to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of WardrobeBulkIssue
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $WardrobeBulkIssueCopyWith<WardrobeBulkIssue> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $WardrobeBulkIssueCopyWith<$Res> {
  factory $WardrobeBulkIssueCopyWith(
    WardrobeBulkIssue value,
    $Res Function(WardrobeBulkIssue) then,
  ) = _$WardrobeBulkIssueCopyWithImpl<$Res, WardrobeBulkIssue>;
  @useResult
  $Res call({String itemId, String reason});
}

/// @nodoc
class _$WardrobeBulkIssueCopyWithImpl<$Res, $Val extends WardrobeBulkIssue>
    implements $WardrobeBulkIssueCopyWith<$Res> {
  _$WardrobeBulkIssueCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of WardrobeBulkIssue
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? itemId = null, Object? reason = null}) {
    return _then(
      _value.copyWith(
            itemId: null == itemId
                ? _value.itemId
                : itemId // ignore: cast_nullable_to_non_nullable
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
abstract class _$$WardrobeBulkIssueImplCopyWith<$Res>
    implements $WardrobeBulkIssueCopyWith<$Res> {
  factory _$$WardrobeBulkIssueImplCopyWith(
    _$WardrobeBulkIssueImpl value,
    $Res Function(_$WardrobeBulkIssueImpl) then,
  ) = __$$WardrobeBulkIssueImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({String itemId, String reason});
}

/// @nodoc
class __$$WardrobeBulkIssueImplCopyWithImpl<$Res>
    extends _$WardrobeBulkIssueCopyWithImpl<$Res, _$WardrobeBulkIssueImpl>
    implements _$$WardrobeBulkIssueImplCopyWith<$Res> {
  __$$WardrobeBulkIssueImplCopyWithImpl(
    _$WardrobeBulkIssueImpl _value,
    $Res Function(_$WardrobeBulkIssueImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of WardrobeBulkIssue
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? itemId = null, Object? reason = null}) {
    return _then(
      _$WardrobeBulkIssueImpl(
        itemId: null == itemId
            ? _value.itemId
            : itemId // ignore: cast_nullable_to_non_nullable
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

@JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
class _$WardrobeBulkIssueImpl implements _WardrobeBulkIssue {
  const _$WardrobeBulkIssueImpl({required this.itemId, required this.reason});

  factory _$WardrobeBulkIssueImpl.fromJson(Map<String, dynamic> json) =>
      _$$WardrobeBulkIssueImplFromJson(json);

  @override
  final String itemId;
  @override
  final String reason;

  @override
  String toString() {
    return 'WardrobeBulkIssue(itemId: $itemId, reason: $reason)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$WardrobeBulkIssueImpl &&
            (identical(other.itemId, itemId) || other.itemId == itemId) &&
            (identical(other.reason, reason) || other.reason == reason));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, itemId, reason);

  /// Create a copy of WardrobeBulkIssue
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$WardrobeBulkIssueImplCopyWith<_$WardrobeBulkIssueImpl> get copyWith =>
      __$$WardrobeBulkIssueImplCopyWithImpl<_$WardrobeBulkIssueImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$WardrobeBulkIssueImplToJson(this);
  }
}

abstract class _WardrobeBulkIssue implements WardrobeBulkIssue {
  const factory _WardrobeBulkIssue({
    required final String itemId,
    required final String reason,
  }) = _$WardrobeBulkIssueImpl;

  factory _WardrobeBulkIssue.fromJson(Map<String, dynamic> json) =
      _$WardrobeBulkIssueImpl.fromJson;

  @override
  String get itemId;
  @override
  String get reason;

  /// Create a copy of WardrobeBulkIssue
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$WardrobeBulkIssueImplCopyWith<_$WardrobeBulkIssueImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

WardrobeBulkResult _$WardrobeBulkResultFromJson(Map<String, dynamic> json) {
  return _WardrobeBulkResult.fromJson(json);
}

/// @nodoc
mixin _$WardrobeBulkResult {
  List<String> get applied => throw _privateConstructorUsedError;
  List<WardrobeBulkIssue> get skipped => throw _privateConstructorUsedError;
  List<WardrobeBulkIssue> get errors => throw _privateConstructorUsedError;
  String? get undoId => throw _privateConstructorUsedError;
  @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: _nullableDateTimeToJson)
  DateTime? get undoExpiresAt => throw _privateConstructorUsedError;

  /// Serializes this WardrobeBulkResult to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of WardrobeBulkResult
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $WardrobeBulkResultCopyWith<WardrobeBulkResult> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $WardrobeBulkResultCopyWith<$Res> {
  factory $WardrobeBulkResultCopyWith(
    WardrobeBulkResult value,
    $Res Function(WardrobeBulkResult) then,
  ) = _$WardrobeBulkResultCopyWithImpl<$Res, WardrobeBulkResult>;
  @useResult
  $Res call({
    List<String> applied,
    List<WardrobeBulkIssue> skipped,
    List<WardrobeBulkIssue> errors,
    String? undoId,
    @JsonKey(
      fromJson: _nullableDateTimeFromJson,
      toJson: _nullableDateTimeToJson,
    )
    DateTime? undoExpiresAt,
  });
}

/// @nodoc
class _$WardrobeBulkResultCopyWithImpl<$Res, $Val extends WardrobeBulkResult>
    implements $WardrobeBulkResultCopyWith<$Res> {
  _$WardrobeBulkResultCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of WardrobeBulkResult
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? applied = null,
    Object? skipped = null,
    Object? errors = null,
    Object? undoId = freezed,
    Object? undoExpiresAt = freezed,
  }) {
    return _then(
      _value.copyWith(
            applied: null == applied
                ? _value.applied
                : applied // ignore: cast_nullable_to_non_nullable
                      as List<String>,
            skipped: null == skipped
                ? _value.skipped
                : skipped // ignore: cast_nullable_to_non_nullable
                      as List<WardrobeBulkIssue>,
            errors: null == errors
                ? _value.errors
                : errors // ignore: cast_nullable_to_non_nullable
                      as List<WardrobeBulkIssue>,
            undoId: freezed == undoId
                ? _value.undoId
                : undoId // ignore: cast_nullable_to_non_nullable
                      as String?,
            undoExpiresAt: freezed == undoExpiresAt
                ? _value.undoExpiresAt
                : undoExpiresAt // ignore: cast_nullable_to_non_nullable
                      as DateTime?,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$WardrobeBulkResultImplCopyWith<$Res>
    implements $WardrobeBulkResultCopyWith<$Res> {
  factory _$$WardrobeBulkResultImplCopyWith(
    _$WardrobeBulkResultImpl value,
    $Res Function(_$WardrobeBulkResultImpl) then,
  ) = __$$WardrobeBulkResultImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    List<String> applied,
    List<WardrobeBulkIssue> skipped,
    List<WardrobeBulkIssue> errors,
    String? undoId,
    @JsonKey(
      fromJson: _nullableDateTimeFromJson,
      toJson: _nullableDateTimeToJson,
    )
    DateTime? undoExpiresAt,
  });
}

/// @nodoc
class __$$WardrobeBulkResultImplCopyWithImpl<$Res>
    extends _$WardrobeBulkResultCopyWithImpl<$Res, _$WardrobeBulkResultImpl>
    implements _$$WardrobeBulkResultImplCopyWith<$Res> {
  __$$WardrobeBulkResultImplCopyWithImpl(
    _$WardrobeBulkResultImpl _value,
    $Res Function(_$WardrobeBulkResultImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of WardrobeBulkResult
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? applied = null,
    Object? skipped = null,
    Object? errors = null,
    Object? undoId = freezed,
    Object? undoExpiresAt = freezed,
  }) {
    return _then(
      _$WardrobeBulkResultImpl(
        applied: null == applied
            ? _value._applied
            : applied // ignore: cast_nullable_to_non_nullable
                  as List<String>,
        skipped: null == skipped
            ? _value._skipped
            : skipped // ignore: cast_nullable_to_non_nullable
                  as List<WardrobeBulkIssue>,
        errors: null == errors
            ? _value._errors
            : errors // ignore: cast_nullable_to_non_nullable
                  as List<WardrobeBulkIssue>,
        undoId: freezed == undoId
            ? _value.undoId
            : undoId // ignore: cast_nullable_to_non_nullable
                  as String?,
        undoExpiresAt: freezed == undoExpiresAt
            ? _value.undoExpiresAt
            : undoExpiresAt // ignore: cast_nullable_to_non_nullable
                  as DateTime?,
      ),
    );
  }
}

/// @nodoc

@JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
class _$WardrobeBulkResultImpl extends _WardrobeBulkResult {
  const _$WardrobeBulkResultImpl({
    final List<String> applied = const <String>[],
    final List<WardrobeBulkIssue> skipped = const <WardrobeBulkIssue>[],
    final List<WardrobeBulkIssue> errors = const <WardrobeBulkIssue>[],
    this.undoId,
    @JsonKey(
      fromJson: _nullableDateTimeFromJson,
      toJson: _nullableDateTimeToJson,
    )
    this.undoExpiresAt,
  }) : _applied = applied,
       _skipped = skipped,
       _errors = errors,
       super._();

  factory _$WardrobeBulkResultImpl.fromJson(Map<String, dynamic> json) =>
      _$$WardrobeBulkResultImplFromJson(json);

  final List<String> _applied;
  @override
  @JsonKey()
  List<String> get applied {
    if (_applied is EqualUnmodifiableListView) return _applied;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_applied);
  }

  final List<WardrobeBulkIssue> _skipped;
  @override
  @JsonKey()
  List<WardrobeBulkIssue> get skipped {
    if (_skipped is EqualUnmodifiableListView) return _skipped;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_skipped);
  }

  final List<WardrobeBulkIssue> _errors;
  @override
  @JsonKey()
  List<WardrobeBulkIssue> get errors {
    if (_errors is EqualUnmodifiableListView) return _errors;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_errors);
  }

  @override
  final String? undoId;
  @override
  @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: _nullableDateTimeToJson)
  final DateTime? undoExpiresAt;

  @override
  String toString() {
    return 'WardrobeBulkResult(applied: $applied, skipped: $skipped, errors: $errors, undoId: $undoId, undoExpiresAt: $undoExpiresAt)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$WardrobeBulkResultImpl &&
            const DeepCollectionEquality().equals(other._applied, _applied) &&
            const DeepCollectionEquality().equals(other._skipped, _skipped) &&
            const DeepCollectionEquality().equals(other._errors, _errors) &&
            (identical(other.undoId, undoId) || other.undoId == undoId) &&
            (identical(other.undoExpiresAt, undoExpiresAt) ||
                other.undoExpiresAt == undoExpiresAt));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    const DeepCollectionEquality().hash(_applied),
    const DeepCollectionEquality().hash(_skipped),
    const DeepCollectionEquality().hash(_errors),
    undoId,
    undoExpiresAt,
  );

  /// Create a copy of WardrobeBulkResult
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$WardrobeBulkResultImplCopyWith<_$WardrobeBulkResultImpl> get copyWith =>
      __$$WardrobeBulkResultImplCopyWithImpl<_$WardrobeBulkResultImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$WardrobeBulkResultImplToJson(this);
  }
}

abstract class _WardrobeBulkResult extends WardrobeBulkResult {
  const factory _WardrobeBulkResult({
    final List<String> applied,
    final List<WardrobeBulkIssue> skipped,
    final List<WardrobeBulkIssue> errors,
    final String? undoId,
    @JsonKey(
      fromJson: _nullableDateTimeFromJson,
      toJson: _nullableDateTimeToJson,
    )
    final DateTime? undoExpiresAt,
  }) = _$WardrobeBulkResultImpl;
  const _WardrobeBulkResult._() : super._();

  factory _WardrobeBulkResult.fromJson(Map<String, dynamic> json) =
      _$WardrobeBulkResultImpl.fromJson;

  @override
  List<String> get applied;
  @override
  List<WardrobeBulkIssue> get skipped;
  @override
  List<WardrobeBulkIssue> get errors;
  @override
  String? get undoId;
  @override
  @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: _nullableDateTimeToJson)
  DateTime? get undoExpiresAt;

  /// Create a copy of WardrobeBulkResult
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$WardrobeBulkResultImplCopyWith<_$WardrobeBulkResultImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

WardrobeSearchFilterValue _$WardrobeSearchFilterValueFromJson(
  Map<String, dynamic> json,
) {
  return _WardrobeSearchFilterValue.fromJson(json);
}

/// @nodoc
mixin _$WardrobeSearchFilterValue {
  String get op => throw _privateConstructorUsedError;
  Object? get value => throw _privateConstructorUsedError;
  List<Object?>? get values => throw _privateConstructorUsedError;

  /// Serializes this WardrobeSearchFilterValue to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of WardrobeSearchFilterValue
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $WardrobeSearchFilterValueCopyWith<WardrobeSearchFilterValue> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $WardrobeSearchFilterValueCopyWith<$Res> {
  factory $WardrobeSearchFilterValueCopyWith(
    WardrobeSearchFilterValue value,
    $Res Function(WardrobeSearchFilterValue) then,
  ) = _$WardrobeSearchFilterValueCopyWithImpl<$Res, WardrobeSearchFilterValue>;
  @useResult
  $Res call({String op, Object? value, List<Object?>? values});
}

/// @nodoc
class _$WardrobeSearchFilterValueCopyWithImpl<
  $Res,
  $Val extends WardrobeSearchFilterValue
>
    implements $WardrobeSearchFilterValueCopyWith<$Res> {
  _$WardrobeSearchFilterValueCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of WardrobeSearchFilterValue
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? op = null,
    Object? value = freezed,
    Object? values = freezed,
  }) {
    return _then(
      _value.copyWith(
            op: null == op
                ? _value.op
                : op // ignore: cast_nullable_to_non_nullable
                      as String,
            value: freezed == value ? _value.value : value,
            values: freezed == values
                ? _value.values
                : values // ignore: cast_nullable_to_non_nullable
                      as List<Object?>?,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$WardrobeSearchFilterValueImplCopyWith<$Res>
    implements $WardrobeSearchFilterValueCopyWith<$Res> {
  factory _$$WardrobeSearchFilterValueImplCopyWith(
    _$WardrobeSearchFilterValueImpl value,
    $Res Function(_$WardrobeSearchFilterValueImpl) then,
  ) = __$$WardrobeSearchFilterValueImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({String op, Object? value, List<Object?>? values});
}

/// @nodoc
class __$$WardrobeSearchFilterValueImplCopyWithImpl<$Res>
    extends
        _$WardrobeSearchFilterValueCopyWithImpl<
          $Res,
          _$WardrobeSearchFilterValueImpl
        >
    implements _$$WardrobeSearchFilterValueImplCopyWith<$Res> {
  __$$WardrobeSearchFilterValueImplCopyWithImpl(
    _$WardrobeSearchFilterValueImpl _value,
    $Res Function(_$WardrobeSearchFilterValueImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of WardrobeSearchFilterValue
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? op = null,
    Object? value = freezed,
    Object? values = freezed,
  }) {
    return _then(
      _$WardrobeSearchFilterValueImpl(
        op: null == op
            ? _value.op
            : op // ignore: cast_nullable_to_non_nullable
                  as String,
        value: freezed == value ? _value.value : value,
        values: freezed == values
            ? _value._values
            : values // ignore: cast_nullable_to_non_nullable
                  as List<Object?>?,
      ),
    );
  }
}

/// @nodoc

@JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
class _$WardrobeSearchFilterValueImpl implements _WardrobeSearchFilterValue {
  const _$WardrobeSearchFilterValueImpl({
    required this.op,
    this.value,
    final List<Object?>? values,
  }) : _values = values;

  factory _$WardrobeSearchFilterValueImpl.fromJson(Map<String, dynamic> json) =>
      _$$WardrobeSearchFilterValueImplFromJson(json);

  @override
  final String op;
  @override
  final Object? value;
  final List<Object?>? _values;
  @override
  List<Object?>? get values {
    final value = _values;
    if (value == null) return null;
    if (_values is EqualUnmodifiableListView) return _values;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(value);
  }

  @override
  String toString() {
    return 'WardrobeSearchFilterValue(op: $op, value: $value, values: $values)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$WardrobeSearchFilterValueImpl &&
            (identical(other.op, op) || other.op == op) &&
            const DeepCollectionEquality().equals(other.value, value) &&
            const DeepCollectionEquality().equals(other._values, _values));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    op,
    const DeepCollectionEquality().hash(value),
    const DeepCollectionEquality().hash(_values),
  );

  /// Create a copy of WardrobeSearchFilterValue
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$WardrobeSearchFilterValueImplCopyWith<_$WardrobeSearchFilterValueImpl>
  get copyWith =>
      __$$WardrobeSearchFilterValueImplCopyWithImpl<
        _$WardrobeSearchFilterValueImpl
      >(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$WardrobeSearchFilterValueImplToJson(this);
  }
}

abstract class _WardrobeSearchFilterValue implements WardrobeSearchFilterValue {
  const factory _WardrobeSearchFilterValue({
    required final String op,
    final Object? value,
    final List<Object?>? values,
  }) = _$WardrobeSearchFilterValueImpl;

  factory _WardrobeSearchFilterValue.fromJson(Map<String, dynamic> json) =
      _$WardrobeSearchFilterValueImpl.fromJson;

  @override
  String get op;
  @override
  Object? get value;
  @override
  List<Object?>? get values;

  /// Create a copy of WardrobeSearchFilterValue
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$WardrobeSearchFilterValueImplCopyWith<_$WardrobeSearchFilterValueImpl>
  get copyWith => throw _privateConstructorUsedError;
}

WardrobeSearchSort _$WardrobeSearchSortFromJson(Map<String, dynamic> json) {
  return _WardrobeSearchSort.fromJson(json);
}

/// @nodoc
mixin _$WardrobeSearchSort {
  String? get field => throw _privateConstructorUsedError;
  String? get direction => throw _privateConstructorUsedError;

  /// Serializes this WardrobeSearchSort to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of WardrobeSearchSort
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $WardrobeSearchSortCopyWith<WardrobeSearchSort> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $WardrobeSearchSortCopyWith<$Res> {
  factory $WardrobeSearchSortCopyWith(
    WardrobeSearchSort value,
    $Res Function(WardrobeSearchSort) then,
  ) = _$WardrobeSearchSortCopyWithImpl<$Res, WardrobeSearchSort>;
  @useResult
  $Res call({String? field, String? direction});
}

/// @nodoc
class _$WardrobeSearchSortCopyWithImpl<$Res, $Val extends WardrobeSearchSort>
    implements $WardrobeSearchSortCopyWith<$Res> {
  _$WardrobeSearchSortCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of WardrobeSearchSort
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? field = freezed, Object? direction = freezed}) {
    return _then(
      _value.copyWith(
            field: freezed == field
                ? _value.field
                : field // ignore: cast_nullable_to_non_nullable
                      as String?,
            direction: freezed == direction
                ? _value.direction
                : direction // ignore: cast_nullable_to_non_nullable
                      as String?,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$WardrobeSearchSortImplCopyWith<$Res>
    implements $WardrobeSearchSortCopyWith<$Res> {
  factory _$$WardrobeSearchSortImplCopyWith(
    _$WardrobeSearchSortImpl value,
    $Res Function(_$WardrobeSearchSortImpl) then,
  ) = __$$WardrobeSearchSortImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({String? field, String? direction});
}

/// @nodoc
class __$$WardrobeSearchSortImplCopyWithImpl<$Res>
    extends _$WardrobeSearchSortCopyWithImpl<$Res, _$WardrobeSearchSortImpl>
    implements _$$WardrobeSearchSortImplCopyWith<$Res> {
  __$$WardrobeSearchSortImplCopyWithImpl(
    _$WardrobeSearchSortImpl _value,
    $Res Function(_$WardrobeSearchSortImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of WardrobeSearchSort
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? field = freezed, Object? direction = freezed}) {
    return _then(
      _$WardrobeSearchSortImpl(
        field: freezed == field
            ? _value.field
            : field // ignore: cast_nullable_to_non_nullable
                  as String?,
        direction: freezed == direction
            ? _value.direction
            : direction // ignore: cast_nullable_to_non_nullable
                  as String?,
      ),
    );
  }
}

/// @nodoc

@JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
class _$WardrobeSearchSortImpl implements _WardrobeSearchSort {
  const _$WardrobeSearchSortImpl({this.field, this.direction});

  factory _$WardrobeSearchSortImpl.fromJson(Map<String, dynamic> json) =>
      _$$WardrobeSearchSortImplFromJson(json);

  @override
  final String? field;
  @override
  final String? direction;

  @override
  String toString() {
    return 'WardrobeSearchSort(field: $field, direction: $direction)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$WardrobeSearchSortImpl &&
            (identical(other.field, field) || other.field == field) &&
            (identical(other.direction, direction) ||
                other.direction == direction));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, field, direction);

  /// Create a copy of WardrobeSearchSort
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$WardrobeSearchSortImplCopyWith<_$WardrobeSearchSortImpl> get copyWith =>
      __$$WardrobeSearchSortImplCopyWithImpl<_$WardrobeSearchSortImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$WardrobeSearchSortImplToJson(this);
  }
}

abstract class _WardrobeSearchSort implements WardrobeSearchSort {
  const factory _WardrobeSearchSort({
    final String? field,
    final String? direction,
  }) = _$WardrobeSearchSortImpl;

  factory _WardrobeSearchSort.fromJson(Map<String, dynamic> json) =
      _$WardrobeSearchSortImpl.fromJson;

  @override
  String? get field;
  @override
  String? get direction;

  /// Create a copy of WardrobeSearchSort
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$WardrobeSearchSortImplCopyWith<_$WardrobeSearchSortImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

WardrobeSearchRequest _$WardrobeSearchRequestFromJson(
  Map<String, dynamic> json,
) {
  return _WardrobeSearchRequest.fromJson(json);
}

/// @nodoc
mixin _$WardrobeSearchRequest {
  String? get query => throw _privateConstructorUsedError;
  Map<String, WardrobeSearchFilterValue>? get filters =>
      throw _privateConstructorUsedError;
  WardrobeSearchSort? get sort => throw _privateConstructorUsedError;
  int? get limit => throw _privateConstructorUsedError;
  String? get cursor => throw _privateConstructorUsedError;

  /// Serializes this WardrobeSearchRequest to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of WardrobeSearchRequest
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $WardrobeSearchRequestCopyWith<WardrobeSearchRequest> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $WardrobeSearchRequestCopyWith<$Res> {
  factory $WardrobeSearchRequestCopyWith(
    WardrobeSearchRequest value,
    $Res Function(WardrobeSearchRequest) then,
  ) = _$WardrobeSearchRequestCopyWithImpl<$Res, WardrobeSearchRequest>;
  @useResult
  $Res call({
    String? query,
    Map<String, WardrobeSearchFilterValue>? filters,
    WardrobeSearchSort? sort,
    int? limit,
    String? cursor,
  });

  $WardrobeSearchSortCopyWith<$Res>? get sort;
}

/// @nodoc
class _$WardrobeSearchRequestCopyWithImpl<
  $Res,
  $Val extends WardrobeSearchRequest
>
    implements $WardrobeSearchRequestCopyWith<$Res> {
  _$WardrobeSearchRequestCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of WardrobeSearchRequest
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? query = freezed,
    Object? filters = freezed,
    Object? sort = freezed,
    Object? limit = freezed,
    Object? cursor = freezed,
  }) {
    return _then(
      _value.copyWith(
            query: freezed == query
                ? _value.query
                : query // ignore: cast_nullable_to_non_nullable
                      as String?,
            filters: freezed == filters
                ? _value.filters
                : filters // ignore: cast_nullable_to_non_nullable
                      as Map<String, WardrobeSearchFilterValue>?,
            sort: freezed == sort
                ? _value.sort
                : sort // ignore: cast_nullable_to_non_nullable
                      as WardrobeSearchSort?,
            limit: freezed == limit
                ? _value.limit
                : limit // ignore: cast_nullable_to_non_nullable
                      as int?,
            cursor: freezed == cursor
                ? _value.cursor
                : cursor // ignore: cast_nullable_to_non_nullable
                      as String?,
          )
          as $Val,
    );
  }

  /// Create a copy of WardrobeSearchRequest
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $WardrobeSearchSortCopyWith<$Res>? get sort {
    if (_value.sort == null) {
      return null;
    }

    return $WardrobeSearchSortCopyWith<$Res>(_value.sort!, (value) {
      return _then(_value.copyWith(sort: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$WardrobeSearchRequestImplCopyWith<$Res>
    implements $WardrobeSearchRequestCopyWith<$Res> {
  factory _$$WardrobeSearchRequestImplCopyWith(
    _$WardrobeSearchRequestImpl value,
    $Res Function(_$WardrobeSearchRequestImpl) then,
  ) = __$$WardrobeSearchRequestImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    String? query,
    Map<String, WardrobeSearchFilterValue>? filters,
    WardrobeSearchSort? sort,
    int? limit,
    String? cursor,
  });

  @override
  $WardrobeSearchSortCopyWith<$Res>? get sort;
}

/// @nodoc
class __$$WardrobeSearchRequestImplCopyWithImpl<$Res>
    extends
        _$WardrobeSearchRequestCopyWithImpl<$Res, _$WardrobeSearchRequestImpl>
    implements _$$WardrobeSearchRequestImplCopyWith<$Res> {
  __$$WardrobeSearchRequestImplCopyWithImpl(
    _$WardrobeSearchRequestImpl _value,
    $Res Function(_$WardrobeSearchRequestImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of WardrobeSearchRequest
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? query = freezed,
    Object? filters = freezed,
    Object? sort = freezed,
    Object? limit = freezed,
    Object? cursor = freezed,
  }) {
    return _then(
      _$WardrobeSearchRequestImpl(
        query: freezed == query
            ? _value.query
            : query // ignore: cast_nullable_to_non_nullable
                  as String?,
        filters: freezed == filters
            ? _value._filters
            : filters // ignore: cast_nullable_to_non_nullable
                  as Map<String, WardrobeSearchFilterValue>?,
        sort: freezed == sort
            ? _value.sort
            : sort // ignore: cast_nullable_to_non_nullable
                  as WardrobeSearchSort?,
        limit: freezed == limit
            ? _value.limit
            : limit // ignore: cast_nullable_to_non_nullable
                  as int?,
        cursor: freezed == cursor
            ? _value.cursor
            : cursor // ignore: cast_nullable_to_non_nullable
                  as String?,
      ),
    );
  }
}

/// @nodoc

@JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
class _$WardrobeSearchRequestImpl implements _WardrobeSearchRequest {
  const _$WardrobeSearchRequestImpl({
    this.query,
    final Map<String, WardrobeSearchFilterValue>? filters,
    this.sort,
    this.limit,
    this.cursor,
  }) : _filters = filters;

  factory _$WardrobeSearchRequestImpl.fromJson(Map<String, dynamic> json) =>
      _$$WardrobeSearchRequestImplFromJson(json);

  @override
  final String? query;
  final Map<String, WardrobeSearchFilterValue>? _filters;
  @override
  Map<String, WardrobeSearchFilterValue>? get filters {
    final value = _filters;
    if (value == null) return null;
    if (_filters is EqualUnmodifiableMapView) return _filters;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableMapView(value);
  }

  @override
  final WardrobeSearchSort? sort;
  @override
  final int? limit;
  @override
  final String? cursor;

  @override
  String toString() {
    return 'WardrobeSearchRequest(query: $query, filters: $filters, sort: $sort, limit: $limit, cursor: $cursor)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$WardrobeSearchRequestImpl &&
            (identical(other.query, query) || other.query == query) &&
            const DeepCollectionEquality().equals(other._filters, _filters) &&
            (identical(other.sort, sort) || other.sort == sort) &&
            (identical(other.limit, limit) || other.limit == limit) &&
            (identical(other.cursor, cursor) || other.cursor == cursor));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    query,
    const DeepCollectionEquality().hash(_filters),
    sort,
    limit,
    cursor,
  );

  /// Create a copy of WardrobeSearchRequest
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$WardrobeSearchRequestImplCopyWith<_$WardrobeSearchRequestImpl>
  get copyWith =>
      __$$WardrobeSearchRequestImplCopyWithImpl<_$WardrobeSearchRequestImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$WardrobeSearchRequestImplToJson(this);
  }
}

abstract class _WardrobeSearchRequest implements WardrobeSearchRequest {
  const factory _WardrobeSearchRequest({
    final String? query,
    final Map<String, WardrobeSearchFilterValue>? filters,
    final WardrobeSearchSort? sort,
    final int? limit,
    final String? cursor,
  }) = _$WardrobeSearchRequestImpl;

  factory _WardrobeSearchRequest.fromJson(Map<String, dynamic> json) =
      _$WardrobeSearchRequestImpl.fromJson;

  @override
  String? get query;
  @override
  Map<String, WardrobeSearchFilterValue>? get filters;
  @override
  WardrobeSearchSort? get sort;
  @override
  int? get limit;
  @override
  String? get cursor;

  /// Create a copy of WardrobeSearchRequest
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$WardrobeSearchRequestImplCopyWith<_$WardrobeSearchRequestImpl>
  get copyWith => throw _privateConstructorUsedError;
}

WardrobeSearchHit _$WardrobeSearchHitFromJson(Map<String, dynamic> json) {
  return _WardrobeSearchHit.fromJson(json);
}

/// @nodoc
mixin _$WardrobeSearchHit {
  String get itemId => throw _privateConstructorUsedError;
  String get name => throw _privateConstructorUsedError;
  String? get wardrobeType => throw _privateConstructorUsedError;
  String? get category => throw _privateConstructorUsedError;
  String? get primaryColor => throw _privateConstructorUsedError;
  double get score => throw _privateConstructorUsedError;
  String? get highlight => throw _privateConstructorUsedError;

  /// Serializes this WardrobeSearchHit to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of WardrobeSearchHit
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $WardrobeSearchHitCopyWith<WardrobeSearchHit> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $WardrobeSearchHitCopyWith<$Res> {
  factory $WardrobeSearchHitCopyWith(
    WardrobeSearchHit value,
    $Res Function(WardrobeSearchHit) then,
  ) = _$WardrobeSearchHitCopyWithImpl<$Res, WardrobeSearchHit>;
  @useResult
  $Res call({
    String itemId,
    String name,
    String? wardrobeType,
    String? category,
    String? primaryColor,
    double score,
    String? highlight,
  });
}

/// @nodoc
class _$WardrobeSearchHitCopyWithImpl<$Res, $Val extends WardrobeSearchHit>
    implements $WardrobeSearchHitCopyWith<$Res> {
  _$WardrobeSearchHitCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of WardrobeSearchHit
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? itemId = null,
    Object? name = null,
    Object? wardrobeType = freezed,
    Object? category = freezed,
    Object? primaryColor = freezed,
    Object? score = null,
    Object? highlight = freezed,
  }) {
    return _then(
      _value.copyWith(
            itemId: null == itemId
                ? _value.itemId
                : itemId // ignore: cast_nullable_to_non_nullable
                      as String,
            name: null == name
                ? _value.name
                : name // ignore: cast_nullable_to_non_nullable
                      as String,
            wardrobeType: freezed == wardrobeType
                ? _value.wardrobeType
                : wardrobeType // ignore: cast_nullable_to_non_nullable
                      as String?,
            category: freezed == category
                ? _value.category
                : category // ignore: cast_nullable_to_non_nullable
                      as String?,
            primaryColor: freezed == primaryColor
                ? _value.primaryColor
                : primaryColor // ignore: cast_nullable_to_non_nullable
                      as String?,
            score: null == score
                ? _value.score
                : score // ignore: cast_nullable_to_non_nullable
                      as double,
            highlight: freezed == highlight
                ? _value.highlight
                : highlight // ignore: cast_nullable_to_non_nullable
                      as String?,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$WardrobeSearchHitImplCopyWith<$Res>
    implements $WardrobeSearchHitCopyWith<$Res> {
  factory _$$WardrobeSearchHitImplCopyWith(
    _$WardrobeSearchHitImpl value,
    $Res Function(_$WardrobeSearchHitImpl) then,
  ) = __$$WardrobeSearchHitImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    String itemId,
    String name,
    String? wardrobeType,
    String? category,
    String? primaryColor,
    double score,
    String? highlight,
  });
}

/// @nodoc
class __$$WardrobeSearchHitImplCopyWithImpl<$Res>
    extends _$WardrobeSearchHitCopyWithImpl<$Res, _$WardrobeSearchHitImpl>
    implements _$$WardrobeSearchHitImplCopyWith<$Res> {
  __$$WardrobeSearchHitImplCopyWithImpl(
    _$WardrobeSearchHitImpl _value,
    $Res Function(_$WardrobeSearchHitImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of WardrobeSearchHit
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? itemId = null,
    Object? name = null,
    Object? wardrobeType = freezed,
    Object? category = freezed,
    Object? primaryColor = freezed,
    Object? score = null,
    Object? highlight = freezed,
  }) {
    return _then(
      _$WardrobeSearchHitImpl(
        itemId: null == itemId
            ? _value.itemId
            : itemId // ignore: cast_nullable_to_non_nullable
                  as String,
        name: null == name
            ? _value.name
            : name // ignore: cast_nullable_to_non_nullable
                  as String,
        wardrobeType: freezed == wardrobeType
            ? _value.wardrobeType
            : wardrobeType // ignore: cast_nullable_to_non_nullable
                  as String?,
        category: freezed == category
            ? _value.category
            : category // ignore: cast_nullable_to_non_nullable
                  as String?,
        primaryColor: freezed == primaryColor
            ? _value.primaryColor
            : primaryColor // ignore: cast_nullable_to_non_nullable
                  as String?,
        score: null == score
            ? _value.score
            : score // ignore: cast_nullable_to_non_nullable
                  as double,
        highlight: freezed == highlight
            ? _value.highlight
            : highlight // ignore: cast_nullable_to_non_nullable
                  as String?,
      ),
    );
  }
}

/// @nodoc

@JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
class _$WardrobeSearchHitImpl implements _WardrobeSearchHit {
  const _$WardrobeSearchHitImpl({
    required this.itemId,
    required this.name,
    this.wardrobeType,
    this.category,
    this.primaryColor,
    this.score = 0,
    this.highlight,
  });

  factory _$WardrobeSearchHitImpl.fromJson(Map<String, dynamic> json) =>
      _$$WardrobeSearchHitImplFromJson(json);

  @override
  final String itemId;
  @override
  final String name;
  @override
  final String? wardrobeType;
  @override
  final String? category;
  @override
  final String? primaryColor;
  @override
  @JsonKey()
  final double score;
  @override
  final String? highlight;

  @override
  String toString() {
    return 'WardrobeSearchHit(itemId: $itemId, name: $name, wardrobeType: $wardrobeType, category: $category, primaryColor: $primaryColor, score: $score, highlight: $highlight)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$WardrobeSearchHitImpl &&
            (identical(other.itemId, itemId) || other.itemId == itemId) &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.wardrobeType, wardrobeType) ||
                other.wardrobeType == wardrobeType) &&
            (identical(other.category, category) ||
                other.category == category) &&
            (identical(other.primaryColor, primaryColor) ||
                other.primaryColor == primaryColor) &&
            (identical(other.score, score) || other.score == score) &&
            (identical(other.highlight, highlight) ||
                other.highlight == highlight));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    itemId,
    name,
    wardrobeType,
    category,
    primaryColor,
    score,
    highlight,
  );

  /// Create a copy of WardrobeSearchHit
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$WardrobeSearchHitImplCopyWith<_$WardrobeSearchHitImpl> get copyWith =>
      __$$WardrobeSearchHitImplCopyWithImpl<_$WardrobeSearchHitImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$WardrobeSearchHitImplToJson(this);
  }
}

abstract class _WardrobeSearchHit implements WardrobeSearchHit {
  const factory _WardrobeSearchHit({
    required final String itemId,
    required final String name,
    final String? wardrobeType,
    final String? category,
    final String? primaryColor,
    final double score,
    final String? highlight,
  }) = _$WardrobeSearchHitImpl;

  factory _WardrobeSearchHit.fromJson(Map<String, dynamic> json) =
      _$WardrobeSearchHitImpl.fromJson;

  @override
  String get itemId;
  @override
  String get name;
  @override
  String? get wardrobeType;
  @override
  String? get category;
  @override
  String? get primaryColor;
  @override
  double get score;
  @override
  String? get highlight;

  /// Create a copy of WardrobeSearchHit
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$WardrobeSearchHitImplCopyWith<_$WardrobeSearchHitImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

WardrobeSearchResponse _$WardrobeSearchResponseFromJson(
  Map<String, dynamic> json,
) {
  return _WardrobeSearchResponse.fromJson(json);
}

/// @nodoc
mixin _$WardrobeSearchResponse {
  List<WardrobeSearchHit> get hits => throw _privateConstructorUsedError;
  String? get nextCursor => throw _privateConstructorUsedError;

  /// Serializes this WardrobeSearchResponse to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of WardrobeSearchResponse
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $WardrobeSearchResponseCopyWith<WardrobeSearchResponse> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $WardrobeSearchResponseCopyWith<$Res> {
  factory $WardrobeSearchResponseCopyWith(
    WardrobeSearchResponse value,
    $Res Function(WardrobeSearchResponse) then,
  ) = _$WardrobeSearchResponseCopyWithImpl<$Res, WardrobeSearchResponse>;
  @useResult
  $Res call({List<WardrobeSearchHit> hits, String? nextCursor});
}

/// @nodoc
class _$WardrobeSearchResponseCopyWithImpl<
  $Res,
  $Val extends WardrobeSearchResponse
>
    implements $WardrobeSearchResponseCopyWith<$Res> {
  _$WardrobeSearchResponseCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of WardrobeSearchResponse
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? hits = null, Object? nextCursor = freezed}) {
    return _then(
      _value.copyWith(
            hits: null == hits
                ? _value.hits
                : hits // ignore: cast_nullable_to_non_nullable
                      as List<WardrobeSearchHit>,
            nextCursor: freezed == nextCursor
                ? _value.nextCursor
                : nextCursor // ignore: cast_nullable_to_non_nullable
                      as String?,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$WardrobeSearchResponseImplCopyWith<$Res>
    implements $WardrobeSearchResponseCopyWith<$Res> {
  factory _$$WardrobeSearchResponseImplCopyWith(
    _$WardrobeSearchResponseImpl value,
    $Res Function(_$WardrobeSearchResponseImpl) then,
  ) = __$$WardrobeSearchResponseImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({List<WardrobeSearchHit> hits, String? nextCursor});
}

/// @nodoc
class __$$WardrobeSearchResponseImplCopyWithImpl<$Res>
    extends
        _$WardrobeSearchResponseCopyWithImpl<$Res, _$WardrobeSearchResponseImpl>
    implements _$$WardrobeSearchResponseImplCopyWith<$Res> {
  __$$WardrobeSearchResponseImplCopyWithImpl(
    _$WardrobeSearchResponseImpl _value,
    $Res Function(_$WardrobeSearchResponseImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of WardrobeSearchResponse
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? hits = null, Object? nextCursor = freezed}) {
    return _then(
      _$WardrobeSearchResponseImpl(
        hits: null == hits
            ? _value._hits
            : hits // ignore: cast_nullable_to_non_nullable
                  as List<WardrobeSearchHit>,
        nextCursor: freezed == nextCursor
            ? _value.nextCursor
            : nextCursor // ignore: cast_nullable_to_non_nullable
                  as String?,
      ),
    );
  }
}

/// @nodoc

@JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
class _$WardrobeSearchResponseImpl implements _WardrobeSearchResponse {
  const _$WardrobeSearchResponseImpl({
    final List<WardrobeSearchHit> hits = const <WardrobeSearchHit>[],
    this.nextCursor,
  }) : _hits = hits;

  factory _$WardrobeSearchResponseImpl.fromJson(Map<String, dynamic> json) =>
      _$$WardrobeSearchResponseImplFromJson(json);

  final List<WardrobeSearchHit> _hits;
  @override
  @JsonKey()
  List<WardrobeSearchHit> get hits {
    if (_hits is EqualUnmodifiableListView) return _hits;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_hits);
  }

  @override
  final String? nextCursor;

  @override
  String toString() {
    return 'WardrobeSearchResponse(hits: $hits, nextCursor: $nextCursor)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$WardrobeSearchResponseImpl &&
            const DeepCollectionEquality().equals(other._hits, _hits) &&
            (identical(other.nextCursor, nextCursor) ||
                other.nextCursor == nextCursor));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    const DeepCollectionEquality().hash(_hits),
    nextCursor,
  );

  /// Create a copy of WardrobeSearchResponse
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$WardrobeSearchResponseImplCopyWith<_$WardrobeSearchResponseImpl>
  get copyWith =>
      __$$WardrobeSearchResponseImplCopyWithImpl<_$WardrobeSearchResponseImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$WardrobeSearchResponseImplToJson(this);
  }
}

abstract class _WardrobeSearchResponse implements WardrobeSearchResponse {
  const factory _WardrobeSearchResponse({
    final List<WardrobeSearchHit> hits,
    final String? nextCursor,
  }) = _$WardrobeSearchResponseImpl;

  factory _WardrobeSearchResponse.fromJson(Map<String, dynamic> json) =
      _$WardrobeSearchResponseImpl.fromJson;

  @override
  List<WardrobeSearchHit> get hits;
  @override
  String? get nextCursor;

  /// Create a copy of WardrobeSearchResponse
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$WardrobeSearchResponseImplCopyWith<_$WardrobeSearchResponseImpl>
  get copyWith => throw _privateConstructorUsedError;
}

WardrobeSavedView _$WardrobeSavedViewFromJson(Map<String, dynamic> json) {
  return _WardrobeSavedView.fromJson(json);
}

/// @nodoc
mixin _$WardrobeSavedView {
  String get id => throw _privateConstructorUsedError;
  String get userId => throw _privateConstructorUsedError;
  String get groupId => throw _privateConstructorUsedError;
  String get name => throw _privateConstructorUsedError;
  String? get icon => throw _privateConstructorUsedError;
  int get position => throw _privateConstructorUsedError;
  bool get pinned => throw _privateConstructorUsedError;
  Map<String, dynamic> get filterSpec => throw _privateConstructorUsedError;
  bool get isBuiltin => throw _privateConstructorUsedError;

  /// Serializes this WardrobeSavedView to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of WardrobeSavedView
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $WardrobeSavedViewCopyWith<WardrobeSavedView> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $WardrobeSavedViewCopyWith<$Res> {
  factory $WardrobeSavedViewCopyWith(
    WardrobeSavedView value,
    $Res Function(WardrobeSavedView) then,
  ) = _$WardrobeSavedViewCopyWithImpl<$Res, WardrobeSavedView>;
  @useResult
  $Res call({
    String id,
    String userId,
    String groupId,
    String name,
    String? icon,
    int position,
    bool pinned,
    Map<String, dynamic> filterSpec,
    bool isBuiltin,
  });
}

/// @nodoc
class _$WardrobeSavedViewCopyWithImpl<$Res, $Val extends WardrobeSavedView>
    implements $WardrobeSavedViewCopyWith<$Res> {
  _$WardrobeSavedViewCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of WardrobeSavedView
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? userId = null,
    Object? groupId = null,
    Object? name = null,
    Object? icon = freezed,
    Object? position = null,
    Object? pinned = null,
    Object? filterSpec = null,
    Object? isBuiltin = null,
  }) {
    return _then(
      _value.copyWith(
            id: null == id
                ? _value.id
                : id // ignore: cast_nullable_to_non_nullable
                      as String,
            userId: null == userId
                ? _value.userId
                : userId // ignore: cast_nullable_to_non_nullable
                      as String,
            groupId: null == groupId
                ? _value.groupId
                : groupId // ignore: cast_nullable_to_non_nullable
                      as String,
            name: null == name
                ? _value.name
                : name // ignore: cast_nullable_to_non_nullable
                      as String,
            icon: freezed == icon
                ? _value.icon
                : icon // ignore: cast_nullable_to_non_nullable
                      as String?,
            position: null == position
                ? _value.position
                : position // ignore: cast_nullable_to_non_nullable
                      as int,
            pinned: null == pinned
                ? _value.pinned
                : pinned // ignore: cast_nullable_to_non_nullable
                      as bool,
            filterSpec: null == filterSpec
                ? _value.filterSpec
                : filterSpec // ignore: cast_nullable_to_non_nullable
                      as Map<String, dynamic>,
            isBuiltin: null == isBuiltin
                ? _value.isBuiltin
                : isBuiltin // ignore: cast_nullable_to_non_nullable
                      as bool,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$WardrobeSavedViewImplCopyWith<$Res>
    implements $WardrobeSavedViewCopyWith<$Res> {
  factory _$$WardrobeSavedViewImplCopyWith(
    _$WardrobeSavedViewImpl value,
    $Res Function(_$WardrobeSavedViewImpl) then,
  ) = __$$WardrobeSavedViewImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    String id,
    String userId,
    String groupId,
    String name,
    String? icon,
    int position,
    bool pinned,
    Map<String, dynamic> filterSpec,
    bool isBuiltin,
  });
}

/// @nodoc
class __$$WardrobeSavedViewImplCopyWithImpl<$Res>
    extends _$WardrobeSavedViewCopyWithImpl<$Res, _$WardrobeSavedViewImpl>
    implements _$$WardrobeSavedViewImplCopyWith<$Res> {
  __$$WardrobeSavedViewImplCopyWithImpl(
    _$WardrobeSavedViewImpl _value,
    $Res Function(_$WardrobeSavedViewImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of WardrobeSavedView
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? userId = null,
    Object? groupId = null,
    Object? name = null,
    Object? icon = freezed,
    Object? position = null,
    Object? pinned = null,
    Object? filterSpec = null,
    Object? isBuiltin = null,
  }) {
    return _then(
      _$WardrobeSavedViewImpl(
        id: null == id
            ? _value.id
            : id // ignore: cast_nullable_to_non_nullable
                  as String,
        userId: null == userId
            ? _value.userId
            : userId // ignore: cast_nullable_to_non_nullable
                  as String,
        groupId: null == groupId
            ? _value.groupId
            : groupId // ignore: cast_nullable_to_non_nullable
                  as String,
        name: null == name
            ? _value.name
            : name // ignore: cast_nullable_to_non_nullable
                  as String,
        icon: freezed == icon
            ? _value.icon
            : icon // ignore: cast_nullable_to_non_nullable
                  as String?,
        position: null == position
            ? _value.position
            : position // ignore: cast_nullable_to_non_nullable
                  as int,
        pinned: null == pinned
            ? _value.pinned
            : pinned // ignore: cast_nullable_to_non_nullable
                  as bool,
        filterSpec: null == filterSpec
            ? _value._filterSpec
            : filterSpec // ignore: cast_nullable_to_non_nullable
                  as Map<String, dynamic>,
        isBuiltin: null == isBuiltin
            ? _value.isBuiltin
            : isBuiltin // ignore: cast_nullable_to_non_nullable
                  as bool,
      ),
    );
  }
}

/// @nodoc

@JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
class _$WardrobeSavedViewImpl implements _WardrobeSavedView {
  const _$WardrobeSavedViewImpl({
    required this.id,
    required this.userId,
    required this.groupId,
    required this.name,
    this.icon,
    this.position = 0,
    this.pinned = false,
    final Map<String, dynamic> filterSpec = const <String, dynamic>{},
    this.isBuiltin = false,
  }) : _filterSpec = filterSpec;

  factory _$WardrobeSavedViewImpl.fromJson(Map<String, dynamic> json) =>
      _$$WardrobeSavedViewImplFromJson(json);

  @override
  final String id;
  @override
  final String userId;
  @override
  final String groupId;
  @override
  final String name;
  @override
  final String? icon;
  @override
  @JsonKey()
  final int position;
  @override
  @JsonKey()
  final bool pinned;
  final Map<String, dynamic> _filterSpec;
  @override
  @JsonKey()
  Map<String, dynamic> get filterSpec {
    if (_filterSpec is EqualUnmodifiableMapView) return _filterSpec;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableMapView(_filterSpec);
  }

  @override
  @JsonKey()
  final bool isBuiltin;

  @override
  String toString() {
    return 'WardrobeSavedView(id: $id, userId: $userId, groupId: $groupId, name: $name, icon: $icon, position: $position, pinned: $pinned, filterSpec: $filterSpec, isBuiltin: $isBuiltin)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$WardrobeSavedViewImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.userId, userId) || other.userId == userId) &&
            (identical(other.groupId, groupId) || other.groupId == groupId) &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.icon, icon) || other.icon == icon) &&
            (identical(other.position, position) ||
                other.position == position) &&
            (identical(other.pinned, pinned) || other.pinned == pinned) &&
            const DeepCollectionEquality().equals(
              other._filterSpec,
              _filterSpec,
            ) &&
            (identical(other.isBuiltin, isBuiltin) ||
                other.isBuiltin == isBuiltin));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    id,
    userId,
    groupId,
    name,
    icon,
    position,
    pinned,
    const DeepCollectionEquality().hash(_filterSpec),
    isBuiltin,
  );

  /// Create a copy of WardrobeSavedView
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$WardrobeSavedViewImplCopyWith<_$WardrobeSavedViewImpl> get copyWith =>
      __$$WardrobeSavedViewImplCopyWithImpl<_$WardrobeSavedViewImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$WardrobeSavedViewImplToJson(this);
  }
}

abstract class _WardrobeSavedView implements WardrobeSavedView {
  const factory _WardrobeSavedView({
    required final String id,
    required final String userId,
    required final String groupId,
    required final String name,
    final String? icon,
    final int position,
    final bool pinned,
    final Map<String, dynamic> filterSpec,
    final bool isBuiltin,
  }) = _$WardrobeSavedViewImpl;

  factory _WardrobeSavedView.fromJson(Map<String, dynamic> json) =
      _$WardrobeSavedViewImpl.fromJson;

  @override
  String get id;
  @override
  String get userId;
  @override
  String get groupId;
  @override
  String get name;
  @override
  String? get icon;
  @override
  int get position;
  @override
  bool get pinned;
  @override
  Map<String, dynamic> get filterSpec;
  @override
  bool get isBuiltin;

  /// Create a copy of WardrobeSavedView
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$WardrobeSavedViewImplCopyWith<_$WardrobeSavedViewImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

WardrobeSavedViewCreateRequest _$WardrobeSavedViewCreateRequestFromJson(
  Map<String, dynamic> json,
) {
  return _WardrobeSavedViewCreateRequest.fromJson(json);
}

/// @nodoc
mixin _$WardrobeSavedViewCreateRequest {
  String get name => throw _privateConstructorUsedError;
  String? get icon => throw _privateConstructorUsedError;
  bool? get pinned => throw _privateConstructorUsedError;
  Map<String, dynamic>? get filterSpec => throw _privateConstructorUsedError;

  /// Serializes this WardrobeSavedViewCreateRequest to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of WardrobeSavedViewCreateRequest
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $WardrobeSavedViewCreateRequestCopyWith<WardrobeSavedViewCreateRequest>
  get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $WardrobeSavedViewCreateRequestCopyWith<$Res> {
  factory $WardrobeSavedViewCreateRequestCopyWith(
    WardrobeSavedViewCreateRequest value,
    $Res Function(WardrobeSavedViewCreateRequest) then,
  ) =
      _$WardrobeSavedViewCreateRequestCopyWithImpl<
        $Res,
        WardrobeSavedViewCreateRequest
      >;
  @useResult
  $Res call({
    String name,
    String? icon,
    bool? pinned,
    Map<String, dynamic>? filterSpec,
  });
}

/// @nodoc
class _$WardrobeSavedViewCreateRequestCopyWithImpl<
  $Res,
  $Val extends WardrobeSavedViewCreateRequest
>
    implements $WardrobeSavedViewCreateRequestCopyWith<$Res> {
  _$WardrobeSavedViewCreateRequestCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of WardrobeSavedViewCreateRequest
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? name = null,
    Object? icon = freezed,
    Object? pinned = freezed,
    Object? filterSpec = freezed,
  }) {
    return _then(
      _value.copyWith(
            name: null == name
                ? _value.name
                : name // ignore: cast_nullable_to_non_nullable
                      as String,
            icon: freezed == icon
                ? _value.icon
                : icon // ignore: cast_nullable_to_non_nullable
                      as String?,
            pinned: freezed == pinned
                ? _value.pinned
                : pinned // ignore: cast_nullable_to_non_nullable
                      as bool?,
            filterSpec: freezed == filterSpec
                ? _value.filterSpec
                : filterSpec // ignore: cast_nullable_to_non_nullable
                      as Map<String, dynamic>?,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$WardrobeSavedViewCreateRequestImplCopyWith<$Res>
    implements $WardrobeSavedViewCreateRequestCopyWith<$Res> {
  factory _$$WardrobeSavedViewCreateRequestImplCopyWith(
    _$WardrobeSavedViewCreateRequestImpl value,
    $Res Function(_$WardrobeSavedViewCreateRequestImpl) then,
  ) = __$$WardrobeSavedViewCreateRequestImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    String name,
    String? icon,
    bool? pinned,
    Map<String, dynamic>? filterSpec,
  });
}

/// @nodoc
class __$$WardrobeSavedViewCreateRequestImplCopyWithImpl<$Res>
    extends
        _$WardrobeSavedViewCreateRequestCopyWithImpl<
          $Res,
          _$WardrobeSavedViewCreateRequestImpl
        >
    implements _$$WardrobeSavedViewCreateRequestImplCopyWith<$Res> {
  __$$WardrobeSavedViewCreateRequestImplCopyWithImpl(
    _$WardrobeSavedViewCreateRequestImpl _value,
    $Res Function(_$WardrobeSavedViewCreateRequestImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of WardrobeSavedViewCreateRequest
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? name = null,
    Object? icon = freezed,
    Object? pinned = freezed,
    Object? filterSpec = freezed,
  }) {
    return _then(
      _$WardrobeSavedViewCreateRequestImpl(
        name: null == name
            ? _value.name
            : name // ignore: cast_nullable_to_non_nullable
                  as String,
        icon: freezed == icon
            ? _value.icon
            : icon // ignore: cast_nullable_to_non_nullable
                  as String?,
        pinned: freezed == pinned
            ? _value.pinned
            : pinned // ignore: cast_nullable_to_non_nullable
                  as bool?,
        filterSpec: freezed == filterSpec
            ? _value._filterSpec
            : filterSpec // ignore: cast_nullable_to_non_nullable
                  as Map<String, dynamic>?,
      ),
    );
  }
}

/// @nodoc

@JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
class _$WardrobeSavedViewCreateRequestImpl
    implements _WardrobeSavedViewCreateRequest {
  const _$WardrobeSavedViewCreateRequestImpl({
    required this.name,
    this.icon,
    this.pinned,
    final Map<String, dynamic>? filterSpec,
  }) : _filterSpec = filterSpec;

  factory _$WardrobeSavedViewCreateRequestImpl.fromJson(
    Map<String, dynamic> json,
  ) => _$$WardrobeSavedViewCreateRequestImplFromJson(json);

  @override
  final String name;
  @override
  final String? icon;
  @override
  final bool? pinned;
  final Map<String, dynamic>? _filterSpec;
  @override
  Map<String, dynamic>? get filterSpec {
    final value = _filterSpec;
    if (value == null) return null;
    if (_filterSpec is EqualUnmodifiableMapView) return _filterSpec;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableMapView(value);
  }

  @override
  String toString() {
    return 'WardrobeSavedViewCreateRequest(name: $name, icon: $icon, pinned: $pinned, filterSpec: $filterSpec)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$WardrobeSavedViewCreateRequestImpl &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.icon, icon) || other.icon == icon) &&
            (identical(other.pinned, pinned) || other.pinned == pinned) &&
            const DeepCollectionEquality().equals(
              other._filterSpec,
              _filterSpec,
            ));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    name,
    icon,
    pinned,
    const DeepCollectionEquality().hash(_filterSpec),
  );

  /// Create a copy of WardrobeSavedViewCreateRequest
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$WardrobeSavedViewCreateRequestImplCopyWith<
    _$WardrobeSavedViewCreateRequestImpl
  >
  get copyWith =>
      __$$WardrobeSavedViewCreateRequestImplCopyWithImpl<
        _$WardrobeSavedViewCreateRequestImpl
      >(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$WardrobeSavedViewCreateRequestImplToJson(this);
  }
}

abstract class _WardrobeSavedViewCreateRequest
    implements WardrobeSavedViewCreateRequest {
  const factory _WardrobeSavedViewCreateRequest({
    required final String name,
    final String? icon,
    final bool? pinned,
    final Map<String, dynamic>? filterSpec,
  }) = _$WardrobeSavedViewCreateRequestImpl;

  factory _WardrobeSavedViewCreateRequest.fromJson(Map<String, dynamic> json) =
      _$WardrobeSavedViewCreateRequestImpl.fromJson;

  @override
  String get name;
  @override
  String? get icon;
  @override
  bool? get pinned;
  @override
  Map<String, dynamic>? get filterSpec;

  /// Create a copy of WardrobeSavedViewCreateRequest
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$WardrobeSavedViewCreateRequestImplCopyWith<
    _$WardrobeSavedViewCreateRequestImpl
  >
  get copyWith => throw _privateConstructorUsedError;
}

WardrobeSavedViewUpdateRequest _$WardrobeSavedViewUpdateRequestFromJson(
  Map<String, dynamic> json,
) {
  return _WardrobeSavedViewUpdateRequest.fromJson(json);
}

/// @nodoc
mixin _$WardrobeSavedViewUpdateRequest {
  String? get name => throw _privateConstructorUsedError;
  String? get icon => throw _privateConstructorUsedError;
  bool? get pinned => throw _privateConstructorUsedError;
  Map<String, dynamic>? get filterSpec => throw _privateConstructorUsedError;

  /// Serializes this WardrobeSavedViewUpdateRequest to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of WardrobeSavedViewUpdateRequest
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $WardrobeSavedViewUpdateRequestCopyWith<WardrobeSavedViewUpdateRequest>
  get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $WardrobeSavedViewUpdateRequestCopyWith<$Res> {
  factory $WardrobeSavedViewUpdateRequestCopyWith(
    WardrobeSavedViewUpdateRequest value,
    $Res Function(WardrobeSavedViewUpdateRequest) then,
  ) =
      _$WardrobeSavedViewUpdateRequestCopyWithImpl<
        $Res,
        WardrobeSavedViewUpdateRequest
      >;
  @useResult
  $Res call({
    String? name,
    String? icon,
    bool? pinned,
    Map<String, dynamic>? filterSpec,
  });
}

/// @nodoc
class _$WardrobeSavedViewUpdateRequestCopyWithImpl<
  $Res,
  $Val extends WardrobeSavedViewUpdateRequest
>
    implements $WardrobeSavedViewUpdateRequestCopyWith<$Res> {
  _$WardrobeSavedViewUpdateRequestCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of WardrobeSavedViewUpdateRequest
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? name = freezed,
    Object? icon = freezed,
    Object? pinned = freezed,
    Object? filterSpec = freezed,
  }) {
    return _then(
      _value.copyWith(
            name: freezed == name
                ? _value.name
                : name // ignore: cast_nullable_to_non_nullable
                      as String?,
            icon: freezed == icon
                ? _value.icon
                : icon // ignore: cast_nullable_to_non_nullable
                      as String?,
            pinned: freezed == pinned
                ? _value.pinned
                : pinned // ignore: cast_nullable_to_non_nullable
                      as bool?,
            filterSpec: freezed == filterSpec
                ? _value.filterSpec
                : filterSpec // ignore: cast_nullable_to_non_nullable
                      as Map<String, dynamic>?,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$WardrobeSavedViewUpdateRequestImplCopyWith<$Res>
    implements $WardrobeSavedViewUpdateRequestCopyWith<$Res> {
  factory _$$WardrobeSavedViewUpdateRequestImplCopyWith(
    _$WardrobeSavedViewUpdateRequestImpl value,
    $Res Function(_$WardrobeSavedViewUpdateRequestImpl) then,
  ) = __$$WardrobeSavedViewUpdateRequestImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    String? name,
    String? icon,
    bool? pinned,
    Map<String, dynamic>? filterSpec,
  });
}

/// @nodoc
class __$$WardrobeSavedViewUpdateRequestImplCopyWithImpl<$Res>
    extends
        _$WardrobeSavedViewUpdateRequestCopyWithImpl<
          $Res,
          _$WardrobeSavedViewUpdateRequestImpl
        >
    implements _$$WardrobeSavedViewUpdateRequestImplCopyWith<$Res> {
  __$$WardrobeSavedViewUpdateRequestImplCopyWithImpl(
    _$WardrobeSavedViewUpdateRequestImpl _value,
    $Res Function(_$WardrobeSavedViewUpdateRequestImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of WardrobeSavedViewUpdateRequest
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? name = freezed,
    Object? icon = freezed,
    Object? pinned = freezed,
    Object? filterSpec = freezed,
  }) {
    return _then(
      _$WardrobeSavedViewUpdateRequestImpl(
        name: freezed == name
            ? _value.name
            : name // ignore: cast_nullable_to_non_nullable
                  as String?,
        icon: freezed == icon
            ? _value.icon
            : icon // ignore: cast_nullable_to_non_nullable
                  as String?,
        pinned: freezed == pinned
            ? _value.pinned
            : pinned // ignore: cast_nullable_to_non_nullable
                  as bool?,
        filterSpec: freezed == filterSpec
            ? _value._filterSpec
            : filterSpec // ignore: cast_nullable_to_non_nullable
                  as Map<String, dynamic>?,
      ),
    );
  }
}

/// @nodoc

@JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
class _$WardrobeSavedViewUpdateRequestImpl
    implements _WardrobeSavedViewUpdateRequest {
  const _$WardrobeSavedViewUpdateRequestImpl({
    this.name,
    this.icon,
    this.pinned,
    final Map<String, dynamic>? filterSpec,
  }) : _filterSpec = filterSpec;

  factory _$WardrobeSavedViewUpdateRequestImpl.fromJson(
    Map<String, dynamic> json,
  ) => _$$WardrobeSavedViewUpdateRequestImplFromJson(json);

  @override
  final String? name;
  @override
  final String? icon;
  @override
  final bool? pinned;
  final Map<String, dynamic>? _filterSpec;
  @override
  Map<String, dynamic>? get filterSpec {
    final value = _filterSpec;
    if (value == null) return null;
    if (_filterSpec is EqualUnmodifiableMapView) return _filterSpec;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableMapView(value);
  }

  @override
  String toString() {
    return 'WardrobeSavedViewUpdateRequest(name: $name, icon: $icon, pinned: $pinned, filterSpec: $filterSpec)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$WardrobeSavedViewUpdateRequestImpl &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.icon, icon) || other.icon == icon) &&
            (identical(other.pinned, pinned) || other.pinned == pinned) &&
            const DeepCollectionEquality().equals(
              other._filterSpec,
              _filterSpec,
            ));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    name,
    icon,
    pinned,
    const DeepCollectionEquality().hash(_filterSpec),
  );

  /// Create a copy of WardrobeSavedViewUpdateRequest
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$WardrobeSavedViewUpdateRequestImplCopyWith<
    _$WardrobeSavedViewUpdateRequestImpl
  >
  get copyWith =>
      __$$WardrobeSavedViewUpdateRequestImplCopyWithImpl<
        _$WardrobeSavedViewUpdateRequestImpl
      >(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$WardrobeSavedViewUpdateRequestImplToJson(this);
  }
}

abstract class _WardrobeSavedViewUpdateRequest
    implements WardrobeSavedViewUpdateRequest {
  const factory _WardrobeSavedViewUpdateRequest({
    final String? name,
    final String? icon,
    final bool? pinned,
    final Map<String, dynamic>? filterSpec,
  }) = _$WardrobeSavedViewUpdateRequestImpl;

  factory _WardrobeSavedViewUpdateRequest.fromJson(Map<String, dynamic> json) =
      _$WardrobeSavedViewUpdateRequestImpl.fromJson;

  @override
  String? get name;
  @override
  String? get icon;
  @override
  bool? get pinned;
  @override
  Map<String, dynamic>? get filterSpec;

  /// Create a copy of WardrobeSavedViewUpdateRequest
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$WardrobeSavedViewUpdateRequestImplCopyWith<
    _$WardrobeSavedViewUpdateRequestImpl
  >
  get copyWith => throw _privateConstructorUsedError;
}

WardrobeSavedViewReorderRequest _$WardrobeSavedViewReorderRequestFromJson(
  Map<String, dynamic> json,
) {
  return _WardrobeSavedViewReorderRequest.fromJson(json);
}

/// @nodoc
mixin _$WardrobeSavedViewReorderRequest {
  List<String> get ids => throw _privateConstructorUsedError;

  /// Serializes this WardrobeSavedViewReorderRequest to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of WardrobeSavedViewReorderRequest
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $WardrobeSavedViewReorderRequestCopyWith<WardrobeSavedViewReorderRequest>
  get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $WardrobeSavedViewReorderRequestCopyWith<$Res> {
  factory $WardrobeSavedViewReorderRequestCopyWith(
    WardrobeSavedViewReorderRequest value,
    $Res Function(WardrobeSavedViewReorderRequest) then,
  ) =
      _$WardrobeSavedViewReorderRequestCopyWithImpl<
        $Res,
        WardrobeSavedViewReorderRequest
      >;
  @useResult
  $Res call({List<String> ids});
}

/// @nodoc
class _$WardrobeSavedViewReorderRequestCopyWithImpl<
  $Res,
  $Val extends WardrobeSavedViewReorderRequest
>
    implements $WardrobeSavedViewReorderRequestCopyWith<$Res> {
  _$WardrobeSavedViewReorderRequestCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of WardrobeSavedViewReorderRequest
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? ids = null}) {
    return _then(
      _value.copyWith(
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
abstract class _$$WardrobeSavedViewReorderRequestImplCopyWith<$Res>
    implements $WardrobeSavedViewReorderRequestCopyWith<$Res> {
  factory _$$WardrobeSavedViewReorderRequestImplCopyWith(
    _$WardrobeSavedViewReorderRequestImpl value,
    $Res Function(_$WardrobeSavedViewReorderRequestImpl) then,
  ) = __$$WardrobeSavedViewReorderRequestImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({List<String> ids});
}

/// @nodoc
class __$$WardrobeSavedViewReorderRequestImplCopyWithImpl<$Res>
    extends
        _$WardrobeSavedViewReorderRequestCopyWithImpl<
          $Res,
          _$WardrobeSavedViewReorderRequestImpl
        >
    implements _$$WardrobeSavedViewReorderRequestImplCopyWith<$Res> {
  __$$WardrobeSavedViewReorderRequestImplCopyWithImpl(
    _$WardrobeSavedViewReorderRequestImpl _value,
    $Res Function(_$WardrobeSavedViewReorderRequestImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of WardrobeSavedViewReorderRequest
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? ids = null}) {
    return _then(
      _$WardrobeSavedViewReorderRequestImpl(
        ids: null == ids
            ? _value._ids
            : ids // ignore: cast_nullable_to_non_nullable
                  as List<String>,
      ),
    );
  }
}

/// @nodoc

@JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
class _$WardrobeSavedViewReorderRequestImpl
    implements _WardrobeSavedViewReorderRequest {
  const _$WardrobeSavedViewReorderRequestImpl({
    final List<String> ids = const <String>[],
  }) : _ids = ids;

  factory _$WardrobeSavedViewReorderRequestImpl.fromJson(
    Map<String, dynamic> json,
  ) => _$$WardrobeSavedViewReorderRequestImplFromJson(json);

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
    return 'WardrobeSavedViewReorderRequest(ids: $ids)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$WardrobeSavedViewReorderRequestImpl &&
            const DeepCollectionEquality().equals(other._ids, _ids));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode =>
      Object.hash(runtimeType, const DeepCollectionEquality().hash(_ids));

  /// Create a copy of WardrobeSavedViewReorderRequest
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$WardrobeSavedViewReorderRequestImplCopyWith<
    _$WardrobeSavedViewReorderRequestImpl
  >
  get copyWith =>
      __$$WardrobeSavedViewReorderRequestImplCopyWithImpl<
        _$WardrobeSavedViewReorderRequestImpl
      >(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$WardrobeSavedViewReorderRequestImplToJson(this);
  }
}

abstract class _WardrobeSavedViewReorderRequest
    implements WardrobeSavedViewReorderRequest {
  const factory _WardrobeSavedViewReorderRequest({final List<String> ids}) =
      _$WardrobeSavedViewReorderRequestImpl;

  factory _WardrobeSavedViewReorderRequest.fromJson(Map<String, dynamic> json) =
      _$WardrobeSavedViewReorderRequestImpl.fromJson;

  @override
  List<String> get ids;

  /// Create a copy of WardrobeSavedViewReorderRequest
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$WardrobeSavedViewReorderRequestImplCopyWith<
    _$WardrobeSavedViewReorderRequestImpl
  >
  get copyWith => throw _privateConstructorUsedError;
}

WardrobeSavedViewPinRequest _$WardrobeSavedViewPinRequestFromJson(
  Map<String, dynamic> json,
) {
  return _WardrobeSavedViewPinRequest.fromJson(json);
}

/// @nodoc
mixin _$WardrobeSavedViewPinRequest {
  bool get pinned => throw _privateConstructorUsedError;

  /// Serializes this WardrobeSavedViewPinRequest to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of WardrobeSavedViewPinRequest
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $WardrobeSavedViewPinRequestCopyWith<WardrobeSavedViewPinRequest>
  get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $WardrobeSavedViewPinRequestCopyWith<$Res> {
  factory $WardrobeSavedViewPinRequestCopyWith(
    WardrobeSavedViewPinRequest value,
    $Res Function(WardrobeSavedViewPinRequest) then,
  ) =
      _$WardrobeSavedViewPinRequestCopyWithImpl<
        $Res,
        WardrobeSavedViewPinRequest
      >;
  @useResult
  $Res call({bool pinned});
}

/// @nodoc
class _$WardrobeSavedViewPinRequestCopyWithImpl<
  $Res,
  $Val extends WardrobeSavedViewPinRequest
>
    implements $WardrobeSavedViewPinRequestCopyWith<$Res> {
  _$WardrobeSavedViewPinRequestCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of WardrobeSavedViewPinRequest
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? pinned = null}) {
    return _then(
      _value.copyWith(
            pinned: null == pinned
                ? _value.pinned
                : pinned // ignore: cast_nullable_to_non_nullable
                      as bool,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$WardrobeSavedViewPinRequestImplCopyWith<$Res>
    implements $WardrobeSavedViewPinRequestCopyWith<$Res> {
  factory _$$WardrobeSavedViewPinRequestImplCopyWith(
    _$WardrobeSavedViewPinRequestImpl value,
    $Res Function(_$WardrobeSavedViewPinRequestImpl) then,
  ) = __$$WardrobeSavedViewPinRequestImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({bool pinned});
}

/// @nodoc
class __$$WardrobeSavedViewPinRequestImplCopyWithImpl<$Res>
    extends
        _$WardrobeSavedViewPinRequestCopyWithImpl<
          $Res,
          _$WardrobeSavedViewPinRequestImpl
        >
    implements _$$WardrobeSavedViewPinRequestImplCopyWith<$Res> {
  __$$WardrobeSavedViewPinRequestImplCopyWithImpl(
    _$WardrobeSavedViewPinRequestImpl _value,
    $Res Function(_$WardrobeSavedViewPinRequestImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of WardrobeSavedViewPinRequest
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? pinned = null}) {
    return _then(
      _$WardrobeSavedViewPinRequestImpl(
        pinned: null == pinned
            ? _value.pinned
            : pinned // ignore: cast_nullable_to_non_nullable
                  as bool,
      ),
    );
  }
}

/// @nodoc

@JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
class _$WardrobeSavedViewPinRequestImpl
    implements _WardrobeSavedViewPinRequest {
  const _$WardrobeSavedViewPinRequestImpl({required this.pinned});

  factory _$WardrobeSavedViewPinRequestImpl.fromJson(
    Map<String, dynamic> json,
  ) => _$$WardrobeSavedViewPinRequestImplFromJson(json);

  @override
  final bool pinned;

  @override
  String toString() {
    return 'WardrobeSavedViewPinRequest(pinned: $pinned)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$WardrobeSavedViewPinRequestImpl &&
            (identical(other.pinned, pinned) || other.pinned == pinned));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, pinned);

  /// Create a copy of WardrobeSavedViewPinRequest
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$WardrobeSavedViewPinRequestImplCopyWith<_$WardrobeSavedViewPinRequestImpl>
  get copyWith =>
      __$$WardrobeSavedViewPinRequestImplCopyWithImpl<
        _$WardrobeSavedViewPinRequestImpl
      >(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$WardrobeSavedViewPinRequestImplToJson(this);
  }
}

abstract class _WardrobeSavedViewPinRequest
    implements WardrobeSavedViewPinRequest {
  const factory _WardrobeSavedViewPinRequest({required final bool pinned}) =
      _$WardrobeSavedViewPinRequestImpl;

  factory _WardrobeSavedViewPinRequest.fromJson(Map<String, dynamic> json) =
      _$WardrobeSavedViewPinRequestImpl.fromJson;

  @override
  bool get pinned;

  /// Create a copy of WardrobeSavedViewPinRequest
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$WardrobeSavedViewPinRequestImplCopyWith<_$WardrobeSavedViewPinRequestImpl>
  get copyWith => throw _privateConstructorUsedError;
}

WardrobeStatusEvent _$WardrobeStatusEventFromJson(Map<String, dynamic> json) {
  return _WardrobeStatusEvent.fromJson(json);
}

/// @nodoc
mixin _$WardrobeStatusEvent {
  String get id => throw _privateConstructorUsedError;
  String get groupId => throw _privateConstructorUsedError;
  String get itemId => throw _privateConstructorUsedError;
  String get wardrobeProfileId => throw _privateConstructorUsedError;
  String get status => throw _privateConstructorUsedError;
  String? get previousStatus => throw _privateConstructorUsedError;
  String get source => throw _privateConstructorUsedError;
  String? get reason => throw _privateConstructorUsedError;
  String? get actorId => throw _privateConstructorUsedError;
  @JsonKey(fromJson: _dateTimeFromJson, toJson: _dateTimeToJson)
  DateTime get transitionedAt => throw _privateConstructorUsedError;

  /// Serializes this WardrobeStatusEvent to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of WardrobeStatusEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $WardrobeStatusEventCopyWith<WardrobeStatusEvent> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $WardrobeStatusEventCopyWith<$Res> {
  factory $WardrobeStatusEventCopyWith(
    WardrobeStatusEvent value,
    $Res Function(WardrobeStatusEvent) then,
  ) = _$WardrobeStatusEventCopyWithImpl<$Res, WardrobeStatusEvent>;
  @useResult
  $Res call({
    String id,
    String groupId,
    String itemId,
    String wardrobeProfileId,
    String status,
    String? previousStatus,
    String source,
    String? reason,
    String? actorId,
    @JsonKey(fromJson: _dateTimeFromJson, toJson: _dateTimeToJson)
    DateTime transitionedAt,
  });
}

/// @nodoc
class _$WardrobeStatusEventCopyWithImpl<$Res, $Val extends WardrobeStatusEvent>
    implements $WardrobeStatusEventCopyWith<$Res> {
  _$WardrobeStatusEventCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of WardrobeStatusEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? groupId = null,
    Object? itemId = null,
    Object? wardrobeProfileId = null,
    Object? status = null,
    Object? previousStatus = freezed,
    Object? source = null,
    Object? reason = freezed,
    Object? actorId = freezed,
    Object? transitionedAt = null,
  }) {
    return _then(
      _value.copyWith(
            id: null == id
                ? _value.id
                : id // ignore: cast_nullable_to_non_nullable
                      as String,
            groupId: null == groupId
                ? _value.groupId
                : groupId // ignore: cast_nullable_to_non_nullable
                      as String,
            itemId: null == itemId
                ? _value.itemId
                : itemId // ignore: cast_nullable_to_non_nullable
                      as String,
            wardrobeProfileId: null == wardrobeProfileId
                ? _value.wardrobeProfileId
                : wardrobeProfileId // ignore: cast_nullable_to_non_nullable
                      as String,
            status: null == status
                ? _value.status
                : status // ignore: cast_nullable_to_non_nullable
                      as String,
            previousStatus: freezed == previousStatus
                ? _value.previousStatus
                : previousStatus // ignore: cast_nullable_to_non_nullable
                      as String?,
            source: null == source
                ? _value.source
                : source // ignore: cast_nullable_to_non_nullable
                      as String,
            reason: freezed == reason
                ? _value.reason
                : reason // ignore: cast_nullable_to_non_nullable
                      as String?,
            actorId: freezed == actorId
                ? _value.actorId
                : actorId // ignore: cast_nullable_to_non_nullable
                      as String?,
            transitionedAt: null == transitionedAt
                ? _value.transitionedAt
                : transitionedAt // ignore: cast_nullable_to_non_nullable
                      as DateTime,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$WardrobeStatusEventImplCopyWith<$Res>
    implements $WardrobeStatusEventCopyWith<$Res> {
  factory _$$WardrobeStatusEventImplCopyWith(
    _$WardrobeStatusEventImpl value,
    $Res Function(_$WardrobeStatusEventImpl) then,
  ) = __$$WardrobeStatusEventImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    String id,
    String groupId,
    String itemId,
    String wardrobeProfileId,
    String status,
    String? previousStatus,
    String source,
    String? reason,
    String? actorId,
    @JsonKey(fromJson: _dateTimeFromJson, toJson: _dateTimeToJson)
    DateTime transitionedAt,
  });
}

/// @nodoc
class __$$WardrobeStatusEventImplCopyWithImpl<$Res>
    extends _$WardrobeStatusEventCopyWithImpl<$Res, _$WardrobeStatusEventImpl>
    implements _$$WardrobeStatusEventImplCopyWith<$Res> {
  __$$WardrobeStatusEventImplCopyWithImpl(
    _$WardrobeStatusEventImpl _value,
    $Res Function(_$WardrobeStatusEventImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of WardrobeStatusEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? groupId = null,
    Object? itemId = null,
    Object? wardrobeProfileId = null,
    Object? status = null,
    Object? previousStatus = freezed,
    Object? source = null,
    Object? reason = freezed,
    Object? actorId = freezed,
    Object? transitionedAt = null,
  }) {
    return _then(
      _$WardrobeStatusEventImpl(
        id: null == id
            ? _value.id
            : id // ignore: cast_nullable_to_non_nullable
                  as String,
        groupId: null == groupId
            ? _value.groupId
            : groupId // ignore: cast_nullable_to_non_nullable
                  as String,
        itemId: null == itemId
            ? _value.itemId
            : itemId // ignore: cast_nullable_to_non_nullable
                  as String,
        wardrobeProfileId: null == wardrobeProfileId
            ? _value.wardrobeProfileId
            : wardrobeProfileId // ignore: cast_nullable_to_non_nullable
                  as String,
        status: null == status
            ? _value.status
            : status // ignore: cast_nullable_to_non_nullable
                  as String,
        previousStatus: freezed == previousStatus
            ? _value.previousStatus
            : previousStatus // ignore: cast_nullable_to_non_nullable
                  as String?,
        source: null == source
            ? _value.source
            : source // ignore: cast_nullable_to_non_nullable
                  as String,
        reason: freezed == reason
            ? _value.reason
            : reason // ignore: cast_nullable_to_non_nullable
                  as String?,
        actorId: freezed == actorId
            ? _value.actorId
            : actorId // ignore: cast_nullable_to_non_nullable
                  as String?,
        transitionedAt: null == transitionedAt
            ? _value.transitionedAt
            : transitionedAt // ignore: cast_nullable_to_non_nullable
                  as DateTime,
      ),
    );
  }
}

/// @nodoc

@JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
class _$WardrobeStatusEventImpl implements _WardrobeStatusEvent {
  const _$WardrobeStatusEventImpl({
    required this.id,
    required this.groupId,
    required this.itemId,
    required this.wardrobeProfileId,
    required this.status,
    this.previousStatus,
    required this.source,
    this.reason,
    this.actorId,
    @JsonKey(fromJson: _dateTimeFromJson, toJson: _dateTimeToJson)
    required this.transitionedAt,
  });

  factory _$WardrobeStatusEventImpl.fromJson(Map<String, dynamic> json) =>
      _$$WardrobeStatusEventImplFromJson(json);

  @override
  final String id;
  @override
  final String groupId;
  @override
  final String itemId;
  @override
  final String wardrobeProfileId;
  @override
  final String status;
  @override
  final String? previousStatus;
  @override
  final String source;
  @override
  final String? reason;
  @override
  final String? actorId;
  @override
  @JsonKey(fromJson: _dateTimeFromJson, toJson: _dateTimeToJson)
  final DateTime transitionedAt;

  @override
  String toString() {
    return 'WardrobeStatusEvent(id: $id, groupId: $groupId, itemId: $itemId, wardrobeProfileId: $wardrobeProfileId, status: $status, previousStatus: $previousStatus, source: $source, reason: $reason, actorId: $actorId, transitionedAt: $transitionedAt)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$WardrobeStatusEventImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.groupId, groupId) || other.groupId == groupId) &&
            (identical(other.itemId, itemId) || other.itemId == itemId) &&
            (identical(other.wardrobeProfileId, wardrobeProfileId) ||
                other.wardrobeProfileId == wardrobeProfileId) &&
            (identical(other.status, status) || other.status == status) &&
            (identical(other.previousStatus, previousStatus) ||
                other.previousStatus == previousStatus) &&
            (identical(other.source, source) || other.source == source) &&
            (identical(other.reason, reason) || other.reason == reason) &&
            (identical(other.actorId, actorId) || other.actorId == actorId) &&
            (identical(other.transitionedAt, transitionedAt) ||
                other.transitionedAt == transitionedAt));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    id,
    groupId,
    itemId,
    wardrobeProfileId,
    status,
    previousStatus,
    source,
    reason,
    actorId,
    transitionedAt,
  );

  /// Create a copy of WardrobeStatusEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$WardrobeStatusEventImplCopyWith<_$WardrobeStatusEventImpl> get copyWith =>
      __$$WardrobeStatusEventImplCopyWithImpl<_$WardrobeStatusEventImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$WardrobeStatusEventImplToJson(this);
  }
}

abstract class _WardrobeStatusEvent implements WardrobeStatusEvent {
  const factory _WardrobeStatusEvent({
    required final String id,
    required final String groupId,
    required final String itemId,
    required final String wardrobeProfileId,
    required final String status,
    final String? previousStatus,
    required final String source,
    final String? reason,
    final String? actorId,
    @JsonKey(fromJson: _dateTimeFromJson, toJson: _dateTimeToJson)
    required final DateTime transitionedAt,
  }) = _$WardrobeStatusEventImpl;

  factory _WardrobeStatusEvent.fromJson(Map<String, dynamic> json) =
      _$WardrobeStatusEventImpl.fromJson;

  @override
  String get id;
  @override
  String get groupId;
  @override
  String get itemId;
  @override
  String get wardrobeProfileId;
  @override
  String get status;
  @override
  String? get previousStatus;
  @override
  String get source;
  @override
  String? get reason;
  @override
  String? get actorId;
  @override
  @JsonKey(fromJson: _dateTimeFromJson, toJson: _dateTimeToJson)
  DateTime get transitionedAt;

  /// Create a copy of WardrobeStatusEvent
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$WardrobeStatusEventImplCopyWith<_$WardrobeStatusEventImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

WardrobeTimeline _$WardrobeTimelineFromJson(Map<String, dynamic> json) {
  return _WardrobeTimeline.fromJson(json);
}

/// @nodoc
mixin _$WardrobeTimeline {
  List<WardrobeStatusEvent> get events => throw _privateConstructorUsedError;
  String get currentStatus => throw _privateConstructorUsedError;
  List<String> get validNextStatuses => throw _privateConstructorUsedError;

  /// Serializes this WardrobeTimeline to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of WardrobeTimeline
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $WardrobeTimelineCopyWith<WardrobeTimeline> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $WardrobeTimelineCopyWith<$Res> {
  factory $WardrobeTimelineCopyWith(
    WardrobeTimeline value,
    $Res Function(WardrobeTimeline) then,
  ) = _$WardrobeTimelineCopyWithImpl<$Res, WardrobeTimeline>;
  @useResult
  $Res call({
    List<WardrobeStatusEvent> events,
    String currentStatus,
    List<String> validNextStatuses,
  });
}

/// @nodoc
class _$WardrobeTimelineCopyWithImpl<$Res, $Val extends WardrobeTimeline>
    implements $WardrobeTimelineCopyWith<$Res> {
  _$WardrobeTimelineCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of WardrobeTimeline
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? events = null,
    Object? currentStatus = null,
    Object? validNextStatuses = null,
  }) {
    return _then(
      _value.copyWith(
            events: null == events
                ? _value.events
                : events // ignore: cast_nullable_to_non_nullable
                      as List<WardrobeStatusEvent>,
            currentStatus: null == currentStatus
                ? _value.currentStatus
                : currentStatus // ignore: cast_nullable_to_non_nullable
                      as String,
            validNextStatuses: null == validNextStatuses
                ? _value.validNextStatuses
                : validNextStatuses // ignore: cast_nullable_to_non_nullable
                      as List<String>,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$WardrobeTimelineImplCopyWith<$Res>
    implements $WardrobeTimelineCopyWith<$Res> {
  factory _$$WardrobeTimelineImplCopyWith(
    _$WardrobeTimelineImpl value,
    $Res Function(_$WardrobeTimelineImpl) then,
  ) = __$$WardrobeTimelineImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    List<WardrobeStatusEvent> events,
    String currentStatus,
    List<String> validNextStatuses,
  });
}

/// @nodoc
class __$$WardrobeTimelineImplCopyWithImpl<$Res>
    extends _$WardrobeTimelineCopyWithImpl<$Res, _$WardrobeTimelineImpl>
    implements _$$WardrobeTimelineImplCopyWith<$Res> {
  __$$WardrobeTimelineImplCopyWithImpl(
    _$WardrobeTimelineImpl _value,
    $Res Function(_$WardrobeTimelineImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of WardrobeTimeline
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? events = null,
    Object? currentStatus = null,
    Object? validNextStatuses = null,
  }) {
    return _then(
      _$WardrobeTimelineImpl(
        events: null == events
            ? _value._events
            : events // ignore: cast_nullable_to_non_nullable
                  as List<WardrobeStatusEvent>,
        currentStatus: null == currentStatus
            ? _value.currentStatus
            : currentStatus // ignore: cast_nullable_to_non_nullable
                  as String,
        validNextStatuses: null == validNextStatuses
            ? _value._validNextStatuses
            : validNextStatuses // ignore: cast_nullable_to_non_nullable
                  as List<String>,
      ),
    );
  }
}

/// @nodoc

@JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
class _$WardrobeTimelineImpl implements _WardrobeTimeline {
  const _$WardrobeTimelineImpl({
    final List<WardrobeStatusEvent> events = const <WardrobeStatusEvent>[],
    required this.currentStatus,
    final List<String> validNextStatuses = const <String>[],
  }) : _events = events,
       _validNextStatuses = validNextStatuses;

  factory _$WardrobeTimelineImpl.fromJson(Map<String, dynamic> json) =>
      _$$WardrobeTimelineImplFromJson(json);

  final List<WardrobeStatusEvent> _events;
  @override
  @JsonKey()
  List<WardrobeStatusEvent> get events {
    if (_events is EqualUnmodifiableListView) return _events;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_events);
  }

  @override
  final String currentStatus;
  final List<String> _validNextStatuses;
  @override
  @JsonKey()
  List<String> get validNextStatuses {
    if (_validNextStatuses is EqualUnmodifiableListView)
      return _validNextStatuses;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_validNextStatuses);
  }

  @override
  String toString() {
    return 'WardrobeTimeline(events: $events, currentStatus: $currentStatus, validNextStatuses: $validNextStatuses)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$WardrobeTimelineImpl &&
            const DeepCollectionEquality().equals(other._events, _events) &&
            (identical(other.currentStatus, currentStatus) ||
                other.currentStatus == currentStatus) &&
            const DeepCollectionEquality().equals(
              other._validNextStatuses,
              _validNextStatuses,
            ));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    const DeepCollectionEquality().hash(_events),
    currentStatus,
    const DeepCollectionEquality().hash(_validNextStatuses),
  );

  /// Create a copy of WardrobeTimeline
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$WardrobeTimelineImplCopyWith<_$WardrobeTimelineImpl> get copyWith =>
      __$$WardrobeTimelineImplCopyWithImpl<_$WardrobeTimelineImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$WardrobeTimelineImplToJson(this);
  }
}

abstract class _WardrobeTimeline implements WardrobeTimeline {
  const factory _WardrobeTimeline({
    final List<WardrobeStatusEvent> events,
    required final String currentStatus,
    final List<String> validNextStatuses,
  }) = _$WardrobeTimelineImpl;

  factory _WardrobeTimeline.fromJson(Map<String, dynamic> json) =
      _$WardrobeTimelineImpl.fromJson;

  @override
  List<WardrobeStatusEvent> get events;
  @override
  String get currentStatus;
  @override
  List<String> get validNextStatuses;

  /// Create a copy of WardrobeTimeline
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$WardrobeTimelineImplCopyWith<_$WardrobeTimelineImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

WardrobeStatusChangeRequest _$WardrobeStatusChangeRequestFromJson(
  Map<String, dynamic> json,
) {
  return _WardrobeStatusChangeRequest.fromJson(json);
}

/// @nodoc
mixin _$WardrobeStatusChangeRequest {
  String get newStatus => throw _privateConstructorUsedError;
  String? get reason => throw _privateConstructorUsedError;

  /// Serializes this WardrobeStatusChangeRequest to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of WardrobeStatusChangeRequest
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $WardrobeStatusChangeRequestCopyWith<WardrobeStatusChangeRequest>
  get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $WardrobeStatusChangeRequestCopyWith<$Res> {
  factory $WardrobeStatusChangeRequestCopyWith(
    WardrobeStatusChangeRequest value,
    $Res Function(WardrobeStatusChangeRequest) then,
  ) =
      _$WardrobeStatusChangeRequestCopyWithImpl<
        $Res,
        WardrobeStatusChangeRequest
      >;
  @useResult
  $Res call({String newStatus, String? reason});
}

/// @nodoc
class _$WardrobeStatusChangeRequestCopyWithImpl<
  $Res,
  $Val extends WardrobeStatusChangeRequest
>
    implements $WardrobeStatusChangeRequestCopyWith<$Res> {
  _$WardrobeStatusChangeRequestCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of WardrobeStatusChangeRequest
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? newStatus = null, Object? reason = freezed}) {
    return _then(
      _value.copyWith(
            newStatus: null == newStatus
                ? _value.newStatus
                : newStatus // ignore: cast_nullable_to_non_nullable
                      as String,
            reason: freezed == reason
                ? _value.reason
                : reason // ignore: cast_nullable_to_non_nullable
                      as String?,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$WardrobeStatusChangeRequestImplCopyWith<$Res>
    implements $WardrobeStatusChangeRequestCopyWith<$Res> {
  factory _$$WardrobeStatusChangeRequestImplCopyWith(
    _$WardrobeStatusChangeRequestImpl value,
    $Res Function(_$WardrobeStatusChangeRequestImpl) then,
  ) = __$$WardrobeStatusChangeRequestImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({String newStatus, String? reason});
}

/// @nodoc
class __$$WardrobeStatusChangeRequestImplCopyWithImpl<$Res>
    extends
        _$WardrobeStatusChangeRequestCopyWithImpl<
          $Res,
          _$WardrobeStatusChangeRequestImpl
        >
    implements _$$WardrobeStatusChangeRequestImplCopyWith<$Res> {
  __$$WardrobeStatusChangeRequestImplCopyWithImpl(
    _$WardrobeStatusChangeRequestImpl _value,
    $Res Function(_$WardrobeStatusChangeRequestImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of WardrobeStatusChangeRequest
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? newStatus = null, Object? reason = freezed}) {
    return _then(
      _$WardrobeStatusChangeRequestImpl(
        newStatus: null == newStatus
            ? _value.newStatus
            : newStatus // ignore: cast_nullable_to_non_nullable
                  as String,
        reason: freezed == reason
            ? _value.reason
            : reason // ignore: cast_nullable_to_non_nullable
                  as String?,
      ),
    );
  }
}

/// @nodoc

@JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
class _$WardrobeStatusChangeRequestImpl
    implements _WardrobeStatusChangeRequest {
  const _$WardrobeStatusChangeRequestImpl({
    required this.newStatus,
    this.reason,
  });

  factory _$WardrobeStatusChangeRequestImpl.fromJson(
    Map<String, dynamic> json,
  ) => _$$WardrobeStatusChangeRequestImplFromJson(json);

  @override
  final String newStatus;
  @override
  final String? reason;

  @override
  String toString() {
    return 'WardrobeStatusChangeRequest(newStatus: $newStatus, reason: $reason)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$WardrobeStatusChangeRequestImpl &&
            (identical(other.newStatus, newStatus) ||
                other.newStatus == newStatus) &&
            (identical(other.reason, reason) || other.reason == reason));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, newStatus, reason);

  /// Create a copy of WardrobeStatusChangeRequest
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$WardrobeStatusChangeRequestImplCopyWith<_$WardrobeStatusChangeRequestImpl>
  get copyWith =>
      __$$WardrobeStatusChangeRequestImplCopyWithImpl<
        _$WardrobeStatusChangeRequestImpl
      >(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$WardrobeStatusChangeRequestImplToJson(this);
  }
}

abstract class _WardrobeStatusChangeRequest
    implements WardrobeStatusChangeRequest {
  const factory _WardrobeStatusChangeRequest({
    required final String newStatus,
    final String? reason,
  }) = _$WardrobeStatusChangeRequestImpl;

  factory _WardrobeStatusChangeRequest.fromJson(Map<String, dynamic> json) =
      _$WardrobeStatusChangeRequestImpl.fromJson;

  @override
  String get newStatus;
  @override
  String? get reason;

  /// Create a copy of WardrobeStatusChangeRequest
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$WardrobeStatusChangeRequestImplCopyWith<_$WardrobeStatusChangeRequestImpl>
  get copyWith => throw _privateConstructorUsedError;
}

WardrobeStatusChangeResponse _$WardrobeStatusChangeResponseFromJson(
  Map<String, dynamic> json,
) {
  return _WardrobeStatusChangeResponse.fromJson(json);
}

/// @nodoc
mixin _$WardrobeStatusChangeResponse {
  WardrobeStatusEvent get event => throw _privateConstructorUsedError;
  String? get previousStatus => throw _privateConstructorUsedError;
  WardrobeTimeline get timeline => throw _privateConstructorUsedError;

  /// Serializes this WardrobeStatusChangeResponse to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of WardrobeStatusChangeResponse
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $WardrobeStatusChangeResponseCopyWith<WardrobeStatusChangeResponse>
  get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $WardrobeStatusChangeResponseCopyWith<$Res> {
  factory $WardrobeStatusChangeResponseCopyWith(
    WardrobeStatusChangeResponse value,
    $Res Function(WardrobeStatusChangeResponse) then,
  ) =
      _$WardrobeStatusChangeResponseCopyWithImpl<
        $Res,
        WardrobeStatusChangeResponse
      >;
  @useResult
  $Res call({
    WardrobeStatusEvent event,
    String? previousStatus,
    WardrobeTimeline timeline,
  });

  $WardrobeStatusEventCopyWith<$Res> get event;
  $WardrobeTimelineCopyWith<$Res> get timeline;
}

/// @nodoc
class _$WardrobeStatusChangeResponseCopyWithImpl<
  $Res,
  $Val extends WardrobeStatusChangeResponse
>
    implements $WardrobeStatusChangeResponseCopyWith<$Res> {
  _$WardrobeStatusChangeResponseCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of WardrobeStatusChangeResponse
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? event = null,
    Object? previousStatus = freezed,
    Object? timeline = null,
  }) {
    return _then(
      _value.copyWith(
            event: null == event
                ? _value.event
                : event // ignore: cast_nullable_to_non_nullable
                      as WardrobeStatusEvent,
            previousStatus: freezed == previousStatus
                ? _value.previousStatus
                : previousStatus // ignore: cast_nullable_to_non_nullable
                      as String?,
            timeline: null == timeline
                ? _value.timeline
                : timeline // ignore: cast_nullable_to_non_nullable
                      as WardrobeTimeline,
          )
          as $Val,
    );
  }

  /// Create a copy of WardrobeStatusChangeResponse
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $WardrobeStatusEventCopyWith<$Res> get event {
    return $WardrobeStatusEventCopyWith<$Res>(_value.event, (value) {
      return _then(_value.copyWith(event: value) as $Val);
    });
  }

  /// Create a copy of WardrobeStatusChangeResponse
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $WardrobeTimelineCopyWith<$Res> get timeline {
    return $WardrobeTimelineCopyWith<$Res>(_value.timeline, (value) {
      return _then(_value.copyWith(timeline: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$WardrobeStatusChangeResponseImplCopyWith<$Res>
    implements $WardrobeStatusChangeResponseCopyWith<$Res> {
  factory _$$WardrobeStatusChangeResponseImplCopyWith(
    _$WardrobeStatusChangeResponseImpl value,
    $Res Function(_$WardrobeStatusChangeResponseImpl) then,
  ) = __$$WardrobeStatusChangeResponseImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    WardrobeStatusEvent event,
    String? previousStatus,
    WardrobeTimeline timeline,
  });

  @override
  $WardrobeStatusEventCopyWith<$Res> get event;
  @override
  $WardrobeTimelineCopyWith<$Res> get timeline;
}

/// @nodoc
class __$$WardrobeStatusChangeResponseImplCopyWithImpl<$Res>
    extends
        _$WardrobeStatusChangeResponseCopyWithImpl<
          $Res,
          _$WardrobeStatusChangeResponseImpl
        >
    implements _$$WardrobeStatusChangeResponseImplCopyWith<$Res> {
  __$$WardrobeStatusChangeResponseImplCopyWithImpl(
    _$WardrobeStatusChangeResponseImpl _value,
    $Res Function(_$WardrobeStatusChangeResponseImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of WardrobeStatusChangeResponse
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? event = null,
    Object? previousStatus = freezed,
    Object? timeline = null,
  }) {
    return _then(
      _$WardrobeStatusChangeResponseImpl(
        event: null == event
            ? _value.event
            : event // ignore: cast_nullable_to_non_nullable
                  as WardrobeStatusEvent,
        previousStatus: freezed == previousStatus
            ? _value.previousStatus
            : previousStatus // ignore: cast_nullable_to_non_nullable
                  as String?,
        timeline: null == timeline
            ? _value.timeline
            : timeline // ignore: cast_nullable_to_non_nullable
                  as WardrobeTimeline,
      ),
    );
  }
}

/// @nodoc

@JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
class _$WardrobeStatusChangeResponseImpl
    implements _WardrobeStatusChangeResponse {
  const _$WardrobeStatusChangeResponseImpl({
    required this.event,
    this.previousStatus,
    required this.timeline,
  });

  factory _$WardrobeStatusChangeResponseImpl.fromJson(
    Map<String, dynamic> json,
  ) => _$$WardrobeStatusChangeResponseImplFromJson(json);

  @override
  final WardrobeStatusEvent event;
  @override
  final String? previousStatus;
  @override
  final WardrobeTimeline timeline;

  @override
  String toString() {
    return 'WardrobeStatusChangeResponse(event: $event, previousStatus: $previousStatus, timeline: $timeline)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$WardrobeStatusChangeResponseImpl &&
            (identical(other.event, event) || other.event == event) &&
            (identical(other.previousStatus, previousStatus) ||
                other.previousStatus == previousStatus) &&
            (identical(other.timeline, timeline) ||
                other.timeline == timeline));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, event, previousStatus, timeline);

  /// Create a copy of WardrobeStatusChangeResponse
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$WardrobeStatusChangeResponseImplCopyWith<
    _$WardrobeStatusChangeResponseImpl
  >
  get copyWith =>
      __$$WardrobeStatusChangeResponseImplCopyWithImpl<
        _$WardrobeStatusChangeResponseImpl
      >(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$WardrobeStatusChangeResponseImplToJson(this);
  }
}

abstract class _WardrobeStatusChangeResponse
    implements WardrobeStatusChangeResponse {
  const factory _WardrobeStatusChangeResponse({
    required final WardrobeStatusEvent event,
    final String? previousStatus,
    required final WardrobeTimeline timeline,
  }) = _$WardrobeStatusChangeResponseImpl;

  factory _WardrobeStatusChangeResponse.fromJson(Map<String, dynamic> json) =
      _$WardrobeStatusChangeResponseImpl.fromJson;

  @override
  WardrobeStatusEvent get event;
  @override
  String? get previousStatus;
  @override
  WardrobeTimeline get timeline;

  /// Create a copy of WardrobeStatusChangeResponse
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$WardrobeStatusChangeResponseImplCopyWith<
    _$WardrobeStatusChangeResponseImpl
  >
  get copyWith => throw _privateConstructorUsedError;
}

WardrobeWearItemRef _$WardrobeWearItemRefFromJson(Map<String, dynamic> json) {
  return _WardrobeWearItemRef.fromJson(json);
}

/// @nodoc
mixin _$WardrobeWearItemRef {
  String get itemId => throw _privateConstructorUsedError;
  String? get itemName => throw _privateConstructorUsedError;
  String? get itemType => throw _privateConstructorUsedError;

  /// Serializes this WardrobeWearItemRef to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of WardrobeWearItemRef
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $WardrobeWearItemRefCopyWith<WardrobeWearItemRef> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $WardrobeWearItemRefCopyWith<$Res> {
  factory $WardrobeWearItemRefCopyWith(
    WardrobeWearItemRef value,
    $Res Function(WardrobeWearItemRef) then,
  ) = _$WardrobeWearItemRefCopyWithImpl<$Res, WardrobeWearItemRef>;
  @useResult
  $Res call({String itemId, String? itemName, String? itemType});
}

/// @nodoc
class _$WardrobeWearItemRefCopyWithImpl<$Res, $Val extends WardrobeWearItemRef>
    implements $WardrobeWearItemRefCopyWith<$Res> {
  _$WardrobeWearItemRefCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of WardrobeWearItemRef
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? itemId = null,
    Object? itemName = freezed,
    Object? itemType = freezed,
  }) {
    return _then(
      _value.copyWith(
            itemId: null == itemId
                ? _value.itemId
                : itemId // ignore: cast_nullable_to_non_nullable
                      as String,
            itemName: freezed == itemName
                ? _value.itemName
                : itemName // ignore: cast_nullable_to_non_nullable
                      as String?,
            itemType: freezed == itemType
                ? _value.itemType
                : itemType // ignore: cast_nullable_to_non_nullable
                      as String?,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$WardrobeWearItemRefImplCopyWith<$Res>
    implements $WardrobeWearItemRefCopyWith<$Res> {
  factory _$$WardrobeWearItemRefImplCopyWith(
    _$WardrobeWearItemRefImpl value,
    $Res Function(_$WardrobeWearItemRefImpl) then,
  ) = __$$WardrobeWearItemRefImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({String itemId, String? itemName, String? itemType});
}

/// @nodoc
class __$$WardrobeWearItemRefImplCopyWithImpl<$Res>
    extends _$WardrobeWearItemRefCopyWithImpl<$Res, _$WardrobeWearItemRefImpl>
    implements _$$WardrobeWearItemRefImplCopyWith<$Res> {
  __$$WardrobeWearItemRefImplCopyWithImpl(
    _$WardrobeWearItemRefImpl _value,
    $Res Function(_$WardrobeWearItemRefImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of WardrobeWearItemRef
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? itemId = null,
    Object? itemName = freezed,
    Object? itemType = freezed,
  }) {
    return _then(
      _$WardrobeWearItemRefImpl(
        itemId: null == itemId
            ? _value.itemId
            : itemId // ignore: cast_nullable_to_non_nullable
                  as String,
        itemName: freezed == itemName
            ? _value.itemName
            : itemName // ignore: cast_nullable_to_non_nullable
                  as String?,
        itemType: freezed == itemType
            ? _value.itemType
            : itemType // ignore: cast_nullable_to_non_nullable
                  as String?,
      ),
    );
  }
}

/// @nodoc

@JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
class _$WardrobeWearItemRefImpl implements _WardrobeWearItemRef {
  const _$WardrobeWearItemRefImpl({
    required this.itemId,
    this.itemName,
    this.itemType,
  });

  factory _$WardrobeWearItemRefImpl.fromJson(Map<String, dynamic> json) =>
      _$$WardrobeWearItemRefImplFromJson(json);

  @override
  final String itemId;
  @override
  final String? itemName;
  @override
  final String? itemType;

  @override
  String toString() {
    return 'WardrobeWearItemRef(itemId: $itemId, itemName: $itemName, itemType: $itemType)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$WardrobeWearItemRefImpl &&
            (identical(other.itemId, itemId) || other.itemId == itemId) &&
            (identical(other.itemName, itemName) ||
                other.itemName == itemName) &&
            (identical(other.itemType, itemType) ||
                other.itemType == itemType));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, itemId, itemName, itemType);

  /// Create a copy of WardrobeWearItemRef
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$WardrobeWearItemRefImplCopyWith<_$WardrobeWearItemRefImpl> get copyWith =>
      __$$WardrobeWearItemRefImplCopyWithImpl<_$WardrobeWearItemRefImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$WardrobeWearItemRefImplToJson(this);
  }
}

abstract class _WardrobeWearItemRef implements WardrobeWearItemRef {
  const factory _WardrobeWearItemRef({
    required final String itemId,
    final String? itemName,
    final String? itemType,
  }) = _$WardrobeWearItemRefImpl;

  factory _WardrobeWearItemRef.fromJson(Map<String, dynamic> json) =
      _$WardrobeWearItemRefImpl.fromJson;

  @override
  String get itemId;
  @override
  String? get itemName;
  @override
  String? get itemType;

  /// Create a copy of WardrobeWearItemRef
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$WardrobeWearItemRefImplCopyWith<_$WardrobeWearItemRefImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

WardrobeWearEvent _$WardrobeWearEventFromJson(Map<String, dynamic> json) {
  return _WardrobeWearEvent.fromJson(json);
}

/// @nodoc
mixin _$WardrobeWearEvent {
  String get id => throw _privateConstructorUsedError;
  String get wardrobeProfileId => throw _privateConstructorUsedError;
  @JsonKey(fromJson: _dateTimeFromJson, toJson: _dateTimeToJson)
  DateTime get wornOn => throw _privateConstructorUsedError;
  String? get occasion => throw _privateConstructorUsedError;
  String? get location => throw _privateConstructorUsedError;
  String? get weather => throw _privateConstructorUsedError;
  int? get rating => throw _privateConstructorUsedError;
  String? get notes => throw _privateConstructorUsedError;
  bool? get laundryRequired => throw _privateConstructorUsedError;
  String get kind => throw _privateConstructorUsedError;
  List<WardrobeWearItemRef> get items => throw _privateConstructorUsedError;

  /// Serializes this WardrobeWearEvent to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of WardrobeWearEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $WardrobeWearEventCopyWith<WardrobeWearEvent> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $WardrobeWearEventCopyWith<$Res> {
  factory $WardrobeWearEventCopyWith(
    WardrobeWearEvent value,
    $Res Function(WardrobeWearEvent) then,
  ) = _$WardrobeWearEventCopyWithImpl<$Res, WardrobeWearEvent>;
  @useResult
  $Res call({
    String id,
    String wardrobeProfileId,
    @JsonKey(fromJson: _dateTimeFromJson, toJson: _dateTimeToJson)
    DateTime wornOn,
    String? occasion,
    String? location,
    String? weather,
    int? rating,
    String? notes,
    bool? laundryRequired,
    String kind,
    List<WardrobeWearItemRef> items,
  });
}

/// @nodoc
class _$WardrobeWearEventCopyWithImpl<$Res, $Val extends WardrobeWearEvent>
    implements $WardrobeWearEventCopyWith<$Res> {
  _$WardrobeWearEventCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of WardrobeWearEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? wardrobeProfileId = null,
    Object? wornOn = null,
    Object? occasion = freezed,
    Object? location = freezed,
    Object? weather = freezed,
    Object? rating = freezed,
    Object? notes = freezed,
    Object? laundryRequired = freezed,
    Object? kind = null,
    Object? items = null,
  }) {
    return _then(
      _value.copyWith(
            id: null == id
                ? _value.id
                : id // ignore: cast_nullable_to_non_nullable
                      as String,
            wardrobeProfileId: null == wardrobeProfileId
                ? _value.wardrobeProfileId
                : wardrobeProfileId // ignore: cast_nullable_to_non_nullable
                      as String,
            wornOn: null == wornOn
                ? _value.wornOn
                : wornOn // ignore: cast_nullable_to_non_nullable
                      as DateTime,
            occasion: freezed == occasion
                ? _value.occasion
                : occasion // ignore: cast_nullable_to_non_nullable
                      as String?,
            location: freezed == location
                ? _value.location
                : location // ignore: cast_nullable_to_non_nullable
                      as String?,
            weather: freezed == weather
                ? _value.weather
                : weather // ignore: cast_nullable_to_non_nullable
                      as String?,
            rating: freezed == rating
                ? _value.rating
                : rating // ignore: cast_nullable_to_non_nullable
                      as int?,
            notes: freezed == notes
                ? _value.notes
                : notes // ignore: cast_nullable_to_non_nullable
                      as String?,
            laundryRequired: freezed == laundryRequired
                ? _value.laundryRequired
                : laundryRequired // ignore: cast_nullable_to_non_nullable
                      as bool?,
            kind: null == kind
                ? _value.kind
                : kind // ignore: cast_nullable_to_non_nullable
                      as String,
            items: null == items
                ? _value.items
                : items // ignore: cast_nullable_to_non_nullable
                      as List<WardrobeWearItemRef>,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$WardrobeWearEventImplCopyWith<$Res>
    implements $WardrobeWearEventCopyWith<$Res> {
  factory _$$WardrobeWearEventImplCopyWith(
    _$WardrobeWearEventImpl value,
    $Res Function(_$WardrobeWearEventImpl) then,
  ) = __$$WardrobeWearEventImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    String id,
    String wardrobeProfileId,
    @JsonKey(fromJson: _dateTimeFromJson, toJson: _dateTimeToJson)
    DateTime wornOn,
    String? occasion,
    String? location,
    String? weather,
    int? rating,
    String? notes,
    bool? laundryRequired,
    String kind,
    List<WardrobeWearItemRef> items,
  });
}

/// @nodoc
class __$$WardrobeWearEventImplCopyWithImpl<$Res>
    extends _$WardrobeWearEventCopyWithImpl<$Res, _$WardrobeWearEventImpl>
    implements _$$WardrobeWearEventImplCopyWith<$Res> {
  __$$WardrobeWearEventImplCopyWithImpl(
    _$WardrobeWearEventImpl _value,
    $Res Function(_$WardrobeWearEventImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of WardrobeWearEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? wardrobeProfileId = null,
    Object? wornOn = null,
    Object? occasion = freezed,
    Object? location = freezed,
    Object? weather = freezed,
    Object? rating = freezed,
    Object? notes = freezed,
    Object? laundryRequired = freezed,
    Object? kind = null,
    Object? items = null,
  }) {
    return _then(
      _$WardrobeWearEventImpl(
        id: null == id
            ? _value.id
            : id // ignore: cast_nullable_to_non_nullable
                  as String,
        wardrobeProfileId: null == wardrobeProfileId
            ? _value.wardrobeProfileId
            : wardrobeProfileId // ignore: cast_nullable_to_non_nullable
                  as String,
        wornOn: null == wornOn
            ? _value.wornOn
            : wornOn // ignore: cast_nullable_to_non_nullable
                  as DateTime,
        occasion: freezed == occasion
            ? _value.occasion
            : occasion // ignore: cast_nullable_to_non_nullable
                  as String?,
        location: freezed == location
            ? _value.location
            : location // ignore: cast_nullable_to_non_nullable
                  as String?,
        weather: freezed == weather
            ? _value.weather
            : weather // ignore: cast_nullable_to_non_nullable
                  as String?,
        rating: freezed == rating
            ? _value.rating
            : rating // ignore: cast_nullable_to_non_nullable
                  as int?,
        notes: freezed == notes
            ? _value.notes
            : notes // ignore: cast_nullable_to_non_nullable
                  as String?,
        laundryRequired: freezed == laundryRequired
            ? _value.laundryRequired
            : laundryRequired // ignore: cast_nullable_to_non_nullable
                  as bool?,
        kind: null == kind
            ? _value.kind
            : kind // ignore: cast_nullable_to_non_nullable
                  as String,
        items: null == items
            ? _value._items
            : items // ignore: cast_nullable_to_non_nullable
                  as List<WardrobeWearItemRef>,
      ),
    );
  }
}

/// @nodoc

@JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
class _$WardrobeWearEventImpl implements _WardrobeWearEvent {
  const _$WardrobeWearEventImpl({
    required this.id,
    required this.wardrobeProfileId,
    @JsonKey(fromJson: _dateTimeFromJson, toJson: _dateTimeToJson)
    required this.wornOn,
    this.occasion,
    this.location,
    this.weather,
    this.rating,
    this.notes,
    this.laundryRequired,
    required this.kind,
    final List<WardrobeWearItemRef> items = const <WardrobeWearItemRef>[],
  }) : _items = items;

  factory _$WardrobeWearEventImpl.fromJson(Map<String, dynamic> json) =>
      _$$WardrobeWearEventImplFromJson(json);

  @override
  final String id;
  @override
  final String wardrobeProfileId;
  @override
  @JsonKey(fromJson: _dateTimeFromJson, toJson: _dateTimeToJson)
  final DateTime wornOn;
  @override
  final String? occasion;
  @override
  final String? location;
  @override
  final String? weather;
  @override
  final int? rating;
  @override
  final String? notes;
  @override
  final bool? laundryRequired;
  @override
  final String kind;
  final List<WardrobeWearItemRef> _items;
  @override
  @JsonKey()
  List<WardrobeWearItemRef> get items {
    if (_items is EqualUnmodifiableListView) return _items;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_items);
  }

  @override
  String toString() {
    return 'WardrobeWearEvent(id: $id, wardrobeProfileId: $wardrobeProfileId, wornOn: $wornOn, occasion: $occasion, location: $location, weather: $weather, rating: $rating, notes: $notes, laundryRequired: $laundryRequired, kind: $kind, items: $items)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$WardrobeWearEventImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.wardrobeProfileId, wardrobeProfileId) ||
                other.wardrobeProfileId == wardrobeProfileId) &&
            (identical(other.wornOn, wornOn) || other.wornOn == wornOn) &&
            (identical(other.occasion, occasion) ||
                other.occasion == occasion) &&
            (identical(other.location, location) ||
                other.location == location) &&
            (identical(other.weather, weather) || other.weather == weather) &&
            (identical(other.rating, rating) || other.rating == rating) &&
            (identical(other.notes, notes) || other.notes == notes) &&
            (identical(other.laundryRequired, laundryRequired) ||
                other.laundryRequired == laundryRequired) &&
            (identical(other.kind, kind) || other.kind == kind) &&
            const DeepCollectionEquality().equals(other._items, _items));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    id,
    wardrobeProfileId,
    wornOn,
    occasion,
    location,
    weather,
    rating,
    notes,
    laundryRequired,
    kind,
    const DeepCollectionEquality().hash(_items),
  );

  /// Create a copy of WardrobeWearEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$WardrobeWearEventImplCopyWith<_$WardrobeWearEventImpl> get copyWith =>
      __$$WardrobeWearEventImplCopyWithImpl<_$WardrobeWearEventImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$WardrobeWearEventImplToJson(this);
  }
}

abstract class _WardrobeWearEvent implements WardrobeWearEvent {
  const factory _WardrobeWearEvent({
    required final String id,
    required final String wardrobeProfileId,
    @JsonKey(fromJson: _dateTimeFromJson, toJson: _dateTimeToJson)
    required final DateTime wornOn,
    final String? occasion,
    final String? location,
    final String? weather,
    final int? rating,
    final String? notes,
    final bool? laundryRequired,
    required final String kind,
    final List<WardrobeWearItemRef> items,
  }) = _$WardrobeWearEventImpl;

  factory _WardrobeWearEvent.fromJson(Map<String, dynamic> json) =
      _$WardrobeWearEventImpl.fromJson;

  @override
  String get id;
  @override
  String get wardrobeProfileId;
  @override
  @JsonKey(fromJson: _dateTimeFromJson, toJson: _dateTimeToJson)
  DateTime get wornOn;
  @override
  String? get occasion;
  @override
  String? get location;
  @override
  String? get weather;
  @override
  int? get rating;
  @override
  String? get notes;
  @override
  bool? get laundryRequired;
  @override
  String get kind;
  @override
  List<WardrobeWearItemRef> get items;

  /// Create a copy of WardrobeWearEvent
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$WardrobeWearEventImplCopyWith<_$WardrobeWearEventImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

WardrobeWearRequest _$WardrobeWearRequestFromJson(Map<String, dynamic> json) {
  return _WardrobeWearRequest.fromJson(json);
}

/// @nodoc
mixin _$WardrobeWearRequest {
  @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: _nullableDateTimeToJson)
  DateTime? get wornOn => throw _privateConstructorUsedError;
  String? get occasion => throw _privateConstructorUsedError;
  String? get location => throw _privateConstructorUsedError;
  String? get weather => throw _privateConstructorUsedError;
  String? get notes => throw _privateConstructorUsedError;
  int? get rating => throw _privateConstructorUsedError;
  bool? get laundryRequired => throw _privateConstructorUsedError;

  /// Serializes this WardrobeWearRequest to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of WardrobeWearRequest
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $WardrobeWearRequestCopyWith<WardrobeWearRequest> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $WardrobeWearRequestCopyWith<$Res> {
  factory $WardrobeWearRequestCopyWith(
    WardrobeWearRequest value,
    $Res Function(WardrobeWearRequest) then,
  ) = _$WardrobeWearRequestCopyWithImpl<$Res, WardrobeWearRequest>;
  @useResult
  $Res call({
    @JsonKey(
      fromJson: _nullableDateTimeFromJson,
      toJson: _nullableDateTimeToJson,
    )
    DateTime? wornOn,
    String? occasion,
    String? location,
    String? weather,
    String? notes,
    int? rating,
    bool? laundryRequired,
  });
}

/// @nodoc
class _$WardrobeWearRequestCopyWithImpl<$Res, $Val extends WardrobeWearRequest>
    implements $WardrobeWearRequestCopyWith<$Res> {
  _$WardrobeWearRequestCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of WardrobeWearRequest
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? wornOn = freezed,
    Object? occasion = freezed,
    Object? location = freezed,
    Object? weather = freezed,
    Object? notes = freezed,
    Object? rating = freezed,
    Object? laundryRequired = freezed,
  }) {
    return _then(
      _value.copyWith(
            wornOn: freezed == wornOn
                ? _value.wornOn
                : wornOn // ignore: cast_nullable_to_non_nullable
                      as DateTime?,
            occasion: freezed == occasion
                ? _value.occasion
                : occasion // ignore: cast_nullable_to_non_nullable
                      as String?,
            location: freezed == location
                ? _value.location
                : location // ignore: cast_nullable_to_non_nullable
                      as String?,
            weather: freezed == weather
                ? _value.weather
                : weather // ignore: cast_nullable_to_non_nullable
                      as String?,
            notes: freezed == notes
                ? _value.notes
                : notes // ignore: cast_nullable_to_non_nullable
                      as String?,
            rating: freezed == rating
                ? _value.rating
                : rating // ignore: cast_nullable_to_non_nullable
                      as int?,
            laundryRequired: freezed == laundryRequired
                ? _value.laundryRequired
                : laundryRequired // ignore: cast_nullable_to_non_nullable
                      as bool?,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$WardrobeWearRequestImplCopyWith<$Res>
    implements $WardrobeWearRequestCopyWith<$Res> {
  factory _$$WardrobeWearRequestImplCopyWith(
    _$WardrobeWearRequestImpl value,
    $Res Function(_$WardrobeWearRequestImpl) then,
  ) = __$$WardrobeWearRequestImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    @JsonKey(
      fromJson: _nullableDateTimeFromJson,
      toJson: _nullableDateTimeToJson,
    )
    DateTime? wornOn,
    String? occasion,
    String? location,
    String? weather,
    String? notes,
    int? rating,
    bool? laundryRequired,
  });
}

/// @nodoc
class __$$WardrobeWearRequestImplCopyWithImpl<$Res>
    extends _$WardrobeWearRequestCopyWithImpl<$Res, _$WardrobeWearRequestImpl>
    implements _$$WardrobeWearRequestImplCopyWith<$Res> {
  __$$WardrobeWearRequestImplCopyWithImpl(
    _$WardrobeWearRequestImpl _value,
    $Res Function(_$WardrobeWearRequestImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of WardrobeWearRequest
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? wornOn = freezed,
    Object? occasion = freezed,
    Object? location = freezed,
    Object? weather = freezed,
    Object? notes = freezed,
    Object? rating = freezed,
    Object? laundryRequired = freezed,
  }) {
    return _then(
      _$WardrobeWearRequestImpl(
        wornOn: freezed == wornOn
            ? _value.wornOn
            : wornOn // ignore: cast_nullable_to_non_nullable
                  as DateTime?,
        occasion: freezed == occasion
            ? _value.occasion
            : occasion // ignore: cast_nullable_to_non_nullable
                  as String?,
        location: freezed == location
            ? _value.location
            : location // ignore: cast_nullable_to_non_nullable
                  as String?,
        weather: freezed == weather
            ? _value.weather
            : weather // ignore: cast_nullable_to_non_nullable
                  as String?,
        notes: freezed == notes
            ? _value.notes
            : notes // ignore: cast_nullable_to_non_nullable
                  as String?,
        rating: freezed == rating
            ? _value.rating
            : rating // ignore: cast_nullable_to_non_nullable
                  as int?,
        laundryRequired: freezed == laundryRequired
            ? _value.laundryRequired
            : laundryRequired // ignore: cast_nullable_to_non_nullable
                  as bool?,
      ),
    );
  }
}

/// @nodoc

@JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
class _$WardrobeWearRequestImpl implements _WardrobeWearRequest {
  const _$WardrobeWearRequestImpl({
    @JsonKey(
      fromJson: _nullableDateTimeFromJson,
      toJson: _nullableDateTimeToJson,
    )
    this.wornOn,
    this.occasion,
    this.location,
    this.weather,
    this.notes,
    this.rating,
    this.laundryRequired,
  });

  factory _$WardrobeWearRequestImpl.fromJson(Map<String, dynamic> json) =>
      _$$WardrobeWearRequestImplFromJson(json);

  @override
  @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: _nullableDateTimeToJson)
  final DateTime? wornOn;
  @override
  final String? occasion;
  @override
  final String? location;
  @override
  final String? weather;
  @override
  final String? notes;
  @override
  final int? rating;
  @override
  final bool? laundryRequired;

  @override
  String toString() {
    return 'WardrobeWearRequest(wornOn: $wornOn, occasion: $occasion, location: $location, weather: $weather, notes: $notes, rating: $rating, laundryRequired: $laundryRequired)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$WardrobeWearRequestImpl &&
            (identical(other.wornOn, wornOn) || other.wornOn == wornOn) &&
            (identical(other.occasion, occasion) ||
                other.occasion == occasion) &&
            (identical(other.location, location) ||
                other.location == location) &&
            (identical(other.weather, weather) || other.weather == weather) &&
            (identical(other.notes, notes) || other.notes == notes) &&
            (identical(other.rating, rating) || other.rating == rating) &&
            (identical(other.laundryRequired, laundryRequired) ||
                other.laundryRequired == laundryRequired));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    wornOn,
    occasion,
    location,
    weather,
    notes,
    rating,
    laundryRequired,
  );

  /// Create a copy of WardrobeWearRequest
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$WardrobeWearRequestImplCopyWith<_$WardrobeWearRequestImpl> get copyWith =>
      __$$WardrobeWearRequestImplCopyWithImpl<_$WardrobeWearRequestImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$WardrobeWearRequestImplToJson(this);
  }
}

abstract class _WardrobeWearRequest implements WardrobeWearRequest {
  const factory _WardrobeWearRequest({
    @JsonKey(
      fromJson: _nullableDateTimeFromJson,
      toJson: _nullableDateTimeToJson,
    )
    final DateTime? wornOn,
    final String? occasion,
    final String? location,
    final String? weather,
    final String? notes,
    final int? rating,
    final bool? laundryRequired,
  }) = _$WardrobeWearRequestImpl;

  factory _WardrobeWearRequest.fromJson(Map<String, dynamic> json) =
      _$WardrobeWearRequestImpl.fromJson;

  @override
  @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: _nullableDateTimeToJson)
  DateTime? get wornOn;
  @override
  String? get occasion;
  @override
  String? get location;
  @override
  String? get weather;
  @override
  String? get notes;
  @override
  int? get rating;
  @override
  bool? get laundryRequired;

  /// Create a copy of WardrobeWearRequest
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$WardrobeWearRequestImplCopyWith<_$WardrobeWearRequestImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

WardrobeTodayCountResponse _$WardrobeTodayCountResponseFromJson(
  Map<String, dynamic> json,
) {
  return _WardrobeTodayCountResponse.fromJson(json);
}

/// @nodoc
mixin _$WardrobeTodayCountResponse {
  int get count => throw _privateConstructorUsedError;

  /// Serializes this WardrobeTodayCountResponse to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of WardrobeTodayCountResponse
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $WardrobeTodayCountResponseCopyWith<WardrobeTodayCountResponse>
  get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $WardrobeTodayCountResponseCopyWith<$Res> {
  factory $WardrobeTodayCountResponseCopyWith(
    WardrobeTodayCountResponse value,
    $Res Function(WardrobeTodayCountResponse) then,
  ) =
      _$WardrobeTodayCountResponseCopyWithImpl<
        $Res,
        WardrobeTodayCountResponse
      >;
  @useResult
  $Res call({int count});
}

/// @nodoc
class _$WardrobeTodayCountResponseCopyWithImpl<
  $Res,
  $Val extends WardrobeTodayCountResponse
>
    implements $WardrobeTodayCountResponseCopyWith<$Res> {
  _$WardrobeTodayCountResponseCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of WardrobeTodayCountResponse
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? count = null}) {
    return _then(
      _value.copyWith(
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
abstract class _$$WardrobeTodayCountResponseImplCopyWith<$Res>
    implements $WardrobeTodayCountResponseCopyWith<$Res> {
  factory _$$WardrobeTodayCountResponseImplCopyWith(
    _$WardrobeTodayCountResponseImpl value,
    $Res Function(_$WardrobeTodayCountResponseImpl) then,
  ) = __$$WardrobeTodayCountResponseImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({int count});
}

/// @nodoc
class __$$WardrobeTodayCountResponseImplCopyWithImpl<$Res>
    extends
        _$WardrobeTodayCountResponseCopyWithImpl<
          $Res,
          _$WardrobeTodayCountResponseImpl
        >
    implements _$$WardrobeTodayCountResponseImplCopyWith<$Res> {
  __$$WardrobeTodayCountResponseImplCopyWithImpl(
    _$WardrobeTodayCountResponseImpl _value,
    $Res Function(_$WardrobeTodayCountResponseImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of WardrobeTodayCountResponse
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? count = null}) {
    return _then(
      _$WardrobeTodayCountResponseImpl(
        count: null == count
            ? _value.count
            : count // ignore: cast_nullable_to_non_nullable
                  as int,
      ),
    );
  }
}

/// @nodoc

@JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
class _$WardrobeTodayCountResponseImpl implements _WardrobeTodayCountResponse {
  const _$WardrobeTodayCountResponseImpl({required this.count});

  factory _$WardrobeTodayCountResponseImpl.fromJson(
    Map<String, dynamic> json,
  ) => _$$WardrobeTodayCountResponseImplFromJson(json);

  @override
  final int count;

  @override
  String toString() {
    return 'WardrobeTodayCountResponse(count: $count)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$WardrobeTodayCountResponseImpl &&
            (identical(other.count, count) || other.count == count));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, count);

  /// Create a copy of WardrobeTodayCountResponse
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$WardrobeTodayCountResponseImplCopyWith<_$WardrobeTodayCountResponseImpl>
  get copyWith =>
      __$$WardrobeTodayCountResponseImplCopyWithImpl<
        _$WardrobeTodayCountResponseImpl
      >(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$WardrobeTodayCountResponseImplToJson(this);
  }
}

abstract class _WardrobeTodayCountResponse
    implements WardrobeTodayCountResponse {
  const factory _WardrobeTodayCountResponse({required final int count}) =
      _$WardrobeTodayCountResponseImpl;

  factory _WardrobeTodayCountResponse.fromJson(Map<String, dynamic> json) =
      _$WardrobeTodayCountResponseImpl.fromJson;

  @override
  int get count;

  /// Create a copy of WardrobeTodayCountResponse
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$WardrobeTodayCountResponseImplCopyWith<_$WardrobeTodayCountResponseImpl>
  get copyWith => throw _privateConstructorUsedError;
}

WardrobeTodayItem _$WardrobeTodayItemFromJson(Map<String, dynamic> json) {
  return _WardrobeTodayItem.fromJson(json);
}

/// @nodoc
mixin _$WardrobeTodayItem {
  String get profileId => throw _privateConstructorUsedError;
  String get itemId => throw _privateConstructorUsedError;
  String get name => throw _privateConstructorUsedError;
  int get timesWorn => throw _privateConstructorUsedError;
  @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: _nullableDateTimeToJson)
  DateTime? get lastWorn => throw _privateConstructorUsedError;
  int get wornTodayCount => throw _privateConstructorUsedError;

  /// Serializes this WardrobeTodayItem to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of WardrobeTodayItem
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $WardrobeTodayItemCopyWith<WardrobeTodayItem> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $WardrobeTodayItemCopyWith<$Res> {
  factory $WardrobeTodayItemCopyWith(
    WardrobeTodayItem value,
    $Res Function(WardrobeTodayItem) then,
  ) = _$WardrobeTodayItemCopyWithImpl<$Res, WardrobeTodayItem>;
  @useResult
  $Res call({
    String profileId,
    String itemId,
    String name,
    int timesWorn,
    @JsonKey(
      fromJson: _nullableDateTimeFromJson,
      toJson: _nullableDateTimeToJson,
    )
    DateTime? lastWorn,
    int wornTodayCount,
  });
}

/// @nodoc
class _$WardrobeTodayItemCopyWithImpl<$Res, $Val extends WardrobeTodayItem>
    implements $WardrobeTodayItemCopyWith<$Res> {
  _$WardrobeTodayItemCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of WardrobeTodayItem
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? profileId = null,
    Object? itemId = null,
    Object? name = null,
    Object? timesWorn = null,
    Object? lastWorn = freezed,
    Object? wornTodayCount = null,
  }) {
    return _then(
      _value.copyWith(
            profileId: null == profileId
                ? _value.profileId
                : profileId // ignore: cast_nullable_to_non_nullable
                      as String,
            itemId: null == itemId
                ? _value.itemId
                : itemId // ignore: cast_nullable_to_non_nullable
                      as String,
            name: null == name
                ? _value.name
                : name // ignore: cast_nullable_to_non_nullable
                      as String,
            timesWorn: null == timesWorn
                ? _value.timesWorn
                : timesWorn // ignore: cast_nullable_to_non_nullable
                      as int,
            lastWorn: freezed == lastWorn
                ? _value.lastWorn
                : lastWorn // ignore: cast_nullable_to_non_nullable
                      as DateTime?,
            wornTodayCount: null == wornTodayCount
                ? _value.wornTodayCount
                : wornTodayCount // ignore: cast_nullable_to_non_nullable
                      as int,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$WardrobeTodayItemImplCopyWith<$Res>
    implements $WardrobeTodayItemCopyWith<$Res> {
  factory _$$WardrobeTodayItemImplCopyWith(
    _$WardrobeTodayItemImpl value,
    $Res Function(_$WardrobeTodayItemImpl) then,
  ) = __$$WardrobeTodayItemImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    String profileId,
    String itemId,
    String name,
    int timesWorn,
    @JsonKey(
      fromJson: _nullableDateTimeFromJson,
      toJson: _nullableDateTimeToJson,
    )
    DateTime? lastWorn,
    int wornTodayCount,
  });
}

/// @nodoc
class __$$WardrobeTodayItemImplCopyWithImpl<$Res>
    extends _$WardrobeTodayItemCopyWithImpl<$Res, _$WardrobeTodayItemImpl>
    implements _$$WardrobeTodayItemImplCopyWith<$Res> {
  __$$WardrobeTodayItemImplCopyWithImpl(
    _$WardrobeTodayItemImpl _value,
    $Res Function(_$WardrobeTodayItemImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of WardrobeTodayItem
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? profileId = null,
    Object? itemId = null,
    Object? name = null,
    Object? timesWorn = null,
    Object? lastWorn = freezed,
    Object? wornTodayCount = null,
  }) {
    return _then(
      _$WardrobeTodayItemImpl(
        profileId: null == profileId
            ? _value.profileId
            : profileId // ignore: cast_nullable_to_non_nullable
                  as String,
        itemId: null == itemId
            ? _value.itemId
            : itemId // ignore: cast_nullable_to_non_nullable
                  as String,
        name: null == name
            ? _value.name
            : name // ignore: cast_nullable_to_non_nullable
                  as String,
        timesWorn: null == timesWorn
            ? _value.timesWorn
            : timesWorn // ignore: cast_nullable_to_non_nullable
                  as int,
        lastWorn: freezed == lastWorn
            ? _value.lastWorn
            : lastWorn // ignore: cast_nullable_to_non_nullable
                  as DateTime?,
        wornTodayCount: null == wornTodayCount
            ? _value.wornTodayCount
            : wornTodayCount // ignore: cast_nullable_to_non_nullable
                  as int,
      ),
    );
  }
}

/// @nodoc

@JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
class _$WardrobeTodayItemImpl implements _WardrobeTodayItem {
  const _$WardrobeTodayItemImpl({
    required this.profileId,
    required this.itemId,
    required this.name,
    this.timesWorn = 0,
    @JsonKey(
      fromJson: _nullableDateTimeFromJson,
      toJson: _nullableDateTimeToJson,
    )
    this.lastWorn,
    this.wornTodayCount = 0,
  });

  factory _$WardrobeTodayItemImpl.fromJson(Map<String, dynamic> json) =>
      _$$WardrobeTodayItemImplFromJson(json);

  @override
  final String profileId;
  @override
  final String itemId;
  @override
  final String name;
  @override
  @JsonKey()
  final int timesWorn;
  @override
  @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: _nullableDateTimeToJson)
  final DateTime? lastWorn;
  @override
  @JsonKey()
  final int wornTodayCount;

  @override
  String toString() {
    return 'WardrobeTodayItem(profileId: $profileId, itemId: $itemId, name: $name, timesWorn: $timesWorn, lastWorn: $lastWorn, wornTodayCount: $wornTodayCount)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$WardrobeTodayItemImpl &&
            (identical(other.profileId, profileId) ||
                other.profileId == profileId) &&
            (identical(other.itemId, itemId) || other.itemId == itemId) &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.timesWorn, timesWorn) ||
                other.timesWorn == timesWorn) &&
            (identical(other.lastWorn, lastWorn) ||
                other.lastWorn == lastWorn) &&
            (identical(other.wornTodayCount, wornTodayCount) ||
                other.wornTodayCount == wornTodayCount));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    profileId,
    itemId,
    name,
    timesWorn,
    lastWorn,
    wornTodayCount,
  );

  /// Create a copy of WardrobeTodayItem
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$WardrobeTodayItemImplCopyWith<_$WardrobeTodayItemImpl> get copyWith =>
      __$$WardrobeTodayItemImplCopyWithImpl<_$WardrobeTodayItemImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$WardrobeTodayItemImplToJson(this);
  }
}

abstract class _WardrobeTodayItem implements WardrobeTodayItem {
  const factory _WardrobeTodayItem({
    required final String profileId,
    required final String itemId,
    required final String name,
    final int timesWorn,
    @JsonKey(
      fromJson: _nullableDateTimeFromJson,
      toJson: _nullableDateTimeToJson,
    )
    final DateTime? lastWorn,
    final int wornTodayCount,
  }) = _$WardrobeTodayItemImpl;

  factory _WardrobeTodayItem.fromJson(Map<String, dynamic> json) =
      _$WardrobeTodayItemImpl.fromJson;

  @override
  String get profileId;
  @override
  String get itemId;
  @override
  String get name;
  @override
  int get timesWorn;
  @override
  @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: _nullableDateTimeToJson)
  DateTime? get lastWorn;
  @override
  int get wornTodayCount;

  /// Create a copy of WardrobeTodayItem
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$WardrobeTodayItemImplCopyWith<_$WardrobeTodayItemImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

WardrobeTodayResponse _$WardrobeTodayResponseFromJson(
  Map<String, dynamic> json,
) {
  return _WardrobeTodayResponse.fromJson(json);
}

/// @nodoc
mixin _$WardrobeTodayResponse {
  List<WardrobeTodayItem> get items => throw _privateConstructorUsedError;
  int? get itemsTotal => throw _privateConstructorUsedError;

  /// Items with at least one wear today (server-computed).
  int? get wornToday => throw _privateConstructorUsedError;

  /// Serializes this WardrobeTodayResponse to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of WardrobeTodayResponse
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $WardrobeTodayResponseCopyWith<WardrobeTodayResponse> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $WardrobeTodayResponseCopyWith<$Res> {
  factory $WardrobeTodayResponseCopyWith(
    WardrobeTodayResponse value,
    $Res Function(WardrobeTodayResponse) then,
  ) = _$WardrobeTodayResponseCopyWithImpl<$Res, WardrobeTodayResponse>;
  @useResult
  $Res call({List<WardrobeTodayItem> items, int? itemsTotal, int? wornToday});
}

/// @nodoc
class _$WardrobeTodayResponseCopyWithImpl<
  $Res,
  $Val extends WardrobeTodayResponse
>
    implements $WardrobeTodayResponseCopyWith<$Res> {
  _$WardrobeTodayResponseCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of WardrobeTodayResponse
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? items = null,
    Object? itemsTotal = freezed,
    Object? wornToday = freezed,
  }) {
    return _then(
      _value.copyWith(
            items: null == items
                ? _value.items
                : items // ignore: cast_nullable_to_non_nullable
                      as List<WardrobeTodayItem>,
            itemsTotal: freezed == itemsTotal
                ? _value.itemsTotal
                : itemsTotal // ignore: cast_nullable_to_non_nullable
                      as int?,
            wornToday: freezed == wornToday
                ? _value.wornToday
                : wornToday // ignore: cast_nullable_to_non_nullable
                      as int?,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$WardrobeTodayResponseImplCopyWith<$Res>
    implements $WardrobeTodayResponseCopyWith<$Res> {
  factory _$$WardrobeTodayResponseImplCopyWith(
    _$WardrobeTodayResponseImpl value,
    $Res Function(_$WardrobeTodayResponseImpl) then,
  ) = __$$WardrobeTodayResponseImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({List<WardrobeTodayItem> items, int? itemsTotal, int? wornToday});
}

/// @nodoc
class __$$WardrobeTodayResponseImplCopyWithImpl<$Res>
    extends
        _$WardrobeTodayResponseCopyWithImpl<$Res, _$WardrobeTodayResponseImpl>
    implements _$$WardrobeTodayResponseImplCopyWith<$Res> {
  __$$WardrobeTodayResponseImplCopyWithImpl(
    _$WardrobeTodayResponseImpl _value,
    $Res Function(_$WardrobeTodayResponseImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of WardrobeTodayResponse
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? items = null,
    Object? itemsTotal = freezed,
    Object? wornToday = freezed,
  }) {
    return _then(
      _$WardrobeTodayResponseImpl(
        items: null == items
            ? _value._items
            : items // ignore: cast_nullable_to_non_nullable
                  as List<WardrobeTodayItem>,
        itemsTotal: freezed == itemsTotal
            ? _value.itemsTotal
            : itemsTotal // ignore: cast_nullable_to_non_nullable
                  as int?,
        wornToday: freezed == wornToday
            ? _value.wornToday
            : wornToday // ignore: cast_nullable_to_non_nullable
                  as int?,
      ),
    );
  }
}

/// @nodoc

@JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
class _$WardrobeTodayResponseImpl implements _WardrobeTodayResponse {
  const _$WardrobeTodayResponseImpl({
    final List<WardrobeTodayItem> items = const <WardrobeTodayItem>[],
    this.itemsTotal,
    this.wornToday,
  }) : _items = items;

  factory _$WardrobeTodayResponseImpl.fromJson(Map<String, dynamic> json) =>
      _$$WardrobeTodayResponseImplFromJson(json);

  final List<WardrobeTodayItem> _items;
  @override
  @JsonKey()
  List<WardrobeTodayItem> get items {
    if (_items is EqualUnmodifiableListView) return _items;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_items);
  }

  @override
  final int? itemsTotal;

  /// Items with at least one wear today (server-computed).
  @override
  final int? wornToday;

  @override
  String toString() {
    return 'WardrobeTodayResponse(items: $items, itemsTotal: $itemsTotal, wornToday: $wornToday)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$WardrobeTodayResponseImpl &&
            const DeepCollectionEquality().equals(other._items, _items) &&
            (identical(other.itemsTotal, itemsTotal) ||
                other.itemsTotal == itemsTotal) &&
            (identical(other.wornToday, wornToday) ||
                other.wornToday == wornToday));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    const DeepCollectionEquality().hash(_items),
    itemsTotal,
    wornToday,
  );

  /// Create a copy of WardrobeTodayResponse
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$WardrobeTodayResponseImplCopyWith<_$WardrobeTodayResponseImpl>
  get copyWith =>
      __$$WardrobeTodayResponseImplCopyWithImpl<_$WardrobeTodayResponseImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$WardrobeTodayResponseImplToJson(this);
  }
}

abstract class _WardrobeTodayResponse implements WardrobeTodayResponse {
  const factory _WardrobeTodayResponse({
    final List<WardrobeTodayItem> items,
    final int? itemsTotal,
    final int? wornToday,
  }) = _$WardrobeTodayResponseImpl;

  factory _WardrobeTodayResponse.fromJson(Map<String, dynamic> json) =
      _$WardrobeTodayResponseImpl.fromJson;

  @override
  List<WardrobeTodayItem> get items;
  @override
  int? get itemsTotal;

  /// Items with at least one wear today (server-computed).
  @override
  int? get wornToday;

  /// Create a copy of WardrobeTodayResponse
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$WardrobeTodayResponseImplCopyWith<_$WardrobeTodayResponseImpl>
  get copyWith => throw _privateConstructorUsedError;
}

WardrobeProfileStats _$WardrobeProfileStatsFromJson(Map<String, dynamic> json) {
  return _WardrobeProfileStats.fromJson(json);
}

/// @nodoc
mixin _$WardrobeProfileStats {
  String get profileId => throw _privateConstructorUsedError;
  int get timesWorn => throw _privateConstructorUsedError;
  @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: _nullableDateTimeToJson)
  DateTime? get lastWorn => throw _privateConstructorUsedError;
  int? get costPerWearMinor => throw _privateConstructorUsedError;

  /// Serializes this WardrobeProfileStats to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of WardrobeProfileStats
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $WardrobeProfileStatsCopyWith<WardrobeProfileStats> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $WardrobeProfileStatsCopyWith<$Res> {
  factory $WardrobeProfileStatsCopyWith(
    WardrobeProfileStats value,
    $Res Function(WardrobeProfileStats) then,
  ) = _$WardrobeProfileStatsCopyWithImpl<$Res, WardrobeProfileStats>;
  @useResult
  $Res call({
    String profileId,
    int timesWorn,
    @JsonKey(
      fromJson: _nullableDateTimeFromJson,
      toJson: _nullableDateTimeToJson,
    )
    DateTime? lastWorn,
    int? costPerWearMinor,
  });
}

/// @nodoc
class _$WardrobeProfileStatsCopyWithImpl<
  $Res,
  $Val extends WardrobeProfileStats
>
    implements $WardrobeProfileStatsCopyWith<$Res> {
  _$WardrobeProfileStatsCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of WardrobeProfileStats
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? profileId = null,
    Object? timesWorn = null,
    Object? lastWorn = freezed,
    Object? costPerWearMinor = freezed,
  }) {
    return _then(
      _value.copyWith(
            profileId: null == profileId
                ? _value.profileId
                : profileId // ignore: cast_nullable_to_non_nullable
                      as String,
            timesWorn: null == timesWorn
                ? _value.timesWorn
                : timesWorn // ignore: cast_nullable_to_non_nullable
                      as int,
            lastWorn: freezed == lastWorn
                ? _value.lastWorn
                : lastWorn // ignore: cast_nullable_to_non_nullable
                      as DateTime?,
            costPerWearMinor: freezed == costPerWearMinor
                ? _value.costPerWearMinor
                : costPerWearMinor // ignore: cast_nullable_to_non_nullable
                      as int?,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$WardrobeProfileStatsImplCopyWith<$Res>
    implements $WardrobeProfileStatsCopyWith<$Res> {
  factory _$$WardrobeProfileStatsImplCopyWith(
    _$WardrobeProfileStatsImpl value,
    $Res Function(_$WardrobeProfileStatsImpl) then,
  ) = __$$WardrobeProfileStatsImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    String profileId,
    int timesWorn,
    @JsonKey(
      fromJson: _nullableDateTimeFromJson,
      toJson: _nullableDateTimeToJson,
    )
    DateTime? lastWorn,
    int? costPerWearMinor,
  });
}

/// @nodoc
class __$$WardrobeProfileStatsImplCopyWithImpl<$Res>
    extends _$WardrobeProfileStatsCopyWithImpl<$Res, _$WardrobeProfileStatsImpl>
    implements _$$WardrobeProfileStatsImplCopyWith<$Res> {
  __$$WardrobeProfileStatsImplCopyWithImpl(
    _$WardrobeProfileStatsImpl _value,
    $Res Function(_$WardrobeProfileStatsImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of WardrobeProfileStats
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? profileId = null,
    Object? timesWorn = null,
    Object? lastWorn = freezed,
    Object? costPerWearMinor = freezed,
  }) {
    return _then(
      _$WardrobeProfileStatsImpl(
        profileId: null == profileId
            ? _value.profileId
            : profileId // ignore: cast_nullable_to_non_nullable
                  as String,
        timesWorn: null == timesWorn
            ? _value.timesWorn
            : timesWorn // ignore: cast_nullable_to_non_nullable
                  as int,
        lastWorn: freezed == lastWorn
            ? _value.lastWorn
            : lastWorn // ignore: cast_nullable_to_non_nullable
                  as DateTime?,
        costPerWearMinor: freezed == costPerWearMinor
            ? _value.costPerWearMinor
            : costPerWearMinor // ignore: cast_nullable_to_non_nullable
                  as int?,
      ),
    );
  }
}

/// @nodoc

@JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
class _$WardrobeProfileStatsImpl implements _WardrobeProfileStats {
  const _$WardrobeProfileStatsImpl({
    required this.profileId,
    this.timesWorn = 0,
    @JsonKey(
      fromJson: _nullableDateTimeFromJson,
      toJson: _nullableDateTimeToJson,
    )
    this.lastWorn,
    this.costPerWearMinor,
  });

  factory _$WardrobeProfileStatsImpl.fromJson(Map<String, dynamic> json) =>
      _$$WardrobeProfileStatsImplFromJson(json);

  @override
  final String profileId;
  @override
  @JsonKey()
  final int timesWorn;
  @override
  @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: _nullableDateTimeToJson)
  final DateTime? lastWorn;
  @override
  final int? costPerWearMinor;

  @override
  String toString() {
    return 'WardrobeProfileStats(profileId: $profileId, timesWorn: $timesWorn, lastWorn: $lastWorn, costPerWearMinor: $costPerWearMinor)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$WardrobeProfileStatsImpl &&
            (identical(other.profileId, profileId) ||
                other.profileId == profileId) &&
            (identical(other.timesWorn, timesWorn) ||
                other.timesWorn == timesWorn) &&
            (identical(other.lastWorn, lastWorn) ||
                other.lastWorn == lastWorn) &&
            (identical(other.costPerWearMinor, costPerWearMinor) ||
                other.costPerWearMinor == costPerWearMinor));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    profileId,
    timesWorn,
    lastWorn,
    costPerWearMinor,
  );

  /// Create a copy of WardrobeProfileStats
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$WardrobeProfileStatsImplCopyWith<_$WardrobeProfileStatsImpl>
  get copyWith =>
      __$$WardrobeProfileStatsImplCopyWithImpl<_$WardrobeProfileStatsImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$WardrobeProfileStatsImplToJson(this);
  }
}

abstract class _WardrobeProfileStats implements WardrobeProfileStats {
  const factory _WardrobeProfileStats({
    required final String profileId,
    final int timesWorn,
    @JsonKey(
      fromJson: _nullableDateTimeFromJson,
      toJson: _nullableDateTimeToJson,
    )
    final DateTime? lastWorn,
    final int? costPerWearMinor,
  }) = _$WardrobeProfileStatsImpl;

  factory _WardrobeProfileStats.fromJson(Map<String, dynamic> json) =
      _$WardrobeProfileStatsImpl.fromJson;

  @override
  String get profileId;
  @override
  int get timesWorn;
  @override
  @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: _nullableDateTimeToJson)
  DateTime? get lastWorn;
  @override
  int? get costPerWearMinor;

  /// Create a copy of WardrobeProfileStats
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$WardrobeProfileStatsImplCopyWith<_$WardrobeProfileStatsImpl>
  get copyWith => throw _privateConstructorUsedError;
}

WardrobeRebuildStatsResponse _$WardrobeRebuildStatsResponseFromJson(
  Map<String, dynamic> json,
) {
  return _WardrobeRebuildStatsResponse.fromJson(json);
}

/// @nodoc
mixin _$WardrobeRebuildStatsResponse {
  List<WardrobeProfileStats> get stats => throw _privateConstructorUsedError;

  /// Serializes this WardrobeRebuildStatsResponse to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of WardrobeRebuildStatsResponse
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $WardrobeRebuildStatsResponseCopyWith<WardrobeRebuildStatsResponse>
  get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $WardrobeRebuildStatsResponseCopyWith<$Res> {
  factory $WardrobeRebuildStatsResponseCopyWith(
    WardrobeRebuildStatsResponse value,
    $Res Function(WardrobeRebuildStatsResponse) then,
  ) =
      _$WardrobeRebuildStatsResponseCopyWithImpl<
        $Res,
        WardrobeRebuildStatsResponse
      >;
  @useResult
  $Res call({List<WardrobeProfileStats> stats});
}

/// @nodoc
class _$WardrobeRebuildStatsResponseCopyWithImpl<
  $Res,
  $Val extends WardrobeRebuildStatsResponse
>
    implements $WardrobeRebuildStatsResponseCopyWith<$Res> {
  _$WardrobeRebuildStatsResponseCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of WardrobeRebuildStatsResponse
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? stats = null}) {
    return _then(
      _value.copyWith(
            stats: null == stats
                ? _value.stats
                : stats // ignore: cast_nullable_to_non_nullable
                      as List<WardrobeProfileStats>,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$WardrobeRebuildStatsResponseImplCopyWith<$Res>
    implements $WardrobeRebuildStatsResponseCopyWith<$Res> {
  factory _$$WardrobeRebuildStatsResponseImplCopyWith(
    _$WardrobeRebuildStatsResponseImpl value,
    $Res Function(_$WardrobeRebuildStatsResponseImpl) then,
  ) = __$$WardrobeRebuildStatsResponseImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({List<WardrobeProfileStats> stats});
}

/// @nodoc
class __$$WardrobeRebuildStatsResponseImplCopyWithImpl<$Res>
    extends
        _$WardrobeRebuildStatsResponseCopyWithImpl<
          $Res,
          _$WardrobeRebuildStatsResponseImpl
        >
    implements _$$WardrobeRebuildStatsResponseImplCopyWith<$Res> {
  __$$WardrobeRebuildStatsResponseImplCopyWithImpl(
    _$WardrobeRebuildStatsResponseImpl _value,
    $Res Function(_$WardrobeRebuildStatsResponseImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of WardrobeRebuildStatsResponse
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? stats = null}) {
    return _then(
      _$WardrobeRebuildStatsResponseImpl(
        stats: null == stats
            ? _value._stats
            : stats // ignore: cast_nullable_to_non_nullable
                  as List<WardrobeProfileStats>,
      ),
    );
  }
}

/// @nodoc

@JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
class _$WardrobeRebuildStatsResponseImpl
    implements _WardrobeRebuildStatsResponse {
  const _$WardrobeRebuildStatsResponseImpl({
    final List<WardrobeProfileStats> stats = const <WardrobeProfileStats>[],
  }) : _stats = stats;

  factory _$WardrobeRebuildStatsResponseImpl.fromJson(
    Map<String, dynamic> json,
  ) => _$$WardrobeRebuildStatsResponseImplFromJson(json);

  final List<WardrobeProfileStats> _stats;
  @override
  @JsonKey()
  List<WardrobeProfileStats> get stats {
    if (_stats is EqualUnmodifiableListView) return _stats;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_stats);
  }

  @override
  String toString() {
    return 'WardrobeRebuildStatsResponse(stats: $stats)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$WardrobeRebuildStatsResponseImpl &&
            const DeepCollectionEquality().equals(other._stats, _stats));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode =>
      Object.hash(runtimeType, const DeepCollectionEquality().hash(_stats));

  /// Create a copy of WardrobeRebuildStatsResponse
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$WardrobeRebuildStatsResponseImplCopyWith<
    _$WardrobeRebuildStatsResponseImpl
  >
  get copyWith =>
      __$$WardrobeRebuildStatsResponseImplCopyWithImpl<
        _$WardrobeRebuildStatsResponseImpl
      >(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$WardrobeRebuildStatsResponseImplToJson(this);
  }
}

abstract class _WardrobeRebuildStatsResponse
    implements WardrobeRebuildStatsResponse {
  const factory _WardrobeRebuildStatsResponse({
    final List<WardrobeProfileStats> stats,
  }) = _$WardrobeRebuildStatsResponseImpl;

  factory _WardrobeRebuildStatsResponse.fromJson(Map<String, dynamic> json) =
      _$WardrobeRebuildStatsResponseImpl.fromJson;

  @override
  List<WardrobeProfileStats> get stats;

  /// Create a copy of WardrobeRebuildStatsResponse
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$WardrobeRebuildStatsResponseImplCopyWith<
    _$WardrobeRebuildStatsResponseImpl
  >
  get copyWith => throw _privateConstructorUsedError;
}

WardrobeCoverage _$WardrobeCoverageFromJson(Map<String, dynamic> json) {
  return _WardrobeCoverage.fromJson(json);
}

/// @nodoc
mixin _$WardrobeCoverage {
  int get wornAtLeastOnce => throw _privateConstructorUsedError;
  int get neverWorn => throw _privateConstructorUsedError;
  int get daysSinceFirstLog =>
      throw _privateConstructorUsedError; // FieldRename.snake mis-renders the digit boundary as wears_last30_days /
  // gaps_in_last90; the backend (statsvc/service.go) sends
  // wears_last_30_days / gaps_in_last_90 — pin explicitly (same bug class
  // fixed for WardrobeSuggestionKindStat.total30d in Wave 7).
  @JsonKey(name: 'wears_last_30_days')
  int get wearsLast30Days => throw _privateConstructorUsedError;
  @JsonKey(name: 'gaps_in_last_90')
  int get gapsInLast90 => throw _privateConstructorUsedError;
  bool get stale => throw _privateConstructorUsedError;
  double get loggedFraction => throw _privateConstructorUsedError;

  /// Serializes this WardrobeCoverage to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of WardrobeCoverage
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $WardrobeCoverageCopyWith<WardrobeCoverage> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $WardrobeCoverageCopyWith<$Res> {
  factory $WardrobeCoverageCopyWith(
    WardrobeCoverage value,
    $Res Function(WardrobeCoverage) then,
  ) = _$WardrobeCoverageCopyWithImpl<$Res, WardrobeCoverage>;
  @useResult
  $Res call({
    int wornAtLeastOnce,
    int neverWorn,
    int daysSinceFirstLog,
    @JsonKey(name: 'wears_last_30_days') int wearsLast30Days,
    @JsonKey(name: 'gaps_in_last_90') int gapsInLast90,
    bool stale,
    double loggedFraction,
  });
}

/// @nodoc
class _$WardrobeCoverageCopyWithImpl<$Res, $Val extends WardrobeCoverage>
    implements $WardrobeCoverageCopyWith<$Res> {
  _$WardrobeCoverageCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of WardrobeCoverage
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? wornAtLeastOnce = null,
    Object? neverWorn = null,
    Object? daysSinceFirstLog = null,
    Object? wearsLast30Days = null,
    Object? gapsInLast90 = null,
    Object? stale = null,
    Object? loggedFraction = null,
  }) {
    return _then(
      _value.copyWith(
            wornAtLeastOnce: null == wornAtLeastOnce
                ? _value.wornAtLeastOnce
                : wornAtLeastOnce // ignore: cast_nullable_to_non_nullable
                      as int,
            neverWorn: null == neverWorn
                ? _value.neverWorn
                : neverWorn // ignore: cast_nullable_to_non_nullable
                      as int,
            daysSinceFirstLog: null == daysSinceFirstLog
                ? _value.daysSinceFirstLog
                : daysSinceFirstLog // ignore: cast_nullable_to_non_nullable
                      as int,
            wearsLast30Days: null == wearsLast30Days
                ? _value.wearsLast30Days
                : wearsLast30Days // ignore: cast_nullable_to_non_nullable
                      as int,
            gapsInLast90: null == gapsInLast90
                ? _value.gapsInLast90
                : gapsInLast90 // ignore: cast_nullable_to_non_nullable
                      as int,
            stale: null == stale
                ? _value.stale
                : stale // ignore: cast_nullable_to_non_nullable
                      as bool,
            loggedFraction: null == loggedFraction
                ? _value.loggedFraction
                : loggedFraction // ignore: cast_nullable_to_non_nullable
                      as double,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$WardrobeCoverageImplCopyWith<$Res>
    implements $WardrobeCoverageCopyWith<$Res> {
  factory _$$WardrobeCoverageImplCopyWith(
    _$WardrobeCoverageImpl value,
    $Res Function(_$WardrobeCoverageImpl) then,
  ) = __$$WardrobeCoverageImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    int wornAtLeastOnce,
    int neverWorn,
    int daysSinceFirstLog,
    @JsonKey(name: 'wears_last_30_days') int wearsLast30Days,
    @JsonKey(name: 'gaps_in_last_90') int gapsInLast90,
    bool stale,
    double loggedFraction,
  });
}

/// @nodoc
class __$$WardrobeCoverageImplCopyWithImpl<$Res>
    extends _$WardrobeCoverageCopyWithImpl<$Res, _$WardrobeCoverageImpl>
    implements _$$WardrobeCoverageImplCopyWith<$Res> {
  __$$WardrobeCoverageImplCopyWithImpl(
    _$WardrobeCoverageImpl _value,
    $Res Function(_$WardrobeCoverageImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of WardrobeCoverage
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? wornAtLeastOnce = null,
    Object? neverWorn = null,
    Object? daysSinceFirstLog = null,
    Object? wearsLast30Days = null,
    Object? gapsInLast90 = null,
    Object? stale = null,
    Object? loggedFraction = null,
  }) {
    return _then(
      _$WardrobeCoverageImpl(
        wornAtLeastOnce: null == wornAtLeastOnce
            ? _value.wornAtLeastOnce
            : wornAtLeastOnce // ignore: cast_nullable_to_non_nullable
                  as int,
        neverWorn: null == neverWorn
            ? _value.neverWorn
            : neverWorn // ignore: cast_nullable_to_non_nullable
                  as int,
        daysSinceFirstLog: null == daysSinceFirstLog
            ? _value.daysSinceFirstLog
            : daysSinceFirstLog // ignore: cast_nullable_to_non_nullable
                  as int,
        wearsLast30Days: null == wearsLast30Days
            ? _value.wearsLast30Days
            : wearsLast30Days // ignore: cast_nullable_to_non_nullable
                  as int,
        gapsInLast90: null == gapsInLast90
            ? _value.gapsInLast90
            : gapsInLast90 // ignore: cast_nullable_to_non_nullable
                  as int,
        stale: null == stale
            ? _value.stale
            : stale // ignore: cast_nullable_to_non_nullable
                  as bool,
        loggedFraction: null == loggedFraction
            ? _value.loggedFraction
            : loggedFraction // ignore: cast_nullable_to_non_nullable
                  as double,
      ),
    );
  }
}

/// @nodoc

@JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
class _$WardrobeCoverageImpl implements _WardrobeCoverage {
  const _$WardrobeCoverageImpl({
    this.wornAtLeastOnce = 0,
    this.neverWorn = 0,
    this.daysSinceFirstLog = 0,
    @JsonKey(name: 'wears_last_30_days') this.wearsLast30Days = 0,
    @JsonKey(name: 'gaps_in_last_90') this.gapsInLast90 = 0,
    this.stale = false,
    this.loggedFraction = 0.0,
  });

  factory _$WardrobeCoverageImpl.fromJson(Map<String, dynamic> json) =>
      _$$WardrobeCoverageImplFromJson(json);

  @override
  @JsonKey()
  final int wornAtLeastOnce;
  @override
  @JsonKey()
  final int neverWorn;
  @override
  @JsonKey()
  final int daysSinceFirstLog;
  // FieldRename.snake mis-renders the digit boundary as wears_last30_days /
  // gaps_in_last90; the backend (statsvc/service.go) sends
  // wears_last_30_days / gaps_in_last_90 — pin explicitly (same bug class
  // fixed for WardrobeSuggestionKindStat.total30d in Wave 7).
  @override
  @JsonKey(name: 'wears_last_30_days')
  final int wearsLast30Days;
  @override
  @JsonKey(name: 'gaps_in_last_90')
  final int gapsInLast90;
  @override
  @JsonKey()
  final bool stale;
  @override
  @JsonKey()
  final double loggedFraction;

  @override
  String toString() {
    return 'WardrobeCoverage(wornAtLeastOnce: $wornAtLeastOnce, neverWorn: $neverWorn, daysSinceFirstLog: $daysSinceFirstLog, wearsLast30Days: $wearsLast30Days, gapsInLast90: $gapsInLast90, stale: $stale, loggedFraction: $loggedFraction)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$WardrobeCoverageImpl &&
            (identical(other.wornAtLeastOnce, wornAtLeastOnce) ||
                other.wornAtLeastOnce == wornAtLeastOnce) &&
            (identical(other.neverWorn, neverWorn) ||
                other.neverWorn == neverWorn) &&
            (identical(other.daysSinceFirstLog, daysSinceFirstLog) ||
                other.daysSinceFirstLog == daysSinceFirstLog) &&
            (identical(other.wearsLast30Days, wearsLast30Days) ||
                other.wearsLast30Days == wearsLast30Days) &&
            (identical(other.gapsInLast90, gapsInLast90) ||
                other.gapsInLast90 == gapsInLast90) &&
            (identical(other.stale, stale) || other.stale == stale) &&
            (identical(other.loggedFraction, loggedFraction) ||
                other.loggedFraction == loggedFraction));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    wornAtLeastOnce,
    neverWorn,
    daysSinceFirstLog,
    wearsLast30Days,
    gapsInLast90,
    stale,
    loggedFraction,
  );

  /// Create a copy of WardrobeCoverage
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$WardrobeCoverageImplCopyWith<_$WardrobeCoverageImpl> get copyWith =>
      __$$WardrobeCoverageImplCopyWithImpl<_$WardrobeCoverageImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$WardrobeCoverageImplToJson(this);
  }
}

abstract class _WardrobeCoverage implements WardrobeCoverage {
  const factory _WardrobeCoverage({
    final int wornAtLeastOnce,
    final int neverWorn,
    final int daysSinceFirstLog,
    @JsonKey(name: 'wears_last_30_days') final int wearsLast30Days,
    @JsonKey(name: 'gaps_in_last_90') final int gapsInLast90,
    final bool stale,
    final double loggedFraction,
  }) = _$WardrobeCoverageImpl;

  factory _WardrobeCoverage.fromJson(Map<String, dynamic> json) =
      _$WardrobeCoverageImpl.fromJson;

  @override
  int get wornAtLeastOnce;
  @override
  int get neverWorn;
  @override
  int get daysSinceFirstLog; // FieldRename.snake mis-renders the digit boundary as wears_last30_days /
  // gaps_in_last90; the backend (statsvc/service.go) sends
  // wears_last_30_days / gaps_in_last_90 — pin explicitly (same bug class
  // fixed for WardrobeSuggestionKindStat.total30d in Wave 7).
  @override
  @JsonKey(name: 'wears_last_30_days')
  int get wearsLast30Days;
  @override
  @JsonKey(name: 'gaps_in_last_90')
  int get gapsInLast90;
  @override
  bool get stale;
  @override
  double get loggedFraction;

  /// Create a copy of WardrobeCoverage
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$WardrobeCoverageImplCopyWith<_$WardrobeCoverageImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

WardrobeCostPerWearHeadline _$WardrobeCostPerWearHeadlineFromJson(
  Map<String, dynamic> json,
) {
  return _WardrobeCostPerWearHeadline.fromJson(json);
}

/// @nodoc
mixin _$WardrobeCostPerWearHeadline {
  int? get avgCostPerWearMinor => throw _privateConstructorUsedError;
  int get totalItems => throw _privateConstructorUsedError;
  int get totalWears => throw _privateConstructorUsedError;

  /// Serializes this WardrobeCostPerWearHeadline to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of WardrobeCostPerWearHeadline
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $WardrobeCostPerWearHeadlineCopyWith<WardrobeCostPerWearHeadline>
  get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $WardrobeCostPerWearHeadlineCopyWith<$Res> {
  factory $WardrobeCostPerWearHeadlineCopyWith(
    WardrobeCostPerWearHeadline value,
    $Res Function(WardrobeCostPerWearHeadline) then,
  ) =
      _$WardrobeCostPerWearHeadlineCopyWithImpl<
        $Res,
        WardrobeCostPerWearHeadline
      >;
  @useResult
  $Res call({int? avgCostPerWearMinor, int totalItems, int totalWears});
}

/// @nodoc
class _$WardrobeCostPerWearHeadlineCopyWithImpl<
  $Res,
  $Val extends WardrobeCostPerWearHeadline
>
    implements $WardrobeCostPerWearHeadlineCopyWith<$Res> {
  _$WardrobeCostPerWearHeadlineCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of WardrobeCostPerWearHeadline
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? avgCostPerWearMinor = freezed,
    Object? totalItems = null,
    Object? totalWears = null,
  }) {
    return _then(
      _value.copyWith(
            avgCostPerWearMinor: freezed == avgCostPerWearMinor
                ? _value.avgCostPerWearMinor
                : avgCostPerWearMinor // ignore: cast_nullable_to_non_nullable
                      as int?,
            totalItems: null == totalItems
                ? _value.totalItems
                : totalItems // ignore: cast_nullable_to_non_nullable
                      as int,
            totalWears: null == totalWears
                ? _value.totalWears
                : totalWears // ignore: cast_nullable_to_non_nullable
                      as int,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$WardrobeCostPerWearHeadlineImplCopyWith<$Res>
    implements $WardrobeCostPerWearHeadlineCopyWith<$Res> {
  factory _$$WardrobeCostPerWearHeadlineImplCopyWith(
    _$WardrobeCostPerWearHeadlineImpl value,
    $Res Function(_$WardrobeCostPerWearHeadlineImpl) then,
  ) = __$$WardrobeCostPerWearHeadlineImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({int? avgCostPerWearMinor, int totalItems, int totalWears});
}

/// @nodoc
class __$$WardrobeCostPerWearHeadlineImplCopyWithImpl<$Res>
    extends
        _$WardrobeCostPerWearHeadlineCopyWithImpl<
          $Res,
          _$WardrobeCostPerWearHeadlineImpl
        >
    implements _$$WardrobeCostPerWearHeadlineImplCopyWith<$Res> {
  __$$WardrobeCostPerWearHeadlineImplCopyWithImpl(
    _$WardrobeCostPerWearHeadlineImpl _value,
    $Res Function(_$WardrobeCostPerWearHeadlineImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of WardrobeCostPerWearHeadline
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? avgCostPerWearMinor = freezed,
    Object? totalItems = null,
    Object? totalWears = null,
  }) {
    return _then(
      _$WardrobeCostPerWearHeadlineImpl(
        avgCostPerWearMinor: freezed == avgCostPerWearMinor
            ? _value.avgCostPerWearMinor
            : avgCostPerWearMinor // ignore: cast_nullable_to_non_nullable
                  as int?,
        totalItems: null == totalItems
            ? _value.totalItems
            : totalItems // ignore: cast_nullable_to_non_nullable
                  as int,
        totalWears: null == totalWears
            ? _value.totalWears
            : totalWears // ignore: cast_nullable_to_non_nullable
                  as int,
      ),
    );
  }
}

/// @nodoc

@JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
class _$WardrobeCostPerWearHeadlineImpl
    implements _WardrobeCostPerWearHeadline {
  const _$WardrobeCostPerWearHeadlineImpl({
    this.avgCostPerWearMinor,
    this.totalItems = 0,
    this.totalWears = 0,
  });

  factory _$WardrobeCostPerWearHeadlineImpl.fromJson(
    Map<String, dynamic> json,
  ) => _$$WardrobeCostPerWearHeadlineImplFromJson(json);

  @override
  final int? avgCostPerWearMinor;
  @override
  @JsonKey()
  final int totalItems;
  @override
  @JsonKey()
  final int totalWears;

  @override
  String toString() {
    return 'WardrobeCostPerWearHeadline(avgCostPerWearMinor: $avgCostPerWearMinor, totalItems: $totalItems, totalWears: $totalWears)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$WardrobeCostPerWearHeadlineImpl &&
            (identical(other.avgCostPerWearMinor, avgCostPerWearMinor) ||
                other.avgCostPerWearMinor == avgCostPerWearMinor) &&
            (identical(other.totalItems, totalItems) ||
                other.totalItems == totalItems) &&
            (identical(other.totalWears, totalWears) ||
                other.totalWears == totalWears));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode =>
      Object.hash(runtimeType, avgCostPerWearMinor, totalItems, totalWears);

  /// Create a copy of WardrobeCostPerWearHeadline
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$WardrobeCostPerWearHeadlineImplCopyWith<_$WardrobeCostPerWearHeadlineImpl>
  get copyWith =>
      __$$WardrobeCostPerWearHeadlineImplCopyWithImpl<
        _$WardrobeCostPerWearHeadlineImpl
      >(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$WardrobeCostPerWearHeadlineImplToJson(this);
  }
}

abstract class _WardrobeCostPerWearHeadline
    implements WardrobeCostPerWearHeadline {
  const factory _WardrobeCostPerWearHeadline({
    final int? avgCostPerWearMinor,
    final int totalItems,
    final int totalWears,
  }) = _$WardrobeCostPerWearHeadlineImpl;

  factory _WardrobeCostPerWearHeadline.fromJson(Map<String, dynamic> json) =
      _$WardrobeCostPerWearHeadlineImpl.fromJson;

  @override
  int? get avgCostPerWearMinor;
  @override
  int get totalItems;
  @override
  int get totalWears;

  /// Create a copy of WardrobeCostPerWearHeadline
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$WardrobeCostPerWearHeadlineImplCopyWith<_$WardrobeCostPerWearHeadlineImpl>
  get copyWith => throw _privateConstructorUsedError;
}

WardrobeCostPerWearRow _$WardrobeCostPerWearRowFromJson(
  Map<String, dynamic> json,
) {
  return _WardrobeCostPerWearRow.fromJson(json);
}

/// @nodoc
mixin _$WardrobeCostPerWearRow {
  String get profileId => throw _privateConstructorUsedError;
  String get itemId => throw _privateConstructorUsedError;
  String get name => throw _privateConstructorUsedError;
  int? get priceMinor => throw _privateConstructorUsedError;
  String? get currency => throw _privateConstructorUsedError;
  int get timesWorn => throw _privateConstructorUsedError;
  @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: _nullableDateTimeToJson)
  DateTime? get lastWorn => throw _privateConstructorUsedError;
  int? get costPerWearMinor => throw _privateConstructorUsedError;

  /// Serializes this WardrobeCostPerWearRow to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of WardrobeCostPerWearRow
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $WardrobeCostPerWearRowCopyWith<WardrobeCostPerWearRow> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $WardrobeCostPerWearRowCopyWith<$Res> {
  factory $WardrobeCostPerWearRowCopyWith(
    WardrobeCostPerWearRow value,
    $Res Function(WardrobeCostPerWearRow) then,
  ) = _$WardrobeCostPerWearRowCopyWithImpl<$Res, WardrobeCostPerWearRow>;
  @useResult
  $Res call({
    String profileId,
    String itemId,
    String name,
    int? priceMinor,
    String? currency,
    int timesWorn,
    @JsonKey(
      fromJson: _nullableDateTimeFromJson,
      toJson: _nullableDateTimeToJson,
    )
    DateTime? lastWorn,
    int? costPerWearMinor,
  });
}

/// @nodoc
class _$WardrobeCostPerWearRowCopyWithImpl<
  $Res,
  $Val extends WardrobeCostPerWearRow
>
    implements $WardrobeCostPerWearRowCopyWith<$Res> {
  _$WardrobeCostPerWearRowCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of WardrobeCostPerWearRow
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? profileId = null,
    Object? itemId = null,
    Object? name = null,
    Object? priceMinor = freezed,
    Object? currency = freezed,
    Object? timesWorn = null,
    Object? lastWorn = freezed,
    Object? costPerWearMinor = freezed,
  }) {
    return _then(
      _value.copyWith(
            profileId: null == profileId
                ? _value.profileId
                : profileId // ignore: cast_nullable_to_non_nullable
                      as String,
            itemId: null == itemId
                ? _value.itemId
                : itemId // ignore: cast_nullable_to_non_nullable
                      as String,
            name: null == name
                ? _value.name
                : name // ignore: cast_nullable_to_non_nullable
                      as String,
            priceMinor: freezed == priceMinor
                ? _value.priceMinor
                : priceMinor // ignore: cast_nullable_to_non_nullable
                      as int?,
            currency: freezed == currency
                ? _value.currency
                : currency // ignore: cast_nullable_to_non_nullable
                      as String?,
            timesWorn: null == timesWorn
                ? _value.timesWorn
                : timesWorn // ignore: cast_nullable_to_non_nullable
                      as int,
            lastWorn: freezed == lastWorn
                ? _value.lastWorn
                : lastWorn // ignore: cast_nullable_to_non_nullable
                      as DateTime?,
            costPerWearMinor: freezed == costPerWearMinor
                ? _value.costPerWearMinor
                : costPerWearMinor // ignore: cast_nullable_to_non_nullable
                      as int?,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$WardrobeCostPerWearRowImplCopyWith<$Res>
    implements $WardrobeCostPerWearRowCopyWith<$Res> {
  factory _$$WardrobeCostPerWearRowImplCopyWith(
    _$WardrobeCostPerWearRowImpl value,
    $Res Function(_$WardrobeCostPerWearRowImpl) then,
  ) = __$$WardrobeCostPerWearRowImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    String profileId,
    String itemId,
    String name,
    int? priceMinor,
    String? currency,
    int timesWorn,
    @JsonKey(
      fromJson: _nullableDateTimeFromJson,
      toJson: _nullableDateTimeToJson,
    )
    DateTime? lastWorn,
    int? costPerWearMinor,
  });
}

/// @nodoc
class __$$WardrobeCostPerWearRowImplCopyWithImpl<$Res>
    extends
        _$WardrobeCostPerWearRowCopyWithImpl<$Res, _$WardrobeCostPerWearRowImpl>
    implements _$$WardrobeCostPerWearRowImplCopyWith<$Res> {
  __$$WardrobeCostPerWearRowImplCopyWithImpl(
    _$WardrobeCostPerWearRowImpl _value,
    $Res Function(_$WardrobeCostPerWearRowImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of WardrobeCostPerWearRow
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? profileId = null,
    Object? itemId = null,
    Object? name = null,
    Object? priceMinor = freezed,
    Object? currency = freezed,
    Object? timesWorn = null,
    Object? lastWorn = freezed,
    Object? costPerWearMinor = freezed,
  }) {
    return _then(
      _$WardrobeCostPerWearRowImpl(
        profileId: null == profileId
            ? _value.profileId
            : profileId // ignore: cast_nullable_to_non_nullable
                  as String,
        itemId: null == itemId
            ? _value.itemId
            : itemId // ignore: cast_nullable_to_non_nullable
                  as String,
        name: null == name
            ? _value.name
            : name // ignore: cast_nullable_to_non_nullable
                  as String,
        priceMinor: freezed == priceMinor
            ? _value.priceMinor
            : priceMinor // ignore: cast_nullable_to_non_nullable
                  as int?,
        currency: freezed == currency
            ? _value.currency
            : currency // ignore: cast_nullable_to_non_nullable
                  as String?,
        timesWorn: null == timesWorn
            ? _value.timesWorn
            : timesWorn // ignore: cast_nullable_to_non_nullable
                  as int,
        lastWorn: freezed == lastWorn
            ? _value.lastWorn
            : lastWorn // ignore: cast_nullable_to_non_nullable
                  as DateTime?,
        costPerWearMinor: freezed == costPerWearMinor
            ? _value.costPerWearMinor
            : costPerWearMinor // ignore: cast_nullable_to_non_nullable
                  as int?,
      ),
    );
  }
}

/// @nodoc

@JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
class _$WardrobeCostPerWearRowImpl implements _WardrobeCostPerWearRow {
  const _$WardrobeCostPerWearRowImpl({
    required this.profileId,
    required this.itemId,
    required this.name,
    this.priceMinor,
    this.currency,
    this.timesWorn = 0,
    @JsonKey(
      fromJson: _nullableDateTimeFromJson,
      toJson: _nullableDateTimeToJson,
    )
    this.lastWorn,
    this.costPerWearMinor,
  });

  factory _$WardrobeCostPerWearRowImpl.fromJson(Map<String, dynamic> json) =>
      _$$WardrobeCostPerWearRowImplFromJson(json);

  @override
  final String profileId;
  @override
  final String itemId;
  @override
  final String name;
  @override
  final int? priceMinor;
  @override
  final String? currency;
  @override
  @JsonKey()
  final int timesWorn;
  @override
  @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: _nullableDateTimeToJson)
  final DateTime? lastWorn;
  @override
  final int? costPerWearMinor;

  @override
  String toString() {
    return 'WardrobeCostPerWearRow(profileId: $profileId, itemId: $itemId, name: $name, priceMinor: $priceMinor, currency: $currency, timesWorn: $timesWorn, lastWorn: $lastWorn, costPerWearMinor: $costPerWearMinor)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$WardrobeCostPerWearRowImpl &&
            (identical(other.profileId, profileId) ||
                other.profileId == profileId) &&
            (identical(other.itemId, itemId) || other.itemId == itemId) &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.priceMinor, priceMinor) ||
                other.priceMinor == priceMinor) &&
            (identical(other.currency, currency) ||
                other.currency == currency) &&
            (identical(other.timesWorn, timesWorn) ||
                other.timesWorn == timesWorn) &&
            (identical(other.lastWorn, lastWorn) ||
                other.lastWorn == lastWorn) &&
            (identical(other.costPerWearMinor, costPerWearMinor) ||
                other.costPerWearMinor == costPerWearMinor));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    profileId,
    itemId,
    name,
    priceMinor,
    currency,
    timesWorn,
    lastWorn,
    costPerWearMinor,
  );

  /// Create a copy of WardrobeCostPerWearRow
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$WardrobeCostPerWearRowImplCopyWith<_$WardrobeCostPerWearRowImpl>
  get copyWith =>
      __$$WardrobeCostPerWearRowImplCopyWithImpl<_$WardrobeCostPerWearRowImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$WardrobeCostPerWearRowImplToJson(this);
  }
}

abstract class _WardrobeCostPerWearRow implements WardrobeCostPerWearRow {
  const factory _WardrobeCostPerWearRow({
    required final String profileId,
    required final String itemId,
    required final String name,
    final int? priceMinor,
    final String? currency,
    final int timesWorn,
    @JsonKey(
      fromJson: _nullableDateTimeFromJson,
      toJson: _nullableDateTimeToJson,
    )
    final DateTime? lastWorn,
    final int? costPerWearMinor,
  }) = _$WardrobeCostPerWearRowImpl;

  factory _WardrobeCostPerWearRow.fromJson(Map<String, dynamic> json) =
      _$WardrobeCostPerWearRowImpl.fromJson;

  @override
  String get profileId;
  @override
  String get itemId;
  @override
  String get name;
  @override
  int? get priceMinor;
  @override
  String? get currency;
  @override
  int get timesWorn;
  @override
  @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: _nullableDateTimeToJson)
  DateTime? get lastWorn;
  @override
  int? get costPerWearMinor;

  /// Create a copy of WardrobeCostPerWearRow
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$WardrobeCostPerWearRowImplCopyWith<_$WardrobeCostPerWearRowImpl>
  get copyWith => throw _privateConstructorUsedError;
}

WardrobeCostPerWearDashboard _$WardrobeCostPerWearDashboardFromJson(
  Map<String, dynamic> json,
) {
  return _WardrobeCostPerWearDashboard.fromJson(json);
}

/// @nodoc
mixin _$WardrobeCostPerWearDashboard {
  WardrobeCostPerWearHeadline get headline =>
      throw _privateConstructorUsedError;
  List<WardrobeCostPerWearRow> get rows => throw _privateConstructorUsedError;
  WardrobeCoverage get coverage => throw _privateConstructorUsedError;

  /// Serializes this WardrobeCostPerWearDashboard to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of WardrobeCostPerWearDashboard
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $WardrobeCostPerWearDashboardCopyWith<WardrobeCostPerWearDashboard>
  get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $WardrobeCostPerWearDashboardCopyWith<$Res> {
  factory $WardrobeCostPerWearDashboardCopyWith(
    WardrobeCostPerWearDashboard value,
    $Res Function(WardrobeCostPerWearDashboard) then,
  ) =
      _$WardrobeCostPerWearDashboardCopyWithImpl<
        $Res,
        WardrobeCostPerWearDashboard
      >;
  @useResult
  $Res call({
    WardrobeCostPerWearHeadline headline,
    List<WardrobeCostPerWearRow> rows,
    WardrobeCoverage coverage,
  });

  $WardrobeCostPerWearHeadlineCopyWith<$Res> get headline;
  $WardrobeCoverageCopyWith<$Res> get coverage;
}

/// @nodoc
class _$WardrobeCostPerWearDashboardCopyWithImpl<
  $Res,
  $Val extends WardrobeCostPerWearDashboard
>
    implements $WardrobeCostPerWearDashboardCopyWith<$Res> {
  _$WardrobeCostPerWearDashboardCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of WardrobeCostPerWearDashboard
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? headline = null,
    Object? rows = null,
    Object? coverage = null,
  }) {
    return _then(
      _value.copyWith(
            headline: null == headline
                ? _value.headline
                : headline // ignore: cast_nullable_to_non_nullable
                      as WardrobeCostPerWearHeadline,
            rows: null == rows
                ? _value.rows
                : rows // ignore: cast_nullable_to_non_nullable
                      as List<WardrobeCostPerWearRow>,
            coverage: null == coverage
                ? _value.coverage
                : coverage // ignore: cast_nullable_to_non_nullable
                      as WardrobeCoverage,
          )
          as $Val,
    );
  }

  /// Create a copy of WardrobeCostPerWearDashboard
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $WardrobeCostPerWearHeadlineCopyWith<$Res> get headline {
    return $WardrobeCostPerWearHeadlineCopyWith<$Res>(_value.headline, (value) {
      return _then(_value.copyWith(headline: value) as $Val);
    });
  }

  /// Create a copy of WardrobeCostPerWearDashboard
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $WardrobeCoverageCopyWith<$Res> get coverage {
    return $WardrobeCoverageCopyWith<$Res>(_value.coverage, (value) {
      return _then(_value.copyWith(coverage: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$WardrobeCostPerWearDashboardImplCopyWith<$Res>
    implements $WardrobeCostPerWearDashboardCopyWith<$Res> {
  factory _$$WardrobeCostPerWearDashboardImplCopyWith(
    _$WardrobeCostPerWearDashboardImpl value,
    $Res Function(_$WardrobeCostPerWearDashboardImpl) then,
  ) = __$$WardrobeCostPerWearDashboardImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    WardrobeCostPerWearHeadline headline,
    List<WardrobeCostPerWearRow> rows,
    WardrobeCoverage coverage,
  });

  @override
  $WardrobeCostPerWearHeadlineCopyWith<$Res> get headline;
  @override
  $WardrobeCoverageCopyWith<$Res> get coverage;
}

/// @nodoc
class __$$WardrobeCostPerWearDashboardImplCopyWithImpl<$Res>
    extends
        _$WardrobeCostPerWearDashboardCopyWithImpl<
          $Res,
          _$WardrobeCostPerWearDashboardImpl
        >
    implements _$$WardrobeCostPerWearDashboardImplCopyWith<$Res> {
  __$$WardrobeCostPerWearDashboardImplCopyWithImpl(
    _$WardrobeCostPerWearDashboardImpl _value,
    $Res Function(_$WardrobeCostPerWearDashboardImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of WardrobeCostPerWearDashboard
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? headline = null,
    Object? rows = null,
    Object? coverage = null,
  }) {
    return _then(
      _$WardrobeCostPerWearDashboardImpl(
        headline: null == headline
            ? _value.headline
            : headline // ignore: cast_nullable_to_non_nullable
                  as WardrobeCostPerWearHeadline,
        rows: null == rows
            ? _value._rows
            : rows // ignore: cast_nullable_to_non_nullable
                  as List<WardrobeCostPerWearRow>,
        coverage: null == coverage
            ? _value.coverage
            : coverage // ignore: cast_nullable_to_non_nullable
                  as WardrobeCoverage,
      ),
    );
  }
}

/// @nodoc

@JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
class _$WardrobeCostPerWearDashboardImpl
    implements _WardrobeCostPerWearDashboard {
  const _$WardrobeCostPerWearDashboardImpl({
    required this.headline,
    final List<WardrobeCostPerWearRow> rows = const <WardrobeCostPerWearRow>[],
    required this.coverage,
  }) : _rows = rows;

  factory _$WardrobeCostPerWearDashboardImpl.fromJson(
    Map<String, dynamic> json,
  ) => _$$WardrobeCostPerWearDashboardImplFromJson(json);

  @override
  final WardrobeCostPerWearHeadline headline;
  final List<WardrobeCostPerWearRow> _rows;
  @override
  @JsonKey()
  List<WardrobeCostPerWearRow> get rows {
    if (_rows is EqualUnmodifiableListView) return _rows;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_rows);
  }

  @override
  final WardrobeCoverage coverage;

  @override
  String toString() {
    return 'WardrobeCostPerWearDashboard(headline: $headline, rows: $rows, coverage: $coverage)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$WardrobeCostPerWearDashboardImpl &&
            (identical(other.headline, headline) ||
                other.headline == headline) &&
            const DeepCollectionEquality().equals(other._rows, _rows) &&
            (identical(other.coverage, coverage) ||
                other.coverage == coverage));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    headline,
    const DeepCollectionEquality().hash(_rows),
    coverage,
  );

  /// Create a copy of WardrobeCostPerWearDashboard
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$WardrobeCostPerWearDashboardImplCopyWith<
    _$WardrobeCostPerWearDashboardImpl
  >
  get copyWith =>
      __$$WardrobeCostPerWearDashboardImplCopyWithImpl<
        _$WardrobeCostPerWearDashboardImpl
      >(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$WardrobeCostPerWearDashboardImplToJson(this);
  }
}

abstract class _WardrobeCostPerWearDashboard
    implements WardrobeCostPerWearDashboard {
  const factory _WardrobeCostPerWearDashboard({
    required final WardrobeCostPerWearHeadline headline,
    final List<WardrobeCostPerWearRow> rows,
    required final WardrobeCoverage coverage,
  }) = _$WardrobeCostPerWearDashboardImpl;

  factory _WardrobeCostPerWearDashboard.fromJson(Map<String, dynamic> json) =
      _$WardrobeCostPerWearDashboardImpl.fromJson;

  @override
  WardrobeCostPerWearHeadline get headline;
  @override
  List<WardrobeCostPerWearRow> get rows;
  @override
  WardrobeCoverage get coverage;

  /// Create a copy of WardrobeCostPerWearDashboard
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$WardrobeCostPerWearDashboardImplCopyWith<
    _$WardrobeCostPerWearDashboardImpl
  >
  get copyWith => throw _privateConstructorUsedError;
}

WardrobeStyleProfileUnusedItem _$WardrobeStyleProfileUnusedItemFromJson(
  Map<String, dynamic> json,
) {
  return _WardrobeStyleProfileUnusedItem.fromJson(json);
}

/// @nodoc
mixin _$WardrobeStyleProfileUnusedItem {
  String get itemId => throw _privateConstructorUsedError;
  String get name => throw _privateConstructorUsedError;

  /// Serializes this WardrobeStyleProfileUnusedItem to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of WardrobeStyleProfileUnusedItem
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $WardrobeStyleProfileUnusedItemCopyWith<WardrobeStyleProfileUnusedItem>
  get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $WardrobeStyleProfileUnusedItemCopyWith<$Res> {
  factory $WardrobeStyleProfileUnusedItemCopyWith(
    WardrobeStyleProfileUnusedItem value,
    $Res Function(WardrobeStyleProfileUnusedItem) then,
  ) =
      _$WardrobeStyleProfileUnusedItemCopyWithImpl<
        $Res,
        WardrobeStyleProfileUnusedItem
      >;
  @useResult
  $Res call({String itemId, String name});
}

/// @nodoc
class _$WardrobeStyleProfileUnusedItemCopyWithImpl<
  $Res,
  $Val extends WardrobeStyleProfileUnusedItem
>
    implements $WardrobeStyleProfileUnusedItemCopyWith<$Res> {
  _$WardrobeStyleProfileUnusedItemCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of WardrobeStyleProfileUnusedItem
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? itemId = null, Object? name = null}) {
    return _then(
      _value.copyWith(
            itemId: null == itemId
                ? _value.itemId
                : itemId // ignore: cast_nullable_to_non_nullable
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
abstract class _$$WardrobeStyleProfileUnusedItemImplCopyWith<$Res>
    implements $WardrobeStyleProfileUnusedItemCopyWith<$Res> {
  factory _$$WardrobeStyleProfileUnusedItemImplCopyWith(
    _$WardrobeStyleProfileUnusedItemImpl value,
    $Res Function(_$WardrobeStyleProfileUnusedItemImpl) then,
  ) = __$$WardrobeStyleProfileUnusedItemImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({String itemId, String name});
}

/// @nodoc
class __$$WardrobeStyleProfileUnusedItemImplCopyWithImpl<$Res>
    extends
        _$WardrobeStyleProfileUnusedItemCopyWithImpl<
          $Res,
          _$WardrobeStyleProfileUnusedItemImpl
        >
    implements _$$WardrobeStyleProfileUnusedItemImplCopyWith<$Res> {
  __$$WardrobeStyleProfileUnusedItemImplCopyWithImpl(
    _$WardrobeStyleProfileUnusedItemImpl _value,
    $Res Function(_$WardrobeStyleProfileUnusedItemImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of WardrobeStyleProfileUnusedItem
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? itemId = null, Object? name = null}) {
    return _then(
      _$WardrobeStyleProfileUnusedItemImpl(
        itemId: null == itemId
            ? _value.itemId
            : itemId // ignore: cast_nullable_to_non_nullable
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

@JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
class _$WardrobeStyleProfileUnusedItemImpl
    implements _WardrobeStyleProfileUnusedItem {
  const _$WardrobeStyleProfileUnusedItemImpl({
    required this.itemId,
    required this.name,
  });

  factory _$WardrobeStyleProfileUnusedItemImpl.fromJson(
    Map<String, dynamic> json,
  ) => _$$WardrobeStyleProfileUnusedItemImplFromJson(json);

  @override
  final String itemId;
  @override
  final String name;

  @override
  String toString() {
    return 'WardrobeStyleProfileUnusedItem(itemId: $itemId, name: $name)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$WardrobeStyleProfileUnusedItemImpl &&
            (identical(other.itemId, itemId) || other.itemId == itemId) &&
            (identical(other.name, name) || other.name == name));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, itemId, name);

  /// Create a copy of WardrobeStyleProfileUnusedItem
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$WardrobeStyleProfileUnusedItemImplCopyWith<
    _$WardrobeStyleProfileUnusedItemImpl
  >
  get copyWith =>
      __$$WardrobeStyleProfileUnusedItemImplCopyWithImpl<
        _$WardrobeStyleProfileUnusedItemImpl
      >(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$WardrobeStyleProfileUnusedItemImplToJson(this);
  }
}

abstract class _WardrobeStyleProfileUnusedItem
    implements WardrobeStyleProfileUnusedItem {
  const factory _WardrobeStyleProfileUnusedItem({
    required final String itemId,
    required final String name,
  }) = _$WardrobeStyleProfileUnusedItemImpl;

  factory _WardrobeStyleProfileUnusedItem.fromJson(Map<String, dynamic> json) =
      _$WardrobeStyleProfileUnusedItemImpl.fromJson;

  @override
  String get itemId;
  @override
  String get name;

  /// Create a copy of WardrobeStyleProfileUnusedItem
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$WardrobeStyleProfileUnusedItemImplCopyWith<
    _$WardrobeStyleProfileUnusedItemImpl
  >
  get copyWith => throw _privateConstructorUsedError;
}

WardrobeStyleProfileDisplay _$WardrobeStyleProfileDisplayFromJson(
  Map<String, dynamic> json,
) {
  return _WardrobeStyleProfileDisplay.fromJson(json);
}

/// @nodoc
mixin _$WardrobeStyleProfileDisplay {
  int get totalItems =>
      throw _privateConstructorUsedError; // `fieldRename: snake` doesn't split a letter/digit run like "30d", so
  // these need an explicit key to hit the real `unused_30d`/`unused_90d`.
  @JsonKey(name: 'unused_30d')
  List<WardrobeStyleProfileUnusedItem> get unused30d =>
      throw _privateConstructorUsedError;
  @JsonKey(name: 'unused_90d')
  List<WardrobeStyleProfileUnusedItem> get unused90d =>
      throw _privateConstructorUsedError;

  /// Serializes this WardrobeStyleProfileDisplay to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of WardrobeStyleProfileDisplay
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $WardrobeStyleProfileDisplayCopyWith<WardrobeStyleProfileDisplay>
  get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $WardrobeStyleProfileDisplayCopyWith<$Res> {
  factory $WardrobeStyleProfileDisplayCopyWith(
    WardrobeStyleProfileDisplay value,
    $Res Function(WardrobeStyleProfileDisplay) then,
  ) =
      _$WardrobeStyleProfileDisplayCopyWithImpl<
        $Res,
        WardrobeStyleProfileDisplay
      >;
  @useResult
  $Res call({
    int totalItems,
    @JsonKey(name: 'unused_30d') List<WardrobeStyleProfileUnusedItem> unused30d,
    @JsonKey(name: 'unused_90d') List<WardrobeStyleProfileUnusedItem> unused90d,
  });
}

/// @nodoc
class _$WardrobeStyleProfileDisplayCopyWithImpl<
  $Res,
  $Val extends WardrobeStyleProfileDisplay
>
    implements $WardrobeStyleProfileDisplayCopyWith<$Res> {
  _$WardrobeStyleProfileDisplayCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of WardrobeStyleProfileDisplay
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? totalItems = null,
    Object? unused30d = null,
    Object? unused90d = null,
  }) {
    return _then(
      _value.copyWith(
            totalItems: null == totalItems
                ? _value.totalItems
                : totalItems // ignore: cast_nullable_to_non_nullable
                      as int,
            unused30d: null == unused30d
                ? _value.unused30d
                : unused30d // ignore: cast_nullable_to_non_nullable
                      as List<WardrobeStyleProfileUnusedItem>,
            unused90d: null == unused90d
                ? _value.unused90d
                : unused90d // ignore: cast_nullable_to_non_nullable
                      as List<WardrobeStyleProfileUnusedItem>,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$WardrobeStyleProfileDisplayImplCopyWith<$Res>
    implements $WardrobeStyleProfileDisplayCopyWith<$Res> {
  factory _$$WardrobeStyleProfileDisplayImplCopyWith(
    _$WardrobeStyleProfileDisplayImpl value,
    $Res Function(_$WardrobeStyleProfileDisplayImpl) then,
  ) = __$$WardrobeStyleProfileDisplayImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    int totalItems,
    @JsonKey(name: 'unused_30d') List<WardrobeStyleProfileUnusedItem> unused30d,
    @JsonKey(name: 'unused_90d') List<WardrobeStyleProfileUnusedItem> unused90d,
  });
}

/// @nodoc
class __$$WardrobeStyleProfileDisplayImplCopyWithImpl<$Res>
    extends
        _$WardrobeStyleProfileDisplayCopyWithImpl<
          $Res,
          _$WardrobeStyleProfileDisplayImpl
        >
    implements _$$WardrobeStyleProfileDisplayImplCopyWith<$Res> {
  __$$WardrobeStyleProfileDisplayImplCopyWithImpl(
    _$WardrobeStyleProfileDisplayImpl _value,
    $Res Function(_$WardrobeStyleProfileDisplayImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of WardrobeStyleProfileDisplay
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? totalItems = null,
    Object? unused30d = null,
    Object? unused90d = null,
  }) {
    return _then(
      _$WardrobeStyleProfileDisplayImpl(
        totalItems: null == totalItems
            ? _value.totalItems
            : totalItems // ignore: cast_nullable_to_non_nullable
                  as int,
        unused30d: null == unused30d
            ? _value._unused30d
            : unused30d // ignore: cast_nullable_to_non_nullable
                  as List<WardrobeStyleProfileUnusedItem>,
        unused90d: null == unused90d
            ? _value._unused90d
            : unused90d // ignore: cast_nullable_to_non_nullable
                  as List<WardrobeStyleProfileUnusedItem>,
      ),
    );
  }
}

/// @nodoc

@JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
class _$WardrobeStyleProfileDisplayImpl
    implements _WardrobeStyleProfileDisplay {
  const _$WardrobeStyleProfileDisplayImpl({
    this.totalItems = 0,
    @JsonKey(name: 'unused_30d')
    final List<WardrobeStyleProfileUnusedItem> unused30d =
        const <WardrobeStyleProfileUnusedItem>[],
    @JsonKey(name: 'unused_90d')
    final List<WardrobeStyleProfileUnusedItem> unused90d =
        const <WardrobeStyleProfileUnusedItem>[],
  }) : _unused30d = unused30d,
       _unused90d = unused90d;

  factory _$WardrobeStyleProfileDisplayImpl.fromJson(
    Map<String, dynamic> json,
  ) => _$$WardrobeStyleProfileDisplayImplFromJson(json);

  @override
  @JsonKey()
  final int totalItems;
  // `fieldRename: snake` doesn't split a letter/digit run like "30d", so
  // these need an explicit key to hit the real `unused_30d`/`unused_90d`.
  final List<WardrobeStyleProfileUnusedItem> _unused30d;
  // `fieldRename: snake` doesn't split a letter/digit run like "30d", so
  // these need an explicit key to hit the real `unused_30d`/`unused_90d`.
  @override
  @JsonKey(name: 'unused_30d')
  List<WardrobeStyleProfileUnusedItem> get unused30d {
    if (_unused30d is EqualUnmodifiableListView) return _unused30d;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_unused30d);
  }

  final List<WardrobeStyleProfileUnusedItem> _unused90d;
  @override
  @JsonKey(name: 'unused_90d')
  List<WardrobeStyleProfileUnusedItem> get unused90d {
    if (_unused90d is EqualUnmodifiableListView) return _unused90d;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_unused90d);
  }

  @override
  String toString() {
    return 'WardrobeStyleProfileDisplay(totalItems: $totalItems, unused30d: $unused30d, unused90d: $unused90d)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$WardrobeStyleProfileDisplayImpl &&
            (identical(other.totalItems, totalItems) ||
                other.totalItems == totalItems) &&
            const DeepCollectionEquality().equals(
              other._unused30d,
              _unused30d,
            ) &&
            const DeepCollectionEquality().equals(
              other._unused90d,
              _unused90d,
            ));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    totalItems,
    const DeepCollectionEquality().hash(_unused30d),
    const DeepCollectionEquality().hash(_unused90d),
  );

  /// Create a copy of WardrobeStyleProfileDisplay
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$WardrobeStyleProfileDisplayImplCopyWith<_$WardrobeStyleProfileDisplayImpl>
  get copyWith =>
      __$$WardrobeStyleProfileDisplayImplCopyWithImpl<
        _$WardrobeStyleProfileDisplayImpl
      >(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$WardrobeStyleProfileDisplayImplToJson(this);
  }
}

abstract class _WardrobeStyleProfileDisplay
    implements WardrobeStyleProfileDisplay {
  const factory _WardrobeStyleProfileDisplay({
    final int totalItems,
    @JsonKey(name: 'unused_30d')
    final List<WardrobeStyleProfileUnusedItem> unused30d,
    @JsonKey(name: 'unused_90d')
    final List<WardrobeStyleProfileUnusedItem> unused90d,
  }) = _$WardrobeStyleProfileDisplayImpl;

  factory _WardrobeStyleProfileDisplay.fromJson(Map<String, dynamic> json) =
      _$WardrobeStyleProfileDisplayImpl.fromJson;

  @override
  int get totalItems; // `fieldRename: snake` doesn't split a letter/digit run like "30d", so
  // these need an explicit key to hit the real `unused_30d`/`unused_90d`.
  @override
  @JsonKey(name: 'unused_30d')
  List<WardrobeStyleProfileUnusedItem> get unused30d;
  @override
  @JsonKey(name: 'unused_90d')
  List<WardrobeStyleProfileUnusedItem> get unused90d;

  /// Create a copy of WardrobeStyleProfileDisplay
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$WardrobeStyleProfileDisplayImplCopyWith<_$WardrobeStyleProfileDisplayImpl>
  get copyWith => throw _privateConstructorUsedError;
}

WardrobeStyleProfileResponse _$WardrobeStyleProfileResponseFromJson(
  Map<String, dynamic> json,
) {
  return _WardrobeStyleProfileResponse.fromJson(json);
}

/// @nodoc
mixin _$WardrobeStyleProfileResponse {
  Map<String, dynamic> get profile => throw _privateConstructorUsedError;
  String? get schemaVersion => throw _privateConstructorUsedError;
  bool get empty => throw _privateConstructorUsedError;
  WardrobeStyleProfileDisplay? get display =>
      throw _privateConstructorUsedError;

  /// Serializes this WardrobeStyleProfileResponse to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of WardrobeStyleProfileResponse
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $WardrobeStyleProfileResponseCopyWith<WardrobeStyleProfileResponse>
  get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $WardrobeStyleProfileResponseCopyWith<$Res> {
  factory $WardrobeStyleProfileResponseCopyWith(
    WardrobeStyleProfileResponse value,
    $Res Function(WardrobeStyleProfileResponse) then,
  ) =
      _$WardrobeStyleProfileResponseCopyWithImpl<
        $Res,
        WardrobeStyleProfileResponse
      >;
  @useResult
  $Res call({
    Map<String, dynamic> profile,
    String? schemaVersion,
    bool empty,
    WardrobeStyleProfileDisplay? display,
  });

  $WardrobeStyleProfileDisplayCopyWith<$Res>? get display;
}

/// @nodoc
class _$WardrobeStyleProfileResponseCopyWithImpl<
  $Res,
  $Val extends WardrobeStyleProfileResponse
>
    implements $WardrobeStyleProfileResponseCopyWith<$Res> {
  _$WardrobeStyleProfileResponseCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of WardrobeStyleProfileResponse
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? profile = null,
    Object? schemaVersion = freezed,
    Object? empty = null,
    Object? display = freezed,
  }) {
    return _then(
      _value.copyWith(
            profile: null == profile
                ? _value.profile
                : profile // ignore: cast_nullable_to_non_nullable
                      as Map<String, dynamic>,
            schemaVersion: freezed == schemaVersion
                ? _value.schemaVersion
                : schemaVersion // ignore: cast_nullable_to_non_nullable
                      as String?,
            empty: null == empty
                ? _value.empty
                : empty // ignore: cast_nullable_to_non_nullable
                      as bool,
            display: freezed == display
                ? _value.display
                : display // ignore: cast_nullable_to_non_nullable
                      as WardrobeStyleProfileDisplay?,
          )
          as $Val,
    );
  }

  /// Create a copy of WardrobeStyleProfileResponse
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $WardrobeStyleProfileDisplayCopyWith<$Res>? get display {
    if (_value.display == null) {
      return null;
    }

    return $WardrobeStyleProfileDisplayCopyWith<$Res>(_value.display!, (value) {
      return _then(_value.copyWith(display: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$WardrobeStyleProfileResponseImplCopyWith<$Res>
    implements $WardrobeStyleProfileResponseCopyWith<$Res> {
  factory _$$WardrobeStyleProfileResponseImplCopyWith(
    _$WardrobeStyleProfileResponseImpl value,
    $Res Function(_$WardrobeStyleProfileResponseImpl) then,
  ) = __$$WardrobeStyleProfileResponseImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    Map<String, dynamic> profile,
    String? schemaVersion,
    bool empty,
    WardrobeStyleProfileDisplay? display,
  });

  @override
  $WardrobeStyleProfileDisplayCopyWith<$Res>? get display;
}

/// @nodoc
class __$$WardrobeStyleProfileResponseImplCopyWithImpl<$Res>
    extends
        _$WardrobeStyleProfileResponseCopyWithImpl<
          $Res,
          _$WardrobeStyleProfileResponseImpl
        >
    implements _$$WardrobeStyleProfileResponseImplCopyWith<$Res> {
  __$$WardrobeStyleProfileResponseImplCopyWithImpl(
    _$WardrobeStyleProfileResponseImpl _value,
    $Res Function(_$WardrobeStyleProfileResponseImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of WardrobeStyleProfileResponse
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? profile = null,
    Object? schemaVersion = freezed,
    Object? empty = null,
    Object? display = freezed,
  }) {
    return _then(
      _$WardrobeStyleProfileResponseImpl(
        profile: null == profile
            ? _value._profile
            : profile // ignore: cast_nullable_to_non_nullable
                  as Map<String, dynamic>,
        schemaVersion: freezed == schemaVersion
            ? _value.schemaVersion
            : schemaVersion // ignore: cast_nullable_to_non_nullable
                  as String?,
        empty: null == empty
            ? _value.empty
            : empty // ignore: cast_nullable_to_non_nullable
                  as bool,
        display: freezed == display
            ? _value.display
            : display // ignore: cast_nullable_to_non_nullable
                  as WardrobeStyleProfileDisplay?,
      ),
    );
  }
}

/// @nodoc

@JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
class _$WardrobeStyleProfileResponseImpl
    implements _WardrobeStyleProfileResponse {
  const _$WardrobeStyleProfileResponseImpl({
    final Map<String, dynamic> profile = const <String, dynamic>{},
    this.schemaVersion,
    this.empty = false,
    this.display,
  }) : _profile = profile;

  factory _$WardrobeStyleProfileResponseImpl.fromJson(
    Map<String, dynamic> json,
  ) => _$$WardrobeStyleProfileResponseImplFromJson(json);

  final Map<String, dynamic> _profile;
  @override
  @JsonKey()
  Map<String, dynamic> get profile {
    if (_profile is EqualUnmodifiableMapView) return _profile;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableMapView(_profile);
  }

  @override
  final String? schemaVersion;
  @override
  @JsonKey()
  final bool empty;
  @override
  final WardrobeStyleProfileDisplay? display;

  @override
  String toString() {
    return 'WardrobeStyleProfileResponse(profile: $profile, schemaVersion: $schemaVersion, empty: $empty, display: $display)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$WardrobeStyleProfileResponseImpl &&
            const DeepCollectionEquality().equals(other._profile, _profile) &&
            (identical(other.schemaVersion, schemaVersion) ||
                other.schemaVersion == schemaVersion) &&
            (identical(other.empty, empty) || other.empty == empty) &&
            (identical(other.display, display) || other.display == display));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    const DeepCollectionEquality().hash(_profile),
    schemaVersion,
    empty,
    display,
  );

  /// Create a copy of WardrobeStyleProfileResponse
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$WardrobeStyleProfileResponseImplCopyWith<
    _$WardrobeStyleProfileResponseImpl
  >
  get copyWith =>
      __$$WardrobeStyleProfileResponseImplCopyWithImpl<
        _$WardrobeStyleProfileResponseImpl
      >(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$WardrobeStyleProfileResponseImplToJson(this);
  }
}

abstract class _WardrobeStyleProfileResponse
    implements WardrobeStyleProfileResponse {
  const factory _WardrobeStyleProfileResponse({
    final Map<String, dynamic> profile,
    final String? schemaVersion,
    final bool empty,
    final WardrobeStyleProfileDisplay? display,
  }) = _$WardrobeStyleProfileResponseImpl;

  factory _WardrobeStyleProfileResponse.fromJson(Map<String, dynamic> json) =
      _$WardrobeStyleProfileResponseImpl.fromJson;

  @override
  Map<String, dynamic> get profile;
  @override
  String? get schemaVersion;
  @override
  bool get empty;
  @override
  WardrobeStyleProfileDisplay? get display;

  /// Create a copy of WardrobeStyleProfileResponse
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$WardrobeStyleProfileResponseImplCopyWith<
    _$WardrobeStyleProfileResponseImpl
  >
  get copyWith => throw _privateConstructorUsedError;
}
