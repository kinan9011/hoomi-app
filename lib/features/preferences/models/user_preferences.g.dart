// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'user_preferences.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$UserPreferencesImpl _$$UserPreferencesImplFromJson(
  Map<String, dynamic> json,
) => _$UserPreferencesImpl(
  locale: json['locale'] as String,
  currency: json['currency'] as String,
  enabledModules:
      (json['enabled_modules'] as List<dynamic>?)
          ?.map((e) => e as String)
          .toList() ??
      const <String>[],
  dashboardLayout:
      json['dashboard_layout'] as Map<String, dynamic>? ??
      const <String, dynamic>{},
);

Map<String, dynamic> _$$UserPreferencesImplToJson(
  _$UserPreferencesImpl instance,
) => <String, dynamic>{
  'locale': instance.locale,
  'currency': instance.currency,
  'enabled_modules': instance.enabledModules,
  'dashboard_layout': instance.dashboardLayout,
};
