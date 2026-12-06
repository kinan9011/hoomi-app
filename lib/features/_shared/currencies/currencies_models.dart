// ignore_for_file: invalid_annotation_target

import 'package:freezed_annotation/freezed_annotation.dart';

part 'currencies_models.freezed.dart';
part 'currencies_models.g.dart';

/// Single supported currency as returned by GET /api/v1/currencies.
@freezed
abstract class CurrencyDto with _$CurrencyDto {
  const factory CurrencyDto({
    required String code,
    required String name,
    required String symbol,
  }) = _CurrencyDto;

  factory CurrencyDto.fromJson(Map<String, dynamic> json) =>
      _$CurrencyDtoFromJson(json);
}
