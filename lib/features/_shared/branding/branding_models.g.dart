// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'branding_models.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$BrandingSettingsImpl _$$BrandingSettingsImplFromJson(
  Map<String, dynamic> json,
) => _$BrandingSettingsImpl(
  appName: json['appName'] as String? ?? '',
  logoUrl: json['logoUrl'] as String?,
  hasCustomLogo: json['hasCustomLogo'] as bool? ?? false,
  supportLinks:
      (json['supportLinks'] as List<dynamic>?)
          ?.map((e) => SupportLink.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const [],
  helpLinks: json['helpLinks'] == null
      ? null
      : HelpLinks.fromJson(json['helpLinks'] as Map<String, dynamic>),
);

Map<String, dynamic> _$$BrandingSettingsImplToJson(
  _$BrandingSettingsImpl instance,
) => <String, dynamic>{
  'appName': instance.appName,
  'logoUrl': instance.logoUrl,
  'hasCustomLogo': instance.hasCustomLogo,
  'supportLinks': instance.supportLinks,
  'helpLinks': instance.helpLinks,
};

_$SupportLinkImpl _$$SupportLinkImplFromJson(Map<String, dynamic> json) =>
    _$SupportLinkImpl(
      label: json['label'] as String,
      url: json['url'] as String,
      icon: json['icon'] as String? ?? 'link',
    );

Map<String, dynamic> _$$SupportLinkImplToJson(_$SupportLinkImpl instance) =>
    <String, dynamic>{
      'label': instance.label,
      'url': instance.url,
      'icon': instance.icon,
    };

_$HelpLinksImpl _$$HelpLinksImplFromJson(Map<String, dynamic> json) =>
    _$HelpLinksImpl(
      documentation: json['documentation'] as String? ?? '',
      reportBug: json['reportBug'] as String? ?? '',
      requestFeature: json['requestFeature'] as String? ?? '',
    );

Map<String, dynamic> _$$HelpLinksImplToJson(_$HelpLinksImpl instance) =>
    <String, dynamic>{
      'documentation': instance.documentation,
      'reportBug': instance.reportBug,
      'requestFeature': instance.requestFeature,
    };
