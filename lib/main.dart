import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'core/app.dart';
import 'core/logging/logs.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  printLog('[App] Hoomi starting');
  runApp(const ProviderScope(child: HoomiApp()));
}
