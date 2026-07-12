// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'mcp_models.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
  'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models',
);

McpConfig _$McpConfigFromJson(Map<String, dynamic> json) {
  return _McpConfig.fromJson(json);
}

/// @nodoc
mixin _$McpConfig {
  bool get enabled => throw _privateConstructorUsedError;
  String get accessLevel => throw _privateConstructorUsedError;
  bool get adminOperations => throw _privateConstructorUsedError;
  Map<String, dynamic> get modules => throw _privateConstructorUsedError;
  int get version => throw _privateConstructorUsedError;

  /// Serializes this McpConfig to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of McpConfig
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $McpConfigCopyWith<McpConfig> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $McpConfigCopyWith<$Res> {
  factory $McpConfigCopyWith(McpConfig value, $Res Function(McpConfig) then) =
      _$McpConfigCopyWithImpl<$Res, McpConfig>;
  @useResult
  $Res call({
    bool enabled,
    String accessLevel,
    bool adminOperations,
    Map<String, dynamic> modules,
    int version,
  });
}

/// @nodoc
class _$McpConfigCopyWithImpl<$Res, $Val extends McpConfig>
    implements $McpConfigCopyWith<$Res> {
  _$McpConfigCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of McpConfig
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? enabled = null,
    Object? accessLevel = null,
    Object? adminOperations = null,
    Object? modules = null,
    Object? version = null,
  }) {
    return _then(
      _value.copyWith(
            enabled: null == enabled
                ? _value.enabled
                : enabled // ignore: cast_nullable_to_non_nullable
                      as bool,
            accessLevel: null == accessLevel
                ? _value.accessLevel
                : accessLevel // ignore: cast_nullable_to_non_nullable
                      as String,
            adminOperations: null == adminOperations
                ? _value.adminOperations
                : adminOperations // ignore: cast_nullable_to_non_nullable
                      as bool,
            modules: null == modules
                ? _value.modules
                : modules // ignore: cast_nullable_to_non_nullable
                      as Map<String, dynamic>,
            version: null == version
                ? _value.version
                : version // ignore: cast_nullable_to_non_nullable
                      as int,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$McpConfigImplCopyWith<$Res>
    implements $McpConfigCopyWith<$Res> {
  factory _$$McpConfigImplCopyWith(
    _$McpConfigImpl value,
    $Res Function(_$McpConfigImpl) then,
  ) = __$$McpConfigImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    bool enabled,
    String accessLevel,
    bool adminOperations,
    Map<String, dynamic> modules,
    int version,
  });
}

/// @nodoc
class __$$McpConfigImplCopyWithImpl<$Res>
    extends _$McpConfigCopyWithImpl<$Res, _$McpConfigImpl>
    implements _$$McpConfigImplCopyWith<$Res> {
  __$$McpConfigImplCopyWithImpl(
    _$McpConfigImpl _value,
    $Res Function(_$McpConfigImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of McpConfig
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? enabled = null,
    Object? accessLevel = null,
    Object? adminOperations = null,
    Object? modules = null,
    Object? version = null,
  }) {
    return _then(
      _$McpConfigImpl(
        enabled: null == enabled
            ? _value.enabled
            : enabled // ignore: cast_nullable_to_non_nullable
                  as bool,
        accessLevel: null == accessLevel
            ? _value.accessLevel
            : accessLevel // ignore: cast_nullable_to_non_nullable
                  as String,
        adminOperations: null == adminOperations
            ? _value.adminOperations
            : adminOperations // ignore: cast_nullable_to_non_nullable
                  as bool,
        modules: null == modules
            ? _value._modules
            : modules // ignore: cast_nullable_to_non_nullable
                  as Map<String, dynamic>,
        version: null == version
            ? _value.version
            : version // ignore: cast_nullable_to_non_nullable
                  as int,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$McpConfigImpl implements _McpConfig {
  const _$McpConfigImpl({
    this.enabled = false,
    this.accessLevel = 'read',
    this.adminOperations = false,
    final Map<String, dynamic> modules = const {},
    this.version = 0,
  }) : _modules = modules;

  factory _$McpConfigImpl.fromJson(Map<String, dynamic> json) =>
      _$$McpConfigImplFromJson(json);

  @override
  @JsonKey()
  final bool enabled;
  @override
  @JsonKey()
  final String accessLevel;
  @override
  @JsonKey()
  final bool adminOperations;
  final Map<String, dynamic> _modules;
  @override
  @JsonKey()
  Map<String, dynamic> get modules {
    if (_modules is EqualUnmodifiableMapView) return _modules;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableMapView(_modules);
  }

  @override
  @JsonKey()
  final int version;

  @override
  String toString() {
    return 'McpConfig(enabled: $enabled, accessLevel: $accessLevel, adminOperations: $adminOperations, modules: $modules, version: $version)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$McpConfigImpl &&
            (identical(other.enabled, enabled) || other.enabled == enabled) &&
            (identical(other.accessLevel, accessLevel) ||
                other.accessLevel == accessLevel) &&
            (identical(other.adminOperations, adminOperations) ||
                other.adminOperations == adminOperations) &&
            const DeepCollectionEquality().equals(other._modules, _modules) &&
            (identical(other.version, version) || other.version == version));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    enabled,
    accessLevel,
    adminOperations,
    const DeepCollectionEquality().hash(_modules),
    version,
  );

  /// Create a copy of McpConfig
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$McpConfigImplCopyWith<_$McpConfigImpl> get copyWith =>
      __$$McpConfigImplCopyWithImpl<_$McpConfigImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$McpConfigImplToJson(this);
  }
}

abstract class _McpConfig implements McpConfig {
  const factory _McpConfig({
    final bool enabled,
    final String accessLevel,
    final bool adminOperations,
    final Map<String, dynamic> modules,
    final int version,
  }) = _$McpConfigImpl;

  factory _McpConfig.fromJson(Map<String, dynamic> json) =
      _$McpConfigImpl.fromJson;

  @override
  bool get enabled;
  @override
  String get accessLevel;
  @override
  bool get adminOperations;
  @override
  Map<String, dynamic> get modules;
  @override
  int get version;

  /// Create a copy of McpConfig
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$McpConfigImplCopyWith<_$McpConfigImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
