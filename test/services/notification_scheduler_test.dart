import 'package:flutter_test/flutter_test.dart';
import 'package:odoloom/core/domain/garage_repository.dart';
import 'package:odoloom/core/services/notification_scheduler.dart';
import 'package:timezone/data/latest_all.dart' as zones;
import 'package:timezone/timezone.dart' as tz;

void main() {
  setUpAll(zones.initializeTimeZones);

  test(
    'reminder offsets follow local calendar days across daylight saving',
    () {
      final zone = tz.getLocation('America/New_York');
      final dates = NotificationScheduler.reminderDates(
        Entry(
          id: 'one',
          kind: EntryKind.reminder,
          date: DateTime(2026, 3),
          dueDate: DateTime(2026, 3, 10),
        ),
        [3, 0, 3],
        tz.TZDateTime(zone, 2026, 3, 1),
      );
      expect(dates.map((date) => date.day), [7, 10]);
      expect(dates.map((date) => date.hour), [9, 9]);
      expect(dates.first.timeZoneOffset, isNot(dates.last.timeZoneOffset));
    },
  );

  test('a snooze replaces earlier notifications without repeating the same instant', () {
    final zone = tz.getLocation('Asia/Kolkata');
    final snooze = tz.TZDateTime(zone, 2026, 4, 7, 18);
    final dates = NotificationScheduler.reminderDates(
      Entry(
        id: 'two',
        kind: EntryKind.reminder,
        date: DateTime(2026, 4),
        dueDate: DateTime(2026, 4, 8),
        details: {'snoozedUntil': snooze.toUtc().toIso8601String()},
      ),
      [3, 1, 0],
      tz.TZDateTime(zone, 2026, 4, 1),
    );
    expect(dates, [snooze, tz.TZDateTime(zone, 2026, 4, 8, 9)]);
  });
}
