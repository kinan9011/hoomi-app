import 'dart:convert';
import 'dart:io';

void main() {
  final file = File('lib/l10n/app_en.arb');
  final jsonStr = file.readAsStringSync();
  final Map<String, dynamic> data = jsonDecode(jsonStr);

  data['utilitiesMeterNumberLabel'] = 'Meter Number';
  data['utilitiesMeterNumberHint'] = 'e.g. E-123456';
  data['utilitiesMeterNumberErrorLength'] = 'Meter number must be 64 characters or less';
  data['utilitiesIconOverrideLabel'] = 'Icon Override';
  data['utilitiesIconOverrideHint'] = 'Emoji or icon key';
  data['utilitiesCreateAddAnother'] = 'Create and Add Another';
  data['utilitiesMeterColorLabel'] = 'Meter Color';
  data['utilitiesMeterSelectColor'] = 'Select Color';
  data['utilitiesMeterSelectIcon'] = 'Select Icon';
  data['utilitiesMeterEmojiPickerTitle'] = 'Pick an Emoji';
  data['utilitiesTypeLabel'] = 'Type';
  data['utilitiesColorPickerTitle'] = 'Pick a Color';
  data['utilitiesMeterIconHelp'] = 'Choose an icon or emoji for this meter';

  file.writeAsStringSync(const JsonEncoder.withIndent('  ').convert(data) + '\n');
}
