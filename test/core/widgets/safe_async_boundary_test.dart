import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/core/widgets/safe_async_boundary.dart';

void main() {
  testWidgets('shows error UI when snapshot has error', (tester) async {
    final snapshot = AsyncSnapshot<String>.withError(
      ConnectionState.done,
      'boom',
      StackTrace.current,
    );

    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: SafeAsyncBoundary<String>(
            snapshot: snapshot,
            builder: (_, _) => const Text('DATA'),
          ),
        ),
      ),
    );

    expect(find.textContaining('load this section'), findsOneWidget);
    expect(find.text('DATA'), findsNothing);
  });

  testWidgets('shows loading UI while waiting', (tester) async {
    final snapshot = AsyncSnapshot<int>.waiting();

    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: SafeAsyncBoundary<int>(
            snapshot: snapshot,
            builder: (_, _) => const Text('42'),
          ),
        ),
      ),
    );

    expect(find.byType(CircularProgressIndicator), findsOneWidget);
  });

  testWidgets('shows empty UI when data is empty list', (tester) async {
    final snapshot = AsyncSnapshot<List<String>>.withData(
      ConnectionState.done,
      const <String>[],
    );

    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: SafeAsyncBoundary<List<String>>(
            snapshot: snapshot,
            builder: (_, data) => Text('count=${data.length}'),
          ),
        ),
      ),
    );

    expect(find.text('count=0'), findsNothing);
  });

  testWidgets('shows data when snapshot is done with value', (tester) async {
    final snapshot = AsyncSnapshot<String>.withData(
      ConnectionState.done,
      'hello',
    );

    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: SafeAsyncBoundary<String>(
            snapshot: snapshot,
            builder: (_, data) => Text('data=$data'),
          ),
        ),
      ),
    );

    expect(find.text('data=hello'), findsOneWidget);
  });

  testWidgets('invokes onError callback when error fires', (tester) async {
    Object? captured;
    final snapshot = AsyncSnapshot<String>.withError(
      ConnectionState.done,
      'test-error',
      StackTrace.current,
    );

    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: SafeAsyncBoundary<String>(
            snapshot: snapshot,
            builder: (_, _) => const Text('DATA'),
            onError: (e, s) {
              captured = e;
            },
          ),
        ),
      ),
    );

    expect(captured, isNotNull);
  });
}
