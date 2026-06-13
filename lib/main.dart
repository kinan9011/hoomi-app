import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:sentry_flutter/sentry_flutter.dart';

import 'core/app.dart';
import 'core/env.dart';
import 'core/logging/logs.dart';

Future<void> main() async {
  await runZonedGuarded(
    () async {
      WidgetsFlutterBinding.ensureInitialized();

      assertHttpsInRelease();

      FlutterError.onError = (FlutterErrorDetails details) {
        FlutterError.presentError(details);
        Sentry.captureException(
          details.exception,
          stackTrace: details.stack,
        );
      };

      PlatformDispatcher.instance.onError = (error, stack) {
        Sentry.captureException(error, stackTrace: stack);
        return true;
      };

      final sentryDsn = environment['SENTRY_DSN'] as String;
      final appEnv = environment['APP_ENV'] as String;

      if (sentryDsn.isNotEmpty) {
        await SentryFlutter.init(
          (options) {
            options.dsn = sentryDsn;
            options.environment = appEnv;
            options.tracesSampleRate = appEnv == 'prod' ? 0.2 : 1.0;
            options.debug = kDebugMode;
          },
          appRunner: () => runApp(const ProviderScope(child: HoomiApp())),
        );
      } else {
        printLog('[App] Sentry DSN not configured — crash reporting disabled');
        runApp(const ProviderScope(child: HoomiApp()));
      }
    },
    (error, stack) {
      printError(error, stack, '[App] Unhandled error in zone');
      Sentry.captureException(error, stackTrace: stack);
    },
  );
}
