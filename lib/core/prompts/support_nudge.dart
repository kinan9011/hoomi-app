import 'package:shared_preferences/shared_preferences.dart';

/// How long a release cycle runs before the one-time "support the developer"
/// reminder is due.
const Duration kSupportNudgeAfter = Duration(days: 30);

const String _keyCycleStart = 'support_nudge_cycle_start';
const String _keyCycleVersion = 'support_nudge_cycle_version';
const String _keyDone = 'support_nudge_done';

/// `major.minor` of a version like `1.2.3` or `1.2.3+4`; a patch release
/// does not start a new cycle.
String supportCycleVersion(String version) {
  final core = version.split('+').first.split('-').first;
  return core.split('.').take(2).join('.');
}

/// Where the current 30-day cycle stands.
class SupportNudgeState {
  const SupportNudgeState({
    this.cycleStart,
    this.cycleVersion,
    this.done = false,
  });

  final DateTime? cycleStart;
  final String? cycleVersion;

  /// The reminder was shown, or the support page was opened, this cycle.
  final bool done;
}

/// Starts a fresh cycle on first run and whenever `major.minor` changed.
SupportNudgeState advanceSupportCycle(
  SupportNudgeState state, {
  required String version,
  required DateTime now,
}) {
  final cycle = supportCycleVersion(version);
  if (state.cycleStart == null || state.cycleVersion != cycle) {
    return SupportNudgeState(cycleStart: now, cycleVersion: cycle, done: false);
  }
  return state;
}

/// True once the cycle is [kSupportNudgeAfter] old and not yet answered.
bool shouldShowSupportNudge(SupportNudgeState state, {required DateTime now}) {
  final start = state.cycleStart;
  if (start == null || state.done) return false;
  return now.difference(start) >= kSupportNudgeAfter;
}

SupportNudgeState _load(SharedPreferences prefs) {
  final ms = prefs.getInt(_keyCycleStart);
  return SupportNudgeState(
    cycleStart: ms == null ? null : DateTime.fromMillisecondsSinceEpoch(ms),
    cycleVersion: prefs.getString(_keyCycleVersion),
    done: prefs.getBool(_keyDone) ?? false,
  );
}

Future<void> _save(SharedPreferences prefs, SupportNudgeState s) async {
  await prefs.setInt(_keyCycleStart, s.cycleStart!.millisecondsSinceEpoch);
  await prefs.setString(_keyCycleVersion, s.cycleVersion!);
  await prefs.setBool(_keyDone, s.done);
}

/// Rolls the cycle forward for [version] (persisting a new one) and says
/// whether the reminder is due now.
Future<bool> supportNudgeDue(
  SharedPreferences prefs, {
  required String version,
  DateTime? now,
}) async {
  final at = now ?? DateTime.now();
  final before = _load(prefs);
  final after = advanceSupportCycle(before, version: version, now: at);
  if (before.cycleStart != after.cycleStart ||
      before.cycleVersion != after.cycleVersion) {
    await _save(prefs, after);
  }
  return shouldShowSupportNudge(after, now: at);
}

/// The reminder was shown or the support page opened: quiet until the next
/// `major.minor` release.
Future<void> markSupportNudgeDone(
  SharedPreferences prefs, {
  required String version,
  DateTime? now,
}) async {
  final rolled = advanceSupportCycle(
    _load(prefs),
    version: version,
    now: now ?? DateTime.now(),
  );
  await _save(
    prefs,
    SupportNudgeState(
      cycleStart: rolled.cycleStart,
      cycleVersion: rolled.cycleVersion,
      done: true,
    ),
  );
}
