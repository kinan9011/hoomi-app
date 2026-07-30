## Task 13: Build ExportDialog widget

**Files:**
- Create: `lib/features/expenses/ui/widgets/export_dialog.dart`
- Test: `test/features/expenses/ui/widgets/export_dialog_test.dart`

**Interfaces:**
- `showExportDialog(BuildContext, {required TransactionQuery filters, List<String>? selectedIds})` → opens a Material dialog that calls `repository.exportTransactionsCsv(...)` and surfaces the result.

- [ ] **Step 1: Write failing test**

```dart
// test/features/expenses/ui/widgets/export_dialog_test.dart
import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/core/theme/hoomi_colors.dart';
import 'package:hoomi_app/features/expenses/data/expenses_repository.dart';
import 'package:hoomi_app/features/expenses/models/expenses_models.dart';
import 'package:hoomi_app/features/expenses/models/transaction_query.dart';
import 'package:hoomi_app/features/expenses/ui/widgets/export_dialog.dart';
import 'package:hoomi_app/l10n/app_localizations.dart';
import 'package:mocktail/mocktail.dart';

class _MockRepo extends Mock implements ExpensesRepository {}

void main() {
  late _MockRepo repo;
  setUp(() {
    repo = _MockRepo();
    registerFallbackValue(<String, dynamic>{});
  });

  testWidgets('export button calls repository with filters', (tester) async {
    when(() => repo.exportTransactionsCsv(
          query: any(named: 'query'),
          cancelToken: any(named: 'cancelToken'),
        )).thenAnswer((_) async => 'a,b\n1,2');
    await tester.pumpWidget(ProviderScope(
      overrides: [expensesRepositoryProvider.overrideWithValue(repo)],
      child: MaterialApp(
        theme: ThemeData(extensions: [HoomiColors.light]),
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        locale: const Locale('en'),
        home: Builder(
          builder: (ctx) => ElevatedButton(
            onPressed: () => showExportDialog(
              ctx,
              filters: TransactionQuery.empty().copyWith(accountId: 'a1'),
            ),
            child: const Text('open'),
          ),
        ),
      ),
    ));
    await tester.tap(find.text('open'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Export'));
    await tester.pumpAndSettle();
    verify(() => repo.exportTransactionsCsv(
          query: any(named: 'query'),
          cancelToken: any(named: 'cancelToken'),
        )).called(1);
  });
}
```

- [ ] **Step 2: Run test to verify it fails**

Run: `cd /home/kinan/Other/Develope/hoomi_app && flutter test test/features/expenses/ui/widgets/export_dialog_test.dart`
Expected: FAIL — file does not exist.

- [ ] **Step 3: Implement dialog**

```dart
// lib/features/expenses/ui/widgets/export_dialog.dart
import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/logging/logs.dart';
import '../../data/expenses_repository.dart';
import '../../models/transaction_query.dart';

Future<void> showExportDialog(
  BuildContext context, {
  required TransactionQuery filters,
  List<String>? selectedIds,
}) async {
  await showDialog<void>(
    context: context,
    builder: (ctx) => Consumer(
      builder: (context, ref, _) {
        return AlertDialog(
          title: const Text('Export transactions'),
          content: Text(
            selectedIds == null || selectedIds.isEmpty
                ? 'Export all matching transactions to CSV?'
                : 'Export ${selectedIds.length} selected transactions to CSV?',
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(ctx).pop(),
              child: const Text('Cancel'),
            ),
            FilledButton(
              onPressed: () async {
                final query = selectedIds == null || selectedIds.isEmpty
                    ? filters.toApiJson()
                    : {...filters.toApiJson(), 'ids': selectedIds};
                try {
                  await ref
                      .read(expensesRepositoryProvider)
                      .exportTransactionsCsv(query: query);
                } catch (error, st) {
                  printError(error, st, '[ExportDialog] export failed');
                }
                if (ctx.mounted) Navigator.of(ctx).pop();
              },
              child: const Text('Export'),
            ),
          ],
        );
      },
    ),
  );
}
```

- [ ] **Step 4: Run test to verify it passes**

Run: `cd /home/kinan/Other/Develope/hoomi_app && flutter test test/features/expenses/ui/widgets/export_dialog_test.dart`
Expected: PASS.

- [ ] **Step 5: Commit**

```bash
git add lib/features/expenses/ui/widgets/export_dialog.dart test/features/expenses/ui/widgets/export_dialog_test.dart
git commit -m "feat(expenses): export dialog"
```

---

