// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'wardrobe_planning_models.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
  'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models',
);

WardrobeLookItem _$WardrobeLookItemFromJson(Map<String, dynamic> json) {
  return _WardrobeLookItem.fromJson(json);
}

/// @nodoc
mixin _$WardrobeLookItem {
  String get itemId => throw _privateConstructorUsedError;
  String get role => throw _privateConstructorUsedError;
  String? get slot => throw _privateConstructorUsedError;
  int get position => throw _privateConstructorUsedError;
  @JsonKey(name: 'required')
  bool get isRequired => throw _privateConstructorUsedError;
  bool? get available => throw _privateConstructorUsedError;

  /// Serializes this WardrobeLookItem to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of WardrobeLookItem
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $WardrobeLookItemCopyWith<WardrobeLookItem> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $WardrobeLookItemCopyWith<$Res> {
  factory $WardrobeLookItemCopyWith(
    WardrobeLookItem value,
    $Res Function(WardrobeLookItem) then,
  ) = _$WardrobeLookItemCopyWithImpl<$Res, WardrobeLookItem>;
  @useResult
  $Res call({
    String itemId,
    String role,
    String? slot,
    int position,
    @JsonKey(name: 'required') bool isRequired,
    bool? available,
  });
}

/// @nodoc
class _$WardrobeLookItemCopyWithImpl<$Res, $Val extends WardrobeLookItem>
    implements $WardrobeLookItemCopyWith<$Res> {
  _$WardrobeLookItemCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of WardrobeLookItem
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? itemId = null,
    Object? role = null,
    Object? slot = freezed,
    Object? position = null,
    Object? isRequired = null,
    Object? available = freezed,
  }) {
    return _then(
      _value.copyWith(
            itemId: null == itemId
                ? _value.itemId
                : itemId // ignore: cast_nullable_to_non_nullable
                      as String,
            role: null == role
                ? _value.role
                : role // ignore: cast_nullable_to_non_nullable
                      as String,
            slot: freezed == slot
                ? _value.slot
                : slot // ignore: cast_nullable_to_non_nullable
                      as String?,
            position: null == position
                ? _value.position
                : position // ignore: cast_nullable_to_non_nullable
                      as int,
            isRequired: null == isRequired
                ? _value.isRequired
                : isRequired // ignore: cast_nullable_to_non_nullable
                      as bool,
            available: freezed == available
                ? _value.available
                : available // ignore: cast_nullable_to_non_nullable
                      as bool?,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$WardrobeLookItemImplCopyWith<$Res>
    implements $WardrobeLookItemCopyWith<$Res> {
  factory _$$WardrobeLookItemImplCopyWith(
    _$WardrobeLookItemImpl value,
    $Res Function(_$WardrobeLookItemImpl) then,
  ) = __$$WardrobeLookItemImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    String itemId,
    String role,
    String? slot,
    int position,
    @JsonKey(name: 'required') bool isRequired,
    bool? available,
  });
}

/// @nodoc
class __$$WardrobeLookItemImplCopyWithImpl<$Res>
    extends _$WardrobeLookItemCopyWithImpl<$Res, _$WardrobeLookItemImpl>
    implements _$$WardrobeLookItemImplCopyWith<$Res> {
  __$$WardrobeLookItemImplCopyWithImpl(
    _$WardrobeLookItemImpl _value,
    $Res Function(_$WardrobeLookItemImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of WardrobeLookItem
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? itemId = null,
    Object? role = null,
    Object? slot = freezed,
    Object? position = null,
    Object? isRequired = null,
    Object? available = freezed,
  }) {
    return _then(
      _$WardrobeLookItemImpl(
        itemId: null == itemId
            ? _value.itemId
            : itemId // ignore: cast_nullable_to_non_nullable
                  as String,
        role: null == role
            ? _value.role
            : role // ignore: cast_nullable_to_non_nullable
                  as String,
        slot: freezed == slot
            ? _value.slot
            : slot // ignore: cast_nullable_to_non_nullable
                  as String?,
        position: null == position
            ? _value.position
            : position // ignore: cast_nullable_to_non_nullable
                  as int,
        isRequired: null == isRequired
            ? _value.isRequired
            : isRequired // ignore: cast_nullable_to_non_nullable
                  as bool,
        available: freezed == available
            ? _value.available
            : available // ignore: cast_nullable_to_non_nullable
                  as bool?,
      ),
    );
  }
}

/// @nodoc

@JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
class _$WardrobeLookItemImpl implements _WardrobeLookItem {
  const _$WardrobeLookItemImpl({
    required this.itemId,
    required this.role,
    this.slot,
    this.position = 0,
    @JsonKey(name: 'required') this.isRequired = false,
    this.available,
  });

  factory _$WardrobeLookItemImpl.fromJson(Map<String, dynamic> json) =>
      _$$WardrobeLookItemImplFromJson(json);

  @override
  final String itemId;
  @override
  final String role;
  @override
  final String? slot;
  @override
  @JsonKey()
  final int position;
  @override
  @JsonKey(name: 'required')
  final bool isRequired;
  @override
  final bool? available;

  @override
  String toString() {
    return 'WardrobeLookItem(itemId: $itemId, role: $role, slot: $slot, position: $position, isRequired: $isRequired, available: $available)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$WardrobeLookItemImpl &&
            (identical(other.itemId, itemId) || other.itemId == itemId) &&
            (identical(other.role, role) || other.role == role) &&
            (identical(other.slot, slot) || other.slot == slot) &&
            (identical(other.position, position) ||
                other.position == position) &&
            (identical(other.isRequired, isRequired) ||
                other.isRequired == isRequired) &&
            (identical(other.available, available) ||
                other.available == available));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    itemId,
    role,
    slot,
    position,
    isRequired,
    available,
  );

  /// Create a copy of WardrobeLookItem
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$WardrobeLookItemImplCopyWith<_$WardrobeLookItemImpl> get copyWith =>
      __$$WardrobeLookItemImplCopyWithImpl<_$WardrobeLookItemImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$WardrobeLookItemImplToJson(this);
  }
}

abstract class _WardrobeLookItem implements WardrobeLookItem {
  const factory _WardrobeLookItem({
    required final String itemId,
    required final String role,
    final String? slot,
    final int position,
    @JsonKey(name: 'required') final bool isRequired,
    final bool? available,
  }) = _$WardrobeLookItemImpl;

  factory _WardrobeLookItem.fromJson(Map<String, dynamic> json) =
      _$WardrobeLookItemImpl.fromJson;

  @override
  String get itemId;
  @override
  String get role;
  @override
  String? get slot;
  @override
  int get position;
  @override
  @JsonKey(name: 'required')
  bool get isRequired;
  @override
  bool? get available;

  /// Create a copy of WardrobeLookItem
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$WardrobeLookItemImplCopyWith<_$WardrobeLookItemImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

WardrobeLookItemInput _$WardrobeLookItemInputFromJson(
  Map<String, dynamic> json,
) {
  return _WardrobeLookItemInput.fromJson(json);
}

/// @nodoc
mixin _$WardrobeLookItemInput {
  String get itemId => throw _privateConstructorUsedError;
  String? get role => throw _privateConstructorUsedError;
  String? get slot => throw _privateConstructorUsedError;
  int? get position => throw _privateConstructorUsedError;
  @JsonKey(name: 'required')
  bool? get isRequired => throw _privateConstructorUsedError;

  /// Serializes this WardrobeLookItemInput to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of WardrobeLookItemInput
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $WardrobeLookItemInputCopyWith<WardrobeLookItemInput> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $WardrobeLookItemInputCopyWith<$Res> {
  factory $WardrobeLookItemInputCopyWith(
    WardrobeLookItemInput value,
    $Res Function(WardrobeLookItemInput) then,
  ) = _$WardrobeLookItemInputCopyWithImpl<$Res, WardrobeLookItemInput>;
  @useResult
  $Res call({
    String itemId,
    String? role,
    String? slot,
    int? position,
    @JsonKey(name: 'required') bool? isRequired,
  });
}

/// @nodoc
class _$WardrobeLookItemInputCopyWithImpl<
  $Res,
  $Val extends WardrobeLookItemInput
>
    implements $WardrobeLookItemInputCopyWith<$Res> {
  _$WardrobeLookItemInputCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of WardrobeLookItemInput
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? itemId = null,
    Object? role = freezed,
    Object? slot = freezed,
    Object? position = freezed,
    Object? isRequired = freezed,
  }) {
    return _then(
      _value.copyWith(
            itemId: null == itemId
                ? _value.itemId
                : itemId // ignore: cast_nullable_to_non_nullable
                      as String,
            role: freezed == role
                ? _value.role
                : role // ignore: cast_nullable_to_non_nullable
                      as String?,
            slot: freezed == slot
                ? _value.slot
                : slot // ignore: cast_nullable_to_non_nullable
                      as String?,
            position: freezed == position
                ? _value.position
                : position // ignore: cast_nullable_to_non_nullable
                      as int?,
            isRequired: freezed == isRequired
                ? _value.isRequired
                : isRequired // ignore: cast_nullable_to_non_nullable
                      as bool?,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$WardrobeLookItemInputImplCopyWith<$Res>
    implements $WardrobeLookItemInputCopyWith<$Res> {
  factory _$$WardrobeLookItemInputImplCopyWith(
    _$WardrobeLookItemInputImpl value,
    $Res Function(_$WardrobeLookItemInputImpl) then,
  ) = __$$WardrobeLookItemInputImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    String itemId,
    String? role,
    String? slot,
    int? position,
    @JsonKey(name: 'required') bool? isRequired,
  });
}

/// @nodoc
class __$$WardrobeLookItemInputImplCopyWithImpl<$Res>
    extends
        _$WardrobeLookItemInputCopyWithImpl<$Res, _$WardrobeLookItemInputImpl>
    implements _$$WardrobeLookItemInputImplCopyWith<$Res> {
  __$$WardrobeLookItemInputImplCopyWithImpl(
    _$WardrobeLookItemInputImpl _value,
    $Res Function(_$WardrobeLookItemInputImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of WardrobeLookItemInput
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? itemId = null,
    Object? role = freezed,
    Object? slot = freezed,
    Object? position = freezed,
    Object? isRequired = freezed,
  }) {
    return _then(
      _$WardrobeLookItemInputImpl(
        itemId: null == itemId
            ? _value.itemId
            : itemId // ignore: cast_nullable_to_non_nullable
                  as String,
        role: freezed == role
            ? _value.role
            : role // ignore: cast_nullable_to_non_nullable
                  as String?,
        slot: freezed == slot
            ? _value.slot
            : slot // ignore: cast_nullable_to_non_nullable
                  as String?,
        position: freezed == position
            ? _value.position
            : position // ignore: cast_nullable_to_non_nullable
                  as int?,
        isRequired: freezed == isRequired
            ? _value.isRequired
            : isRequired // ignore: cast_nullable_to_non_nullable
                  as bool?,
      ),
    );
  }
}

/// @nodoc

@JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
class _$WardrobeLookItemInputImpl implements _WardrobeLookItemInput {
  const _$WardrobeLookItemInputImpl({
    required this.itemId,
    this.role,
    this.slot,
    this.position,
    @JsonKey(name: 'required') this.isRequired,
  });

  factory _$WardrobeLookItemInputImpl.fromJson(Map<String, dynamic> json) =>
      _$$WardrobeLookItemInputImplFromJson(json);

  @override
  final String itemId;
  @override
  final String? role;
  @override
  final String? slot;
  @override
  final int? position;
  @override
  @JsonKey(name: 'required')
  final bool? isRequired;

  @override
  String toString() {
    return 'WardrobeLookItemInput(itemId: $itemId, role: $role, slot: $slot, position: $position, isRequired: $isRequired)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$WardrobeLookItemInputImpl &&
            (identical(other.itemId, itemId) || other.itemId == itemId) &&
            (identical(other.role, role) || other.role == role) &&
            (identical(other.slot, slot) || other.slot == slot) &&
            (identical(other.position, position) ||
                other.position == position) &&
            (identical(other.isRequired, isRequired) ||
                other.isRequired == isRequired));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode =>
      Object.hash(runtimeType, itemId, role, slot, position, isRequired);

  /// Create a copy of WardrobeLookItemInput
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$WardrobeLookItemInputImplCopyWith<_$WardrobeLookItemInputImpl>
  get copyWith =>
      __$$WardrobeLookItemInputImplCopyWithImpl<_$WardrobeLookItemInputImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$WardrobeLookItemInputImplToJson(this);
  }
}

abstract class _WardrobeLookItemInput implements WardrobeLookItemInput {
  const factory _WardrobeLookItemInput({
    required final String itemId,
    final String? role,
    final String? slot,
    final int? position,
    @JsonKey(name: 'required') final bool? isRequired,
  }) = _$WardrobeLookItemInputImpl;

  factory _WardrobeLookItemInput.fromJson(Map<String, dynamic> json) =
      _$WardrobeLookItemInputImpl.fromJson;

  @override
  String get itemId;
  @override
  String? get role;
  @override
  String? get slot;
  @override
  int? get position;
  @override
  @JsonKey(name: 'required')
  bool? get isRequired;

  /// Create a copy of WardrobeLookItemInput
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$WardrobeLookItemInputImplCopyWith<_$WardrobeLookItemInputImpl>
  get copyWith => throw _privateConstructorUsedError;
}

WardrobeRuleFinding _$WardrobeRuleFindingFromJson(Map<String, dynamic> json) {
  return _WardrobeRuleFinding.fromJson(json);
}

/// @nodoc
mixin _$WardrobeRuleFinding {
  String get severity => throw _privateConstructorUsedError;
  String? get ruleId => throw _privateConstructorUsedError;
  String? get subjectSummary => throw _privateConstructorUsedError;
  String? get explanation => throw _privateConstructorUsedError;
  bool get forced =>
      throw _privateConstructorUsedError; // Machine-readable reason (WR37): packing findings and wishlist advice
  // carry a stable `code` + `params`; the English text is the fallback.
  String? get code => throw _privateConstructorUsedError;
  Map<String, dynamic> get params => throw _privateConstructorUsedError;

  /// Serializes this WardrobeRuleFinding to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of WardrobeRuleFinding
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $WardrobeRuleFindingCopyWith<WardrobeRuleFinding> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $WardrobeRuleFindingCopyWith<$Res> {
  factory $WardrobeRuleFindingCopyWith(
    WardrobeRuleFinding value,
    $Res Function(WardrobeRuleFinding) then,
  ) = _$WardrobeRuleFindingCopyWithImpl<$Res, WardrobeRuleFinding>;
  @useResult
  $Res call({
    String severity,
    String? ruleId,
    String? subjectSummary,
    String? explanation,
    bool forced,
    String? code,
    Map<String, dynamic> params,
  });
}

/// @nodoc
class _$WardrobeRuleFindingCopyWithImpl<$Res, $Val extends WardrobeRuleFinding>
    implements $WardrobeRuleFindingCopyWith<$Res> {
  _$WardrobeRuleFindingCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of WardrobeRuleFinding
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? severity = null,
    Object? ruleId = freezed,
    Object? subjectSummary = freezed,
    Object? explanation = freezed,
    Object? forced = null,
    Object? code = freezed,
    Object? params = null,
  }) {
    return _then(
      _value.copyWith(
            severity: null == severity
                ? _value.severity
                : severity // ignore: cast_nullable_to_non_nullable
                      as String,
            ruleId: freezed == ruleId
                ? _value.ruleId
                : ruleId // ignore: cast_nullable_to_non_nullable
                      as String?,
            subjectSummary: freezed == subjectSummary
                ? _value.subjectSummary
                : subjectSummary // ignore: cast_nullable_to_non_nullable
                      as String?,
            explanation: freezed == explanation
                ? _value.explanation
                : explanation // ignore: cast_nullable_to_non_nullable
                      as String?,
            forced: null == forced
                ? _value.forced
                : forced // ignore: cast_nullable_to_non_nullable
                      as bool,
            code: freezed == code
                ? _value.code
                : code // ignore: cast_nullable_to_non_nullable
                      as String?,
            params: null == params
                ? _value.params
                : params // ignore: cast_nullable_to_non_nullable
                      as Map<String, dynamic>,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$WardrobeRuleFindingImplCopyWith<$Res>
    implements $WardrobeRuleFindingCopyWith<$Res> {
  factory _$$WardrobeRuleFindingImplCopyWith(
    _$WardrobeRuleFindingImpl value,
    $Res Function(_$WardrobeRuleFindingImpl) then,
  ) = __$$WardrobeRuleFindingImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    String severity,
    String? ruleId,
    String? subjectSummary,
    String? explanation,
    bool forced,
    String? code,
    Map<String, dynamic> params,
  });
}

/// @nodoc
class __$$WardrobeRuleFindingImplCopyWithImpl<$Res>
    extends _$WardrobeRuleFindingCopyWithImpl<$Res, _$WardrobeRuleFindingImpl>
    implements _$$WardrobeRuleFindingImplCopyWith<$Res> {
  __$$WardrobeRuleFindingImplCopyWithImpl(
    _$WardrobeRuleFindingImpl _value,
    $Res Function(_$WardrobeRuleFindingImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of WardrobeRuleFinding
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? severity = null,
    Object? ruleId = freezed,
    Object? subjectSummary = freezed,
    Object? explanation = freezed,
    Object? forced = null,
    Object? code = freezed,
    Object? params = null,
  }) {
    return _then(
      _$WardrobeRuleFindingImpl(
        severity: null == severity
            ? _value.severity
            : severity // ignore: cast_nullable_to_non_nullable
                  as String,
        ruleId: freezed == ruleId
            ? _value.ruleId
            : ruleId // ignore: cast_nullable_to_non_nullable
                  as String?,
        subjectSummary: freezed == subjectSummary
            ? _value.subjectSummary
            : subjectSummary // ignore: cast_nullable_to_non_nullable
                  as String?,
        explanation: freezed == explanation
            ? _value.explanation
            : explanation // ignore: cast_nullable_to_non_nullable
                  as String?,
        forced: null == forced
            ? _value.forced
            : forced // ignore: cast_nullable_to_non_nullable
                  as bool,
        code: freezed == code
            ? _value.code
            : code // ignore: cast_nullable_to_non_nullable
                  as String?,
        params: null == params
            ? _value._params
            : params // ignore: cast_nullable_to_non_nullable
                  as Map<String, dynamic>,
      ),
    );
  }
}

/// @nodoc

@JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
class _$WardrobeRuleFindingImpl implements _WardrobeRuleFinding {
  const _$WardrobeRuleFindingImpl({
    required this.severity,
    this.ruleId,
    this.subjectSummary,
    this.explanation,
    this.forced = false,
    this.code,
    final Map<String, dynamic> params = const <String, dynamic>{},
  }) : _params = params;

  factory _$WardrobeRuleFindingImpl.fromJson(Map<String, dynamic> json) =>
      _$$WardrobeRuleFindingImplFromJson(json);

  @override
  final String severity;
  @override
  final String? ruleId;
  @override
  final String? subjectSummary;
  @override
  final String? explanation;
  @override
  @JsonKey()
  final bool forced;
  // Machine-readable reason (WR37): packing findings and wishlist advice
  // carry a stable `code` + `params`; the English text is the fallback.
  @override
  final String? code;
  final Map<String, dynamic> _params;
  @override
  @JsonKey()
  Map<String, dynamic> get params {
    if (_params is EqualUnmodifiableMapView) return _params;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableMapView(_params);
  }

  @override
  String toString() {
    return 'WardrobeRuleFinding(severity: $severity, ruleId: $ruleId, subjectSummary: $subjectSummary, explanation: $explanation, forced: $forced, code: $code, params: $params)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$WardrobeRuleFindingImpl &&
            (identical(other.severity, severity) ||
                other.severity == severity) &&
            (identical(other.ruleId, ruleId) || other.ruleId == ruleId) &&
            (identical(other.subjectSummary, subjectSummary) ||
                other.subjectSummary == subjectSummary) &&
            (identical(other.explanation, explanation) ||
                other.explanation == explanation) &&
            (identical(other.forced, forced) || other.forced == forced) &&
            (identical(other.code, code) || other.code == code) &&
            const DeepCollectionEquality().equals(other._params, _params));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    severity,
    ruleId,
    subjectSummary,
    explanation,
    forced,
    code,
    const DeepCollectionEquality().hash(_params),
  );

  /// Create a copy of WardrobeRuleFinding
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$WardrobeRuleFindingImplCopyWith<_$WardrobeRuleFindingImpl> get copyWith =>
      __$$WardrobeRuleFindingImplCopyWithImpl<_$WardrobeRuleFindingImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$WardrobeRuleFindingImplToJson(this);
  }
}

abstract class _WardrobeRuleFinding implements WardrobeRuleFinding {
  const factory _WardrobeRuleFinding({
    required final String severity,
    final String? ruleId,
    final String? subjectSummary,
    final String? explanation,
    final bool forced,
    final String? code,
    final Map<String, dynamic> params,
  }) = _$WardrobeRuleFindingImpl;

  factory _WardrobeRuleFinding.fromJson(Map<String, dynamic> json) =
      _$WardrobeRuleFindingImpl.fromJson;

  @override
  String get severity;
  @override
  String? get ruleId;
  @override
  String? get subjectSummary;
  @override
  String? get explanation;
  @override
  bool get forced; // Machine-readable reason (WR37): packing findings and wishlist advice
  // carry a stable `code` + `params`; the English text is the fallback.
  @override
  String? get code;
  @override
  Map<String, dynamic> get params;

