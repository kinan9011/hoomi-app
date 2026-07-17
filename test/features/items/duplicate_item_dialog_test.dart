// ignore_for_file: avoid_print

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

// ---------------------------------------------------------------------------
// Stub: DuplicateItemDialog
// This stub mirrors the constructor signature of the real widget that will be
// created in Plan 05.  Replace this stub class (and update the import) once
// the real widget ships.  Test bodies require zero edits at that point.
// ---------------------------------------------------------------------------

typedef _OnConfirmCallback =
    void Function(
      bool copyMaintenance,
      bool copyAttachments,
      bool copyCustomFields,
    );

class DuplicateItemDialog extends StatefulWidget {
  const DuplicateItemDialog({
    super.key,
    required this.onConfirm,
    this.isSubmitting = false,
  });

  final _OnConfirmCallback onConfirm;
  final bool isSubmitting;

  @override
  State<DuplicateItemDialog> createState() => _DuplicateItemDialogState();
}

class _DuplicateItemDialogState extends State<DuplicateItemDialog> {
  bool _copyMaintenance = true;
  bool _copyAttachments = true;
  bool _copyCustomFields = true;

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: const Text('Duplicate Item'),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          CheckboxListTile(
            key: const Key('copyMaintenance'),
            title: const Text('Copy Maintenance'),
            value: _copyMaintenance,
            onChanged: widget.isSubmitting
                ? null
                : (v) => setState(() => _copyMaintenance = v ?? true),
          ),
          CheckboxListTile(
            key: const Key('copyAttachments'),
            title: const Text('Copy Attachments'),
            value: _copyAttachments,
            onChanged: widget.isSubmitting
                ? null
                : (v) => setState(() => _copyAttachments = v ?? true),
          ),
          CheckboxListTile(
            key: const Key('copyCustomFields'),
            title: const Text('Copy Custom Fields'),
            value: _copyCustomFields,
            onChanged: widget.isSubmitting
                ? null
                : (v) => setState(() => _copyCustomFields = v ?? true),
          ),
        ],
      ),
      actions: [
        TextButton(
          key: const Key('cancelButton'),
          onPressed: () => Navigator.of(context).pop(),
          child: const Text('Keep Original'),
        ),
        ElevatedButton(
          key: const Key('confirmButton'),
          onPressed: widget.isSubmitting
              ? null
              : () => widget.onConfirm(
                  _copyMaintenance,
                  _copyAttachments,
                  _copyCustomFields,
                ),
          child: const Text('Duplicate Item'),
        ),
      ],
    );
  }
}

// ---------------------------------------------------------------------------
// Tests
// ---------------------------------------------------------------------------

void main() {
  group('DuplicateItemDialog', () {
    testWidgets('all 3 checkboxes default to checked on open', (tester) async {
      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(body: DuplicateItemDialog(onConfirm: (_, __, ___) {})),
        ),
      );

      final maintenanceTile = tester.widget<CheckboxListTile>(
        find.byKey(const Key('copyMaintenance')),
      );
      final attachmentsTile = tester.widget<CheckboxListTile>(
        find.byKey(const Key('copyAttachments')),
      );
      final customFieldsTile = tester.widget<CheckboxListTile>(
        find.byKey(const Key('copyCustomFields')),
      );

      expect(
        maintenanceTile.value,
        isTrue,
        reason: 'Copy Maintenance should default to checked',
      );
      expect(
        attachmentsTile.value,
        isTrue,
        reason: 'Copy Attachments should default to checked',
      );
      expect(
        customFieldsTile.value,
        isTrue,
        reason: 'Copy Custom Fields should default to checked',
      );
    });

    testWidgets('tapping Keep Original closes dialog without API call', (
      tester,
    ) async {
      bool confirmCalled = false;

      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: Builder(
              builder: (context) => ElevatedButton(
                onPressed: () => showDialog<void>(
                  context: context,
                  builder: (_) => DuplicateItemDialog(
                    onConfirm: (_, __, ___) {
                      confirmCalled = true;
                    },
                  ),
                ),
                child: const Text('Open'),
              ),
            ),
          ),
        ),
      );

      await tester.tap(find.text('Open'));
      await tester.pumpAndSettle();

      expect(find.text('Keep Original'), findsOneWidget);
      await tester.tap(find.byKey(const Key('cancelButton')));
      await tester.pumpAndSettle();

      expect(
        confirmCalled,
        isFalse,
        reason: 'onConfirm must not be called when cancel is tapped',
      );
      expect(
        find.byType(DuplicateItemDialog),
        findsNothing,
        reason: 'Dialog should be dismissed after cancel',
      );
    });

    testWidgets(
      'Duplicate Item button is disabled while isSubmitting is true',
      (tester) async {
        await tester.pumpWidget(
          MaterialApp(
            home: Scaffold(
              body: DuplicateItemDialog(
                isSubmitting: true,
                onConfirm: (_, __, ___) {},
              ),
            ),
          ),
        );

        final button = tester.widget<ElevatedButton>(
          find.byKey(const Key('confirmButton')),
        );
        expect(
          button.onPressed,
          isNull,
          reason: 'ElevatedButton.onPressed must be null when isSubmitting',
        );
      },
    );

    testWidgets('Duplicate Item button is enabled when isSubmitting is false', (
      tester,
    ) async {
      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: DuplicateItemDialog(
              isSubmitting: false,
              onConfirm: (_, __, ___) {},
            ),
          ),
        ),
      );

      final button = tester.widget<ElevatedButton>(
        find.byKey(const Key('confirmButton')),
      );
      expect(
        button.onPressed,
        isNotNull,
        reason: 'ElevatedButton.onPressed must be set when not submitting',
      );
    });

    testWidgets('tapping Duplicate Item button triggers onConfirm callback', (
      tester,
    ) async {
      bool? gotMaintenance;
      bool? gotAttachments;
      bool? gotCustomFields;

      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: DuplicateItemDialog(
              onConfirm: (m, a, c) {
                gotMaintenance = m;
                gotAttachments = a;
                gotCustomFields = c;
              },
            ),
          ),
        ),
      );

      await tester.tap(find.byKey(const Key('confirmButton')));
      await tester.pump();

      expect(gotMaintenance, isTrue);
      expect(gotAttachments, isTrue);
      expect(gotCustomFields, isTrue);
    });
  });
}
