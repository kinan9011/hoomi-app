// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'user_preferences.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
  'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models',
);

UserPreferences _$UserPreferencesFromJson(Map<String, dynamic> json) {
  return _UserPreferences.fromJson(json);
}

/// @nodoc
mixin _$UserPreferences {
  String get locale => throw _privateConstructorUsedError;
  String get currency =>
      throw _privateConstructorUsedError; // The server never sends null since PF1; the default stays as a cheap guard.
  @JsonKey(name: 'enabled_modules')
  List<String> get enabledModules => throw _privateConstructorUsedError;
  @JsonKey(name: 'dashboard_layout')
  Map<String, dynamic> get dashboardLayout =>
      throw _privateConstructorUsedError;

  /// Serializes this UserPreferences to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of UserPreferences
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $UserPreferencesCopyWith<UserPreferences> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $UserPreferencesCopyWith<$Res> {
  factory $UserPreferencesCopyWith(
    UserPreferences value,
    $Res Function(UserPreferences) then,
  ) = _$UserPreferencesCopyWithImpl<$Res, UserPreferences>;
  @useResult
  $Res call({
    String locale,
    String currency,
    @JsonKey(name: 'enabled_modules') List<String> enabledModules,
    @JsonKey(name: 'dashboard_layout') Map<String, dynamic> dashboardLayout,
  });
}

/// @nodoc
class _$UserPreferencesCopyWithImpl<$Res, $Val extends UserPreferences>
    implements $UserPreferencesCopyWith<$Res> {
  _$UserPreferencesCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of UserPreferences
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? locale = null,
    Object? currency = null,
    Object? enabledModules = null,
    Object? dashboardLayout = null,
  }) {
    return _then(
      _value.copyWith(
            locale: null == locale
                ? _value.locale
                : locale // ignore: cast_nullable_to_non_nullable
                      as String,
            currency: null == currency
                ? _value.currency
                : currency // ignore: cast_nullable_to_non_nullable
                      as String,
            enabledModules: null == enabledModules
                ? _value.enabledModules
                : enabledModules // ignore: cast_nullable_to_non_nullable
                      as List<String>,
            dashboardLayout: null == dashboardLayout
                ? _value.dashboardLayout
                : dashboardLayout // ignore: cast_nullable_to_non_nullable
                      as Map<String, dynamic>,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$UserPreferencesImplCopyWith<$Res>
    implements $UserPreferencesCopyWith<$Res> {
  factory _$$UserPreferencesImplCopyWith(
    _$UserPreferencesImpl value,
    $Res Function(_$UserPreferencesImpl) then,
  ) = __$$UserPreferencesImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    String locale,
    String currency,
    @JsonKey(name: 'enabled_modules') List<String> enabledModules,
    @JsonKey(name: 'dashboard_layout') Map<String, dynamic> dashboardLayout,
  });
}

/// @nodoc
class __$$UserPreferencesImplCopyWithImpl<$Res>
    extends _$UserPreferencesCopyWithImpl<$Res, _$UserPreferencesImpl>
    implements _$$UserPreferencesImplCopyWith<$Res> {
  __$$UserPreferencesImplCopyWithImpl(
    _$UserPreferencesImpl _value,
    $Res Function(_$UserPreferencesImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of UserPreferences
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? locale = null,
    Object? currency = null,
    Object? enabledModules = null,
    Object? dashboardLayout = null,
  }) {
    return _then(
      _$UserPreferencesImpl(
        locale: null == locale
            ? _value.locale
            : locale // ignore: cast_nullable_to_non_nullable
                  as String,
        currency: null == currency
            ? _value.currency
            : currency // ignore: cast_nullable_to_non_nullable
                  as String,
        enabledModules: null == enabledModules
            ? _value._enabledModules
            : enabledModules // ignore: cast_nullable_to_non_nullable
                  as List<String>,
        dashboardLayout: null == dashboardLayout
            ? _value._dashboardLayout
            : dashboardLayout // ignore: cast_nullable_to_non_nullable
                  as Map<String, dynamic>,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$UserPreferencesImpl implements _UserPreferences {
  const _$UserPreferencesImpl({
    required this.locale,
    required this.currency,
    @JsonKey(name: 'enabled_modules')
    final List<String> enabledModules = const <String>[],
    @JsonKey(name: 'dashboard_layout')
    final Map<String, dynamic> dashboardLayout = const <String, dynamic>{},
  }) : _enabledModules = enabledModules,
       _dashboardLayout = dashboardLayout;

  factory _$UserPreferencesImpl.fromJson(Map<String, dynamic> json) =>
      _$$UserPreferencesImplFromJson(json);

  @override
  final String locale;
  @override
  final String currency;
  // The server never sends null since PF1; the default stays as a cheap guard.
  final List<String> _enabledModules;
  // The server never sends null since PF1; the default stays as a cheap guard.
  @override
  @JsonKey(name: 'enabled_modules')
  List<String> get enabledModules {
    if (_enabledModules is EqualUnmodifiableListView) return _enabledModules;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_enabledModules);
  }

  final Map<String, dynamic> _dashboardLayout;
  @override
  @JsonKey(name: 'dashboard_layout')
  Map<String, dynamic> get dashboardLayout {
    if (_dashboardLayout is EqualUnmodifiableMapView) return _dashboardLayout;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableMapView(_dashboardLayout);
  }

  @override
  String toString() {
    return 'UserPreferences(locale: $locale, currency: $currency, enabledModules: $enabledModules, dashboardLayout: $dashboardLayout)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$UserPreferencesImpl &&
            (identical(other.locale, locale) || other.locale == locale) &&
            (identical(other.currency, currency) ||
                other.currency == currency) &&
            const DeepCollectionEquality().equals(
              other._enabledModules,
              _enabledModules,
            ) &&
            const DeepCollectionEquality().equals(
              other._dashboardLayout,
              _dashboardLayout,
            ));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    locale,
    currency,
    const DeepCollectionEquality().hash(_enabledModules),
    const DeepCollectionEquality().hash(_dashboardLayout),
  );

  /// Create a copy of UserPreferences
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$UserPreferencesImplCopyWith<_$UserPreferencesImpl> get copyWith =>
      __$$UserPreferencesImplCopyWithImpl<_$UserPreferencesImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$UserPreferencesImplToJson(this);
  }
}

abstract class _UserPreferences implements UserPreferences {
  const factory _UserPreferences({
    required final String locale,
    required final String currency,
    @JsonKey(name: 'enabled_modules') final List<String> enabledModules,
    @JsonKey(name: 'dashboard_layout')
    final Map<String, dynamic> dashboardLayout,
  }) = _$UserPreferencesImpl;

  factory _UserPreferences.fromJson(Map<String, dynamic> json) =
      _$UserPreferencesImpl.fromJson;

  @override
  String get locale;
  @override
  String get currency; // The server never sends null since PF1; the default stays as a cheap guard.
  @override
  @JsonKey(name: 'enabled_modules')
  List<String> get enabledModules;
  @override
  @JsonKey(name: 'dashboard_layout')
  Map<String, dynamic> get dashboardLayout;

  /// Create a copy of UserPreferences
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$UserPreferencesImplCopyWith<_$UserPreferencesImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
