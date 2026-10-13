import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/features/admin/ui/widgets/admin_form_helpers.dart';

// AdminShell's side menu uses context.go, which skips PopScope; it relies on
// adminUnsavedChanges mirroring the mounted guard's dirty flag.
void main() {
  testWidgets('adminUnsavedChanges tracks the mounted guard', (tester) async {
    Widget guard(bool dirty) => MaterialApp(
      home: AdminUnsavedGuard(dirty: dirty, child: const SizedBox()),
    );

    await tester.pumpWidget(guard(false));
    expect(adminUnsavedChanges.value, isFalse);

    await tester.pumpWidget(guard(true));
    expect(adminUnsavedChanges.value, isTrue);

    await tester.pumpWidget(const MaterialApp(home: SizedBox()));
    expect(adminUnsavedChanges.value, isFalse);
  });
}
