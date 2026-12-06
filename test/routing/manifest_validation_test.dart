// Validates lib/core/routing/generated/manifest.yaml via the dart script
// (process spawn) and asserts exit code 0 + "PASSED" output.

import 'dart:io';

import 'package:flutter_test/flutter_test.dart';

void main() {
  test(
    'manifest contains show_drawer + show_back_button on every route',
    () async {
      final yaml = File(
        'lib/core/routing/generated/manifest.yaml',
      ).readAsStringSync();
      final totalIdCount = RegExp(
        r'^[ \t]*- id:',
        multiLine: true,
      ).allMatches(yaml).length;
      // `- id:` also matches each entry under `modules:` (not just
      // `routes:`) — subtract those rather than a hardcoded module count,
      // so this doesn't silently drift again the next time a module is
      // added (see Wave 5 finding: this was hardcoded `-1` while there were
      // actually 2 modules, pantry + wardrobe).
      final modulesSection = RegExp(
        r'^modules:\n(.*?)^routes:',
        multiLine: true,
        dotAll: true,
      ).firstMatch(yaml)!.group(1)!;
      final moduleCount = RegExp(
        r'^[ \t]*- id:',
        multiLine: true,
      ).allMatches(modulesSection).length;
      final routeCount = totalIdCount - moduleCount;
      final drawerCount = 'show_drawer:'.allMatches(yaml).length;
      final backCount = 'show_back_button:'.allMatches(yaml).length;

      expect(
        drawerCount,
        routeCount,
        reason: 'every route must declare show_drawer',
      );
      expect(
        backCount,
        routeCount,
        reason: 'every route must declare show_back_button',
      );
      expect(
        routeCount,
        greaterThanOrEqualTo(100),
        reason: 'expected at least 100 routes',
      );
    },
  );

  test('no route has both show_drawer and show_back_button true', () {
    final lines = File(
      'lib/core/routing/generated/manifest.yaml',
    ).readAsLinesSync();
    final routeBlocks = <String, Map<String, bool>>{};
    String? currentId;
    bool? drawer;
    bool? back;

    for (final line in lines) {
      final idMatch = RegExp(r'^[ \t]*- id:\s*(\S+)').firstMatch(line);
      if (idMatch != null) {
        if (currentId != null && drawer != null && back != null) {
          routeBlocks[currentId] = {'drawer': drawer, 'back': back};
        }
        currentId = idMatch.group(1);
        drawer = null;
        back = null;
        continue;
      }
      final drawerMatch = RegExp(
        r'show_drawer:\s*(true|false)',
      ).firstMatch(line);
      if (drawerMatch != null) drawer = drawerMatch.group(1) == 'true';
      final backMatch = RegExp(
        r'show_back_button:\s*(true|false)',
      ).firstMatch(line);
      if (backMatch != null) back = backMatch.group(1) == 'true';
    }
    if (currentId != null && drawer != null && back != null) {
      routeBlocks[currentId] = {'drawer': drawer, 'back': back};
    }

    final violations = routeBlocks.entries
        .where((e) => e.value['drawer']! && e.value['back']!)
        .map((e) => e.key)
        .toList();
    expect(
      violations,
      isEmpty,
      reason: 'routes with both true: ${violations.join(', ')}',
    );
  });

  test('every show_drawer / show_back_button value is strict bool', () {
    final lines = File(
      'lib/core/routing/generated/manifest.yaml',
    ).readAsLinesSync();
    final bad = <String>[];
    String? currentId;
    for (final line in lines) {
      final idMatch = RegExp(r'^[ \t]*- id:\s*(\S+)').firstMatch(line);
      if (idMatch != null) {
        currentId = idMatch.group(1);
        continue;
      }
      for (final field in ['show_drawer', 'show_back_button']) {
        final m = RegExp('^\\s*$field:\\s*(\\S+)\$').firstMatch(line);
        if (m == null) continue;
        final v = m.group(1)!;
        if (v != 'true' && v != 'false') {
          bad.add('$currentId.$field=$v');
        }
      }
    }
    expect(
      bad,
      isEmpty,
      reason: 'non-bool chrome flags crash codegen: ${bad.join(', ')}',
    );
  });
}
