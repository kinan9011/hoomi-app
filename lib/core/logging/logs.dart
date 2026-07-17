import 'package:flutter/foundation.dart';
import 'package:logger/logger.dart';

class _HoomiLogOutput extends LogOutput {
  @override
  void output(OutputEvent event) {
    event.lines.forEach(debugPrint);
  }
}

final logger = Logger(
  printer: PrettyPrinter(
    methodCount: 0,
    errorMethodCount: 5,
    lineLength: 80,
    colors: !kIsWeb && defaultTargetPlatform == TargetPlatform.android,
    printEmojis: true,
    dateTimeFormat: DateTimeFormat.onlyTimeAndSinceStart,
  ),
  output: _HoomiLogOutput(),
);

void printLog([dynamic rawData, DateTime? startTime, Level? level]) {
  if (!kDebugMode) return;

  var time = '';
  if (startTime != null) {
    final elapsed = DateTime.now().difference(startTime);
    final icon = elapsed.inMilliseconds > 2000
        ? '⌛️Slow-'
        : elapsed.inMilliseconds > 1000
        ? '⏰Medium-'
        : '⚡️Fast-';
    time = '[$icon${elapsed.inMilliseconds}ms]';
  }

  try {
    final log = '$time${rawData.toString()}';

    if (defaultTargetPlatform == TargetPlatform.iOS && !kIsWeb) {
      debugPrint(log);
      return;
    }

    switch (level) {
      case Level.error:
        printError(log, StackTrace.empty);
      case Level.warning:
        logger.w(log, stackTrace: StackTrace.empty);
      case Level.info:
        logger.i(log, stackTrace: StackTrace.empty);
      case Level.debug:
        logger.d(log, stackTrace: StackTrace.empty);
      case Level.trace:
        logger.t(log, stackTrace: StackTrace.empty);
      default:
        if (time.startsWith('[⌛️Slow-')) {
          logger.f(log, stackTrace: StackTrace.empty);
        } else if (time.startsWith('[⏰Medium-')) {
          logger.w(log, stackTrace: StackTrace.empty);
        } else {
          logger.t(log, stackTrace: StackTrace.empty);
        }
    }
  } catch (err, trace) {
    printError(err, trace);
  }
}

void printError(dynamic err, [dynamic trace, dynamic message]) {
  if (!kDebugMode) return;

  final traceStr = '$trace';
  final shouldHide =
      trace == null ||
      traceStr.isEmpty ||
      traceStr.contains('package:hoomi_app');
  if (shouldHide) {
    logger.d(err, error: message, stackTrace: StackTrace.empty);
    return;
  }

  logger.e(
    err,
    error: message ?? 'Stack trace:',
    stackTrace: trace is StackTrace ? trace : null,
  );
}
