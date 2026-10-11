// ignore_for_file: invalid_annotation_target

import 'package:freezed_annotation/freezed_annotation.dart';

part 'user_preferences.freezed.dart';
part 'user_preferences.g.dart';

@freezed
class UserPreferences with _$UserPreferences {
  const factory UserPreferences({
    required String locale,
    required String currency,
    @JsonKey(name: 'enabled_modules') required List<String> enabledModules,
    @JsonKey(name: 'dashboard_layout')
    @Default(<String, dynamic>{})
    Map<String, dynamic> dashboardLayout,
  }) = _UserPreferences;

  factory UserPreferences.fromJson(Map<String, dynamic> json) =>
      _$UserPreferencesFromJson(json);
}
