// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'user_preferences.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_UserPreferences _$UserPreferencesFromJson(Map<String, dynamic> json) =>
    _UserPreferences(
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

Map<String, dynamic> _$UserPreferencesToJson(_UserPreferences instance) =>
    <String, dynamic>{
      'locale': instance.locale,
      'currency': instance.currency,
      'enabled_modules': instance.enabledModules,
      'dashboard_layout': instance.dashboardLayout,
    };