  /// Create a copy of WardrobeRuleFinding
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$WardrobeRuleFindingImplCopyWith<_$WardrobeRuleFindingImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

WardrobeLookWriteRequest _$WardrobeLookWriteRequestFromJson(
  Map<String, dynamic> json,
) {
  return _WardrobeLookWriteRequest.fromJson(json);
}

/// @nodoc
mixin _$WardrobeLookWriteRequest {
  String get name => throw _privateConstructorUsedError;
  String? get occasion => throw _privateConstructorUsedError;
  String? get season => throw _privateConstructorUsedError;
  String? get weather => throw _privateConstructorUsedError;
  String? get dressCode => throw _privateConstructorUsedError;
  String? get notes => throw _privateConstructorUsedError;
  int? get rating => throw _privateConstructorUsedError;
  String? get coverPhotoMetaId => throw _privateConstructorUsedError;
  @JsonKey(includeIfNull: false)
  List<WardrobeLookItemInput>? get items => throw _privateConstructorUsedError;
  bool? get forceSave => throw _privateConstructorUsedError;

  /// Serializes this WardrobeLookWriteRequest to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of WardrobeLookWriteRequest
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $WardrobeLookWriteRequestCopyWith<WardrobeLookWriteRequest> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $WardrobeLookWriteRequestCopyWith<$Res> {
  factory $WardrobeLookWriteRequestCopyWith(
    WardrobeLookWriteRequest value,
    $Res Function(WardrobeLookWriteRequest) then,
  ) = _$WardrobeLookWriteRequestCopyWithImpl<$Res, WardrobeLookWriteRequest>;
  @useResult
  $Res call({
    String name,
    String? occasion,
    String? season,
    String? weather,
    String? dressCode,
    String? notes,
    int? rating,
    String? coverPhotoMetaId,
    @JsonKey(includeIfNull: false) List<WardrobeLookItemInput>? items,
    bool? forceSave,
  });
}

/// @nodoc
class _$WardrobeLookWriteRequestCopyWithImpl<
  $Res,
  $Val extends WardrobeLookWriteRequest
>
    implements $WardrobeLookWriteRequestCopyWith<$Res> {
  _$WardrobeLookWriteRequestCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of WardrobeLookWriteRequest
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? name = null,
    Object? occasion = freezed,
    Object? season = freezed,
    Object? weather = freezed,
    Object? dressCode = freezed,
    Object? notes = freezed,
    Object? rating = freezed,
    Object? coverPhotoMetaId = freezed,
    Object? items = freezed,
    Object? forceSave = freezed,
  }) {
    return _then(
      _value.copyWith(
            name: null == name
                ? _value.name
                : name // ignore: cast_nullable_to_non_nullable
                      as String,
            occasion: freezed == occasion
                ? _value.occasion
                : occasion // ignore: cast_nullable_to_non_nullable
                      as String?,
            season: freezed == season
                ? _value.season
                : season // ignore: cast_nullable_to_non_nullable
                      as String?,
            weather: freezed == weather
                ? _value.weather
                : weather // ignore: cast_nullable_to_non_nullable
                      as String?,
            dressCode: freezed == dressCode
                ? _value.dressCode
                : dressCode // ignore: cast_nullable_to_non_nullable
                      as String?,
            notes: freezed == notes
                ? _value.notes
                : notes // ignore: cast_nullable_to_non_nullable
                      as String?,
            rating: freezed == rating
                ? _value.rating
                : rating // ignore: cast_nullable_to_non_nullable
                      as int?,
            coverPhotoMetaId: freezed == coverPhotoMetaId
                ? _value.coverPhotoMetaId
                : coverPhotoMetaId // ignore: cast_nullable_to_non_nullable
                      as String?,
            items: freezed == items
                ? _value.items
                : items // ignore: cast_nullable_to_non_nullable
                      as List<WardrobeLookItemInput>?,
            forceSave: freezed == forceSave
                ? _value.forceSave
                : forceSave // ignore: cast_nullable_to_non_nullable
                      as bool?,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$WardrobeLookWriteRequestImplCopyWith<$Res>
    implements $WardrobeLookWriteRequestCopyWith<$Res> {
  factory _$$WardrobeLookWriteRequestImplCopyWith(
    _$WardrobeLookWriteRequestImpl value,
    $Res Function(_$WardrobeLookWriteRequestImpl) then,
  ) = __$$WardrobeLookWriteRequestImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    String name,
    String? occasion,
    String? season,
    String? weather,
    String? dressCode,
    String? notes,
    int? rating,
    String? coverPhotoMetaId,
    @JsonKey(includeIfNull: false) List<WardrobeLookItemInput>? items,
    bool? forceSave,
  });
}

/// @nodoc
class __$$WardrobeLookWriteRequestImplCopyWithImpl<$Res>
    extends
        _$WardrobeLookWriteRequestCopyWithImpl<
          $Res,
          _$WardrobeLookWriteRequestImpl
        >
    implements _$$WardrobeLookWriteRequestImplCopyWith<$Res> {
  __$$WardrobeLookWriteRequestImplCopyWithImpl(
    _$WardrobeLookWriteRequestImpl _value,
    $Res Function(_$WardrobeLookWriteRequestImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of WardrobeLookWriteRequest
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? name = null,
    Object? occasion = freezed,
    Object? season = freezed,
    Object? weather = freezed,
    Object? dressCode = freezed,
    Object? notes = freezed,
    Object? rating = freezed,
    Object? coverPhotoMetaId = freezed,
    Object? items = freezed,
    Object? forceSave = freezed,
  }) {
    return _then(
      _$WardrobeLookWriteRequestImpl(
        name: null == name
            ? _value.name
            : name // ignore: cast_nullable_to_non_nullable
                  as String,
        occasion: freezed == occasion
            ? _value.occasion
            : occasion // ignore: cast_nullable_to_non_nullable
                  as String?,
        season: freezed == season
            ? _value.season
            : season // ignore: cast_nullable_to_non_nullable
                  as String?,
        weather: freezed == weather
            ? _value.weather
            : weather // ignore: cast_nullable_to_non_nullable
                  as String?,
        dressCode: freezed == dressCode
            ? _value.dressCode
            : dressCode // ignore: cast_nullable_to_non_nullable
                  as String?,
        notes: freezed == notes
            ? _value.notes
            : notes // ignore: cast_nullable_to_non_nullable
                  as String?,
        rating: freezed == rating
            ? _value.rating
            : rating // ignore: cast_nullable_to_non_nullable
                  as int?,
        coverPhotoMetaId: freezed == coverPhotoMetaId
            ? _value.coverPhotoMetaId
            : coverPhotoMetaId // ignore: cast_nullable_to_non_nullable
                  as String?,
        items: freezed == items
            ? _value._items
            : items // ignore: cast_nullable_to_non_nullable
                  as List<WardrobeLookItemInput>?,
        forceSave: freezed == forceSave
            ? _value.forceSave
            : forceSave // ignore: cast_nullable_to_non_nullable
                  as bool?,
      ),
    );
  }
}

/// @nodoc

@JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
class _$WardrobeLookWriteRequestImpl implements _WardrobeLookWriteRequest {
  const _$WardrobeLookWriteRequestImpl({
    required this.name,
    this.occasion,
    this.season,
    this.weather,
    this.dressCode,
    this.notes,
    this.rating,
    this.coverPhotoMetaId,
    @JsonKey(includeIfNull: false) final List<WardrobeLookItemInput>? items,
    this.forceSave,
  }) : _items = items;

  factory _$WardrobeLookWriteRequestImpl.fromJson(Map<String, dynamic> json) =>
      _$$WardrobeLookWriteRequestImplFromJson(json);

  @override
  final String name;
  @override
  final String? occasion;
  @override
  final String? season;
  @override
  final String? weather;
  @override
  final String? dressCode;
  @override
  final String? notes;
  @override
  final int? rating;
  @override
  final String? coverPhotoMetaId;
  final List<WardrobeLookItemInput>? _items;
  @override
  @JsonKey(includeIfNull: false)
  List<WardrobeLookItemInput>? get items {
    final value = _items;
    if (value == null) return null;
    if (_items is EqualUnmodifiableListView) return _items;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(value);
  }

  @override
  final bool? forceSave;

  @override
  String toString() {
    return 'WardrobeLookWriteRequest(name: $name, occasion: $occasion, season: $season, weather: $weather, dressCode: $dressCode, notes: $notes, rating: $rating, coverPhotoMetaId: $coverPhotoMetaId, items: $items, forceSave: $forceSave)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$WardrobeLookWriteRequestImpl &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.occasion, occasion) ||
                other.occasion == occasion) &&
            (identical(other.season, season) || other.season == season) &&
            (identical(other.weather, weather) || other.weather == weather) &&
            (identical(other.dressCode, dressCode) ||
                other.dressCode == dressCode) &&
            (identical(other.notes, notes) || other.notes == notes) &&
            (identical(other.rating, rating) || other.rating == rating) &&
            (identical(other.coverPhotoMetaId, coverPhotoMetaId) ||
                other.coverPhotoMetaId == coverPhotoMetaId) &&
            const DeepCollectionEquality().equals(other._items, _items) &&
            (identical(other.forceSave, forceSave) ||
                other.forceSave == forceSave));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    name,
    occasion,
    season,
    weather,
    dressCode,
    notes,
    rating,
    coverPhotoMetaId,
    const DeepCollectionEquality().hash(_items),
    forceSave,
  );

  /// Create a copy of WardrobeLookWriteRequest
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$WardrobeLookWriteRequestImplCopyWith<_$WardrobeLookWriteRequestImpl>
  get copyWith =>
      __$$WardrobeLookWriteRequestImplCopyWithImpl<
        _$WardrobeLookWriteRequestImpl
      >(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$WardrobeLookWriteRequestImplToJson(this);
  }
}

abstract class _WardrobeLookWriteRequest implements WardrobeLookWriteRequest {
  const factory _WardrobeLookWriteRequest({
    required final String name,
    final String? occasion,
    final String? season,
    final String? weather,
    final String? dressCode,
    final String? notes,
    final int? rating,
    final String? coverPhotoMetaId,
    @JsonKey(includeIfNull: false) final List<WardrobeLookItemInput>? items,
    final bool? forceSave,
  }) = _$WardrobeLookWriteRequestImpl;

  factory _WardrobeLookWriteRequest.fromJson(Map<String, dynamic> json) =
      _$WardrobeLookWriteRequestImpl.fromJson;

  @override
  String get name;
  @override
  String? get occasion;
  @override
  String? get season;
  @override
  String? get weather;
  @override
  String? get dressCode;
  @override
  String? get notes;
  @override
  int? get rating;
  @override
  String? get coverPhotoMetaId;
  @override
  @JsonKey(includeIfNull: false)
  List<WardrobeLookItemInput>? get items;
  @override
  bool? get forceSave;

  /// Create a copy of WardrobeLookWriteRequest
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$WardrobeLookWriteRequestImplCopyWith<_$WardrobeLookWriteRequestImpl>
  get copyWith => throw _privateConstructorUsedError;
}

WardrobeLookSaveResult _$WardrobeLookSaveResultFromJson(
  Map<String, dynamic> json,
) {
  return _WardrobeLookSaveResult.fromJson(json);
}

/// @nodoc
mixin _$WardrobeLookSaveResult {
  Object? get look => throw _privateConstructorUsedError;
  List<WardrobeLookItem> get items => throw _privateConstructorUsedError;
  List<WardrobeRuleFinding> get warnings => throw _privateConstructorUsedError;
  List<WardrobeRuleFinding> get blocks => throw _privateConstructorUsedError;

  /// Serializes this WardrobeLookSaveResult to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of WardrobeLookSaveResult
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $WardrobeLookSaveResultCopyWith<WardrobeLookSaveResult> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $WardrobeLookSaveResultCopyWith<$Res> {
  factory $WardrobeLookSaveResultCopyWith(
    WardrobeLookSaveResult value,
    $Res Function(WardrobeLookSaveResult) then,
  ) = _$WardrobeLookSaveResultCopyWithImpl<$Res, WardrobeLookSaveResult>;
  @useResult
  $Res call({
    Object? look,
    List<WardrobeLookItem> items,
    List<WardrobeRuleFinding> warnings,
    List<WardrobeRuleFinding> blocks,
  });
}

/// @nodoc
class _$WardrobeLookSaveResultCopyWithImpl<
  $Res,
  $Val extends WardrobeLookSaveResult
>
    implements $WardrobeLookSaveResultCopyWith<$Res> {
  _$WardrobeLookSaveResultCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of WardrobeLookSaveResult
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? look = freezed,
    Object? items = null,
    Object? warnings = null,
    Object? blocks = null,
  }) {
    return _then(
      _value.copyWith(
            look: freezed == look ? _value.look : look,
            items: null == items
                ? _value.items
                : items // ignore: cast_nullable_to_non_nullable
                      as List<WardrobeLookItem>,
            warnings: null == warnings
                ? _value.warnings
                : warnings // ignore: cast_nullable_to_non_nullable
                      as List<WardrobeRuleFinding>,
            blocks: null == blocks
                ? _value.blocks
                : blocks // ignore: cast_nullable_to_non_nullable
                      as List<WardrobeRuleFinding>,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$WardrobeLookSaveResultImplCopyWith<$Res>
    implements $WardrobeLookSaveResultCopyWith<$Res> {
  factory _$$WardrobeLookSaveResultImplCopyWith(
    _$WardrobeLookSaveResultImpl value,
    $Res Function(_$WardrobeLookSaveResultImpl) then,
  ) = __$$WardrobeLookSaveResultImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    Object? look,
    List<WardrobeLookItem> items,
    List<WardrobeRuleFinding> warnings,
    List<WardrobeRuleFinding> blocks,
  });
}

/// @nodoc
class __$$WardrobeLookSaveResultImplCopyWithImpl<$Res>
    extends
        _$WardrobeLookSaveResultCopyWithImpl<$Res, _$WardrobeLookSaveResultImpl>
    implements _$$WardrobeLookSaveResultImplCopyWith<$Res> {
  __$$WardrobeLookSaveResultImplCopyWithImpl(
    _$WardrobeLookSaveResultImpl _value,
    $Res Function(_$WardrobeLookSaveResultImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of WardrobeLookSaveResult
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? look = freezed,
    Object? items = null,
    Object? warnings = null,
    Object? blocks = null,
  }) {
    return _then(
      _$WardrobeLookSaveResultImpl(
        look: freezed == look ? _value.look : look,
        items: null == items
            ? _value._items
            : items // ignore: cast_nullable_to_non_nullable
                  as List<WardrobeLookItem>,
        warnings: null == warnings
            ? _value._warnings
            : warnings // ignore: cast_nullable_to_non_nullable
                  as List<WardrobeRuleFinding>,
        blocks: null == blocks
            ? _value._blocks
            : blocks // ignore: cast_nullable_to_non_nullable
                  as List<WardrobeRuleFinding>,
      ),
    );
  }
}

/// @nodoc

@JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
class _$WardrobeLookSaveResultImpl implements _WardrobeLookSaveResult {
  const _$WardrobeLookSaveResultImpl({
    this.look,
    final List<WardrobeLookItem> items = const <WardrobeLookItem>[],
    final List<WardrobeRuleFinding> warnings = const <WardrobeRuleFinding>[],
    final List<WardrobeRuleFinding> blocks = const <WardrobeRuleFinding>[],
  }) : _items = items,
       _warnings = warnings,
       _blocks = blocks;

  factory _$WardrobeLookSaveResultImpl.fromJson(Map<String, dynamic> json) =>
      _$$WardrobeLookSaveResultImplFromJson(json);

  @override
  final Object? look;
  final List<WardrobeLookItem> _items;
  @override
  @JsonKey()
  List<WardrobeLookItem> get items {
    if (_items is EqualUnmodifiableListView) return _items;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_items);
  }

  final List<WardrobeRuleFinding> _warnings;
  @override
  @JsonKey()
  List<WardrobeRuleFinding> get warnings {
    if (_warnings is EqualUnmodifiableListView) return _warnings;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_warnings);
  }

  final List<WardrobeRuleFinding> _blocks;
  @override
  @JsonKey()
  List<WardrobeRuleFinding> get blocks {
    if (_blocks is EqualUnmodifiableListView) return _blocks;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_blocks);
  }

  @override
  String toString() {
    return 'WardrobeLookSaveResult(look: $look, items: $items, warnings: $warnings, blocks: $blocks)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$WardrobeLookSaveResultImpl &&
            const DeepCollectionEquality().equals(other.look, look) &&
            const DeepCollectionEquality().equals(other._items, _items) &&
            const DeepCollectionEquality().equals(other._warnings, _warnings) &&
            const DeepCollectionEquality().equals(other._blocks, _blocks));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    const DeepCollectionEquality().hash(look),
    const DeepCollectionEquality().hash(_items),
    const DeepCollectionEquality().hash(_warnings),
    const DeepCollectionEquality().hash(_blocks),
  );

  /// Create a copy of WardrobeLookSaveResult
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$WardrobeLookSaveResultImplCopyWith<_$WardrobeLookSaveResultImpl>
  get copyWith =>
      __$$WardrobeLookSaveResultImplCopyWithImpl<_$WardrobeLookSaveResultImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$WardrobeLookSaveResultImplToJson(this);
  }
}

abstract class _WardrobeLookSaveResult implements WardrobeLookSaveResult {
  const factory _WardrobeLookSaveResult({
    final Object? look,
    final List<WardrobeLookItem> items,
    final List<WardrobeRuleFinding> warnings,
    final List<WardrobeRuleFinding> blocks,
  }) = _$WardrobeLookSaveResultImpl;

  factory _WardrobeLookSaveResult.fromJson(Map<String, dynamic> json) =
      _$WardrobeLookSaveResultImpl.fromJson;

  @override
  Object? get look;
  @override
  List<WardrobeLookItem> get items;
  @override
  List<WardrobeRuleFinding> get warnings;
  @override
  List<WardrobeRuleFinding> get blocks;

  /// Create a copy of WardrobeLookSaveResult
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$WardrobeLookSaveResultImplCopyWith<_$WardrobeLookSaveResultImpl>
  get copyWith => throw _privateConstructorUsedError;
}

WardrobeLookBlockedBody _$WardrobeLookBlockedBodyFromJson(
  Map<String, dynamic> json,
) {
  return _WardrobeLookBlockedBody.fromJson(json);
}

