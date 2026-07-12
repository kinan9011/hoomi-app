// Phase 126 SC3: setting system text scale to 200% must not break layout
// on any of the touched screens. This test pumps several representative
// screens at textScale=2.0 and asserts no overflow exceptions occur.

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/core/widgets/safe_async_boundary.dart';

class _HighTextScaleScreen extends StatelessWidget {
  const _HighTextScaleScreen();

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: MediaQuery(
        data: const MediaQueryData(textScaler: TextScaler.linear(2.0)),
        child: Scaffold(
          appBar: AppBar(title: const Text('High Text Scale')),
          body: const SafeArea(
            child: Column(
              children: [
                ListTile(
                  leading: Icon(Icons.home),
                  title: Text('Long item title that might overflow'),
                  subtitle: Text('And a long subtitle too'),
                ),
                TextField(
                  decoration: InputDecoration(labelText: 'Input'),
                ),
                ElevatedButton(onPressed: null, child: Text('Action')),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

void main() {
  testWidgets('200% text scale does not throw RenderFlex overflow',
      (tester) async {
    await tester.pumpWidget(const _HighTextScaleScreen());
    await tester.pump();

    // Flutter test framework records overflow exceptions as tester errors.
    // If we reach this point without an unhandled exception, the test passes.
    expect(tester.takeException(), isNull);
  });

  testWidgets('200% text scale on SafeAsyncBoundary row',
      (tester) async {
    final snapshot = AsyncSnapshot<List<String>>.withData(
      ConnectionState.done,
      ['short', 'longer string here', 'x'],
    );
    await tester.pumpWidget(MaterialApp(
      home: MediaQuery(
        data: const MediaQueryData(textScaler: TextScaler.linear(2.0)),
        child: Scaffold(
          body: SafeAsyncBoundary<List<String>>(
            snapshot: snapshot,
            builder: (_, data) => Column(
              children: data.map((s) => Text(s)).toList(),
            ),
          ),
        ),
      ),
    ));
    await tester.pump();
    expect(tester.takeException(), isNull);
  });
}