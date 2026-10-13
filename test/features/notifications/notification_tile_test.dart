import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/features/notifications/ui/widgets/notification_tile.dart';
import 'package:hoomi_app/l10n/app_localizations.dart';

void main() {
  final now = DateTime(2026, 10, 12, 12);
  String ago(Duration d, String locale) => notificationRelativeTime(
    now.subtract(d),
    now,
    lookupAppLocalizations(Locale(locale)),
    (date) => 'on ${date.day}.${date.month}.',
  );

  test('relative time is localized and pluralized', () {
    expect(ago(const Duration(seconds: 10), 'en'), 'Just now');
    expect(ago(const Duration(minutes: 1), 'en'), '1 minute ago');
    expect(ago(const Duration(hours: 3), 'en'), '3 hours ago');
    expect(ago(const Duration(days: 2), 'en'), '2 days ago');
    expect(ago(const Duration(minutes: 5), 'de'), 'vor 5 Minuten');
    expect(ago(const Duration(days: 1), 'ar'), 'منذ يوم واحد');
  });

  test('older than a week shows a date, not "N days ago"', () {
    expect(ago(const Duration(days: 30), 'en'), 'on 12.9.');
  });

  test('topic picks a module icon, unknown topics a bell', () {
    expect(notificationIconForTopic('food.expiring'), Icons.kitchen_outlined);
    expect(notificationIconForTopic('maintenance_due'), Icons.build_outlined);
    expect(notificationIconForTopic(null), Icons.notifications_outlined);
  });
}
