// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'branding_models.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
  'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models',
);

BrandingSettings _$BrandingSettingsFromJson(Map<String, dynamic> json) {
  return _BrandingSettings.fromJson(json);
}

/// @nodoc
mixin _$BrandingSettings {
  String get appName => throw _privateConstructorUsedError;
  String? get logoUrl => throw _privateConstructorUsedError;
  bool get hasCustomLogo => throw _privateConstructorUsedError;
  List<SupportLink> get supportLinks => throw _privateConstructorUsedError;
  HelpLinks? get helpLinks => throw _privateConstructorUsedError;

  /// Serializes this BrandingSettings to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of BrandingSettings
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $BrandingSettingsCopyWith<BrandingSettings> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $BrandingSettingsCopyWith<$Res> {
  factory $BrandingSettingsCopyWith(
    BrandingSettings value,
    $Res Function(BrandingSettings) then,
  ) = _$BrandingSettingsCopyWithImpl<$Res, BrandingSettings>;
  @useResult
  $Res call({
    String appName,
    String? logoUrl,
    bool hasCustomLogo,
    List<SupportLink> supportLinks,
    HelpLinks? helpLinks,
  });

  $HelpLinksCopyWith<$Res>? get helpLinks;
}

/// @nodoc
class _$BrandingSettingsCopyWithImpl<$Res, $Val extends BrandingSettings>
    implements $BrandingSettingsCopyWith<$Res> {
  _$BrandingSettingsCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of BrandingSettings
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? appName = null,
    Object? logoUrl = freezed,
    Object? hasCustomLogo = null,
    Object? supportLinks = null,
    Object? helpLinks = freezed,
  }) {
    return _then(
      _value.copyWith(
            appName: null == appName
                ? _value.appName
                : appName // ignore: cast_nullable_to_non_nullable
                      as String,
            logoUrl: freezed == logoUrl
                ? _value.logoUrl
                : logoUrl // ignore: cast_nullable_to_non_nullable
                      as String?,
            hasCustomLogo: null == hasCustomLogo
                ? _value.hasCustomLogo
                : hasCustomLogo // ignore: cast_nullable_to_non_nullable
                      as bool,
            supportLinks: null == supportLinks
                ? _value.supportLinks
                : supportLinks // ignore: cast_nullable_to_non_nullable
                      as List<SupportLink>,
            helpLinks: freezed == helpLinks
                ? _value.helpLinks
                : helpLinks // ignore: cast_nullable_to_non_nullable
                      as HelpLinks?,
          )
          as $Val,
    );
  }

  /// Create a copy of BrandingSettings
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $HelpLinksCopyWith<$Res>? get helpLinks {
    if (_value.helpLinks == null) {
      return null;
    }

    return $HelpLinksCopyWith<$Res>(_value.helpLinks!, (value) {
      return _then(_value.copyWith(helpLinks: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$BrandingSettingsImplCopyWith<$Res>
    implements $BrandingSettingsCopyWith<$Res> {
  factory _$$BrandingSettingsImplCopyWith(
    _$BrandingSettingsImpl value,
    $Res Function(_$BrandingSettingsImpl) then,
  ) = __$$BrandingSettingsImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    String appName,
    String? logoUrl,
    bool hasCustomLogo,
    List<SupportLink> supportLinks,
    HelpLinks? helpLinks,
  });

  @override
  $HelpLinksCopyWith<$Res>? get helpLinks;
}

/// @nodoc
class __$$BrandingSettingsImplCopyWithImpl<$Res>
    extends _$BrandingSettingsCopyWithImpl<$Res, _$BrandingSettingsImpl>
    implements _$$BrandingSettingsImplCopyWith<$Res> {
  __$$BrandingSettingsImplCopyWithImpl(
    _$BrandingSettingsImpl _value,
    $Res Function(_$BrandingSettingsImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of BrandingSettings
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? appName = null,
    Object? logoUrl = freezed,
    Object? hasCustomLogo = null,
    Object? supportLinks = null,
    Object? helpLinks = freezed,
  }) {
    return _then(
      _$BrandingSettingsImpl(
        appName: null == appName
            ? _value.appName
            : appName // ignore: cast_nullable_to_non_nullable
                  as String,
        logoUrl: freezed == logoUrl
            ? _value.logoUrl
            : logoUrl // ignore: cast_nullable_to_non_nullable
                  as String?,
        hasCustomLogo: null == hasCustomLogo
            ? _value.hasCustomLogo
            : hasCustomLogo // ignore: cast_nullable_to_non_nullable
                  as bool,
        supportLinks: null == supportLinks
            ? _value._supportLinks
            : supportLinks // ignore: cast_nullable_to_non_nullable
                  as List<SupportLink>,
        helpLinks: freezed == helpLinks
            ? _value.helpLinks
            : helpLinks // ignore: cast_nullable_to_non_nullable
                  as HelpLinks?,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$BrandingSettingsImpl implements _BrandingSettings {
  const _$BrandingSettingsImpl({
    this.appName = '',
    this.logoUrl,
    this.hasCustomLogo = false,
    final List<SupportLink> supportLinks = const [],
    this.helpLinks,
  }) : _supportLinks = supportLinks;

  factory _$BrandingSettingsImpl.fromJson(Map<String, dynamic> json) =>
      _$$BrandingSettingsImplFromJson(json);

  @override
  @JsonKey()
  final String appName;
  @override
  final String? logoUrl;
  @override
  @JsonKey()
  final bool hasCustomLogo;
  final List<SupportLink> _supportLinks;
  @override
  @JsonKey()
  List<SupportLink> get supportLinks {
    if (_supportLinks is EqualUnmodifiableListView) return _supportLinks;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_supportLinks);
  }

  @override
  final HelpLinks? helpLinks;

  @override
  String toString() {
    return 'BrandingSettings(appName: $appName, logoUrl: $logoUrl, hasCustomLogo: $hasCustomLogo, supportLinks: $supportLinks, helpLinks: $helpLinks)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$BrandingSettingsImpl &&
            (identical(other.appName, appName) || other.appName == appName) &&
            (identical(other.logoUrl, logoUrl) || other.logoUrl == logoUrl) &&
            (identical(other.hasCustomLogo, hasCustomLogo) ||
                other.hasCustomLogo == hasCustomLogo) &&
            const DeepCollectionEquality().equals(
              other._supportLinks,
              _supportLinks,
            ) &&
            (identical(other.helpLinks, helpLinks) ||
                other.helpLinks == helpLinks));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    appName,
    logoUrl,
    hasCustomLogo,
    const DeepCollectionEquality().hash(_supportLinks),
    helpLinks,
  );

  /// Create a copy of BrandingSettings
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$BrandingSettingsImplCopyWith<_$BrandingSettingsImpl> get copyWith =>
      __$$BrandingSettingsImplCopyWithImpl<_$BrandingSettingsImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$BrandingSettingsImplToJson(this);
  }
}

abstract class _BrandingSettings implements BrandingSettings {
  const factory _BrandingSettings({
    final String appName,
    final String? logoUrl,
    final bool hasCustomLogo,
    final List<SupportLink> supportLinks,
    final HelpLinks? helpLinks,
  }) = _$BrandingSettingsImpl;

  factory _BrandingSettings.fromJson(Map<String, dynamic> json) =
      _$BrandingSettingsImpl.fromJson;

  @override
  String get appName;
  @override
  String? get logoUrl;
  @override
  bool get hasCustomLogo;
  @override
  List<SupportLink> get supportLinks;
  @override
  HelpLinks? get helpLinks;

  /// Create a copy of BrandingSettings
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$BrandingSettingsImplCopyWith<_$BrandingSettingsImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

SupportLink _$SupportLinkFromJson(Map<String, dynamic> json) {
  return _SupportLink.fromJson(json);
}

/// @nodoc
mixin _$SupportLink {
  String get label => throw _privateConstructorUsedError;
  String get url => throw _privateConstructorUsedError;
  String get icon => throw _privateConstructorUsedError;

  /// Serializes this SupportLink to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of SupportLink
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $SupportLinkCopyWith<SupportLink> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $SupportLinkCopyWith<$Res> {
  factory $SupportLinkCopyWith(
    SupportLink value,
    $Res Function(SupportLink) then,
  ) = _$SupportLinkCopyWithImpl<$Res, SupportLink>;
  @useResult
  $Res call({String label, String url, String icon});
}

/// @nodoc
class _$SupportLinkCopyWithImpl<$Res, $Val extends SupportLink>
    implements $SupportLinkCopyWith<$Res> {
  _$SupportLinkCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of SupportLink
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? label = null, Object? url = null, Object? icon = null}) {
    return _then(
      _value.copyWith(
            label: null == label
                ? _value.label
                : label // ignore: cast_nullable_to_non_nullable
                      as String,
            url: null == url
                ? _value.url
                : url // ignore: cast_nullable_to_non_nullable
                      as String,
            icon: null == icon
                ? _value.icon
                : icon // ignore: cast_nullable_to_non_nullable
                      as String,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$SupportLinkImplCopyWith<$Res>
    implements $SupportLinkCopyWith<$Res> {
  factory _$$SupportLinkImplCopyWith(
    _$SupportLinkImpl value,
    $Res Function(_$SupportLinkImpl) then,
  ) = __$$SupportLinkImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({String label, String url, String icon});
}

/// @nodoc
class __$$SupportLinkImplCopyWithImpl<$Res>
    extends _$SupportLinkCopyWithImpl<$Res, _$SupportLinkImpl>
    implements _$$SupportLinkImplCopyWith<$Res> {
  __$$SupportLinkImplCopyWithImpl(
    _$SupportLinkImpl _value,
    $Res Function(_$SupportLinkImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of SupportLink
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? label = null, Object? url = null, Object? icon = null}) {
    return _then(
      _$SupportLinkImpl(
        label: null == label
            ? _value.label
            : label // ignore: cast_nullable_to_non_nullable
                  as String,
        url: null == url
            ? _value.url
            : url // ignore: cast_nullable_to_non_nullable
                  as String,
        icon: null == icon
            ? _value.icon
            : icon // ignore: cast_nullable_to_non_nullable
                  as String,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$SupportLinkImpl implements _SupportLink {
  const _$SupportLinkImpl({
    required this.label,
    required this.url,
    this.icon = 'link',
  });

  factory _$SupportLinkImpl.fromJson(Map<String, dynamic> json) =>
      _$$SupportLinkImplFromJson(json);

  @override
  final String label;
  @override
  final String url;
  @override
  @JsonKey()
  final String icon;

  @override
  String toString() {
    return 'SupportLink(label: $label, url: $url, icon: $icon)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$SupportLinkImpl &&
            (identical(other.label, label) || other.label == label) &&
            (identical(other.url, url) || other.url == url) &&
            (identical(other.icon, icon) || other.icon == icon));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, label, url, icon);

  /// Create a copy of SupportLink
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$SupportLinkImplCopyWith<_$SupportLinkImpl> get copyWith =>
      __$$SupportLinkImplCopyWithImpl<_$SupportLinkImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$SupportLinkImplToJson(this);
  }
}

abstract class _SupportLink implements SupportLink {
  const factory _SupportLink({
    required final String label,
    required final String url,
    final String icon,
  }) = _$SupportLinkImpl;

  factory _SupportLink.fromJson(Map<String, dynamic> json) =
      _$SupportLinkImpl.fromJson;

  @override
  String get label;
  @override
  String get url;
  @override
  String get icon;

  /// Create a copy of SupportLink
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$SupportLinkImplCopyWith<_$SupportLinkImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

HelpLinks _$HelpLinksFromJson(Map<String, dynamic> json) {
  return _HelpLinks.fromJson(json);
}

/// @nodoc
mixin _$HelpLinks {
  String get documentation => throw _privateConstructorUsedError;
  String get reportBug => throw _privateConstructorUsedError;
  String get requestFeature => throw _privateConstructorUsedError;

  /// Serializes this HelpLinks to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of HelpLinks
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $HelpLinksCopyWith<HelpLinks> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $HelpLinksCopyWith<$Res> {
  factory $HelpLinksCopyWith(HelpLinks value, $Res Function(HelpLinks) then) =
      _$HelpLinksCopyWithImpl<$Res, HelpLinks>;
  @useResult
  $Res call({String documentation, String reportBug, String requestFeature});
}

/// @nodoc
class _$HelpLinksCopyWithImpl<$Res, $Val extends HelpLinks>
    implements $HelpLinksCopyWith<$Res> {
  _$HelpLinksCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of HelpLinks
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? documentation = null,
    Object? reportBug = null,
    Object? requestFeature = null,
  }) {
    return _then(
      _value.copyWith(
            documentation: null == documentation
                ? _value.documentation
                : documentation // ignore: cast_nullable_to_non_nullable
                      as String,
            reportBug: null == reportBug
                ? _value.reportBug
                : reportBug // ignore: cast_nullable_to_non_nullable
                      as String,
            requestFeature: null == requestFeature
                ? _value.requestFeature
                : requestFeature // ignore: cast_nullable_to_non_nullable
                      as String,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$HelpLinksImplCopyWith<$Res>
    implements $HelpLinksCopyWith<$Res> {
  factory _$$HelpLinksImplCopyWith(
    _$HelpLinksImpl value,
    $Res Function(_$HelpLinksImpl) then,
  ) = __$$HelpLinksImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({String documentation, String reportBug, String requestFeature});
}

/// @nodoc
class __$$HelpLinksImplCopyWithImpl<$Res>
    extends _$HelpLinksCopyWithImpl<$Res, _$HelpLinksImpl>
    implements _$$HelpLinksImplCopyWith<$Res> {
  __$$HelpLinksImplCopyWithImpl(
    _$HelpLinksImpl _value,
    $Res Function(_$HelpLinksImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of HelpLinks
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? documentation = null,
    Object? reportBug = null,
    Object? requestFeature = null,
  }) {
    return _then(
      _$HelpLinksImpl(
        documentation: null == documentation
            ? _value.documentation
            : documentation // ignore: cast_nullable_to_non_nullable
                  as String,
        reportBug: null == reportBug
            ? _value.reportBug
            : reportBug // ignore: cast_nullable_to_non_nullable
                  as String,
        requestFeature: null == requestFeature
            ? _value.requestFeature
            : requestFeature // ignore: cast_nullable_to_non_nullable
                  as String,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$HelpLinksImpl implements _HelpLinks {
  const _$HelpLinksImpl({
    this.documentation = '',
    this.reportBug = '',
    this.requestFeature = '',
  });

  factory _$HelpLinksImpl.fromJson(Map<String, dynamic> json) =>
      _$$HelpLinksImplFromJson(json);

  @override
  @JsonKey()
  final String documentation;
  @override
  @JsonKey()
  final String reportBug;
  @override
  @JsonKey()
  final String requestFeature;

  @override
  String toString() {
    return 'HelpLinks(documentation: $documentation, reportBug: $reportBug, requestFeature: $requestFeature)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$HelpLinksImpl &&
            (identical(other.documentation, documentation) ||
                other.documentation == documentation) &&
            (identical(other.reportBug, reportBug) ||
                other.reportBug == reportBug) &&
            (identical(other.requestFeature, requestFeature) ||
                other.requestFeature == requestFeature));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode =>
      Object.hash(runtimeType, documentation, reportBug, requestFeature);

  /// Create a copy of HelpLinks
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$HelpLinksImplCopyWith<_$HelpLinksImpl> get copyWith =>
      __$$HelpLinksImplCopyWithImpl<_$HelpLinksImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$HelpLinksImplToJson(this);
  }
}

abstract class _HelpLinks implements HelpLinks {
  const factory _HelpLinks({
    final String documentation,
    final String reportBug,
    final String requestFeature,
  }) = _$HelpLinksImpl;

  factory _HelpLinks.fromJson(Map<String, dynamic> json) =
      _$HelpLinksImpl.fromJson;

  @override
  String get documentation;
  @override
  String get reportBug;
  @override
  String get requestFeature;

  /// Create a copy of HelpLinks
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$HelpLinksImplCopyWith<_$HelpLinksImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
