import 'package:freezed_annotation/freezed_annotation.dart';

part 'branding_models.freezed.dart';
part 'branding_models.g.dart';

/// Branding settings returned by GET /api/v1/branding (`BrandingInfo`).
///
/// `logoUrl` is a server-relative path (`/api/v1/branding/logo`) once a
/// custom logo is uploaded; `hasCustomLogo` tells the two cases apart.
@freezed
abstract class BrandingSettings with _$BrandingSettings {
  const factory BrandingSettings({
    @Default('') String appName,
    String? logoUrl,
    @Default(false) bool hasCustomLogo,
    @Default([]) List<SupportLink> supportLinks,
    HelpLinks? helpLinks,
  }) = _BrandingSettings;

  factory BrandingSettings.fromJson(Map<String, dynamic> json) =>
      _$BrandingSettingsFromJson(json);
}

/// A support link entry in BrandingSettings (D-03).
@freezed
abstract class SupportLink with _$SupportLink {
  const factory SupportLink({
    required String label,
    required String url,
    @Default('link') String icon,
  }) = _SupportLink;

  factory SupportLink.fromJson(Map<String, dynamic> json) =>
      _$SupportLinkFromJson(json);
}

/// Help links configuration in BrandingSettings (D-03).
@freezed
abstract class HelpLinks with _$HelpLinks {
  const factory HelpLinks({
    @Default('') String documentation,
    @Default('') String reportBug,
    @Default('') String requestFeature,
  }) = _HelpLinks;

  factory HelpLinks.fromJson(Map<String, dynamic> json) =>
      _$HelpLinksFromJson(json);
}
