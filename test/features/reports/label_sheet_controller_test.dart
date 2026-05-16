import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
// ignore: unused_import
import 'package:hoomi_app/features/reports/ui/controllers/label_sheet_controller.dart';

void main() {
  late ProviderContainer container;

  setUp(() {
    container = ProviderContainer();
  });
  tearDown(() {
    container.dispose();
  });

  test('RPT-03: generate() produces PNG bytes and triggers share', () async {
    fail('RPT-03: not implemented — will pass after plan 03');
  });
}
