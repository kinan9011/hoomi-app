import '../../../core/time/device_time_zone.dart';

/// IANA zone name for the backend's `?tz=` parameter (`GET /wear/today`,
/// `GET /calendar`): the device's zone ([DeviceTimeZone]).
///
/// Until that is known, a whole-hour UTC offset at [now] maps to the fixed
/// `Etc/GMT±N` zone (POSIX sign: UTC+2 is `Etc/GMT-2`). Offsets that are not
/// whole hours (e.g. +05:30) have no `Etc` zone: returns null, and callers
/// fall back to local logic.
String? wardrobeTzParam(DateTime now) =>
    DeviceTimeZone.name ?? wardrobeTzForOffset(now.toLocal().timeZoneOffset);

String? wardrobeTzForOffset(Duration offset) {
  if (offset.inMinutes % 60 != 0) return null;
  final hours = offset.inHours;
  if (hours == 0) return 'UTC';
  if (hours < -12 || hours > 14) return null;
  return hours > 0 ? 'Etc/GMT-$hours' : 'Etc/GMT+${-hours}';
}
