// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'currencies_models.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_CurrencyDto _$CurrencyDtoFromJson(Map<String, dynamic> json) => _CurrencyDto(
  code: json['code'] as String,
  name: json['name'] as String,
  symbol: json['symbol'] as String,
);

Map<String, dynamic> _$CurrencyDtoToJson(_CurrencyDto instance) =>
    <String, dynamic>{
      'code': instance.code,
      'name': instance.name,
      'symbol': instance.symbol,
    };
