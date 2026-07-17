// ignore_for_file: depend_on_referenced_packages

import 'dart:async';
import 'package:build/build.dart';
import 'package:yaml/yaml.dart';

Builder factoryBuilder(BuilderOptions options) => _RouteGenerator();

class _RouteGenerator implements Builder {
  @override
  FutureOr<void> build(BuildStep buildStep) async {
    final input = await buildStep.readAsString(buildStep.inputId);
    final yaml = loadYaml(input) as YamlMap;

    final routes = (yaml['routes'] as YamlList).toList();
    final fullPath = <String, String>{};
    for (final r in routes) {
      final m = r as YamlMap;
      final id = m['id'] as String;
      final path = m['path'] as String;
      final parent = m['parent'] as String?;
      if (path.startsWith('/')) {
        fullPath[id] = path;
      } else if (parent != null) {
        final parentPath = fullPath[parent];
        if (parentPath != null) {
          fullPath[id] = '$parentPath/$path';
        } else {
          fullPath[id] = '/$path';
        }
      } else {
        fullPath[id] = '/$path';
      }
    }

    final buffer = StringBuffer();
    buffer.writeln('// GENERATED — do not edit by hand.');
    buffer.writeln('// Regenerate: dart run build_runner build');
    buffer.writeln("import 'package:flutter/material.dart';");
    buffer.writeln("import 'package:go_router/go_router.dart';");
    buffer.writeln(
      "import 'package:hoomi_app/core/routing/screen_factories.dart' show screenFactories;",
    );

    buffer.writeln('class RouteRef {');
    buffer.writeln('  const RouteRef(this.path, [this.params = const []]);');
    buffer.writeln('  final String path;');
    buffer.writeln('  final List<String> params;');
    buffer.writeln('}');

    buffer.writeln('class Routes {');
    for (final r in routes) {
      final map = r as YamlMap;
      final id = map['id'] as String;
      final path = map['path'] as String;
      final params = _params(map);
      final camelId = _toCamel(id);
      buffer.writeln(
        '  static const $camelId = RouteRef(\'$path\', '
        '${_paramListLiteral(params)});',
      );
      if (params.isEmpty) {
        buffer.writeln(
          '  static const String ${camelId}_ = '
          "'${_interpolate(fullPath[id] ?? path, params)}';",
        );
      } else {
        buffer.writeln(
          '  static String ${camelId}_(${_paramSig(params)}) '
          "=> '${_interpolate(fullPath[id] ?? path, params)}';",
        );
      }
    }
    buffer.writeln('}');

    buffer.writeln(
      'typedef ScreenFactory = Widget Function('
      'BuildContext, GoRouterState);',
    );
    buffer.writeln('class RouteSpec {');
    buffer.writeln(
      '  const RouteSpec({required this.id, '
      'required this.path, required this.module, '
      'required this.screenFactory, '
      'required this.showInDrawer, required this.showDrawer, '
      'required this.showBackButton, required this.primary, '
      'this.parent, this.params = const [], this.redirectTo, '
      'this.premium = false});',
    );
    buffer.writeln('  final String id, path, module;');
    buffer.writeln('  final ScreenFactory screenFactory;');
    buffer.writeln(
      '  final bool showInDrawer, showDrawer, '
      'showBackButton, primary, premium;',
    );
    buffer.writeln('  final String? parent;');
    buffer.writeln('  final List<String> params;');
    buffer.writeln('  final String? redirectTo;');
    buffer.writeln('}');

    buffer.writeln('final routeManifest = <RouteSpec>[');
    for (final r in routes) {
      final m = r as YamlMap;
      final id = m['id'] as String;
      final path = m['path'] as String;
      final module = m['module'] as String? ?? 'standalone';
      final parent = m['parent'] as String?;
      final screen = m['screen'] as String?;
      final params = _params(m);
      final showInDrawer = (m['show_in_drawer'] as bool?) ?? false;
      final showDrawer = (m['show_drawer'] as bool?) ?? false;
      final showBackButton = (m['show_back_button'] as bool?) ?? false;
      final primary = (m['primary'] as bool?) ?? false;
      final premium = (m['premium'] as bool?) ?? false;
      final redirect = m['redirect_to'] as String?;
      final factoryExpr = screen != null
          ? "(c, s) => screenFactories['$id']!(c, s)"
          : "// ignore: dead_code\n          (c, s) { throw UnimplementedError('Route $id'); }";
      buffer.writeln(
        '  RouteSpec(id: \'$id\', path: \'$path\', '
        'module: \'$module\', screenFactory: $factoryExpr, '
        'showInDrawer: $showInDrawer, '
        'showDrawer: $showDrawer, showBackButton: $showBackButton, '
        'primary: $primary, premium: $premium, '
        'parent: ${parent == null ? 'null' : '\'$parent\''}, '
        'params: ${_paramListLiteral(params)}, '
        'redirectTo: ${redirect == null ? 'null' : '\'$redirect\''}),',
      );
    }
    buffer.writeln('];');

    await buildStep.writeAsString(
      AssetId(
        buildStep.inputId.package,
        'lib/core/routing/generated/manifest.dart',
      ),
      buffer.toString(),
    );
  }

  @override
  final buildExtensions = const {
    '.yaml': ['.dart'],
  };
}

String _toCamel(String s) {
  final parts = s.split(RegExp(r'[_-]'));
  return parts.first +
      parts.skip(1).map((p) => p[0].toUpperCase() + p.substring(1)).join();
}

List<String> _params(YamlMap m) {
  final raw = m['params'];
  if (raw == null) return const <String>[];
  if (raw is YamlList) return raw.cast<String>();
  if (raw is YamlMap) return raw.keys.cast<String>().toList();
  return const <String>[];
}

String _paramSig(List<String> ps) =>
    ps.isEmpty ? '' : '{${ps.map((p) => 'required String $p').join(', ')}}';

String _interpolate(String path, List<String> ps) {
  if (ps.isEmpty) return path;
  final segments = path
      .split('/')
      .map((seg) {
        if (seg.startsWith(':')) {
          final name = seg.substring(1);
          return '\$$name';
        }
        return seg;
      })
      .join('/');
  return segments;
}

String _paramListLiteral(List<String> ps) =>
    ps.isEmpty ? '[]' : '<String>[${ps.map((p) => '\'$p\'').join(', ')}]';
