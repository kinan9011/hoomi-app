import 'package:flutter/material.dart';
import '../../../../core/theme/hoomi_colors.dart';
import '../../models/utilities_models.dart';

const meterIconPool = <String, IconData>{
  'bolt': Icons.bolt,
  'fire': Icons.local_fire_department,
  'water': Icons.water_drop,
  'thermostat': Icons.thermostat,
  'devices': Icons.devices_other,
  'electric_meter': Icons.electric_meter,
  'gas_meter': Icons.gas_meter,
  'heat_pump': Icons.heat_pump,
  'solar': Icons.solar_power,
  'wind': Icons.wind_power,
  'battery': Icons.battery_charging_full,
  'power': Icons.power,
};

class MeterIconData {
  final String iconKey;
  final String? colorHex;

  const MeterIconData(this.iconKey, this.colorHex);

  static MeterIconData parse(String? value) {
    if (value == null || value.trim().isEmpty) {
      return const MeterIconData('', null);
    }
    final parts = value.split('|');
    if (parts.length >= 2) {
      return MeterIconData(parts[0], parts[1]);
    }
    return MeterIconData(parts[0], null);
  }

  String encode() {
    if (colorHex == null || colorHex!.isEmpty) return iconKey;
    return '$iconKey|$colorHex';
  }

  Color? getColor() {
    if (colorHex == null || colorHex!.isEmpty) return null;
    final hexCode = colorHex!.replaceAll('#', '');
    if (hexCode.length == 6) {
      return Color(int.parse('FF$hexCode', radix: 16));
    }
    if (hexCode.length == 8) {
      return Color(int.parse(hexCode, radix: 16));
    }
    return null;
  }
}

/// Helper to render the appropriate Icon or Text for a meter's icon override
Widget buildMeterIconWidget(String iconKey, {double size = 20, Color? color}) {
  if (meterIconPool.containsKey(iconKey)) {
    return Icon(meterIconPool[iconKey], size: size, color: color);
  }
  // It's likely an emoji
  return Text(
    iconKey,
    style: TextStyle(fontSize: size, color: color),
    textAlign: TextAlign.center,
  );
}

/// Returns the default color for a [MeterType].
Color meterTypeDefaultColor(HoomiColors colors, MeterType type) =>
    switch (type) {
      MeterType.electricity => colors.warning,
      MeterType.gas => colors.danger,
      MeterType.water => colors.info,
      MeterType.heating => colors.warning,
      MeterType.heat => colors.warning,
      MeterType.solar => colors.success,
      MeterType.other => colors.inkMuted,
    };