/// @nodoc
mixin _$WardrobeLookBlockedBody {
  String get error => throw _privateConstructorUsedError;
  String? get message => throw _privateConstructorUsedError;
  List<WardrobeRuleFinding> get blocks => throw _privateConstructorUsedError;

  /// Serializes this WardrobeLookBlockedBody to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of WardrobeLookBlockedBody
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $WardrobeLookBlockedBodyCopyWith<WardrobeLookBlockedBody> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $WardrobeLookBlockedBodyCopyWith<$Res> {
  factory $WardrobeLookBlockedBodyCopyWith(
    WardrobeLookBlockedBody value,
    $Res Function(WardrobeLookBlockedBody) then,
  ) = _$WardrobeLookBlockedBodyCopyWithImpl<$Res, WardrobeLookBlockedBody>;
  @useResult
  $Res call({String error, String? message, List<WardrobeRuleFinding> blocks});
}

/// @nodoc
class _$WardrobeLookBlockedBodyCopyWithImpl<
  $Res,
  $Val extends WardrobeLookBlockedBody
>
    implements $WardrobeLookBlockedBodyCopyWith<$Res> {
  _$WardrobeLookBlockedBodyCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of WardrobeLookBlockedBody
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? error = null,
    Object? message = freezed,
    Object? blocks = null,
  }) {
    return _then(
      _value.copyWith(
            error: null == error
                ? _value.error
                : error // ignore: cast_nullable_to_non_nullable
                      as String,
            message: freezed == message
                ? _value.message
                : message // ignore: cast_nullable_to_non_nullable
                      as String?,
            blocks: null == blocks
                ? _value.blocks
                : blocks // ignore: cast_nullable_to_non_nullable
                      as List<WardrobeRuleFinding>,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$WardrobeLookBlockedBodyImplCopyWith<$Res>
    implements $WardrobeLookBlockedBodyCopyWith<$Res> {
  factory _$$WardrobeLookBlockedBodyImplCopyWith(
    _$WardrobeLookBlockedBodyImpl value,
    $Res Function(_$WardrobeLookBlockedBodyImpl) then,
  ) = __$$WardrobeLookBlockedBodyImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({String error, String? message, List<WardrobeRuleFinding> blocks});
}

/// @nodoc
class __$$WardrobeLookBlockedBodyImplCopyWithImpl<$Res>
    extends
        _$WardrobeLookBlockedBodyCopyWithImpl<
          $Res,
          _$WardrobeLookBlockedBodyImpl
        >
    implements _$$WardrobeLookBlockedBodyImplCopyWith<$Res> {
  __$$WardrobeLookBlockedBodyImplCopyWithImpl(
    _$WardrobeLookBlockedBodyImpl _value,
    $Res Function(_$WardrobeLookBlockedBodyImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of WardrobeLookBlockedBody
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? error = null,
    Object? message = freezed,
    Object? blocks = null,
  }) {
    return _then(
      _$WardrobeLookBlockedBodyImpl(
        error: null == error
            ? _value.error
            : error // ignore: cast_nullable_to_non_nullable
                  as String,
        message: freezed == message
            ? _value.message
            : message // ignore: cast_nullable_to_non_nullable
                  as String?,
        blocks: null == blocks
            ? _value._blocks
            : blocks // ignore: cast_nullable_to_non_nullable
                  as List<WardrobeRuleFinding>,
      ),
    );
  }
}

/// @nodoc

@JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
class _$WardrobeLookBlockedBodyImpl implements _WardrobeLookBlockedBody {
  const _$WardrobeLookBlockedBodyImpl({
    required this.error,
    this.message,
    final List<WardrobeRuleFinding> blocks = const <WardrobeRuleFinding>[],
  }) : _blocks = blocks;

  factory _$WardrobeLookBlockedBodyImpl.fromJson(Map<String, dynamic> json) =>
      _$$WardrobeLookBlockedBodyImplFromJson(json);

  @override
  final String error;
  @override
  final String? message;
  final List<WardrobeRuleFinding> _blocks;
  @override
  @JsonKey()
  List<WardrobeRuleFinding> get blocks {
    if (_blocks is EqualUnmodifiableListView) return _blocks;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_blocks);
  }

  @override
  String toString() {
    return 'WardrobeLookBlockedBody(error: $error, message: $message, blocks: $blocks)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$WardrobeLookBlockedBodyImpl &&
            (identical(other.error, error) || other.error == error) &&
            (identical(other.message, message) || other.message == message) &&
            const DeepCollectionEquality().equals(other._blocks, _blocks));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    error,
    message,
    const DeepCollectionEquality().hash(_blocks),
  );

  /// Create a copy of WardrobeLookBlockedBody
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$WardrobeLookBlockedBodyImplCopyWith<_$WardrobeLookBlockedBodyImpl>
  get copyWith =>
      __$$WardrobeLookBlockedBodyImplCopyWithImpl<
        _$WardrobeLookBlockedBodyImpl
      >(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$WardrobeLookBlockedBodyImplToJson(this);
  }
}

abstract class _WardrobeLookBlockedBody implements WardrobeLookBlockedBody {
  const factory _WardrobeLookBlockedBody({
    required final String error,
    final String? message,
    final List<WardrobeRuleFinding> blocks,
  }) = _$WardrobeLookBlockedBodyImpl;

  factory _WardrobeLookBlockedBody.fromJson(Map<String, dynamic> json) =
      _$WardrobeLookBlockedBodyImpl.fromJson;

  @override
  String get error;
  @override
  String? get message;
  @override
  List<WardrobeRuleFinding> get blocks;

  /// Create a copy of WardrobeLookBlockedBody
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$WardrobeLookBlockedBodyImplCopyWith<_$WardrobeLookBlockedBodyImpl>
  get copyWith => throw _privateConstructorUsedError;
}

WardrobeLookDetail _$WardrobeLookDetailFromJson(Map<String, dynamic> json) {
  return _WardrobeLookDetail.fromJson(json);
}

/// @nodoc
mixin _$WardrobeLookDetail {
  Object? get look => throw _privateConstructorUsedError;
  List<WardrobeLookItem> get items => throw _privateConstructorUsedError;

  /// Serializes this WardrobeLookDetail to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of WardrobeLookDetail
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $WardrobeLookDetailCopyWith<WardrobeLookDetail> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $WardrobeLookDetailCopyWith<$Res> {
  factory $WardrobeLookDetailCopyWith(
    WardrobeLookDetail value,
    $Res Function(WardrobeLookDetail) then,
  ) = _$WardrobeLookDetailCopyWithImpl<$Res, WardrobeLookDetail>;
  @useResult
  $Res call({Object? look, List<WardrobeLookItem> items});
}

/// @nodoc
class _$WardrobeLookDetailCopyWithImpl<$Res, $Val extends WardrobeLookDetail>
    implements $WardrobeLookDetailCopyWith<$Res> {
  _$WardrobeLookDetailCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of WardrobeLookDetail
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? look = freezed, Object? items = null}) {
    return _then(
      _value.copyWith(
            look: freezed == look ? _value.look : look,
            items: null == items
                ? _value.items
                : items // ignore: cast_nullable_to_non_nullable
                      as List<WardrobeLookItem>,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$WardrobeLookDetailImplCopyWith<$Res>
    implements $WardrobeLookDetailCopyWith<$Res> {
  factory _$$WardrobeLookDetailImplCopyWith(
    _$WardrobeLookDetailImpl value,
    $Res Function(_$WardrobeLookDetailImpl) then,
  ) = __$$WardrobeLookDetailImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({Object? look, List<WardrobeLookItem> items});
}

/// @nodoc
class __$$WardrobeLookDetailImplCopyWithImpl<$Res>
    extends _$WardrobeLookDetailCopyWithImpl<$Res, _$WardrobeLookDetailImpl>
    implements _$$WardrobeLookDetailImplCopyWith<$Res> {
  __$$WardrobeLookDetailImplCopyWithImpl(
    _$WardrobeLookDetailImpl _value,
    $Res Function(_$WardrobeLookDetailImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of WardrobeLookDetail
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? look = freezed, Object? items = null}) {
    return _then(
      _$WardrobeLookDetailImpl(
        look: freezed == look ? _value.look : look,
        items: null == items
            ? _value._items
            : items // ignore: cast_nullable_to_non_nullable
                  as List<WardrobeLookItem>,
      ),
    );
  }
}

/// @nodoc

@JsonSerializable(explicitToJson: true)
class _$WardrobeLookDetailImpl implements _WardrobeLookDetail {
  const _$WardrobeLookDetailImpl({
    this.look,
    final List<WardrobeLookItem> items = const <WardrobeLookItem>[],
  }) : _items = items;

  factory _$WardrobeLookDetailImpl.fromJson(Map<String, dynamic> json) =>
      _$$WardrobeLookDetailImplFromJson(json);

  @override
  final Object? look;
  final List<WardrobeLookItem> _items;
  @override
  @JsonKey()
  List<WardrobeLookItem> get items {
    if (_items is EqualUnmodifiableListView) return _items;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_items);
  }

  @override
  String toString() {
    return 'WardrobeLookDetail(look: $look, items: $items)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$WardrobeLookDetailImpl &&
            const DeepCollectionEquality().equals(other.look, look) &&
            const DeepCollectionEquality().equals(other._items, _items));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    const DeepCollectionEquality().hash(look),
    const DeepCollectionEquality().hash(_items),
  );

  /// Create a copy of WardrobeLookDetail
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$WardrobeLookDetailImplCopyWith<_$WardrobeLookDetailImpl> get copyWith =>
      __$$WardrobeLookDetailImplCopyWithImpl<_$WardrobeLookDetailImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$WardrobeLookDetailImplToJson(this);
  }
}

abstract class _WardrobeLookDetail implements WardrobeLookDetail {
  const factory _WardrobeLookDetail({
    final Object? look,
    final List<WardrobeLookItem> items,
  }) = _$WardrobeLookDetailImpl;

  factory _WardrobeLookDetail.fromJson(Map<String, dynamic> json) =
      _$WardrobeLookDetailImpl.fromJson;

  @override
  Object? get look;
  @override
  List<WardrobeLookItem> get items;

  /// Create a copy of WardrobeLookDetail
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$WardrobeLookDetailImplCopyWith<_$WardrobeLookDetailImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

WardrobeLookListResponse _$WardrobeLookListResponseFromJson(
  Map<String, dynamic> json,
) {
  return _WardrobeLookListResponse.fromJson(json);
}

/// @nodoc
mixin _$WardrobeLookListResponse {
  List<WardrobeRawRow> get looks => throw _privateConstructorUsedError;

  /// Serializes this WardrobeLookListResponse to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of WardrobeLookListResponse
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $WardrobeLookListResponseCopyWith<WardrobeLookListResponse> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $WardrobeLookListResponseCopyWith<$Res> {
  factory $WardrobeLookListResponseCopyWith(
    WardrobeLookListResponse value,
    $Res Function(WardrobeLookListResponse) then,
  ) = _$WardrobeLookListResponseCopyWithImpl<$Res, WardrobeLookListResponse>;
  @useResult
  $Res call({List<WardrobeRawRow> looks});
}

/// @nodoc
class _$WardrobeLookListResponseCopyWithImpl<
  $Res,
  $Val extends WardrobeLookListResponse
>
    implements $WardrobeLookListResponseCopyWith<$Res> {
  _$WardrobeLookListResponseCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of WardrobeLookListResponse
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? looks = null}) {
    return _then(
      _value.copyWith(
            looks: null == looks
                ? _value.looks
                : looks // ignore: cast_nullable_to_non_nullable
                      as List<WardrobeRawRow>,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$WardrobeLookListResponseImplCopyWith<$Res>
    implements $WardrobeLookListResponseCopyWith<$Res> {
  factory _$$WardrobeLookListResponseImplCopyWith(
    _$WardrobeLookListResponseImpl value,
    $Res Function(_$WardrobeLookListResponseImpl) then,
  ) = __$$WardrobeLookListResponseImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({List<WardrobeRawRow> looks});
}

/// @nodoc
class __$$WardrobeLookListResponseImplCopyWithImpl<$Res>
    extends
        _$WardrobeLookListResponseCopyWithImpl<
          $Res,
          _$WardrobeLookListResponseImpl
        >
    implements _$$WardrobeLookListResponseImplCopyWith<$Res> {
  __$$WardrobeLookListResponseImplCopyWithImpl(
    _$WardrobeLookListResponseImpl _value,
    $Res Function(_$WardrobeLookListResponseImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of WardrobeLookListResponse
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? looks = null}) {
    return _then(
      _$WardrobeLookListResponseImpl(
        looks: null == looks
            ? _value._looks
            : looks // ignore: cast_nullable_to_non_nullable
                  as List<WardrobeRawRow>,
      ),
    );
  }
}

/// @nodoc

@JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
class _$WardrobeLookListResponseImpl implements _WardrobeLookListResponse {
  const _$WardrobeLookListResponseImpl({
    final List<WardrobeRawRow> looks = const <WardrobeRawRow>[],
  }) : _looks = looks;

  factory _$WardrobeLookListResponseImpl.fromJson(Map<String, dynamic> json) =>
      _$$WardrobeLookListResponseImplFromJson(json);

  final List<WardrobeRawRow> _looks;
  @override
  @JsonKey()
  List<WardrobeRawRow> get looks {
    if (_looks is EqualUnmodifiableListView) return _looks;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_looks);
  }

  @override
  String toString() {
    return 'WardrobeLookListResponse(looks: $looks)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$WardrobeLookListResponseImpl &&
            const DeepCollectionEquality().equals(other._looks, _looks));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode =>
      Object.hash(runtimeType, const DeepCollectionEquality().hash(_looks));

  /// Create a copy of WardrobeLookListResponse
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$WardrobeLookListResponseImplCopyWith<_$WardrobeLookListResponseImpl>
  get copyWith =>
      __$$WardrobeLookListResponseImplCopyWithImpl<
        _$WardrobeLookListResponseImpl
      >(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$WardrobeLookListResponseImplToJson(this);
  }
}

abstract class _WardrobeLookListResponse implements WardrobeLookListResponse {
  const factory _WardrobeLookListResponse({final List<WardrobeRawRow> looks}) =
      _$WardrobeLookListResponseImpl;

  factory _WardrobeLookListResponse.fromJson(Map<String, dynamic> json) =
      _$WardrobeLookListResponseImpl.fromJson;

  @override
  List<WardrobeRawRow> get looks;

  /// Create a copy of WardrobeLookListResponse
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$WardrobeLookListResponseImplCopyWith<_$WardrobeLookListResponseImpl>
  get copyWith => throw _privateConstructorUsedError;
}

WardrobeLookDeleteResponse _$WardrobeLookDeleteResponseFromJson(
  Map<String, dynamic> json,
) {
  return _WardrobeLookDeleteResponse.fromJson(json);
}

/// @nodoc
mixin _$WardrobeLookDeleteResponse {
  bool get deleted => throw _privateConstructorUsedError;
  String get id => throw _privateConstructorUsedError;

  /// Serializes this WardrobeLookDeleteResponse to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of WardrobeLookDeleteResponse
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $WardrobeLookDeleteResponseCopyWith<WardrobeLookDeleteResponse>
  get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $WardrobeLookDeleteResponseCopyWith<$Res> {
  factory $WardrobeLookDeleteResponseCopyWith(
    WardrobeLookDeleteResponse value,
    $Res Function(WardrobeLookDeleteResponse) then,
  ) =
      _$WardrobeLookDeleteResponseCopyWithImpl<
        $Res,
        WardrobeLookDeleteResponse
      >;
  @useResult
  $Res call({bool deleted, String id});
}

/// @nodoc
class _$WardrobeLookDeleteResponseCopyWithImpl<
  $Res,
  $Val extends WardrobeLookDeleteResponse
>
    implements $WardrobeLookDeleteResponseCopyWith<$Res> {
  _$WardrobeLookDeleteResponseCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of WardrobeLookDeleteResponse
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? deleted = null, Object? id = null}) {
    return _then(
      _value.copyWith(
            deleted: null == deleted
                ? _value.deleted
                : deleted // ignore: cast_nullable_to_non_nullable
                      as bool,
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
abstract class _$$WardrobeLookDeleteResponseImplCopyWith<$Res>
    implements $WardrobeLookDeleteResponseCopyWith<$Res> {
  factory _$$WardrobeLookDeleteResponseImplCopyWith(
    _$WardrobeLookDeleteResponseImpl value,
    $Res Function(_$WardrobeLookDeleteResponseImpl) then,
  ) = __$$WardrobeLookDeleteResponseImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({bool deleted, String id});
}

/// @nodoc
class __$$WardrobeLookDeleteResponseImplCopyWithImpl<$Res>
    extends
        _$WardrobeLookDeleteResponseCopyWithImpl<
          $Res,
          _$WardrobeLookDeleteResponseImpl
        >
    implements _$$WardrobeLookDeleteResponseImplCopyWith<$Res> {
  __$$WardrobeLookDeleteResponseImplCopyWithImpl(
    _$WardrobeLookDeleteResponseImpl _value,
    $Res Function(_$WardrobeLookDeleteResponseImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of WardrobeLookDeleteResponse
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? deleted = null, Object? id = null}) {
    return _then(
      _$WardrobeLookDeleteResponseImpl(
        deleted: null == deleted
            ? _value.deleted
            : deleted // ignore: cast_nullable_to_non_nullable
                  as bool,
        id: null == id
            ? _value.id
            : id // ignore: cast_nullable_to_non_nullable
                  as String,
      ),
    );
  }
}

/// @nodoc

@JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
class _$WardrobeLookDeleteResponseImpl implements _WardrobeLookDeleteResponse {
  const _$WardrobeLookDeleteResponseImpl({
    required this.deleted,
    required this.id,
  });

  factory _$WardrobeLookDeleteResponseImpl.fromJson(
    Map<String, dynamic> json,
  ) => _$$WardrobeLookDeleteResponseImplFromJson(json);

  @override
  final bool deleted;
  @override
  final String id;

  @override
  String toString() {
    return 'WardrobeLookDeleteResponse(deleted: $deleted, id: $id)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$WardrobeLookDeleteResponseImpl &&
            (identical(other.deleted, deleted) || other.deleted == deleted) &&
            (identical(other.id, id) || other.id == id));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, deleted, id);

  /// Create a copy of WardrobeLookDeleteResponse
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$WardrobeLookDeleteResponseImplCopyWith<_$WardrobeLookDeleteResponseImpl>
  get copyWith =>
      __$$WardrobeLookDeleteResponseImplCopyWithImpl<
        _$WardrobeLookDeleteResponseImpl
      >(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$WardrobeLookDeleteResponseImplToJson(this);
  }
}

abstract class _WardrobeLookDeleteResponse
    implements WardrobeLookDeleteResponse {
  const factory _WardrobeLookDeleteResponse({
    required final bool deleted,
    required final String id,
  }) = _$WardrobeLookDeleteResponseImpl;

  factory _WardrobeLookDeleteResponse.fromJson(Map<String, dynamic> json) =
      _$WardrobeLookDeleteResponseImpl.fromJson;

  @override
  bool get deleted;
  @override
  String get id;

  /// Create a copy of WardrobeLookDeleteResponse
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$WardrobeLookDeleteResponseImplCopyWith<_$WardrobeLookDeleteResponseImpl>
  get copyWith => throw _privateConstructorUsedError;
}

WardrobeLookCloneResult _$WardrobeLookCloneResultFromJson(
  Map<String, dynamic> json,
) {
  return _WardrobeLookCloneResult.fromJson(json);
}

/// @nodoc
mixin _$WardrobeLookCloneResult {
  String get newLookId => throw _privateConstructorUsedError;
  List<WardrobeLookItem> get items => throw _privateConstructorUsedError;

  /// Serializes this WardrobeLookCloneResult to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of WardrobeLookCloneResult
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $WardrobeLookCloneResultCopyWith<WardrobeLookCloneResult> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $WardrobeLookCloneResultCopyWith<$Res> {
  factory $WardrobeLookCloneResultCopyWith(
    WardrobeLookCloneResult value,
    $Res Function(WardrobeLookCloneResult) then,
  ) = _$WardrobeLookCloneResultCopyWithImpl<$Res, WardrobeLookCloneResult>;
  @useResult
  $Res call({String newLookId, List<WardrobeLookItem> items});
}

/// @nodoc
class _$WardrobeLookCloneResultCopyWithImpl<
  $Res,
  $Val extends WardrobeLookCloneResult
>
    implements $WardrobeLookCloneResultCopyWith<$Res> {
  _$WardrobeLookCloneResultCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of WardrobeLookCloneResult
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? newLookId = null, Object? items = null}) {
    return _then(
      _value.copyWith(
            newLookId: null == newLookId
                ? _value.newLookId
                : newLookId // ignore: cast_nullable_to_non_nullable
                      as String,
            items: null == items
                ? _value.items
                : items // ignore: cast_nullable_to_non_nullable
                      as List<WardrobeLookItem>,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$WardrobeLookCloneResultImplCopyWith<$Res>
    implements $WardrobeLookCloneResultCopyWith<$Res> {
  factory _$$WardrobeLookCloneResultImplCopyWith(
    _$WardrobeLookCloneResultImpl value,
    $Res Function(_$WardrobeLookCloneResultImpl) then,
  ) = __$$WardrobeLookCloneResultImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({String newLookId, List<WardrobeLookItem> items});
}

/// @nodoc
class __$$WardrobeLookCloneResultImplCopyWithImpl<$Res>
    extends
        _$WardrobeLookCloneResultCopyWithImpl<
          $Res,
          _$WardrobeLookCloneResultImpl
        >
    implements _$$WardrobeLookCloneResultImplCopyWith<$Res> {
  __$$WardrobeLookCloneResultImplCopyWithImpl(
    _$WardrobeLookCloneResultImpl _value,
    $Res Function(_$WardrobeLookCloneResultImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of WardrobeLookCloneResult
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? newLookId = null, Object? items = null}) {
    return _then(
      _$WardrobeLookCloneResultImpl(
        newLookId: null == newLookId
            ? _value.newLookId
            : newLookId // ignore: cast_nullable_to_non_nullable
                  as String,
        items: null == items
            ? _value._items
            : items // ignore: cast_nullable_to_non_nullable
                  as List<WardrobeLookItem>,
      ),
    );
  }
}

/// @nodoc

@JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
class _$WardrobeLookCloneResultImpl implements _WardrobeLookCloneResult {
  const _$WardrobeLookCloneResultImpl({
    required this.newLookId,
    final List<WardrobeLookItem> items = const <WardrobeLookItem>[],
  }) : _items = items;

  factory _$WardrobeLookCloneResultImpl.fromJson(Map<String, dynamic> json) =>
      _$$WardrobeLookCloneResultImplFromJson(json);

  @override
  final String newLookId;
  final List<WardrobeLookItem> _items;
  @override
  @JsonKey()
  List<WardrobeLookItem> get items {
    if (_items is EqualUnmodifiableListView) return _items;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_items);
  }

  @override
  String toString() {
    return 'WardrobeLookCloneResult(newLookId: $newLookId, items: $items)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$WardrobeLookCloneResultImpl &&
            (identical(other.newLookId, newLookId) ||
                other.newLookId == newLookId) &&
            const DeepCollectionEquality().equals(other._items, _items));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    newLookId,
    const DeepCollectionEquality().hash(_items),
  );

  /// Create a copy of WardrobeLookCloneResult
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$WardrobeLookCloneResultImplCopyWith<_$WardrobeLookCloneResultImpl>
  get copyWith =>
      __$$WardrobeLookCloneResultImplCopyWithImpl<
        _$WardrobeLookCloneResultImpl
      >(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$WardrobeLookCloneResultImplToJson(this);
  }
}

abstract class _WardrobeLookCloneResult implements WardrobeLookCloneResult {
  const factory _WardrobeLookCloneResult({
    required final String newLookId,
    final List<WardrobeLookItem> items,
  }) = _$WardrobeLookCloneResultImpl;

  factory _WardrobeLookCloneResult.fromJson(Map<String, dynamic> json) =
      _$WardrobeLookCloneResultImpl.fromJson;

  @override
  String get newLookId;
  @override
  List<WardrobeLookItem> get items;

  /// Create a copy of WardrobeLookCloneResult
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$WardrobeLookCloneResultImplCopyWith<_$WardrobeLookCloneResultImpl>
  get copyWith => throw _privateConstructorUsedError;
}

WardrobeLookSwapResponse _$WardrobeLookSwapResponseFromJson(
  Map<String, dynamic> json,
) {
  return _WardrobeLookSwapResponse.fromJson(json);
}

/// @nodoc
mixin _$WardrobeLookSwapResponse {
  bool get swapped => throw _privateConstructorUsedError;
  String get lookId => throw _privateConstructorUsedError;
  String get oldItemId => throw _privateConstructorUsedError;
  String get newItemId => throw _privateConstructorUsedError;

  /// Serializes this WardrobeLookSwapResponse to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of WardrobeLookSwapResponse
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $WardrobeLookSwapResponseCopyWith<WardrobeLookSwapResponse> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $WardrobeLookSwapResponseCopyWith<$Res> {
  factory $WardrobeLookSwapResponseCopyWith(
    WardrobeLookSwapResponse value,
    $Res Function(WardrobeLookSwapResponse) then,
  ) = _$WardrobeLookSwapResponseCopyWithImpl<$Res, WardrobeLookSwapResponse>;
  @useResult
  $Res call({bool swapped, String lookId, String oldItemId, String newItemId});
}

/// @nodoc
class _$WardrobeLookSwapResponseCopyWithImpl<
  $Res,
  $Val extends WardrobeLookSwapResponse
>
    implements $WardrobeLookSwapResponseCopyWith<$Res> {
  _$WardrobeLookSwapResponseCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of WardrobeLookSwapResponse
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? swapped = null,
    Object? lookId = null,
    Object? oldItemId = null,
    Object? newItemId = null,
  }) {
    return _then(
      _value.copyWith(
            swapped: null == swapped
                ? _value.swapped
                : swapped // ignore: cast_nullable_to_non_nullable
                      as bool,
            lookId: null == lookId
                ? _value.lookId
                : lookId // ignore: cast_nullable_to_non_nullable
                      as String,
            oldItemId: null == oldItemId
                ? _value.oldItemId
                : oldItemId // ignore: cast_nullable_to_non_nullable
                      as String,
            newItemId: null == newItemId
                ? _value.newItemId
                : newItemId // ignore: cast_nullable_to_non_nullable
                      as String,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$WardrobeLookSwapResponseImplCopyWith<$Res>
    implements $WardrobeLookSwapResponseCopyWith<$Res> {
  factory _$$WardrobeLookSwapResponseImplCopyWith(
    _$WardrobeLookSwapResponseImpl value,
    $Res Function(_$WardrobeLookSwapResponseImpl) then,
  ) = __$$WardrobeLookSwapResponseImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({bool swapped, String lookId, String oldItemId, String newItemId});
}

/// @nodoc
class __$$WardrobeLookSwapResponseImplCopyWithImpl<$Res>
    extends
        _$WardrobeLookSwapResponseCopyWithImpl<
          $Res,
          _$WardrobeLookSwapResponseImpl
        >
    implements _$$WardrobeLookSwapResponseImplCopyWith<$Res> {
  __$$WardrobeLookSwapResponseImplCopyWithImpl(
    _$WardrobeLookSwapResponseImpl _value,
    $Res Function(_$WardrobeLookSwapResponseImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of WardrobeLookSwapResponse
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? swapped = null,
    Object? lookId = null,
    Object? oldItemId = null,
    Object? newItemId = null,
  }) {
    return _then(
      _$WardrobeLookSwapResponseImpl(
        swapped: null == swapped
            ? _value.swapped
            : swapped // ignore: cast_nullable_to_non_nullable
                  as bool,
        lookId: null == lookId
            ? _value.lookId
            : lookId // ignore: cast_nullable_to_non_nullable
                  as String,
        oldItemId: null == oldItemId
            ? _value.oldItemId
            : oldItemId // ignore: cast_nullable_to_non_nullable
                  as String,
        newItemId: null == newItemId
            ? _value.newItemId
            : newItemId // ignore: cast_nullable_to_non_nullable
                  as String,
      ),
    );
  }
}

/// @nodoc

@JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
class _$WardrobeLookSwapResponseImpl implements _WardrobeLookSwapResponse {
  const _$WardrobeLookSwapResponseImpl({
    required this.swapped,
    required this.lookId,
    required this.oldItemId,
    required this.newItemId,
  });

  factory _$WardrobeLookSwapResponseImpl.fromJson(Map<String, dynamic> json) =>
      _$$WardrobeLookSwapResponseImplFromJson(json);

  @override
  final bool swapped;
  @override
  final String lookId;
  @override
  final String oldItemId;
  @override
  final String newItemId;

  @override
  String toString() {
    return 'WardrobeLookSwapResponse(swapped: $swapped, lookId: $lookId, oldItemId: $oldItemId, newItemId: $newItemId)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$WardrobeLookSwapResponseImpl &&
            (identical(other.swapped, swapped) || other.swapped == swapped) &&
            (identical(other.lookId, lookId) || other.lookId == lookId) &&
            (identical(other.oldItemId, oldItemId) ||
                other.oldItemId == oldItemId) &&
            (identical(other.newItemId, newItemId) ||
                other.newItemId == newItemId));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode =>
      Object.hash(runtimeType, swapped, lookId, oldItemId, newItemId);

  /// Create a copy of WardrobeLookSwapResponse
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$WardrobeLookSwapResponseImplCopyWith<_$WardrobeLookSwapResponseImpl>
  get copyWith =>
      __$$WardrobeLookSwapResponseImplCopyWithImpl<
        _$WardrobeLookSwapResponseImpl
      >(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$WardrobeLookSwapResponseImplToJson(this);
  }
}

abstract class _WardrobeLookSwapResponse implements WardrobeLookSwapResponse {
  const factory _WardrobeLookSwapResponse({
    required final bool swapped,
    required final String lookId,
    required final String oldItemId,
    required final String newItemId,
  }) = _$WardrobeLookSwapResponseImpl;

  factory _WardrobeLookSwapResponse.fromJson(Map<String, dynamic> json) =
      _$WardrobeLookSwapResponseImpl.fromJson;

  @override
  bool get swapped;
  @override
  String get lookId;
  @override
  String get oldItemId;
  @override
  String get newItemId;

  /// Create a copy of WardrobeLookSwapResponse
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$WardrobeLookSwapResponseImplCopyWith<_$WardrobeLookSwapResponseImpl>
  get copyWith => throw _privateConstructorUsedError;
}

WardrobeLookRemoveItemResponse _$WardrobeLookRemoveItemResponseFromJson(
  Map<String, dynamic> json,
) {
  return _WardrobeLookRemoveItemResponse.fromJson(json);
}

/// @nodoc
mixin _$WardrobeLookRemoveItemResponse {
  bool get removed => throw _privateConstructorUsedError;
  String get lookId => throw _privateConstructorUsedError;
  String get itemId => throw _privateConstructorUsedError;

  /// Serializes this WardrobeLookRemoveItemResponse to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of WardrobeLookRemoveItemResponse
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $WardrobeLookRemoveItemResponseCopyWith<WardrobeLookRemoveItemResponse>
  get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $WardrobeLookRemoveItemResponseCopyWith<$Res> {
  factory $WardrobeLookRemoveItemResponseCopyWith(
    WardrobeLookRemoveItemResponse value,
    $Res Function(WardrobeLookRemoveItemResponse) then,
  ) =
      _$WardrobeLookRemoveItemResponseCopyWithImpl<
        $Res,
        WardrobeLookRemoveItemResponse
      >;
  @useResult
  $Res call({bool removed, String lookId, String itemId});
}

/// @nodoc
class _$WardrobeLookRemoveItemResponseCopyWithImpl<
  $Res,
  $Val extends WardrobeLookRemoveItemResponse
>
    implements $WardrobeLookRemoveItemResponseCopyWith<$Res> {
  _$WardrobeLookRemoveItemResponseCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of WardrobeLookRemoveItemResponse
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? removed = null,
    Object? lookId = null,
    Object? itemId = null,
  }) {
    return _then(
      _value.copyWith(
            removed: null == removed
                ? _value.removed
                : removed // ignore: cast_nullable_to_non_nullable
                      as bool,
            lookId: null == lookId
                ? _value.lookId
                : lookId // ignore: cast_nullable_to_non_nullable
                      as String,
            itemId: null == itemId
                ? _value.itemId
                : itemId // ignore: cast_nullable_to_non_nullable
                      as String,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$WardrobeLookRemoveItemResponseImplCopyWith<$Res>
    implements $WardrobeLookRemoveItemResponseCopyWith<$Res> {
  factory _$$WardrobeLookRemoveItemResponseImplCopyWith(
    _$WardrobeLookRemoveItemResponseImpl value,
    $Res Function(_$WardrobeLookRemoveItemResponseImpl) then,
  ) = __$$WardrobeLookRemoveItemResponseImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({bool removed, String lookId, String itemId});
}

/// @nodoc
class __$$WardrobeLookRemoveItemResponseImplCopyWithImpl<$Res>
    extends
        _$WardrobeLookRemoveItemResponseCopyWithImpl<
          $Res,
          _$WardrobeLookRemoveItemResponseImpl
        >
    implements _$$WardrobeLookRemoveItemResponseImplCopyWith<$Res> {
  __$$WardrobeLookRemoveItemResponseImplCopyWithImpl(
    _$WardrobeLookRemoveItemResponseImpl _value,
    $Res Function(_$WardrobeLookRemoveItemResponseImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of WardrobeLookRemoveItemResponse
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? removed = null,
    Object? lookId = null,
    Object? itemId = null,
  }) {
    return _then(
      _$WardrobeLookRemoveItemResponseImpl(
        removed: null == removed
            ? _value.removed
            : removed // ignore: cast_nullable_to_non_nullable
                  as bool,
        lookId: null == lookId
            ? _value.lookId
            : lookId // ignore: cast_nullable_to_non_nullable
                  as String,
        itemId: null == itemId
            ? _value.itemId
            : itemId // ignore: cast_nullable_to_non_nullable
                  as String,
      ),
    );
  }
}

/// @nodoc

@JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
class _$WardrobeLookRemoveItemResponseImpl
    implements _WardrobeLookRemoveItemResponse {
  const _$WardrobeLookRemoveItemResponseImpl({
    required this.removed,
    required this.lookId,
    required this.itemId,
  });

  factory _$WardrobeLookRemoveItemResponseImpl.fromJson(
    Map<String, dynamic> json,
  ) => _$$WardrobeLookRemoveItemResponseImplFromJson(json);

  @override
  final bool removed;
  @override
  final String lookId;
  @override
  final String itemId;

  @override
  String toString() {
    return 'WardrobeLookRemoveItemResponse(removed: $removed, lookId: $lookId, itemId: $itemId)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$WardrobeLookRemoveItemResponseImpl &&
            (identical(other.removed, removed) || other.removed == removed) &&
            (identical(other.lookId, lookId) || other.lookId == lookId) &&
            (identical(other.itemId, itemId) || other.itemId == itemId));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, removed, lookId, itemId);

  /// Create a copy of WardrobeLookRemoveItemResponse
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$WardrobeLookRemoveItemResponseImplCopyWith<
    _$WardrobeLookRemoveItemResponseImpl
  >
  get copyWith =>
      __$$WardrobeLookRemoveItemResponseImplCopyWithImpl<
        _$WardrobeLookRemoveItemResponseImpl
      >(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$WardrobeLookRemoveItemResponseImplToJson(this);
  }
}

abstract class _WardrobeLookRemoveItemResponse
    implements WardrobeLookRemoveItemResponse {
  const factory _WardrobeLookRemoveItemResponse({
    required final bool removed,
    required final String lookId,
    required final String itemId,
  }) = _$WardrobeLookRemoveItemResponseImpl;

  factory _WardrobeLookRemoveItemResponse.fromJson(Map<String, dynamic> json) =
      _$WardrobeLookRemoveItemResponseImpl.fromJson;

  @override
  bool get removed;
  @override
  String get lookId;
  @override
  String get itemId;

  /// Create a copy of WardrobeLookRemoveItemResponse
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$WardrobeLookRemoveItemResponseImplCopyWith<
    _$WardrobeLookRemoveItemResponseImpl
  >
  get copyWith => throw _privateConstructorUsedError;
}

WardrobeRule _$WardrobeRuleFromJson(Map<String, dynamic> json) {
  return _WardrobeRule.fromJson(json);
}

/// @nodoc
mixin _$WardrobeRule {
  String get id => throw _privateConstructorUsedError;
  String get groupId => throw _privateConstructorUsedError;
  String get kind => throw _privateConstructorUsedError;
  String get subjectKind => throw _privateConstructorUsedError;
  String get subjectValue => throw _privateConstructorUsedError;
  String get targetKind => throw _privateConstructorUsedError;
  String get targetValue => throw _privateConstructorUsedError;
  String get severity => throw _privateConstructorUsedError;
  String get reason => throw _privateConstructorUsedError;
  bool get enabled => throw _privateConstructorUsedError;

  /// Serializes this WardrobeRule to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of WardrobeRule
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $WardrobeRuleCopyWith<WardrobeRule> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $WardrobeRuleCopyWith<$Res> {
  factory $WardrobeRuleCopyWith(
    WardrobeRule value,
    $Res Function(WardrobeRule) then,
  ) = _$WardrobeRuleCopyWithImpl<$Res, WardrobeRule>;
  @useResult
  $Res call({
    String id,
    String groupId,
    String kind,
    String subjectKind,
    String subjectValue,
    String targetKind,
    String targetValue,
    String severity,
    String reason,
    bool enabled,
  });
}

/// @nodoc
class _$WardrobeRuleCopyWithImpl<$Res, $Val extends WardrobeRule>
    implements $WardrobeRuleCopyWith<$Res> {
  _$WardrobeRuleCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of WardrobeRule
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? groupId = null,
    Object? kind = null,
    Object? subjectKind = null,
    Object? subjectValue = null,
    Object? targetKind = null,
    Object? targetValue = null,
    Object? severity = null,
    Object? reason = null,
    Object? enabled = null,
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
            kind: null == kind
                ? _value.kind
                : kind // ignore: cast_nullable_to_non_nullable
                      as String,
            subjectKind: null == subjectKind
                ? _value.subjectKind
                : subjectKind // ignore: cast_nullable_to_non_nullable
                      as String,
            subjectValue: null == subjectValue
                ? _value.subjectValue
                : subjectValue // ignore: cast_nullable_to_non_nullable
                      as String,
            targetKind: null == targetKind
                ? _value.targetKind
                : targetKind // ignore: cast_nullable_to_non_nullable
                      as String,
            targetValue: null == targetValue
                ? _value.targetValue
                : targetValue // ignore: cast_nullable_to_non_nullable
                      as String,
            severity: null == severity
                ? _value.severity
                : severity // ignore: cast_nullable_to_non_nullable
                      as String,
            reason: null == reason
                ? _value.reason
                : reason // ignore: cast_nullable_to_non_nullable
                      as String,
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
abstract class _$$WardrobeRuleImplCopyWith<$Res>
    implements $WardrobeRuleCopyWith<$Res> {
  factory _$$WardrobeRuleImplCopyWith(
    _$WardrobeRuleImpl value,
    $Res Function(_$WardrobeRuleImpl) then,
  ) = __$$WardrobeRuleImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    String id,
    String groupId,
    String kind,
    String subjectKind,
    String subjectValue,
    String targetKind,
    String targetValue,
    String severity,
    String reason,
    bool enabled,
  });
}

/// @nodoc
class __$$WardrobeRuleImplCopyWithImpl<$Res>
    extends _$WardrobeRuleCopyWithImpl<$Res, _$WardrobeRuleImpl>
    implements _$$WardrobeRuleImplCopyWith<$Res> {
  __$$WardrobeRuleImplCopyWithImpl(
    _$WardrobeRuleImpl _value,
    $Res Function(_$WardrobeRuleImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of WardrobeRule
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? groupId = null,
    Object? kind = null,
    Object? subjectKind = null,
    Object? subjectValue = null,
    Object? targetKind = null,
    Object? targetValue = null,
    Object? severity = null,
    Object? reason = null,
    Object? enabled = null,
  }) {
    return _then(
      _$WardrobeRuleImpl(
        id: null == id
            ? _value.id
            : id // ignore: cast_nullable_to_non_nullable
                  as String,
        groupId: null == groupId
            ? _value.groupId
            : groupId // ignore: cast_nullable_to_non_nullable
                  as String,
        kind: null == kind
            ? _value.kind
            : kind // ignore: cast_nullable_to_non_nullable
                  as String,
        subjectKind: null == subjectKind
            ? _value.subjectKind
            : subjectKind // ignore: cast_nullable_to_non_nullable
                  as String,
        subjectValue: null == subjectValue
            ? _value.subjectValue
            : subjectValue // ignore: cast_nullable_to_non_nullable
                  as String,
        targetKind: null == targetKind
            ? _value.targetKind
            : targetKind // ignore: cast_nullable_to_non_nullable
                  as String,
        targetValue: null == targetValue
            ? _value.targetValue
            : targetValue // ignore: cast_nullable_to_non_nullable
                  as String,
        severity: null == severity
            ? _value.severity
            : severity // ignore: cast_nullable_to_non_nullable
                  as String,
        reason: null == reason
            ? _value.reason
            : reason // ignore: cast_nullable_to_non_nullable
                  as String,
        enabled: null == enabled
            ? _value.enabled
            : enabled // ignore: cast_nullable_to_non_nullable
                  as bool,
      ),
    );
  }
}

/// @nodoc

@JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
class _$WardrobeRuleImpl implements _WardrobeRule {
  const _$WardrobeRuleImpl({
    required this.id,
    this.groupId = '',
    required this.kind,
    required this.subjectKind,
    required this.subjectValue,
    required this.targetKind,
    required this.targetValue,
    required this.severity,
    this.reason = '',
    this.enabled = false,
  });

  factory _$WardrobeRuleImpl.fromJson(Map<String, dynamic> json) =>
      _$$WardrobeRuleImplFromJson(json);

  @override
  final String id;
  @override
  @JsonKey()
  final String groupId;
  @override
  final String kind;
  @override
  final String subjectKind;
  @override
  final String subjectValue;
  @override
  final String targetKind;
  @override
  final String targetValue;
  @override
  final String severity;
  @override
  @JsonKey()
  final String reason;
  @override
  @JsonKey()
  final bool enabled;

  @override
  String toString() {
    return 'WardrobeRule(id: $id, groupId: $groupId, kind: $kind, subjectKind: $subjectKind, subjectValue: $subjectValue, targetKind: $targetKind, targetValue: $targetValue, severity: $severity, reason: $reason, enabled: $enabled)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$WardrobeRuleImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.groupId, groupId) || other.groupId == groupId) &&
            (identical(other.kind, kind) || other.kind == kind) &&
            (identical(other.subjectKind, subjectKind) ||
                other.subjectKind == subjectKind) &&
            (identical(other.subjectValue, subjectValue) ||
                other.subjectValue == subjectValue) &&
            (identical(other.targetKind, targetKind) ||
                other.targetKind == targetKind) &&
            (identical(other.targetValue, targetValue) ||
                other.targetValue == targetValue) &&
            (identical(other.severity, severity) ||
                other.severity == severity) &&
            (identical(other.reason, reason) || other.reason == reason) &&
            (identical(other.enabled, enabled) || other.enabled == enabled));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    id,
    groupId,
    kind,
    subjectKind,
    subjectValue,
    targetKind,
    targetValue,
    severity,
    reason,
    enabled,
  );

  /// Create a copy of WardrobeRule
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$WardrobeRuleImplCopyWith<_$WardrobeRuleImpl> get copyWith =>
      __$$WardrobeRuleImplCopyWithImpl<_$WardrobeRuleImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$WardrobeRuleImplToJson(this);
  }
}

abstract class _WardrobeRule implements WardrobeRule {
  const factory _WardrobeRule({
    required final String id,
    final String groupId,
    required final String kind,
    required final String subjectKind,
    required final String subjectValue,
    required final String targetKind,
    required final String targetValue,
    required final String severity,
    final String reason,
    final bool enabled,
  }) = _$WardrobeRuleImpl;

  factory _WardrobeRule.fromJson(Map<String, dynamic> json) =
      _$WardrobeRuleImpl.fromJson;

  @override
  String get id;
  @override
  String get groupId;
  @override
  String get kind;
  @override
  String get subjectKind;
  @override
  String get subjectValue;
  @override
  String get targetKind;
  @override
  String get targetValue;
  @override
  String get severity;
  @override
  String get reason;
  @override
  bool get enabled;

  /// Create a copy of WardrobeRule
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$WardrobeRuleImplCopyWith<_$WardrobeRuleImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

WardrobeRuleWriteRequest _$WardrobeRuleWriteRequestFromJson(
  Map<String, dynamic> json,
) {
  return _WardrobeRuleWriteRequest.fromJson(json);
}

/// @nodoc
mixin _$WardrobeRuleWriteRequest {
  String get kind => throw _privateConstructorUsedError;
  String get subjectKind => throw _privateConstructorUsedError;
  String get subjectValue => throw _privateConstructorUsedError;
  String get targetKind => throw _privateConstructorUsedError;
  String get targetValue => throw _privateConstructorUsedError;
  String get severity => throw _privateConstructorUsedError;
  String get reason => throw _privateConstructorUsedError;
  bool? get enabled => throw _privateConstructorUsedError;

  /// Serializes this WardrobeRuleWriteRequest to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of WardrobeRuleWriteRequest
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $WardrobeRuleWriteRequestCopyWith<WardrobeRuleWriteRequest> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $WardrobeRuleWriteRequestCopyWith<$Res> {
  factory $WardrobeRuleWriteRequestCopyWith(
    WardrobeRuleWriteRequest value,
    $Res Function(WardrobeRuleWriteRequest) then,
  ) = _$WardrobeRuleWriteRequestCopyWithImpl<$Res, WardrobeRuleWriteRequest>;
  @useResult
  $Res call({
    String kind,
    String subjectKind,
    String subjectValue,
    String targetKind,
    String targetValue,
    String severity,
    String reason,
    bool? enabled,
  });
}

/// @nodoc
class _$WardrobeRuleWriteRequestCopyWithImpl<
  $Res,
  $Val extends WardrobeRuleWriteRequest
>
    implements $WardrobeRuleWriteRequestCopyWith<$Res> {
  _$WardrobeRuleWriteRequestCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of WardrobeRuleWriteRequest
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? kind = null,
    Object? subjectKind = null,
    Object? subjectValue = null,
    Object? targetKind = null,
    Object? targetValue = null,
    Object? severity = null,
    Object? reason = null,
    Object? enabled = freezed,
  }) {
    return _then(
      _value.copyWith(
            kind: null == kind
                ? _value.kind
                : kind // ignore: cast_nullable_to_non_nullable
                      as String,
            subjectKind: null == subjectKind
                ? _value.subjectKind
                : subjectKind // ignore: cast_nullable_to_non_nullable
                      as String,
            subjectValue: null == subjectValue
                ? _value.subjectValue
                : subjectValue // ignore: cast_nullable_to_non_nullable
                      as String,
            targetKind: null == targetKind
                ? _value.targetKind
                : targetKind // ignore: cast_nullable_to_non_nullable
                      as String,
            targetValue: null == targetValue
                ? _value.targetValue
                : targetValue // ignore: cast_nullable_to_non_nullable
                      as String,
            severity: null == severity
                ? _value.severity
                : severity // ignore: cast_nullable_to_non_nullable
                      as String,
            reason: null == reason
                ? _value.reason
                : reason // ignore: cast_nullable_to_non_nullable
                      as String,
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
abstract class _$$WardrobeRuleWriteRequestImplCopyWith<$Res>
    implements $WardrobeRuleWriteRequestCopyWith<$Res> {
  factory _$$WardrobeRuleWriteRequestImplCopyWith(
    _$WardrobeRuleWriteRequestImpl value,
    $Res Function(_$WardrobeRuleWriteRequestImpl) then,
  ) = __$$WardrobeRuleWriteRequestImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    String kind,
    String subjectKind,
    String subjectValue,
    String targetKind,
    String targetValue,
    String severity,
    String reason,
    bool? enabled,
  });
}

/// @nodoc
class __$$WardrobeRuleWriteRequestImplCopyWithImpl<$Res>
    extends
        _$WardrobeRuleWriteRequestCopyWithImpl<
          $Res,
          _$WardrobeRuleWriteRequestImpl
        >
    implements _$$WardrobeRuleWriteRequestImplCopyWith<$Res> {
  __$$WardrobeRuleWriteRequestImplCopyWithImpl(
    _$WardrobeRuleWriteRequestImpl _value,
    $Res Function(_$WardrobeRuleWriteRequestImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of WardrobeRuleWriteRequest
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? kind = null,
    Object? subjectKind = null,
    Object? subjectValue = null,
    Object? targetKind = null,
    Object? targetValue = null,
    Object? severity = null,
    Object? reason = null,
    Object? enabled = freezed,
  }) {
    return _then(
      _$WardrobeRuleWriteRequestImpl(
        kind: null == kind
            ? _value.kind
            : kind // ignore: cast_nullable_to_non_nullable
                  as String,
        subjectKind: null == subjectKind
            ? _value.subjectKind
            : subjectKind // ignore: cast_nullable_to_non_nullable
                  as String,
        subjectValue: null == subjectValue
            ? _value.subjectValue
            : subjectValue // ignore: cast_nullable_to_non_nullable
                  as String,
        targetKind: null == targetKind
            ? _value.targetKind
            : targetKind // ignore: cast_nullable_to_non_nullable
                  as String,
        targetValue: null == targetValue
            ? _value.targetValue
            : targetValue // ignore: cast_nullable_to_non_nullable
                  as String,
        severity: null == severity
            ? _value.severity
            : severity // ignore: cast_nullable_to_non_nullable
                  as String,
        reason: null == reason
            ? _value.reason
            : reason // ignore: cast_nullable_to_non_nullable
                  as String,
        enabled: freezed == enabled
            ? _value.enabled
            : enabled // ignore: cast_nullable_to_non_nullable
                  as bool?,
      ),
    );
  }
}

/// @nodoc

@JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
class _$WardrobeRuleWriteRequestImpl implements _WardrobeRuleWriteRequest {
  const _$WardrobeRuleWriteRequestImpl({
    required this.kind,
    required this.subjectKind,
    required this.subjectValue,
    required this.targetKind,
    required this.targetValue,
    required this.severity,
    required this.reason,
    this.enabled,
  });

  factory _$WardrobeRuleWriteRequestImpl.fromJson(Map<String, dynamic> json) =>
      _$$WardrobeRuleWriteRequestImplFromJson(json);

  @override
  final String kind;
  @override
  final String subjectKind;
  @override
  final String subjectValue;
  @override
  final String targetKind;
  @override
  final String targetValue;
  @override
  final String severity;
  @override
  final String reason;
  @override
  final bool? enabled;

  @override
  String toString() {
    return 'WardrobeRuleWriteRequest(kind: $kind, subjectKind: $subjectKind, subjectValue: $subjectValue, targetKind: $targetKind, targetValue: $targetValue, severity: $severity, reason: $reason, enabled: $enabled)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$WardrobeRuleWriteRequestImpl &&
            (identical(other.kind, kind) || other.kind == kind) &&
            (identical(other.subjectKind, subjectKind) ||
                other.subjectKind == subjectKind) &&
            (identical(other.subjectValue, subjectValue) ||
                other.subjectValue == subjectValue) &&
            (identical(other.targetKind, targetKind) ||
                other.targetKind == targetKind) &&
            (identical(other.targetValue, targetValue) ||
                other.targetValue == targetValue) &&
            (identical(other.severity, severity) ||
                other.severity == severity) &&
            (identical(other.reason, reason) || other.reason == reason) &&
            (identical(other.enabled, enabled) || other.enabled == enabled));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    kind,
    subjectKind,
    subjectValue,
    targetKind,
    targetValue,
    severity,
    reason,
    enabled,
  );

  /// Create a copy of WardrobeRuleWriteRequest
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$WardrobeRuleWriteRequestImplCopyWith<_$WardrobeRuleWriteRequestImpl>
  get copyWith =>
      __$$WardrobeRuleWriteRequestImplCopyWithImpl<
        _$WardrobeRuleWriteRequestImpl
      >(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$WardrobeRuleWriteRequestImplToJson(this);
  }
}

abstract class _WardrobeRuleWriteRequest implements WardrobeRuleWriteRequest {
  const factory _WardrobeRuleWriteRequest({
    required final String kind,
    required final String subjectKind,
    required final String subjectValue,
    required final String targetKind,
    required final String targetValue,
    required final String severity,
    required final String reason,
    final bool? enabled,
  }) = _$WardrobeRuleWriteRequestImpl;

  factory _WardrobeRuleWriteRequest.fromJson(Map<String, dynamic> json) =
      _$WardrobeRuleWriteRequestImpl.fromJson;

  @override
  String get kind;
  @override
  String get subjectKind;
  @override
  String get subjectValue;
  @override
  String get targetKind;
  @override
  String get targetValue;
  @override
  String get severity;
  @override
  String get reason;
  @override
  bool? get enabled;

  /// Create a copy of WardrobeRuleWriteRequest
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$WardrobeRuleWriteRequestImplCopyWith<_$WardrobeRuleWriteRequestImpl>
  get copyWith => throw _privateConstructorUsedError;
}

WardrobeRulesListResponse _$WardrobeRulesListResponseFromJson(
  Map<String, dynamic> json,
) {
  return _WardrobeRulesListResponse.fromJson(json);
}

/// @nodoc
mixin _$WardrobeRulesListResponse {
  List<WardrobeRule> get rules => throw _privateConstructorUsedError;

  /// Serializes this WardrobeRulesListResponse to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of WardrobeRulesListResponse
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $WardrobeRulesListResponseCopyWith<WardrobeRulesListResponse> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $WardrobeRulesListResponseCopyWith<$Res> {
  factory $WardrobeRulesListResponseCopyWith(
    WardrobeRulesListResponse value,
    $Res Function(WardrobeRulesListResponse) then,
  ) = _$WardrobeRulesListResponseCopyWithImpl<$Res, WardrobeRulesListResponse>;
  @useResult
  $Res call({List<WardrobeRule> rules});
}

/// @nodoc
class _$WardrobeRulesListResponseCopyWithImpl<
  $Res,
  $Val extends WardrobeRulesListResponse
>
    implements $WardrobeRulesListResponseCopyWith<$Res> {
  _$WardrobeRulesListResponseCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of WardrobeRulesListResponse
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? rules = null}) {
    return _then(
      _value.copyWith(
            rules: null == rules
                ? _value.rules
                : rules // ignore: cast_nullable_to_non_nullable
                      as List<WardrobeRule>,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$WardrobeRulesListResponseImplCopyWith<$Res>
    implements $WardrobeRulesListResponseCopyWith<$Res> {
  factory _$$WardrobeRulesListResponseImplCopyWith(
    _$WardrobeRulesListResponseImpl value,
    $Res Function(_$WardrobeRulesListResponseImpl) then,
  ) = __$$WardrobeRulesListResponseImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({List<WardrobeRule> rules});
}

/// @nodoc
class __$$WardrobeRulesListResponseImplCopyWithImpl<$Res>
    extends
        _$WardrobeRulesListResponseCopyWithImpl<
          $Res,
          _$WardrobeRulesListResponseImpl
        >
    implements _$$WardrobeRulesListResponseImplCopyWith<$Res> {
  __$$WardrobeRulesListResponseImplCopyWithImpl(
    _$WardrobeRulesListResponseImpl _value,
    $Res Function(_$WardrobeRulesListResponseImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of WardrobeRulesListResponse
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? rules = null}) {
    return _then(
      _$WardrobeRulesListResponseImpl(
        rules: null == rules
            ? _value._rules
            : rules // ignore: cast_nullable_to_non_nullable
                  as List<WardrobeRule>,
      ),
    );
  }
}

/// @nodoc

@JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
class _$WardrobeRulesListResponseImpl implements _WardrobeRulesListResponse {
  const _$WardrobeRulesListResponseImpl({
    final List<WardrobeRule> rules = const <WardrobeRule>[],
  }) : _rules = rules;

  factory _$WardrobeRulesListResponseImpl.fromJson(Map<String, dynamic> json) =>
      _$$WardrobeRulesListResponseImplFromJson(json);

  final List<WardrobeRule> _rules;
  @override
  @JsonKey()
  List<WardrobeRule> get rules {
    if (_rules is EqualUnmodifiableListView) return _rules;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_rules);
  }

  @override
  String toString() {
    return 'WardrobeRulesListResponse(rules: $rules)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$WardrobeRulesListResponseImpl &&
            const DeepCollectionEquality().equals(other._rules, _rules));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode =>
      Object.hash(runtimeType, const DeepCollectionEquality().hash(_rules));

  /// Create a copy of WardrobeRulesListResponse
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$WardrobeRulesListResponseImplCopyWith<_$WardrobeRulesListResponseImpl>
  get copyWith =>
      __$$WardrobeRulesListResponseImplCopyWithImpl<
        _$WardrobeRulesListResponseImpl
      >(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$WardrobeRulesListResponseImplToJson(this);
  }
}

abstract class _WardrobeRulesListResponse implements WardrobeRulesListResponse {
  const factory _WardrobeRulesListResponse({final List<WardrobeRule> rules}) =
      _$WardrobeRulesListResponseImpl;

  factory _WardrobeRulesListResponse.fromJson(Map<String, dynamic> json) =
      _$WardrobeRulesListResponseImpl.fromJson;

  @override
  List<WardrobeRule> get rules;

  /// Create a copy of WardrobeRulesListResponse
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$WardrobeRulesListResponseImplCopyWith<_$WardrobeRulesListResponseImpl>
  get copyWith => throw _privateConstructorUsedError;
}

WardrobeRuleDeleteResponse _$WardrobeRuleDeleteResponseFromJson(
  Map<String, dynamic> json,
) {
  return _WardrobeRuleDeleteResponse.fromJson(json);
}

/// @nodoc
mixin _$WardrobeRuleDeleteResponse {
  bool get deleted => throw _privateConstructorUsedError;
  String get id => throw _privateConstructorUsedError;

  /// Serializes this WardrobeRuleDeleteResponse to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of WardrobeRuleDeleteResponse
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $WardrobeRuleDeleteResponseCopyWith<WardrobeRuleDeleteResponse>
  get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $WardrobeRuleDeleteResponseCopyWith<$Res> {
  factory $WardrobeRuleDeleteResponseCopyWith(
    WardrobeRuleDeleteResponse value,
    $Res Function(WardrobeRuleDeleteResponse) then,
  ) =
      _$WardrobeRuleDeleteResponseCopyWithImpl<
        $Res,
        WardrobeRuleDeleteResponse
      >;
  @useResult
  $Res call({bool deleted, String id});
}

/// @nodoc
class _$WardrobeRuleDeleteResponseCopyWithImpl<
  $Res,
  $Val extends WardrobeRuleDeleteResponse
>
    implements $WardrobeRuleDeleteResponseCopyWith<$Res> {
  _$WardrobeRuleDeleteResponseCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of WardrobeRuleDeleteResponse
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? deleted = null, Object? id = null}) {
    return _then(
      _value.copyWith(
            deleted: null == deleted
                ? _value.deleted
                : deleted // ignore: cast_nullable_to_non_nullable
                      as bool,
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
abstract class _$$WardrobeRuleDeleteResponseImplCopyWith<$Res>
    implements $WardrobeRuleDeleteResponseCopyWith<$Res> {
  factory _$$WardrobeRuleDeleteResponseImplCopyWith(
    _$WardrobeRuleDeleteResponseImpl value,
    $Res Function(_$WardrobeRuleDeleteResponseImpl) then,
  ) = __$$WardrobeRuleDeleteResponseImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({bool deleted, String id});
}

/// @nodoc
class __$$WardrobeRuleDeleteResponseImplCopyWithImpl<$Res>
    extends
        _$WardrobeRuleDeleteResponseCopyWithImpl<
          $Res,
          _$WardrobeRuleDeleteResponseImpl
        >
    implements _$$WardrobeRuleDeleteResponseImplCopyWith<$Res> {
  __$$WardrobeRuleDeleteResponseImplCopyWithImpl(
    _$WardrobeRuleDeleteResponseImpl _value,
    $Res Function(_$WardrobeRuleDeleteResponseImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of WardrobeRuleDeleteResponse
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? deleted = null, Object? id = null}) {
    return _then(
      _$WardrobeRuleDeleteResponseImpl(
        deleted: null == deleted
            ? _value.deleted
            : deleted // ignore: cast_nullable_to_non_nullable
                  as bool,
        id: null == id
            ? _value.id
            : id // ignore: cast_nullable_to_non_nullable
                  as String,
      ),
    );
  }
}

/// @nodoc

@JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
class _$WardrobeRuleDeleteResponseImpl implements _WardrobeRuleDeleteResponse {
  const _$WardrobeRuleDeleteResponseImpl({
    required this.deleted,
    required this.id,
  });

  factory _$WardrobeRuleDeleteResponseImpl.fromJson(
    Map<String, dynamic> json,
  ) => _$$WardrobeRuleDeleteResponseImplFromJson(json);

  @override
  final bool deleted;
  @override
  final String id;

  @override
  String toString() {
    return 'WardrobeRuleDeleteResponse(deleted: $deleted, id: $id)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$WardrobeRuleDeleteResponseImpl &&
            (identical(other.deleted, deleted) || other.deleted == deleted) &&
            (identical(other.id, id) || other.id == id));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, deleted, id);

  /// Create a copy of WardrobeRuleDeleteResponse
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$WardrobeRuleDeleteResponseImplCopyWith<_$WardrobeRuleDeleteResponseImpl>
  get copyWith =>
      __$$WardrobeRuleDeleteResponseImplCopyWithImpl<
        _$WardrobeRuleDeleteResponseImpl
      >(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$WardrobeRuleDeleteResponseImplToJson(this);
  }
}

abstract class _WardrobeRuleDeleteResponse
    implements WardrobeRuleDeleteResponse {
  const factory _WardrobeRuleDeleteResponse({
    required final bool deleted,
    required final String id,
  }) = _$WardrobeRuleDeleteResponseImpl;

  factory _WardrobeRuleDeleteResponse.fromJson(Map<String, dynamic> json) =
      _$WardrobeRuleDeleteResponseImpl.fromJson;

  @override
  bool get deleted;
  @override
  String get id;

  /// Create a copy of WardrobeRuleDeleteResponse
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$WardrobeRuleDeleteResponseImplCopyWith<_$WardrobeRuleDeleteResponseImpl>
  get copyWith => throw _privateConstructorUsedError;
}

WardrobeSetsListResponse _$WardrobeSetsListResponseFromJson(
  Map<String, dynamic> json,
) {
  return _WardrobeSetsListResponse.fromJson(json);
}

/// @nodoc
mixin _$WardrobeSetsListResponse {
  List<Object?> get sets => throw _privateConstructorUsedError;
  String? get note => throw _privateConstructorUsedError;

  /// Serializes this WardrobeSetsListResponse to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of WardrobeSetsListResponse
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $WardrobeSetsListResponseCopyWith<WardrobeSetsListResponse> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $WardrobeSetsListResponseCopyWith<$Res> {
  factory $WardrobeSetsListResponseCopyWith(
    WardrobeSetsListResponse value,
    $Res Function(WardrobeSetsListResponse) then,
  ) = _$WardrobeSetsListResponseCopyWithImpl<$Res, WardrobeSetsListResponse>;
  @useResult
  $Res call({List<Object?> sets, String? note});
}

/// @nodoc
class _$WardrobeSetsListResponseCopyWithImpl<
  $Res,
  $Val extends WardrobeSetsListResponse
>
    implements $WardrobeSetsListResponseCopyWith<$Res> {
  _$WardrobeSetsListResponseCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of WardrobeSetsListResponse
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? sets = null, Object? note = freezed}) {
    return _then(
      _value.copyWith(
            sets: null == sets
                ? _value.sets
                : sets // ignore: cast_nullable_to_non_nullable
                      as List<Object?>,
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
abstract class _$$WardrobeSetsListResponseImplCopyWith<$Res>
    implements $WardrobeSetsListResponseCopyWith<$Res> {
  factory _$$WardrobeSetsListResponseImplCopyWith(
    _$WardrobeSetsListResponseImpl value,
    $Res Function(_$WardrobeSetsListResponseImpl) then,
  ) = __$$WardrobeSetsListResponseImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({List<Object?> sets, String? note});
}

/// @nodoc
class __$$WardrobeSetsListResponseImplCopyWithImpl<$Res>
    extends
        _$WardrobeSetsListResponseCopyWithImpl<
          $Res,
          _$WardrobeSetsListResponseImpl
        >
    implements _$$WardrobeSetsListResponseImplCopyWith<$Res> {
  __$$WardrobeSetsListResponseImplCopyWithImpl(
    _$WardrobeSetsListResponseImpl _value,
    $Res Function(_$WardrobeSetsListResponseImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of WardrobeSetsListResponse
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? sets = null, Object? note = freezed}) {
    return _then(
      _$WardrobeSetsListResponseImpl(
        sets: null == sets
            ? _value._sets
            : sets // ignore: cast_nullable_to_non_nullable
                  as List<Object?>,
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
class _$WardrobeSetsListResponseImpl implements _WardrobeSetsListResponse {
  const _$WardrobeSetsListResponseImpl({
    final List<Object?> sets = const <Object?>[],
    this.note,
  }) : _sets = sets;

  factory _$WardrobeSetsListResponseImpl.fromJson(Map<String, dynamic> json) =>
      _$$WardrobeSetsListResponseImplFromJson(json);

  final List<Object?> _sets;
  @override
  @JsonKey()
  List<Object?> get sets {
    if (_sets is EqualUnmodifiableListView) return _sets;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_sets);
  }

  @override
  final String? note;

  @override
  String toString() {
    return 'WardrobeSetsListResponse(sets: $sets, note: $note)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$WardrobeSetsListResponseImpl &&
            const DeepCollectionEquality().equals(other._sets, _sets) &&
            (identical(other.note, note) || other.note == note));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    const DeepCollectionEquality().hash(_sets),
    note,
  );

  /// Create a copy of WardrobeSetsListResponse
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$WardrobeSetsListResponseImplCopyWith<_$WardrobeSetsListResponseImpl>
  get copyWith =>
      __$$WardrobeSetsListResponseImplCopyWithImpl<
        _$WardrobeSetsListResponseImpl
      >(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$WardrobeSetsListResponseImplToJson(this);
  }
}

abstract class _WardrobeSetsListResponse implements WardrobeSetsListResponse {
  const factory _WardrobeSetsListResponse({
    final List<Object?> sets,
    final String? note,
  }) = _$WardrobeSetsListResponseImpl;

  factory _WardrobeSetsListResponse.fromJson(Map<String, dynamic> json) =
      _$WardrobeSetsListResponseImpl.fromJson;

  @override
  List<Object?> get sets;
  @override
  String? get note;

  /// Create a copy of WardrobeSetsListResponse
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$WardrobeSetsListResponseImplCopyWith<_$WardrobeSetsListResponseImpl>
  get copyWith => throw _privateConstructorUsedError;
}

WardrobeSetMoveResponse _$WardrobeSetMoveResponseFromJson(
  Map<String, dynamic> json,
) {
  return _WardrobeSetMoveResponse.fromJson(json);
}

/// @nodoc
mixin _$WardrobeSetMoveResponse {
  bool get accepted => throw _privateConstructorUsedError;
  String get parentId => throw _privateConstructorUsedError;
  String? get pendingHost => throw _privateConstructorUsedError;

  /// Serializes this WardrobeSetMoveResponse to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of WardrobeSetMoveResponse
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $WardrobeSetMoveResponseCopyWith<WardrobeSetMoveResponse> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $WardrobeSetMoveResponseCopyWith<$Res> {
  factory $WardrobeSetMoveResponseCopyWith(
    WardrobeSetMoveResponse value,
    $Res Function(WardrobeSetMoveResponse) then,
  ) = _$WardrobeSetMoveResponseCopyWithImpl<$Res, WardrobeSetMoveResponse>;
  @useResult
  $Res call({bool accepted, String parentId, String? pendingHost});
}

/// @nodoc
class _$WardrobeSetMoveResponseCopyWithImpl<
  $Res,
  $Val extends WardrobeSetMoveResponse
>
    implements $WardrobeSetMoveResponseCopyWith<$Res> {
  _$WardrobeSetMoveResponseCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of WardrobeSetMoveResponse
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? accepted = null,
    Object? parentId = null,
    Object? pendingHost = freezed,
  }) {
    return _then(
      _value.copyWith(
            accepted: null == accepted
                ? _value.accepted
                : accepted // ignore: cast_nullable_to_non_nullable
                      as bool,
            parentId: null == parentId
                ? _value.parentId
                : parentId // ignore: cast_nullable_to_non_nullable
                      as String,
            pendingHost: freezed == pendingHost
                ? _value.pendingHost
                : pendingHost // ignore: cast_nullable_to_non_nullable
                      as String?,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$WardrobeSetMoveResponseImplCopyWith<$Res>
    implements $WardrobeSetMoveResponseCopyWith<$Res> {
  factory _$$WardrobeSetMoveResponseImplCopyWith(
    _$WardrobeSetMoveResponseImpl value,
    $Res Function(_$WardrobeSetMoveResponseImpl) then,
  ) = __$$WardrobeSetMoveResponseImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({bool accepted, String parentId, String? pendingHost});
}

/// @nodoc
class __$$WardrobeSetMoveResponseImplCopyWithImpl<$Res>
    extends
        _$WardrobeSetMoveResponseCopyWithImpl<
          $Res,
          _$WardrobeSetMoveResponseImpl
        >
    implements _$$WardrobeSetMoveResponseImplCopyWith<$Res> {
  __$$WardrobeSetMoveResponseImplCopyWithImpl(
    _$WardrobeSetMoveResponseImpl _value,
    $Res Function(_$WardrobeSetMoveResponseImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of WardrobeSetMoveResponse
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? accepted = null,
    Object? parentId = null,
    Object? pendingHost = freezed,
  }) {
    return _then(
      _$WardrobeSetMoveResponseImpl(
        accepted: null == accepted
            ? _value.accepted
            : accepted // ignore: cast_nullable_to_non_nullable
                  as bool,
        parentId: null == parentId
            ? _value.parentId
            : parentId // ignore: cast_nullable_to_non_nullable
                  as String,
        pendingHost: freezed == pendingHost
            ? _value.pendingHost
            : pendingHost // ignore: cast_nullable_to_non_nullable
                  as String?,
      ),
    );
  }
}

/// @nodoc

@JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
class _$WardrobeSetMoveResponseImpl implements _WardrobeSetMoveResponse {
  const _$WardrobeSetMoveResponseImpl({
    required this.accepted,
    required this.parentId,
    this.pendingHost,
  });

  factory _$WardrobeSetMoveResponseImpl.fromJson(Map<String, dynamic> json) =>
      _$$WardrobeSetMoveResponseImplFromJson(json);

  @override
  final bool accepted;
  @override
  final String parentId;
  @override
  final String? pendingHost;

  @override
  String toString() {
    return 'WardrobeSetMoveResponse(accepted: $accepted, parentId: $parentId, pendingHost: $pendingHost)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$WardrobeSetMoveResponseImpl &&
            (identical(other.accepted, accepted) ||
                other.accepted == accepted) &&
            (identical(other.parentId, parentId) ||
                other.parentId == parentId) &&
            (identical(other.pendingHost, pendingHost) ||
                other.pendingHost == pendingHost));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, accepted, parentId, pendingHost);

  /// Create a copy of WardrobeSetMoveResponse
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$WardrobeSetMoveResponseImplCopyWith<_$WardrobeSetMoveResponseImpl>
  get copyWith =>
      __$$WardrobeSetMoveResponseImplCopyWithImpl<
        _$WardrobeSetMoveResponseImpl
      >(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$WardrobeSetMoveResponseImplToJson(this);
  }
}

abstract class _WardrobeSetMoveResponse implements WardrobeSetMoveResponse {
  const factory _WardrobeSetMoveResponse({
    required final bool accepted,
    required final String parentId,
    final String? pendingHost,
  }) = _$WardrobeSetMoveResponseImpl;

  factory _WardrobeSetMoveResponse.fromJson(Map<String, dynamic> json) =
      _$WardrobeSetMoveResponseImpl.fromJson;

  @override
  bool get accepted;
  @override
  String get parentId;
  @override
  String? get pendingHost;

  /// Create a copy of WardrobeSetMoveResponse
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$WardrobeSetMoveResponseImplCopyWith<_$WardrobeSetMoveResponseImpl>
  get copyWith => throw _privateConstructorUsedError;
}

WardrobeSetWearResponse _$WardrobeSetWearResponseFromJson(
  Map<String, dynamic> json,
) {
  return _WardrobeSetWearResponse.fromJson(json);
}

/// @nodoc
mixin _$WardrobeSetWearResponse {
  bool get accepted => throw _privateConstructorUsedError;
  String get parentId => throw _privateConstructorUsedError;
  String? get pendingHost => throw _privateConstructorUsedError;

  /// Serializes this WardrobeSetWearResponse to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of WardrobeSetWearResponse
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $WardrobeSetWearResponseCopyWith<WardrobeSetWearResponse> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $WardrobeSetWearResponseCopyWith<$Res> {
  factory $WardrobeSetWearResponseCopyWith(
    WardrobeSetWearResponse value,
    $Res Function(WardrobeSetWearResponse) then,
  ) = _$WardrobeSetWearResponseCopyWithImpl<$Res, WardrobeSetWearResponse>;
  @useResult
  $Res call({bool accepted, String parentId, String? pendingHost});
}

/// @nodoc
class _$WardrobeSetWearResponseCopyWithImpl<
  $Res,
  $Val extends WardrobeSetWearResponse
>
    implements $WardrobeSetWearResponseCopyWith<$Res> {
  _$WardrobeSetWearResponseCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of WardrobeSetWearResponse
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? accepted = null,
    Object? parentId = null,
    Object? pendingHost = freezed,
  }) {
    return _then(
      _value.copyWith(
            accepted: null == accepted
                ? _value.accepted
                : accepted // ignore: cast_nullable_to_non_nullable
                      as bool,
            parentId: null == parentId
                ? _value.parentId
                : parentId // ignore: cast_nullable_to_non_nullable
                      as String,
            pendingHost: freezed == pendingHost
                ? _value.pendingHost
                : pendingHost // ignore: cast_nullable_to_non_nullable
                      as String?,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$WardrobeSetWearResponseImplCopyWith<$Res>
    implements $WardrobeSetWearResponseCopyWith<$Res> {
  factory _$$WardrobeSetWearResponseImplCopyWith(
    _$WardrobeSetWearResponseImpl value,
    $Res Function(_$WardrobeSetWearResponseImpl) then,
  ) = __$$WardrobeSetWearResponseImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({bool accepted, String parentId, String? pendingHost});
}

/// @nodoc
class __$$WardrobeSetWearResponseImplCopyWithImpl<$Res>
    extends
        _$WardrobeSetWearResponseCopyWithImpl<
          $Res,
          _$WardrobeSetWearResponseImpl
        >
    implements _$$WardrobeSetWearResponseImplCopyWith<$Res> {
  __$$WardrobeSetWearResponseImplCopyWithImpl(
    _$WardrobeSetWearResponseImpl _value,
    $Res Function(_$WardrobeSetWearResponseImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of WardrobeSetWearResponse
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? accepted = null,
    Object? parentId = null,
    Object? pendingHost = freezed,
  }) {
    return _then(
      _$WardrobeSetWearResponseImpl(
        accepted: null == accepted
            ? _value.accepted
            : accepted // ignore: cast_nullable_to_non_nullable
                  as bool,
        parentId: null == parentId
            ? _value.parentId
            : parentId // ignore: cast_nullable_to_non_nullable
                  as String,
        pendingHost: freezed == pendingHost
            ? _value.pendingHost
            : pendingHost // ignore: cast_nullable_to_non_nullable
                  as String?,
      ),
    );
  }
}

/// @nodoc

@JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
class _$WardrobeSetWearResponseImpl implements _WardrobeSetWearResponse {
  const _$WardrobeSetWearResponseImpl({
    required this.accepted,
    required this.parentId,
    this.pendingHost,
  });

  factory _$WardrobeSetWearResponseImpl.fromJson(Map<String, dynamic> json) =>
      _$$WardrobeSetWearResponseImplFromJson(json);

  @override
  final bool accepted;
  @override
  final String parentId;
  @override
  final String? pendingHost;

  @override
  String toString() {
    return 'WardrobeSetWearResponse(accepted: $accepted, parentId: $parentId, pendingHost: $pendingHost)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$WardrobeSetWearResponseImpl &&
            (identical(other.accepted, accepted) ||
                other.accepted == accepted) &&
            (identical(other.parentId, parentId) ||
                other.parentId == parentId) &&
            (identical(other.pendingHost, pendingHost) ||
                other.pendingHost == pendingHost));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, accepted, parentId, pendingHost);

  /// Create a copy of WardrobeSetWearResponse
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$WardrobeSetWearResponseImplCopyWith<_$WardrobeSetWearResponseImpl>
  get copyWith =>
      __$$WardrobeSetWearResponseImplCopyWithImpl<
        _$WardrobeSetWearResponseImpl
      >(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$WardrobeSetWearResponseImplToJson(this);
  }
}

abstract class _WardrobeSetWearResponse implements WardrobeSetWearResponse {
  const factory _WardrobeSetWearResponse({
    required final bool accepted,
    required final String parentId,
    final String? pendingHost,
  }) = _$WardrobeSetWearResponseImpl;

  factory _WardrobeSetWearResponse.fromJson(Map<String, dynamic> json) =
      _$WardrobeSetWearResponseImpl.fromJson;

  @override
  bool get accepted;
  @override
  String get parentId;
  @override
  String? get pendingHost;

  /// Create a copy of WardrobeSetWearResponse
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$WardrobeSetWearResponseImplCopyWith<_$WardrobeSetWearResponseImpl>
  get copyWith => throw _privateConstructorUsedError;
}

WardrobePlanEntry _$WardrobePlanEntryFromJson(Map<String, dynamic> json) {
  return _WardrobePlanEntry.fromJson(json);
}

/// @nodoc
mixin _$WardrobePlanEntry {
  String get id => throw _privateConstructorUsedError;
  String? get lookId => throw _privateConstructorUsedError;
  String? get lookName => throw _privateConstructorUsedError;
  String? get note => throw _privateConstructorUsedError;
  @JsonKey(fromJson: _dateTimeFromJson, toJson: _dateTimeToJson)
  DateTime get createdAt => throw _privateConstructorUsedError;

  /// Serializes this WardrobePlanEntry to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of WardrobePlanEntry
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $WardrobePlanEntryCopyWith<WardrobePlanEntry> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $WardrobePlanEntryCopyWith<$Res> {
  factory $WardrobePlanEntryCopyWith(
    WardrobePlanEntry value,
    $Res Function(WardrobePlanEntry) then,
  ) = _$WardrobePlanEntryCopyWithImpl<$Res, WardrobePlanEntry>;
  @useResult
  $Res call({
    String id,
    String? lookId,
    String? lookName,
    String? note,
    @JsonKey(fromJson: _dateTimeFromJson, toJson: _dateTimeToJson)
    DateTime createdAt,
  });
}

/// @nodoc
class _$WardrobePlanEntryCopyWithImpl<$Res, $Val extends WardrobePlanEntry>
    implements $WardrobePlanEntryCopyWith<$Res> {
  _$WardrobePlanEntryCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of WardrobePlanEntry
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? lookId = freezed,
    Object? lookName = freezed,
    Object? note = freezed,
    Object? createdAt = null,
  }) {
    return _then(
      _value.copyWith(
            id: null == id
                ? _value.id
                : id // ignore: cast_nullable_to_non_nullable
                      as String,
            lookId: freezed == lookId
                ? _value.lookId
                : lookId // ignore: cast_nullable_to_non_nullable
                      as String?,
            lookName: freezed == lookName
                ? _value.lookName
                : lookName // ignore: cast_nullable_to_non_nullable
                      as String?,
            note: freezed == note
                ? _value.note
                : note // ignore: cast_nullable_to_non_nullable
                      as String?,
            createdAt: null == createdAt
                ? _value.createdAt
                : createdAt // ignore: cast_nullable_to_non_nullable
                      as DateTime,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$WardrobePlanEntryImplCopyWith<$Res>
    implements $WardrobePlanEntryCopyWith<$Res> {
  factory _$$WardrobePlanEntryImplCopyWith(
    _$WardrobePlanEntryImpl value,
    $Res Function(_$WardrobePlanEntryImpl) then,
  ) = __$$WardrobePlanEntryImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    String id,
    String? lookId,
    String? lookName,
    String? note,
    @JsonKey(fromJson: _dateTimeFromJson, toJson: _dateTimeToJson)
    DateTime createdAt,
  });
}

/// @nodoc
class __$$WardrobePlanEntryImplCopyWithImpl<$Res>
    extends _$WardrobePlanEntryCopyWithImpl<$Res, _$WardrobePlanEntryImpl>
    implements _$$WardrobePlanEntryImplCopyWith<$Res> {
  __$$WardrobePlanEntryImplCopyWithImpl(
    _$WardrobePlanEntryImpl _value,
    $Res Function(_$WardrobePlanEntryImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of WardrobePlanEntry
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? lookId = freezed,
    Object? lookName = freezed,
    Object? note = freezed,
    Object? createdAt = null,
  }) {
    return _then(
      _$WardrobePlanEntryImpl(
        id: null == id
            ? _value.id
            : id // ignore: cast_nullable_to_non_nullable
                  as String,
        lookId: freezed == lookId
            ? _value.lookId
            : lookId // ignore: cast_nullable_to_non_nullable
                  as String?,
        lookName: freezed == lookName
            ? _value.lookName
            : lookName // ignore: cast_nullable_to_non_nullable
                  as String?,
        note: freezed == note
            ? _value.note
            : note // ignore: cast_nullable_to_non_nullable
                  as String?,
        createdAt: null == createdAt
            ? _value.createdAt
            : createdAt // ignore: cast_nullable_to_non_nullable
                  as DateTime,
      ),
    );
  }
}

/// @nodoc

@JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
class _$WardrobePlanEntryImpl implements _WardrobePlanEntry {
  const _$WardrobePlanEntryImpl({
    required this.id,
    this.lookId,
    this.lookName,
    this.note,
    @JsonKey(fromJson: _dateTimeFromJson, toJson: _dateTimeToJson)
    required this.createdAt,
  });

  factory _$WardrobePlanEntryImpl.fromJson(Map<String, dynamic> json) =>
      _$$WardrobePlanEntryImplFromJson(json);

  @override
  final String id;
  @override
  final String? lookId;
  @override
  final String? lookName;
  @override
  final String? note;
  @override
  @JsonKey(fromJson: _dateTimeFromJson, toJson: _dateTimeToJson)
  final DateTime createdAt;

  @override
  String toString() {
    return 'WardrobePlanEntry(id: $id, lookId: $lookId, lookName: $lookName, note: $note, createdAt: $createdAt)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$WardrobePlanEntryImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.lookId, lookId) || other.lookId == lookId) &&
            (identical(other.lookName, lookName) ||
                other.lookName == lookName) &&
            (identical(other.note, note) || other.note == note) &&
            (identical(other.createdAt, createdAt) ||
                other.createdAt == createdAt));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode =>
      Object.hash(runtimeType, id, lookId, lookName, note, createdAt);

  /// Create a copy of WardrobePlanEntry
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$WardrobePlanEntryImplCopyWith<_$WardrobePlanEntryImpl> get copyWith =>
      __$$WardrobePlanEntryImplCopyWithImpl<_$WardrobePlanEntryImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$WardrobePlanEntryImplToJson(this);
  }
}

abstract class _WardrobePlanEntry implements WardrobePlanEntry {
  const factory _WardrobePlanEntry({
    required final String id,
    final String? lookId,
    final String? lookName,
    final String? note,
    @JsonKey(fromJson: _dateTimeFromJson, toJson: _dateTimeToJson)
    required final DateTime createdAt,
  }) = _$WardrobePlanEntryImpl;

  factory _WardrobePlanEntry.fromJson(Map<String, dynamic> json) =
      _$WardrobePlanEntryImpl.fromJson;

  @override
  String get id;
  @override
  String? get lookId;
  @override
  String? get lookName;
  @override
  String? get note;
  @override
  @JsonKey(fromJson: _dateTimeFromJson, toJson: _dateTimeToJson)
  DateTime get createdAt;

  /// Create a copy of WardrobePlanEntry
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$WardrobePlanEntryImplCopyWith<_$WardrobePlanEntryImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

WardrobeCalendarActual _$WardrobeCalendarActualFromJson(
  Map<String, dynamic> json,
) {
  return _WardrobeCalendarActual.fromJson(json);
}

/// @nodoc
mixin _$WardrobeCalendarActual {
  String get eventId => throw _privateConstructorUsedError;
  String get profileId => throw _privateConstructorUsedError;
  String get itemId => throw _privateConstructorUsedError;
  String? get itemName => throw _privateConstructorUsedError;
  String? get itemType => throw _privateConstructorUsedError;
  String get kind => throw _privateConstructorUsedError;

  /// Serializes this WardrobeCalendarActual to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of WardrobeCalendarActual
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $WardrobeCalendarActualCopyWith<WardrobeCalendarActual> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $WardrobeCalendarActualCopyWith<$Res> {
  factory $WardrobeCalendarActualCopyWith(
    WardrobeCalendarActual value,
    $Res Function(WardrobeCalendarActual) then,
  ) = _$WardrobeCalendarActualCopyWithImpl<$Res, WardrobeCalendarActual>;
  @useResult
  $Res call({
    String eventId,
    String profileId,
    String itemId,
    String? itemName,
    String? itemType,
    String kind,
  });
}

/// @nodoc
class _$WardrobeCalendarActualCopyWithImpl<
  $Res,
  $Val extends WardrobeCalendarActual
>
    implements $WardrobeCalendarActualCopyWith<$Res> {
  _$WardrobeCalendarActualCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of WardrobeCalendarActual
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? eventId = null,
    Object? profileId = null,
    Object? itemId = null,
    Object? itemName = freezed,
    Object? itemType = freezed,
    Object? kind = null,
  }) {
    return _then(
      _value.copyWith(
            eventId: null == eventId
                ? _value.eventId
                : eventId // ignore: cast_nullable_to_non_nullable
                      as String,
            profileId: null == profileId
                ? _value.profileId
                : profileId // ignore: cast_nullable_to_non_nullable
                      as String,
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
            kind: null == kind
                ? _value.kind
                : kind // ignore: cast_nullable_to_non_nullable
                      as String,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$WardrobeCalendarActualImplCopyWith<$Res>
    implements $WardrobeCalendarActualCopyWith<$Res> {
  factory _$$WardrobeCalendarActualImplCopyWith(
    _$WardrobeCalendarActualImpl value,
    $Res Function(_$WardrobeCalendarActualImpl) then,
  ) = __$$WardrobeCalendarActualImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    String eventId,
    String profileId,
    String itemId,
    String? itemName,
    String? itemType,
    String kind,
  });
}

/// @nodoc
class __$$WardrobeCalendarActualImplCopyWithImpl<$Res>
    extends
        _$WardrobeCalendarActualCopyWithImpl<$Res, _$WardrobeCalendarActualImpl>
    implements _$$WardrobeCalendarActualImplCopyWith<$Res> {
  __$$WardrobeCalendarActualImplCopyWithImpl(
    _$WardrobeCalendarActualImpl _value,
    $Res Function(_$WardrobeCalendarActualImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of WardrobeCalendarActual
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? eventId = null,
    Object? profileId = null,
    Object? itemId = null,
    Object? itemName = freezed,
    Object? itemType = freezed,
    Object? kind = null,
  }) {
    return _then(
      _$WardrobeCalendarActualImpl(
        eventId: null == eventId
            ? _value.eventId
            : eventId // ignore: cast_nullable_to_non_nullable
                  as String,
        profileId: null == profileId
            ? _value.profileId
            : profileId // ignore: cast_nullable_to_non_nullable
                  as String,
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
        kind: null == kind
            ? _value.kind
            : kind // ignore: cast_nullable_to_non_nullable
                  as String,
      ),
    );
  }
}

/// @nodoc

@JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
class _$WardrobeCalendarActualImpl implements _WardrobeCalendarActual {
  const _$WardrobeCalendarActualImpl({
    required this.eventId,
    required this.profileId,
    required this.itemId,
    this.itemName,
    this.itemType,
    required this.kind,
  });

  factory _$WardrobeCalendarActualImpl.fromJson(Map<String, dynamic> json) =>
      _$$WardrobeCalendarActualImplFromJson(json);

  @override
  final String eventId;
  @override
  final String profileId;
  @override
  final String itemId;
  @override
  final String? itemName;
  @override
  final String? itemType;
  @override
  final String kind;

  @override
  String toString() {
    return 'WardrobeCalendarActual(eventId: $eventId, profileId: $profileId, itemId: $itemId, itemName: $itemName, itemType: $itemType, kind: $kind)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$WardrobeCalendarActualImpl &&
            (identical(other.eventId, eventId) || other.eventId == eventId) &&
            (identical(other.profileId, profileId) ||
                other.profileId == profileId) &&
            (identical(other.itemId, itemId) || other.itemId == itemId) &&
            (identical(other.itemName, itemName) ||
                other.itemName == itemName) &&
            (identical(other.itemType, itemType) ||
                other.itemType == itemType) &&
            (identical(other.kind, kind) || other.kind == kind));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    eventId,
    profileId,
    itemId,
    itemName,
    itemType,
    kind,
  );

  /// Create a copy of WardrobeCalendarActual
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$WardrobeCalendarActualImplCopyWith<_$WardrobeCalendarActualImpl>
  get copyWith =>
      __$$WardrobeCalendarActualImplCopyWithImpl<_$WardrobeCalendarActualImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$WardrobeCalendarActualImplToJson(this);
  }
}

abstract class _WardrobeCalendarActual implements WardrobeCalendarActual {
  const factory _WardrobeCalendarActual({
    required final String eventId,
    required final String profileId,
    required final String itemId,
    final String? itemName,
    final String? itemType,
    required final String kind,
  }) = _$WardrobeCalendarActualImpl;

  factory _WardrobeCalendarActual.fromJson(Map<String, dynamic> json) =
      _$WardrobeCalendarActualImpl.fromJson;

  @override
  String get eventId;
  @override
  String get profileId;
  @override
  String get itemId;
  @override
  String? get itemName;
  @override
  String? get itemType;
  @override
  String get kind;

  /// Create a copy of WardrobeCalendarActual
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$WardrobeCalendarActualImplCopyWith<_$WardrobeCalendarActualImpl>
  get copyWith => throw _privateConstructorUsedError;
}

WardrobeCalendarPlanState _$WardrobeCalendarPlanStateFromJson(
  Map<String, dynamic> json,
) {
  return _WardrobeCalendarPlanState.fromJson(json);
}

/// @nodoc
mixin _$WardrobeCalendarPlanState {
  String get planId => throw _privateConstructorUsedError;
  String get state => throw _privateConstructorUsedError;

  /// Serializes this WardrobeCalendarPlanState to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of WardrobeCalendarPlanState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $WardrobeCalendarPlanStateCopyWith<WardrobeCalendarPlanState> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $WardrobeCalendarPlanStateCopyWith<$Res> {
  factory $WardrobeCalendarPlanStateCopyWith(
    WardrobeCalendarPlanState value,
    $Res Function(WardrobeCalendarPlanState) then,
  ) = _$WardrobeCalendarPlanStateCopyWithImpl<$Res, WardrobeCalendarPlanState>;
  @useResult
  $Res call({String planId, String state});
}

/// @nodoc
class _$WardrobeCalendarPlanStateCopyWithImpl<
  $Res,
  $Val extends WardrobeCalendarPlanState
>
    implements $WardrobeCalendarPlanStateCopyWith<$Res> {
  _$WardrobeCalendarPlanStateCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of WardrobeCalendarPlanState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? planId = null, Object? state = null}) {
    return _then(
      _value.copyWith(
            planId: null == planId
                ? _value.planId
                : planId // ignore: cast_nullable_to_non_nullable
                      as String,
            state: null == state
                ? _value.state
                : state // ignore: cast_nullable_to_non_nullable
                      as String,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$WardrobeCalendarPlanStateImplCopyWith<$Res>
    implements $WardrobeCalendarPlanStateCopyWith<$Res> {
  factory _$$WardrobeCalendarPlanStateImplCopyWith(
    _$WardrobeCalendarPlanStateImpl value,
    $Res Function(_$WardrobeCalendarPlanStateImpl) then,
  ) = __$$WardrobeCalendarPlanStateImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({String planId, String state});
}

/// @nodoc
class __$$WardrobeCalendarPlanStateImplCopyWithImpl<$Res>
    extends
        _$WardrobeCalendarPlanStateCopyWithImpl<
          $Res,
          _$WardrobeCalendarPlanStateImpl
        >
    implements _$$WardrobeCalendarPlanStateImplCopyWith<$Res> {
  __$$WardrobeCalendarPlanStateImplCopyWithImpl(
    _$WardrobeCalendarPlanStateImpl _value,
    $Res Function(_$WardrobeCalendarPlanStateImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of WardrobeCalendarPlanState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? planId = null, Object? state = null}) {
    return _then(
      _$WardrobeCalendarPlanStateImpl(
        planId: null == planId
            ? _value.planId
            : planId // ignore: cast_nullable_to_non_nullable
                  as String,
        state: null == state
            ? _value.state
            : state // ignore: cast_nullable_to_non_nullable
                  as String,
      ),
    );
  }
}

/// @nodoc

@JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
class _$WardrobeCalendarPlanStateImpl implements _WardrobeCalendarPlanState {
  const _$WardrobeCalendarPlanStateImpl({
    required this.planId,
    this.state = '',
  });

  factory _$WardrobeCalendarPlanStateImpl.fromJson(Map<String, dynamic> json) =>
      _$$WardrobeCalendarPlanStateImplFromJson(json);

  @override
  final String planId;
  @override
  @JsonKey()
  final String state;

  @override
  String toString() {
    return 'WardrobeCalendarPlanState(planId: $planId, state: $state)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$WardrobeCalendarPlanStateImpl &&
            (identical(other.planId, planId) || other.planId == planId) &&
            (identical(other.state, state) || other.state == state));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, planId, state);

  /// Create a copy of WardrobeCalendarPlanState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$WardrobeCalendarPlanStateImplCopyWith<_$WardrobeCalendarPlanStateImpl>
  get copyWith =>
      __$$WardrobeCalendarPlanStateImplCopyWithImpl<
        _$WardrobeCalendarPlanStateImpl
      >(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$WardrobeCalendarPlanStateImplToJson(this);
  }
}

abstract class _WardrobeCalendarPlanState implements WardrobeCalendarPlanState {
  const factory _WardrobeCalendarPlanState({
    required final String planId,
    final String state,
  }) = _$WardrobeCalendarPlanStateImpl;

  factory _WardrobeCalendarPlanState.fromJson(Map<String, dynamic> json) =
      _$WardrobeCalendarPlanStateImpl.fromJson;

  @override
  String get planId;
  @override
  String get state;

  /// Create a copy of WardrobeCalendarPlanState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$WardrobeCalendarPlanStateImplCopyWith<_$WardrobeCalendarPlanStateImpl>
  get copyWith => throw _privateConstructorUsedError;
}

WardrobeCalendarDay _$WardrobeCalendarDayFromJson(Map<String, dynamic> json) {
  return _WardrobeCalendarDay.fromJson(json);
}

/// @nodoc
mixin _$WardrobeCalendarDay {
  @JsonKey(fromJson: _dateOnlyFromJson, toJson: _requiredDateOnlyToJson)
  DateTime get date => throw _privateConstructorUsedError;
  List<WardrobePlanEntry> get plans => throw _privateConstructorUsedError;
  List<WardrobeCalendarActual> get actuals =>
      throw _privateConstructorUsedError;
  List<WardrobeCalendarPlanState> get planStates =>
      throw _privateConstructorUsedError;

  /// Serializes this WardrobeCalendarDay to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of WardrobeCalendarDay
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $WardrobeCalendarDayCopyWith<WardrobeCalendarDay> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $WardrobeCalendarDayCopyWith<$Res> {
  factory $WardrobeCalendarDayCopyWith(
    WardrobeCalendarDay value,
    $Res Function(WardrobeCalendarDay) then,
  ) = _$WardrobeCalendarDayCopyWithImpl<$Res, WardrobeCalendarDay>;
  @useResult
  $Res call({
    @JsonKey(fromJson: _dateOnlyFromJson, toJson: _requiredDateOnlyToJson)
    DateTime date,
    List<WardrobePlanEntry> plans,
    List<WardrobeCalendarActual> actuals,
    List<WardrobeCalendarPlanState> planStates,
  });
}

/// @nodoc
class _$WardrobeCalendarDayCopyWithImpl<$Res, $Val extends WardrobeCalendarDay>
    implements $WardrobeCalendarDayCopyWith<$Res> {
  _$WardrobeCalendarDayCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of WardrobeCalendarDay
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? date = null,
    Object? plans = null,
    Object? actuals = null,
    Object? planStates = null,
  }) {
    return _then(
      _value.copyWith(
            date: null == date
                ? _value.date
                : date // ignore: cast_nullable_to_non_nullable
                      as DateTime,
            plans: null == plans
                ? _value.plans
                : plans // ignore: cast_nullable_to_non_nullable
                      as List<WardrobePlanEntry>,
            actuals: null == actuals
                ? _value.actuals
                : actuals // ignore: cast_nullable_to_non_nullable
                      as List<WardrobeCalendarActual>,
            planStates: null == planStates
                ? _value.planStates
                : planStates // ignore: cast_nullable_to_non_nullable
                      as List<WardrobeCalendarPlanState>,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$WardrobeCalendarDayImplCopyWith<$Res>
    implements $WardrobeCalendarDayCopyWith<$Res> {
  factory _$$WardrobeCalendarDayImplCopyWith(
    _$WardrobeCalendarDayImpl value,
    $Res Function(_$WardrobeCalendarDayImpl) then,
  ) = __$$WardrobeCalendarDayImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    @JsonKey(fromJson: _dateOnlyFromJson, toJson: _requiredDateOnlyToJson)
    DateTime date,
    List<WardrobePlanEntry> plans,
    List<WardrobeCalendarActual> actuals,
    List<WardrobeCalendarPlanState> planStates,
  });
}

/// @nodoc
class __$$WardrobeCalendarDayImplCopyWithImpl<$Res>
    extends _$WardrobeCalendarDayCopyWithImpl<$Res, _$WardrobeCalendarDayImpl>
    implements _$$WardrobeCalendarDayImplCopyWith<$Res> {
  __$$WardrobeCalendarDayImplCopyWithImpl(
    _$WardrobeCalendarDayImpl _value,
    $Res Function(_$WardrobeCalendarDayImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of WardrobeCalendarDay
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? date = null,
    Object? plans = null,
    Object? actuals = null,
    Object? planStates = null,
  }) {
    return _then(
      _$WardrobeCalendarDayImpl(
        date: null == date
            ? _value.date
            : date // ignore: cast_nullable_to_non_nullable
                  as DateTime,
        plans: null == plans
            ? _value._plans
            : plans // ignore: cast_nullable_to_non_nullable
                  as List<WardrobePlanEntry>,
        actuals: null == actuals
            ? _value._actuals
            : actuals // ignore: cast_nullable_to_non_nullable
                  as List<WardrobeCalendarActual>,
        planStates: null == planStates
            ? _value._planStates
            : planStates // ignore: cast_nullable_to_non_nullable
                  as List<WardrobeCalendarPlanState>,
      ),
    );
  }
}

/// @nodoc

@JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
class _$WardrobeCalendarDayImpl implements _WardrobeCalendarDay {
  const _$WardrobeCalendarDayImpl({
    @JsonKey(fromJson: _dateOnlyFromJson, toJson: _requiredDateOnlyToJson)
    required this.date,
    final List<WardrobePlanEntry> plans = const <WardrobePlanEntry>[],
    final List<WardrobeCalendarActual> actuals =
        const <WardrobeCalendarActual>[],
    final List<WardrobeCalendarPlanState> planStates =
        const <WardrobeCalendarPlanState>[],
  }) : _plans = plans,
       _actuals = actuals,
       _planStates = planStates;

  factory _$WardrobeCalendarDayImpl.fromJson(Map<String, dynamic> json) =>
      _$$WardrobeCalendarDayImplFromJson(json);

  @override
  @JsonKey(fromJson: _dateOnlyFromJson, toJson: _requiredDateOnlyToJson)
  final DateTime date;
  final List<WardrobePlanEntry> _plans;
  @override
  @JsonKey()
  List<WardrobePlanEntry> get plans {
    if (_plans is EqualUnmodifiableListView) return _plans;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_plans);
  }

  final List<WardrobeCalendarActual> _actuals;
  @override
  @JsonKey()
  List<WardrobeCalendarActual> get actuals {
    if (_actuals is EqualUnmodifiableListView) return _actuals;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_actuals);
  }

  final List<WardrobeCalendarPlanState> _planStates;
  @override
  @JsonKey()
  List<WardrobeCalendarPlanState> get planStates {
    if (_planStates is EqualUnmodifiableListView) return _planStates;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_planStates);
  }

  @override
  String toString() {
    return 'WardrobeCalendarDay(date: $date, plans: $plans, actuals: $actuals, planStates: $planStates)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$WardrobeCalendarDayImpl &&
            (identical(other.date, date) || other.date == date) &&
            const DeepCollectionEquality().equals(other._plans, _plans) &&
            const DeepCollectionEquality().equals(other._actuals, _actuals) &&
            const DeepCollectionEquality().equals(
              other._planStates,
              _planStates,
            ));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    date,
    const DeepCollectionEquality().hash(_plans),
    const DeepCollectionEquality().hash(_actuals),
    const DeepCollectionEquality().hash(_planStates),
  );

  /// Create a copy of WardrobeCalendarDay
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$WardrobeCalendarDayImplCopyWith<_$WardrobeCalendarDayImpl> get copyWith =>
      __$$WardrobeCalendarDayImplCopyWithImpl<_$WardrobeCalendarDayImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$WardrobeCalendarDayImplToJson(this);
  }
}

abstract class _WardrobeCalendarDay implements WardrobeCalendarDay {
  const factory _WardrobeCalendarDay({
    @JsonKey(fromJson: _dateOnlyFromJson, toJson: _requiredDateOnlyToJson)
    required final DateTime date,
    final List<WardrobePlanEntry> plans,
    final List<WardrobeCalendarActual> actuals,
    final List<WardrobeCalendarPlanState> planStates,
  }) = _$WardrobeCalendarDayImpl;

  factory _WardrobeCalendarDay.fromJson(Map<String, dynamic> json) =
      _$WardrobeCalendarDayImpl.fromJson;

  @override
  @JsonKey(fromJson: _dateOnlyFromJson, toJson: _requiredDateOnlyToJson)
  DateTime get date;
  @override
  List<WardrobePlanEntry> get plans;
  @override
  List<WardrobeCalendarActual> get actuals;
  @override
  List<WardrobeCalendarPlanState> get planStates;

  /// Create a copy of WardrobeCalendarDay
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$WardrobeCalendarDayImplCopyWith<_$WardrobeCalendarDayImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

WardrobeCalendarMonthResponse _$WardrobeCalendarMonthResponseFromJson(
  Map<String, dynamic> json,
) {
  return _WardrobeCalendarMonthResponse.fromJson(json);
}

/// @nodoc
mixin _$WardrobeCalendarMonthResponse {
  String get month => throw _privateConstructorUsedError;
  WardrobeCoverage get coverage => throw _privateConstructorUsedError;
  List<WardrobeCalendarDay> get days => throw _privateConstructorUsedError;

  /// Serializes this WardrobeCalendarMonthResponse to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of WardrobeCalendarMonthResponse
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $WardrobeCalendarMonthResponseCopyWith<WardrobeCalendarMonthResponse>
  get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $WardrobeCalendarMonthResponseCopyWith<$Res> {
  factory $WardrobeCalendarMonthResponseCopyWith(
    WardrobeCalendarMonthResponse value,
    $Res Function(WardrobeCalendarMonthResponse) then,
  ) =
      _$WardrobeCalendarMonthResponseCopyWithImpl<
        $Res,
        WardrobeCalendarMonthResponse
      >;
  @useResult
  $Res call({
    String month,
    WardrobeCoverage coverage,
    List<WardrobeCalendarDay> days,
  });

  $WardrobeCoverageCopyWith<$Res> get coverage;
}

/// @nodoc
class _$WardrobeCalendarMonthResponseCopyWithImpl<
  $Res,
  $Val extends WardrobeCalendarMonthResponse
>
    implements $WardrobeCalendarMonthResponseCopyWith<$Res> {
  _$WardrobeCalendarMonthResponseCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of WardrobeCalendarMonthResponse
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? month = null,
    Object? coverage = null,
    Object? days = null,
  }) {
    return _then(
      _value.copyWith(
            month: null == month
                ? _value.month
                : month // ignore: cast_nullable_to_non_nullable
                      as String,
            coverage: null == coverage
                ? _value.coverage
                : coverage // ignore: cast_nullable_to_non_nullable
                      as WardrobeCoverage,
            days: null == days
                ? _value.days
                : days // ignore: cast_nullable_to_non_nullable
                      as List<WardrobeCalendarDay>,
          )
          as $Val,
    );
  }

  /// Create a copy of WardrobeCalendarMonthResponse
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
abstract class _$$WardrobeCalendarMonthResponseImplCopyWith<$Res>
    implements $WardrobeCalendarMonthResponseCopyWith<$Res> {
  factory _$$WardrobeCalendarMonthResponseImplCopyWith(
    _$WardrobeCalendarMonthResponseImpl value,
    $Res Function(_$WardrobeCalendarMonthResponseImpl) then,
  ) = __$$WardrobeCalendarMonthResponseImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    String month,
    WardrobeCoverage coverage,
    List<WardrobeCalendarDay> days,
  });

  @override
  $WardrobeCoverageCopyWith<$Res> get coverage;
}

/// @nodoc
class __$$WardrobeCalendarMonthResponseImplCopyWithImpl<$Res>
    extends
        _$WardrobeCalendarMonthResponseCopyWithImpl<
          $Res,
          _$WardrobeCalendarMonthResponseImpl
        >
    implements _$$WardrobeCalendarMonthResponseImplCopyWith<$Res> {
  __$$WardrobeCalendarMonthResponseImplCopyWithImpl(
    _$WardrobeCalendarMonthResponseImpl _value,
    $Res Function(_$WardrobeCalendarMonthResponseImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of WardrobeCalendarMonthResponse
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? month = null,
    Object? coverage = null,
    Object? days = null,
  }) {
    return _then(
      _$WardrobeCalendarMonthResponseImpl(
        month: null == month
            ? _value.month
            : month // ignore: cast_nullable_to_non_nullable
                  as String,
        coverage: null == coverage
            ? _value.coverage
            : coverage // ignore: cast_nullable_to_non_nullable
                  as WardrobeCoverage,
        days: null == days
            ? _value._days
            : days // ignore: cast_nullable_to_non_nullable
                  as List<WardrobeCalendarDay>,
      ),
    );
  }
}

/// @nodoc

@JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
class _$WardrobeCalendarMonthResponseImpl
    implements _WardrobeCalendarMonthResponse {
  const _$WardrobeCalendarMonthResponseImpl({
    required this.month,
    required this.coverage,
    final List<WardrobeCalendarDay> days = const <WardrobeCalendarDay>[],
  }) : _days = days;

  factory _$WardrobeCalendarMonthResponseImpl.fromJson(
    Map<String, dynamic> json,
  ) => _$$WardrobeCalendarMonthResponseImplFromJson(json);

  @override
  final String month;
  @override
  final WardrobeCoverage coverage;
  final List<WardrobeCalendarDay> _days;
  @override
  @JsonKey()
  List<WardrobeCalendarDay> get days {
    if (_days is EqualUnmodifiableListView) return _days;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_days);
  }

  @override
  String toString() {
    return 'WardrobeCalendarMonthResponse(month: $month, coverage: $coverage, days: $days)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$WardrobeCalendarMonthResponseImpl &&
            (identical(other.month, month) || other.month == month) &&
            (identical(other.coverage, coverage) ||
                other.coverage == coverage) &&
            const DeepCollectionEquality().equals(other._days, _days));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    month,
    coverage,
    const DeepCollectionEquality().hash(_days),
  );

  /// Create a copy of WardrobeCalendarMonthResponse
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$WardrobeCalendarMonthResponseImplCopyWith<
    _$WardrobeCalendarMonthResponseImpl
  >
  get copyWith =>
      __$$WardrobeCalendarMonthResponseImplCopyWithImpl<
        _$WardrobeCalendarMonthResponseImpl
      >(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$WardrobeCalendarMonthResponseImplToJson(this);
  }
}

abstract class _WardrobeCalendarMonthResponse
    implements WardrobeCalendarMonthResponse {
  const factory _WardrobeCalendarMonthResponse({
    required final String month,
    required final WardrobeCoverage coverage,
    final List<WardrobeCalendarDay> days,
  }) = _$WardrobeCalendarMonthResponseImpl;

  factory _WardrobeCalendarMonthResponse.fromJson(Map<String, dynamic> json) =
      _$WardrobeCalendarMonthResponseImpl.fromJson;

  @override
  String get month;
  @override
  WardrobeCoverage get coverage;
  @override
  List<WardrobeCalendarDay> get days;

  /// Create a copy of WardrobeCalendarMonthResponse
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$WardrobeCalendarMonthResponseImplCopyWith<
    _$WardrobeCalendarMonthResponseImpl
  >
  get copyWith => throw _privateConstructorUsedError;
}

WardrobePlanCreateRequest _$WardrobePlanCreateRequestFromJson(
  Map<String, dynamic> json,
) {
  return _WardrobePlanCreateRequest.fromJson(json);
}

/// @nodoc
mixin _$WardrobePlanCreateRequest {
  String get lookId => throw _privateConstructorUsedError;
  @JsonKey(fromJson: _dateOnlyFromJson, toJson: _requiredDateOnlyToJson)
  DateTime get plannedOn => throw _privateConstructorUsedError;
  String? get note => throw _privateConstructorUsedError;

  /// Serializes this WardrobePlanCreateRequest to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of WardrobePlanCreateRequest
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $WardrobePlanCreateRequestCopyWith<WardrobePlanCreateRequest> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $WardrobePlanCreateRequestCopyWith<$Res> {
  factory $WardrobePlanCreateRequestCopyWith(
    WardrobePlanCreateRequest value,
    $Res Function(WardrobePlanCreateRequest) then,
  ) = _$WardrobePlanCreateRequestCopyWithImpl<$Res, WardrobePlanCreateRequest>;
  @useResult
  $Res call({
    String lookId,
    @JsonKey(fromJson: _dateOnlyFromJson, toJson: _requiredDateOnlyToJson)
    DateTime plannedOn,
    String? note,
  });
}

/// @nodoc
class _$WardrobePlanCreateRequestCopyWithImpl<
  $Res,
  $Val extends WardrobePlanCreateRequest
>
    implements $WardrobePlanCreateRequestCopyWith<$Res> {
  _$WardrobePlanCreateRequestCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of WardrobePlanCreateRequest
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? lookId = null,
    Object? plannedOn = null,
    Object? note = freezed,
  }) {
    return _then(
      _value.copyWith(
            lookId: null == lookId
                ? _value.lookId
                : lookId // ignore: cast_nullable_to_non_nullable
                      as String,
            plannedOn: null == plannedOn
                ? _value.plannedOn
                : plannedOn // ignore: cast_nullable_to_non_nullable
                      as DateTime,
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
abstract class _$$WardrobePlanCreateRequestImplCopyWith<$Res>
    implements $WardrobePlanCreateRequestCopyWith<$Res> {
  factory _$$WardrobePlanCreateRequestImplCopyWith(
    _$WardrobePlanCreateRequestImpl value,
    $Res Function(_$WardrobePlanCreateRequestImpl) then,
  ) = __$$WardrobePlanCreateRequestImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    String lookId,
    @JsonKey(fromJson: _dateOnlyFromJson, toJson: _requiredDateOnlyToJson)
    DateTime plannedOn,
    String? note,
  });
}

/// @nodoc
class __$$WardrobePlanCreateRequestImplCopyWithImpl<$Res>
    extends
        _$WardrobePlanCreateRequestCopyWithImpl<
          $Res,
          _$WardrobePlanCreateRequestImpl
        >
    implements _$$WardrobePlanCreateRequestImplCopyWith<$Res> {
  __$$WardrobePlanCreateRequestImplCopyWithImpl(
    _$WardrobePlanCreateRequestImpl _value,
    $Res Function(_$WardrobePlanCreateRequestImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of WardrobePlanCreateRequest
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? lookId = null,
    Object? plannedOn = null,
    Object? note = freezed,
  }) {
    return _then(
      _$WardrobePlanCreateRequestImpl(
        lookId: null == lookId
            ? _value.lookId
            : lookId // ignore: cast_nullable_to_non_nullable
                  as String,
        plannedOn: null == plannedOn
            ? _value.plannedOn
            : plannedOn // ignore: cast_nullable_to_non_nullable
                  as DateTime,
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
class _$WardrobePlanCreateRequestImpl implements _WardrobePlanCreateRequest {
  const _$WardrobePlanCreateRequestImpl({
    required this.lookId,
    @JsonKey(fromJson: _dateOnlyFromJson, toJson: _requiredDateOnlyToJson)
    required this.plannedOn,
    this.note,
  });

  factory _$WardrobePlanCreateRequestImpl.fromJson(Map<String, dynamic> json) =>
      _$$WardrobePlanCreateRequestImplFromJson(json);

  @override
  final String lookId;
  @override
  @JsonKey(fromJson: _dateOnlyFromJson, toJson: _requiredDateOnlyToJson)
  final DateTime plannedOn;
  @override
  final String? note;

  @override
  String toString() {
    return 'WardrobePlanCreateRequest(lookId: $lookId, plannedOn: $plannedOn, note: $note)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$WardrobePlanCreateRequestImpl &&
            (identical(other.lookId, lookId) || other.lookId == lookId) &&
            (identical(other.plannedOn, plannedOn) ||
                other.plannedOn == plannedOn) &&
            (identical(other.note, note) || other.note == note));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, lookId, plannedOn, note);

  /// Create a copy of WardrobePlanCreateRequest
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$WardrobePlanCreateRequestImplCopyWith<_$WardrobePlanCreateRequestImpl>
  get copyWith =>
      __$$WardrobePlanCreateRequestImplCopyWithImpl<
        _$WardrobePlanCreateRequestImpl
      >(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$WardrobePlanCreateRequestImplToJson(this);
  }
}

abstract class _WardrobePlanCreateRequest implements WardrobePlanCreateRequest {
  const factory _WardrobePlanCreateRequest({
    required final String lookId,
    @JsonKey(fromJson: _dateOnlyFromJson, toJson: _requiredDateOnlyToJson)
    required final DateTime plannedOn,
    final String? note,
  }) = _$WardrobePlanCreateRequestImpl;

  factory _WardrobePlanCreateRequest.fromJson(Map<String, dynamic> json) =
      _$WardrobePlanCreateRequestImpl.fromJson;

  @override
  String get lookId;
  @override
  @JsonKey(fromJson: _dateOnlyFromJson, toJson: _requiredDateOnlyToJson)
  DateTime get plannedOn;
  @override
  String? get note;

  /// Create a copy of WardrobePlanCreateRequest
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$WardrobePlanCreateRequestImplCopyWith<_$WardrobePlanCreateRequestImpl>
  get copyWith => throw _privateConstructorUsedError;
}

WardrobePlanUpdateRequest _$WardrobePlanUpdateRequestFromJson(
  Map<String, dynamic> json,
) {
  return _WardrobePlanUpdateRequest.fromJson(json);
}

/// @nodoc
mixin _$WardrobePlanUpdateRequest {
  String? get lookId => throw _privateConstructorUsedError;
  @JsonKey(fromJson: _nullableDateOnlyFromJson, toJson: _dateOnlyToJson)
  DateTime? get plannedOn => throw _privateConstructorUsedError;
  String? get note => throw _privateConstructorUsedError;

  /// Serializes this WardrobePlanUpdateRequest to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of WardrobePlanUpdateRequest
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $WardrobePlanUpdateRequestCopyWith<WardrobePlanUpdateRequest> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $WardrobePlanUpdateRequestCopyWith<$Res> {
  factory $WardrobePlanUpdateRequestCopyWith(
    WardrobePlanUpdateRequest value,
    $Res Function(WardrobePlanUpdateRequest) then,
  ) = _$WardrobePlanUpdateRequestCopyWithImpl<$Res, WardrobePlanUpdateRequest>;
  @useResult
  $Res call({
    String? lookId,
    @JsonKey(fromJson: _nullableDateOnlyFromJson, toJson: _dateOnlyToJson)
    DateTime? plannedOn,
    String? note,
  });
}

/// @nodoc
class _$WardrobePlanUpdateRequestCopyWithImpl<
  $Res,
  $Val extends WardrobePlanUpdateRequest
>
    implements $WardrobePlanUpdateRequestCopyWith<$Res> {
  _$WardrobePlanUpdateRequestCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of WardrobePlanUpdateRequest
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? lookId = freezed,
    Object? plannedOn = freezed,
    Object? note = freezed,
  }) {
    return _then(
      _value.copyWith(
            lookId: freezed == lookId
                ? _value.lookId
                : lookId // ignore: cast_nullable_to_non_nullable
                      as String?,
            plannedOn: freezed == plannedOn
                ? _value.plannedOn
                : plannedOn // ignore: cast_nullable_to_non_nullable
                      as DateTime?,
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
abstract class _$$WardrobePlanUpdateRequestImplCopyWith<$Res>
    implements $WardrobePlanUpdateRequestCopyWith<$Res> {
  factory _$$WardrobePlanUpdateRequestImplCopyWith(
    _$WardrobePlanUpdateRequestImpl value,
    $Res Function(_$WardrobePlanUpdateRequestImpl) then,
  ) = __$$WardrobePlanUpdateRequestImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    String? lookId,
    @JsonKey(fromJson: _nullableDateOnlyFromJson, toJson: _dateOnlyToJson)
    DateTime? plannedOn,
    String? note,
  });
}

/// @nodoc
class __$$WardrobePlanUpdateRequestImplCopyWithImpl<$Res>
    extends
        _$WardrobePlanUpdateRequestCopyWithImpl<
          $Res,
          _$WardrobePlanUpdateRequestImpl
        >
    implements _$$WardrobePlanUpdateRequestImplCopyWith<$Res> {
  __$$WardrobePlanUpdateRequestImplCopyWithImpl(
    _$WardrobePlanUpdateRequestImpl _value,
    $Res Function(_$WardrobePlanUpdateRequestImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of WardrobePlanUpdateRequest
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? lookId = freezed,
    Object? plannedOn = freezed,
    Object? note = freezed,
  }) {
    return _then(
      _$WardrobePlanUpdateRequestImpl(
        lookId: freezed == lookId
            ? _value.lookId
            : lookId // ignore: cast_nullable_to_non_nullable
                  as String?,
        plannedOn: freezed == plannedOn
            ? _value.plannedOn
            : plannedOn // ignore: cast_nullable_to_non_nullable
                  as DateTime?,
        note: freezed == note
            ? _value.note
            : note // ignore: cast_nullable_to_non_nullable
                  as String?,
      ),
    );
  }
}

/// @nodoc

@JsonSerializable(
  fieldRename: FieldRename.snake,
  explicitToJson: true,
  includeIfNull: false,
)
class _$WardrobePlanUpdateRequestImpl implements _WardrobePlanUpdateRequest {
  const _$WardrobePlanUpdateRequestImpl({
    this.lookId,
    @JsonKey(fromJson: _nullableDateOnlyFromJson, toJson: _dateOnlyToJson)
    this.plannedOn,
    this.note,
  });

  factory _$WardrobePlanUpdateRequestImpl.fromJson(Map<String, dynamic> json) =>
      _$$WardrobePlanUpdateRequestImplFromJson(json);

  @override
  final String? lookId;
  @override
  @JsonKey(fromJson: _nullableDateOnlyFromJson, toJson: _dateOnlyToJson)
  final DateTime? plannedOn;
  @override
  final String? note;

  @override
  String toString() {
    return 'WardrobePlanUpdateRequest(lookId: $lookId, plannedOn: $plannedOn, note: $note)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$WardrobePlanUpdateRequestImpl &&
            (identical(other.lookId, lookId) || other.lookId == lookId) &&
            (identical(other.plannedOn, plannedOn) ||
                other.plannedOn == plannedOn) &&
            (identical(other.note, note) || other.note == note));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, lookId, plannedOn, note);

  /// Create a copy of WardrobePlanUpdateRequest
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$WardrobePlanUpdateRequestImplCopyWith<_$WardrobePlanUpdateRequestImpl>
  get copyWith =>
      __$$WardrobePlanUpdateRequestImplCopyWithImpl<
        _$WardrobePlanUpdateRequestImpl
      >(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$WardrobePlanUpdateRequestImplToJson(this);
  }
}

abstract class _WardrobePlanUpdateRequest implements WardrobePlanUpdateRequest {
  const factory _WardrobePlanUpdateRequest({
    final String? lookId,
    @JsonKey(fromJson: _nullableDateOnlyFromJson, toJson: _dateOnlyToJson)
    final DateTime? plannedOn,
    final String? note,
  }) = _$WardrobePlanUpdateRequestImpl;

  factory _WardrobePlanUpdateRequest.fromJson(Map<String, dynamic> json) =
      _$WardrobePlanUpdateRequestImpl.fromJson;

  @override
  String? get lookId;
  @override
  @JsonKey(fromJson: _nullableDateOnlyFromJson, toJson: _dateOnlyToJson)
  DateTime? get plannedOn;
  @override
  String? get note;

  /// Create a copy of WardrobePlanUpdateRequest
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$WardrobePlanUpdateRequestImplCopyWith<_$WardrobePlanUpdateRequestImpl>
  get copyWith => throw _privateConstructorUsedError;
}

WardrobePlanDeleteResponse _$WardrobePlanDeleteResponseFromJson(
  Map<String, dynamic> json,
) {
  return _WardrobePlanDeleteResponse.fromJson(json);
}

/// @nodoc
mixin _$WardrobePlanDeleteResponse {
  bool get deleted => throw _privateConstructorUsedError;
  String get id => throw _privateConstructorUsedError;

  /// Serializes this WardrobePlanDeleteResponse to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of WardrobePlanDeleteResponse
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $WardrobePlanDeleteResponseCopyWith<WardrobePlanDeleteResponse>
  get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $WardrobePlanDeleteResponseCopyWith<$Res> {
  factory $WardrobePlanDeleteResponseCopyWith(
    WardrobePlanDeleteResponse value,
    $Res Function(WardrobePlanDeleteResponse) then,
  ) =
      _$WardrobePlanDeleteResponseCopyWithImpl<
        $Res,
        WardrobePlanDeleteResponse
      >;
  @useResult
  $Res call({bool deleted, String id});
}

/// @nodoc
class _$WardrobePlanDeleteResponseCopyWithImpl<
  $Res,
  $Val extends WardrobePlanDeleteResponse
>
    implements $WardrobePlanDeleteResponseCopyWith<$Res> {
  _$WardrobePlanDeleteResponseCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of WardrobePlanDeleteResponse
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? deleted = null, Object? id = null}) {
    return _then(
      _value.copyWith(
            deleted: null == deleted
                ? _value.deleted
                : deleted // ignore: cast_nullable_to_non_nullable
                      as bool,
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
abstract class _$$WardrobePlanDeleteResponseImplCopyWith<$Res>
    implements $WardrobePlanDeleteResponseCopyWith<$Res> {
  factory _$$WardrobePlanDeleteResponseImplCopyWith(
    _$WardrobePlanDeleteResponseImpl value,
    $Res Function(_$WardrobePlanDeleteResponseImpl) then,
  ) = __$$WardrobePlanDeleteResponseImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({bool deleted, String id});
}

/// @nodoc
class __$$WardrobePlanDeleteResponseImplCopyWithImpl<$Res>
    extends
        _$WardrobePlanDeleteResponseCopyWithImpl<
          $Res,
          _$WardrobePlanDeleteResponseImpl
        >
    implements _$$WardrobePlanDeleteResponseImplCopyWith<$Res> {
  __$$WardrobePlanDeleteResponseImplCopyWithImpl(
    _$WardrobePlanDeleteResponseImpl _value,
    $Res Function(_$WardrobePlanDeleteResponseImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of WardrobePlanDeleteResponse
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? deleted = null, Object? id = null}) {
    return _then(
      _$WardrobePlanDeleteResponseImpl(
        deleted: null == deleted
            ? _value.deleted
            : deleted // ignore: cast_nullable_to_non_nullable
                  as bool,
        id: null == id
            ? _value.id
            : id // ignore: cast_nullable_to_non_nullable
                  as String,
      ),
    );
  }
}

/// @nodoc

@JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
class _$WardrobePlanDeleteResponseImpl implements _WardrobePlanDeleteResponse {
  const _$WardrobePlanDeleteResponseImpl({
    required this.deleted,
    required this.id,
  });

  factory _$WardrobePlanDeleteResponseImpl.fromJson(
    Map<String, dynamic> json,
  ) => _$$WardrobePlanDeleteResponseImplFromJson(json);

  @override
  final bool deleted;
  @override
  final String id;

  @override
  String toString() {
    return 'WardrobePlanDeleteResponse(deleted: $deleted, id: $id)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$WardrobePlanDeleteResponseImpl &&
            (identical(other.deleted, deleted) || other.deleted == deleted) &&
            (identical(other.id, id) || other.id == id));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, deleted, id);

  /// Create a copy of WardrobePlanDeleteResponse
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$WardrobePlanDeleteResponseImplCopyWith<_$WardrobePlanDeleteResponseImpl>
  get copyWith =>
      __$$WardrobePlanDeleteResponseImplCopyWithImpl<
        _$WardrobePlanDeleteResponseImpl
      >(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$WardrobePlanDeleteResponseImplToJson(this);
  }
}

abstract class _WardrobePlanDeleteResponse
    implements WardrobePlanDeleteResponse {
  const factory _WardrobePlanDeleteResponse({
    required final bool deleted,
    required final String id,
  }) = _$WardrobePlanDeleteResponseImpl;

  factory _WardrobePlanDeleteResponse.fromJson(Map<String, dynamic> json) =
      _$WardrobePlanDeleteResponseImpl.fromJson;

  @override
  bool get deleted;
  @override
  String get id;

  /// Create a copy of WardrobePlanDeleteResponse
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$WardrobePlanDeleteResponseImplCopyWith<_$WardrobePlanDeleteResponseImpl>
  get copyWith => throw _privateConstructorUsedError;
}

WardrobeReportCandidate _$WardrobeReportCandidateFromJson(
  Map<String, dynamic> json,
) {
  return _WardrobeReportCandidate.fromJson(json);
}

/// @nodoc
mixin _$WardrobeReportCandidate {
  String get itemId => throw _privateConstructorUsedError;
  String get name => throw _privateConstructorUsedError;
  String get reason => throw _privateConstructorUsedError;
  String? get metric => throw _privateConstructorUsedError;
  int get daysOwned => throw _privateConstructorUsedError;
  int get wears => throw _privateConstructorUsedError;
  int? get costPerWearMinor => throw _privateConstructorUsedError;
  String? get sourceRuleId =>
      throw _privateConstructorUsedError; // WR38: ISO currency of costPerWearMinor (the item's purchase currency).
  String? get currency =>
      throw _privateConstructorUsedError; // WR37: stable reason code + params; `reason` is the English fallback.
  String? get code => throw _privateConstructorUsedError;
  Map<String, dynamic> get params => throw _privateConstructorUsedError;

  /// Serializes this WardrobeReportCandidate to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of WardrobeReportCandidate
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $WardrobeReportCandidateCopyWith<WardrobeReportCandidate> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $WardrobeReportCandidateCopyWith<$Res> {
  factory $WardrobeReportCandidateCopyWith(
    WardrobeReportCandidate value,
    $Res Function(WardrobeReportCandidate) then,
  ) = _$WardrobeReportCandidateCopyWithImpl<$Res, WardrobeReportCandidate>;
  @useResult
  $Res call({
    String itemId,
    String name,
    String reason,
    String? metric,
    int daysOwned,
    int wears,
    int? costPerWearMinor,
    String? sourceRuleId,
    String? currency,
    String? code,
    Map<String, dynamic> params,
  });
}

/// @nodoc
class _$WardrobeReportCandidateCopyWithImpl<
  $Res,
  $Val extends WardrobeReportCandidate
>
    implements $WardrobeReportCandidateCopyWith<$Res> {
  _$WardrobeReportCandidateCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of WardrobeReportCandidate
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? itemId = null,
    Object? name = null,
    Object? reason = null,
    Object? metric = freezed,
    Object? daysOwned = null,
    Object? wears = null,
    Object? costPerWearMinor = freezed,
    Object? sourceRuleId = freezed,
    Object? currency = freezed,
    Object? code = freezed,
    Object? params = null,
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
            reason: null == reason
                ? _value.reason
                : reason // ignore: cast_nullable_to_non_nullable
                      as String,
            metric: freezed == metric
                ? _value.metric
                : metric // ignore: cast_nullable_to_non_nullable
                      as String?,
            daysOwned: null == daysOwned
                ? _value.daysOwned
                : daysOwned // ignore: cast_nullable_to_non_nullable
                      as int,
            wears: null == wears
                ? _value.wears
                : wears // ignore: cast_nullable_to_non_nullable
                      as int,
            costPerWearMinor: freezed == costPerWearMinor
                ? _value.costPerWearMinor
                : costPerWearMinor // ignore: cast_nullable_to_non_nullable
                      as int?,
            sourceRuleId: freezed == sourceRuleId
                ? _value.sourceRuleId
                : sourceRuleId // ignore: cast_nullable_to_non_nullable
                      as String?,
            currency: freezed == currency
                ? _value.currency
                : currency // ignore: cast_nullable_to_non_nullable
                      as String?,
            code: freezed == code
                ? _value.code
                : code // ignore: cast_nullable_to_non_nullable
                      as String?,
            params: null == params
                ? _value.params
                : params // ignore: cast_nullable_to_non_nullable
                      as Map<String, dynamic>,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$WardrobeReportCandidateImplCopyWith<$Res>
    implements $WardrobeReportCandidateCopyWith<$Res> {
  factory _$$WardrobeReportCandidateImplCopyWith(
    _$WardrobeReportCandidateImpl value,
    $Res Function(_$WardrobeReportCandidateImpl) then,
  ) = __$$WardrobeReportCandidateImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    String itemId,
    String name,
    String reason,
    String? metric,
    int daysOwned,
    int wears,
    int? costPerWearMinor,
    String? sourceRuleId,
    String? currency,
    String? code,
    Map<String, dynamic> params,
  });
}

/// @nodoc
class __$$WardrobeReportCandidateImplCopyWithImpl<$Res>
    extends
        _$WardrobeReportCandidateCopyWithImpl<
          $Res,
          _$WardrobeReportCandidateImpl
        >
    implements _$$WardrobeReportCandidateImplCopyWith<$Res> {
  __$$WardrobeReportCandidateImplCopyWithImpl(
    _$WardrobeReportCandidateImpl _value,
    $Res Function(_$WardrobeReportCandidateImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of WardrobeReportCandidate
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? itemId = null,
    Object? name = null,
    Object? reason = null,
    Object? metric = freezed,
    Object? daysOwned = null,
    Object? wears = null,
    Object? costPerWearMinor = freezed,
    Object? sourceRuleId = freezed,
    Object? currency = freezed,
    Object? code = freezed,
    Object? params = null,
  }) {
    return _then(
      _$WardrobeReportCandidateImpl(
        itemId: null == itemId
            ? _value.itemId
            : itemId // ignore: cast_nullable_to_non_nullable
                  as String,
        name: null == name
            ? _value.name
            : name // ignore: cast_nullable_to_non_nullable
                  as String,
        reason: null == reason
            ? _value.reason
            : reason // ignore: cast_nullable_to_non_nullable
                  as String,
        metric: freezed == metric
            ? _value.metric
            : metric // ignore: cast_nullable_to_non_nullable
                  as String?,
        daysOwned: null == daysOwned
            ? _value.daysOwned
            : daysOwned // ignore: cast_nullable_to_non_nullable
                  as int,
        wears: null == wears
            ? _value.wears
            : wears // ignore: cast_nullable_to_non_nullable
                  as int,
        costPerWearMinor: freezed == costPerWearMinor
            ? _value.costPerWearMinor
            : costPerWearMinor // ignore: cast_nullable_to_non_nullable
                  as int?,
        sourceRuleId: freezed == sourceRuleId
            ? _value.sourceRuleId
            : sourceRuleId // ignore: cast_nullable_to_non_nullable
                  as String?,
        currency: freezed == currency
            ? _value.currency
            : currency // ignore: cast_nullable_to_non_nullable
                  as String?,
        code: freezed == code
            ? _value.code
            : code // ignore: cast_nullable_to_non_nullable
                  as String?,
        params: null == params
            ? _value._params
            : params // ignore: cast_nullable_to_non_nullable
                  as Map<String, dynamic>,
      ),
    );
  }
}

/// @nodoc

@JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
class _$WardrobeReportCandidateImpl implements _WardrobeReportCandidate {
  const _$WardrobeReportCandidateImpl({
    required this.itemId,
    required this.name,
    required this.reason,
    this.metric,
    this.daysOwned = 0,
    this.wears = 0,
    this.costPerWearMinor,
    this.sourceRuleId,
    this.currency,
    this.code,
    final Map<String, dynamic> params = const <String, dynamic>{},
  }) : _params = params;

  factory _$WardrobeReportCandidateImpl.fromJson(Map<String, dynamic> json) =>
      _$$WardrobeReportCandidateImplFromJson(json);

  @override
  final String itemId;
  @override
  final String name;
  @override
  final String reason;
  @override
  final String? metric;
  @override
  @JsonKey()
  final int daysOwned;
  @override
  @JsonKey()
  final int wears;
  @override
  final int? costPerWearMinor;
  @override
  final String? sourceRuleId;
  // WR38: ISO currency of costPerWearMinor (the item's purchase currency).
  @override
  final String? currency;
  // WR37: stable reason code + params; `reason` is the English fallback.
  @override
  final String? code;
  final Map<String, dynamic> _params;
  @override
  @JsonKey()
  Map<String, dynamic> get params {
    if (_params is EqualUnmodifiableMapView) return _params;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableMapView(_params);
  }

  @override
  String toString() {
    return 'WardrobeReportCandidate(itemId: $itemId, name: $name, reason: $reason, metric: $metric, daysOwned: $daysOwned, wears: $wears, costPerWearMinor: $costPerWearMinor, sourceRuleId: $sourceRuleId, currency: $currency, code: $code, params: $params)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$WardrobeReportCandidateImpl &&
            (identical(other.itemId, itemId) || other.itemId == itemId) &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.reason, reason) || other.reason == reason) &&
            (identical(other.metric, metric) || other.metric == metric) &&
            (identical(other.daysOwned, daysOwned) ||
                other.daysOwned == daysOwned) &&
            (identical(other.wears, wears) || other.wears == wears) &&
            (identical(other.costPerWearMinor, costPerWearMinor) ||
                other.costPerWearMinor == costPerWearMinor) &&
            (identical(other.sourceRuleId, sourceRuleId) ||
                other.sourceRuleId == sourceRuleId) &&
            (identical(other.currency, currency) ||
                other.currency == currency) &&
            (identical(other.code, code) || other.code == code) &&
            const DeepCollectionEquality().equals(other._params, _params));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    itemId,
    name,
    reason,
    metric,
    daysOwned,
    wears,
    costPerWearMinor,
    sourceRuleId,
    currency,
    code,
    const DeepCollectionEquality().hash(_params),
  );

  /// Create a copy of WardrobeReportCandidate
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$WardrobeReportCandidateImplCopyWith<_$WardrobeReportCandidateImpl>
  get copyWith =>
      __$$WardrobeReportCandidateImplCopyWithImpl<
        _$WardrobeReportCandidateImpl
      >(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$WardrobeReportCandidateImplToJson(this);
  }
}

abstract class _WardrobeReportCandidate implements WardrobeReportCandidate {
  const factory _WardrobeReportCandidate({
    required final String itemId,
    required final String name,
    required final String reason,
    final String? metric,
    final int daysOwned,
    final int wears,
    final int? costPerWearMinor,
    final String? sourceRuleId,
    final String? currency,
    final String? code,
    final Map<String, dynamic> params,
  }) = _$WardrobeReportCandidateImpl;

  factory _WardrobeReportCandidate.fromJson(Map<String, dynamic> json) =
      _$WardrobeReportCandidateImpl.fromJson;

  @override
  String get itemId;
  @override
  String get name;
  @override
  String get reason;
  @override
  String? get metric;
  @override
  int get daysOwned;
  @override
  int get wears;
  @override
  int? get costPerWearMinor;
  @override
  String? get sourceRuleId; // WR38: ISO currency of costPerWearMinor (the item's purchase currency).
  @override
  String? get currency; // WR37: stable reason code + params; `reason` is the English fallback.
  @override
  String? get code;
  @override
  Map<String, dynamic> get params;

  /// Create a copy of WardrobeReportCandidate
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$WardrobeReportCandidateImplCopyWith<_$WardrobeReportCandidateImpl>
  get copyWith => throw _privateConstructorUsedError;
}

WardrobeReport _$WardrobeReportFromJson(Map<String, dynamic> json) {
  return _WardrobeReport.fromJson(json);
}

/// @nodoc
mixin _$WardrobeReport {
  String get verb => throw _privateConstructorUsedError;
  String get reason => throw _privateConstructorUsedError;
  WardrobeCoverage get coverage => throw _privateConstructorUsedError;
  List<WardrobeReportCandidate> get candidates =>
      throw _privateConstructorUsedError;

  /// Serializes this WardrobeReport to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of WardrobeReport
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $WardrobeReportCopyWith<WardrobeReport> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $WardrobeReportCopyWith<$Res> {
  factory $WardrobeReportCopyWith(
    WardrobeReport value,
    $Res Function(WardrobeReport) then,
  ) = _$WardrobeReportCopyWithImpl<$Res, WardrobeReport>;
  @useResult
  $Res call({
    String verb,
    String reason,
    WardrobeCoverage coverage,
    List<WardrobeReportCandidate> candidates,
  });

  $WardrobeCoverageCopyWith<$Res> get coverage;
}

/// @nodoc
class _$WardrobeReportCopyWithImpl<$Res, $Val extends WardrobeReport>
    implements $WardrobeReportCopyWith<$Res> {
  _$WardrobeReportCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of WardrobeReport
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? verb = null,
    Object? reason = null,
    Object? coverage = null,
    Object? candidates = null,
  }) {
    return _then(
      _value.copyWith(
            verb: null == verb
                ? _value.verb
                : verb // ignore: cast_nullable_to_non_nullable
                      as String,
            reason: null == reason
                ? _value.reason
                : reason // ignore: cast_nullable_to_non_nullable
                      as String,
            coverage: null == coverage
                ? _value.coverage
                : coverage // ignore: cast_nullable_to_non_nullable
                      as WardrobeCoverage,
            candidates: null == candidates
                ? _value.candidates
                : candidates // ignore: cast_nullable_to_non_nullable
                      as List<WardrobeReportCandidate>,
          )
          as $Val,
    );
  }

  /// Create a copy of WardrobeReport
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
abstract class _$$WardrobeReportImplCopyWith<$Res>
    implements $WardrobeReportCopyWith<$Res> {
  factory _$$WardrobeReportImplCopyWith(
    _$WardrobeReportImpl value,
    $Res Function(_$WardrobeReportImpl) then,
  ) = __$$WardrobeReportImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    String verb,
    String reason,
    WardrobeCoverage coverage,
    List<WardrobeReportCandidate> candidates,
  });

  @override
  $WardrobeCoverageCopyWith<$Res> get coverage;
}

/// @nodoc
class __$$WardrobeReportImplCopyWithImpl<$Res>
    extends _$WardrobeReportCopyWithImpl<$Res, _$WardrobeReportImpl>
    implements _$$WardrobeReportImplCopyWith<$Res> {
  __$$WardrobeReportImplCopyWithImpl(
    _$WardrobeReportImpl _value,
    $Res Function(_$WardrobeReportImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of WardrobeReport
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? verb = null,
    Object? reason = null,
    Object? coverage = null,
    Object? candidates = null,
  }) {
    return _then(
      _$WardrobeReportImpl(
        verb: null == verb
            ? _value.verb
            : verb // ignore: cast_nullable_to_non_nullable
                  as String,
        reason: null == reason
            ? _value.reason
            : reason // ignore: cast_nullable_to_non_nullable
                  as String,
        coverage: null == coverage
            ? _value.coverage
            : coverage // ignore: cast_nullable_to_non_nullable
                  as WardrobeCoverage,
        candidates: null == candidates
            ? _value._candidates
            : candidates // ignore: cast_nullable_to_non_nullable
                  as List<WardrobeReportCandidate>,
      ),
    );
  }
}

/// @nodoc

@JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
class _$WardrobeReportImpl implements _WardrobeReport {
  const _$WardrobeReportImpl({
    required this.verb,
    this.reason = '',
    required this.coverage,
    final List<WardrobeReportCandidate> candidates =
        const <WardrobeReportCandidate>[],
  }) : _candidates = candidates;

  factory _$WardrobeReportImpl.fromJson(Map<String, dynamic> json) =>
      _$$WardrobeReportImplFromJson(json);

  @override
  final String verb;
  @override
  @JsonKey()
  final String reason;
  @override
  final WardrobeCoverage coverage;
  final List<WardrobeReportCandidate> _candidates;
  @override
  @JsonKey()
  List<WardrobeReportCandidate> get candidates {
    if (_candidates is EqualUnmodifiableListView) return _candidates;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_candidates);
  }

  @override
  String toString() {
    return 'WardrobeReport(verb: $verb, reason: $reason, coverage: $coverage, candidates: $candidates)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$WardrobeReportImpl &&
            (identical(other.verb, verb) || other.verb == verb) &&
            (identical(other.reason, reason) || other.reason == reason) &&
            (identical(other.coverage, coverage) ||
                other.coverage == coverage) &&
            const DeepCollectionEquality().equals(
              other._candidates,
              _candidates,
            ));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    verb,
    reason,
    coverage,
    const DeepCollectionEquality().hash(_candidates),
  );

  /// Create a copy of WardrobeReport
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$WardrobeReportImplCopyWith<_$WardrobeReportImpl> get copyWith =>
      __$$WardrobeReportImplCopyWithImpl<_$WardrobeReportImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$WardrobeReportImplToJson(this);
  }
}

abstract class _WardrobeReport implements WardrobeReport {
  const factory _WardrobeReport({
    required final String verb,
    final String reason,
    required final WardrobeCoverage coverage,
    final List<WardrobeReportCandidate> candidates,
  }) = _$WardrobeReportImpl;

  factory _WardrobeReport.fromJson(Map<String, dynamic> json) =
      _$WardrobeReportImpl.fromJson;

  @override
  String get verb;
  @override
  String get reason;
  @override
  WardrobeCoverage get coverage;
  @override
  List<WardrobeReportCandidate> get candidates;

  /// Create a copy of WardrobeReport
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$WardrobeReportImplCopyWith<_$WardrobeReportImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
