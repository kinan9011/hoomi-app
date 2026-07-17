import 'package:flex_color_picker/flex_color_picker.dart';
import 'package:flutter/material.dart';

/// App-wide hex color helpers. The wire contract throughout the app is an
/// opaque 6-digit `#RRGGBB` string (e.g. `'#1E88E5'`). The conversion
/// helpers normalize input on read and emit the canonical form on write.
String hoomiColorToHex(Color color) {
  final value = color.toARGB32() & 0x00FFFFFF;
  return '#${value.toRadixString(16).padLeft(6, '0').toUpperCase()}';
}

/// Parses a hex color string into an opaque 6-digit `#RRGGBB` value. Any
/// malformed, empty, or alpha-bearing input collapses to opaque black so
/// downstream widgets can render without further validation. Shorthand
/// `#RGB` strings are expanded to `#RRGGBB`.
String hexToHoomiColor(String? raw) {
  if (raw == null) return '#000000';
  var hex = raw.trim();
  if (hex.startsWith('#')) hex = hex.substring(1);
  if (hex.length == 3) {
    final expanded = hex.split('').map((c) => '$c$c').join();
    return '#${expanded.toUpperCase()}';
  }
  if (hex.length >= 6) {
    final six = hex.substring(hex.length - 6);
    final value = int.tryParse(six, radix: 16);
    if (value == null) return '#000000';
    return '#${six.toUpperCase()}';
  }
  return '#000000';
}

Color hexStringToColor(String? raw) =>
    Color(int.parse(hexToHoomiColor(raw).substring(1), radix: 16) | 0xFF000000);

/// Form field that displays a swatch + the current `#RRGGBB` value and
/// opens a `flex_color_picker` `ColorPicker` dialog on tap. Returns the
/// selected color through [onChanged] as a 6-digit uppercase hex string;
/// cancellation leaves both the value and the caller's state untouched.
class HoomiColorPickerField extends StatelessWidget {
  const HoomiColorPickerField({
    super.key,
    required this.value,
    required this.onChanged,
  });

  final String value;
  final ValueChanged<String> onChanged;

  Future<void> _openPicker(BuildContext context) async {
    final initial = hexStringToColor(value);
    final picked = await showColorPickerDialog(
      context,
      initial,
      enableOpacity: false,
      pickersEnabled: const <ColorPickerType, bool>{
        ColorPickerType.both: false,
        ColorPickerType.primary: true,
        ColorPickerType.accent: true,
        ColorPickerType.bw: true,
        ColorPickerType.custom: false,
        ColorPickerType.wheel: true,
      },
    );
    onChanged(hoomiColorToHex(picked));
  }

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () => _openPicker(context),
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 4),
        child: Row(
          children: [
            ColorIndicator(
              width: 32,
              height: 32,
              borderRadius: 6,
              color: hexStringToColor(value),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Text(value, style: Theme.of(context).textTheme.bodyMedium),
            ),
            const Icon(Icons.chevron_right),
          ],
        ),
      ),
    );
  }
}
