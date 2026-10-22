import 'package:firebase_core/firebase_core.dart';

import '../logging/logs.dart';

/// True when a default Firebase app exists. Never throws: before
/// `Firebase.initializeApp()` ran (or in `flutter test`, which has no native
/// side) it is simply false.
bool get isFirebaseReady {
  try {
    return Firebase.apps.isNotEmpty;
  } catch (_) {
    return false;
  }
}

/// Initialises Firebase without ever throwing. Returns whether it is ready.
///
/// Placeholder or missing config files make `initializeApp` throw; that is
/// logged and the app carries on without push or analytics.
Future<bool> initializeFirebaseSafely() async {
  if (isFirebaseReady) return true;
  try {
    await Firebase.initializeApp();
    return isFirebaseReady;
  } catch (e, st) {
    printError(e, st, '[Firebase] init failed - continuing without Firebase');
    return false;
  }
}
