// ignore_for_file: invalid_annotation_target

import 'package:freezed_annotation/freezed_annotation.dart';

part 'user_preferences.freezed.dart';
part 'user_preferences.g.dart';

@freezed
abstract class UserPreferences with _$UserPreferences {
  const factory UserPreferences({
    required String locale,
    required String currency,
    // The server never sends null since PF1; the default stays as a cheap guard.
    @JsonKey(name: 'enabled_modules')
    @Default(<String>[])
    List<String> enabledModules,
    @JsonKey(name: 'dashboard_layout')
    @Default(<String, dynamic>{})
    Map<String, dynamic> dashboardLayout,
  }) = _UserPreferences;

  factory UserPreferences.fromJson(Map<String, dynamic> json) =>
      _$UserPreferencesFromJson(json);
}
