// Validates lib/core/routing/generated/manifest.yaml against the v7.5
// schema required by Phase 122: every route must declare show_drawer
// and show_back_button; the two flags must be orthogonal; primary routes
// always show the drawer; fullscreen routes never do.
//
// Usage: dart run tool/routing/validate_manifest.dart
// Exits 0 on success, 1 on any error.

import 'dart:io';

import 'package:yaml/yaml.dart';

void main(List<String> args) {
  final path = args.isNotEmpty
      ? args.first
      : 'lib/core/routing/generated/manifest.yaml';

  final file = File(path);
  if (!file.existsSync()) {
    stderr.writeln('manifest not found: $path');
    exit(1);
  }

  final yaml = loadYaml(file.readAsStringSync()) as YamlMap;
  final routes = (yaml['routes'] as YamlList).cast<YamlMap>();

  final errors = <String>[];
  final warnings = <String>[];

  for (final r in routes) {
    final id = r['id'] as String;
    final hasShowDrawer = r.containsKey('show_drawer');
    final hasShowBack = r.containsKey('show_back_button');
    final showDrawer = r['show_drawer'] as bool?;
    final showBackButton = r['show_back_button'] as bool?;
    final isPrimary = (r['primary'] as bool?) ?? false;
    final isFullscreen = (r['fullscreen'] as bool?) ?? false;
    final hasParent = r.containsKey('parent') && r['parent'] != null;

    if (!hasShowDrawer) {
      errors.add('$id: missing show_drawer');
    }
    if (!hasShowBack) {
      errors.add('$id: missing show_back_button');
    }

    if (showDrawer == true && showBackButton == true) {
      errors.add('$id: show_drawer and show_back_button are both true (never both)');
    }

    if (isPrimary && showDrawer != true) {
      errors.add('$id: primary route must have show_drawer: true (got $showDrawer)');
    }

    if (isFullscreen && showBackButton == true) {
      errors.add('$id: fullscreen route must have show_back_button: false (got $showBackButton)');
    }

    if (hasParent && showBackButton == false) {
      warnings.add('$id: sub-page with parent but show_back_button: false');
    }
  }

  // Also: every route id must be unique
  final ids = <String>{};
  for (final r in routes) {
    final id = r['id'] as String;
    if (!ids.add(id)) {
      errors.add('duplicate route id: $id');
    }
  }

  if (errors.isNotEmpty) {
    stderr.writeln('Manifest validation FAILED:');
    for (final e in errors) {
      stderr.writeln('  ERROR  $e');
    }
  } else {
    stdout.writeln('Manifest validation PASSED (${routes.length} routes).');
  }

  if (warnings.isNotEmpty) {
    stdout.writeln('Warnings:');
    for (final w in warnings) {
      stdout.writeln('  WARN   $w');
    }
  }

  exit(errors.isEmpty ? 0 : 1);
}