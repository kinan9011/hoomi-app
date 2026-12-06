// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'branding_models.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_BrandingSettings _$BrandingSettingsFromJson(Map<String, dynamic> json) =>
    _BrandingSettings(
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

Map<String, dynamic> _$BrandingSettingsToJson(_BrandingSettings instance) =>
    <String, dynamic>{
      'appName': instance.appName,
      'logoUrl': instance.logoUrl,
      'hasCustomLogo': instance.hasCustomLogo,
      'supportLinks': instance.supportLinks,
      'helpLinks': instance.helpLinks,
    };

_SupportLink _$SupportLinkFromJson(Map<String, dynamic> json) => _SupportLink(
  label: json['label'] as String,
  url: json['url'] as String,
  icon: json['icon'] as String? ?? 'link',
);

Map<String, dynamic> _$SupportLinkToJson(_SupportLink instance) =>
    <String, dynamic>{
      'label': instance.label,
      'url': instance.url,
      'icon': instance.icon,
    };

_HelpLinks _$HelpLinksFromJson(Map<String, dynamic> json) => _HelpLinks(
  documentation: json['documentation'] as String? ?? '',
  reportBug: json['reportBug'] as String? ?? '',
  requestFeature: json['requestFeature'] as String? ?? '',
);

Map<String, dynamic> _$HelpLinksToJson(_HelpLinks instance) =>
    <String, dynamic>{
      'documentation': instance.documentation,
      'reportBug': instance.reportBug,
      'requestFeature': instance.requestFeature,
    };
