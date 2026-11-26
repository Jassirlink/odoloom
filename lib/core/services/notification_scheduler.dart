import 'dart:async';
import 'dart:convert';
import 'dart:io';
import 'dart:typed_data';

import 'package:crypto/crypto.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:flutter_timezone/flutter_timezone.dart';
import 'package:timezone/data/latest_all.dart' as zones;
import 'package:timezone/timezone.dart' as tz;

import '../domain/garage_repository.dart';
import 'preferences.dart';

enum NotificationPermission { enabled, disabled, unavailable }

class NotificationScheduler {
  NotificationScheduler(this._repository, this._preferences);

  static const _filter = EntryFilter(
    kinds: {EntryKind.reminder},
    completed: false,
    limit: 500,
  );
  static const _prefix = 'odoloom/reminder/';
  final GarageRepository _repository;
  final Preferences _preferences;
  final _plugin = FlutterLocalNotificationsPlugin();
  StreamSubscription<List<Entry>>? _subscription;
  AppLifecycleListener? _lifecycle;
  Timer? _debounce;
  Future<void> _tail = Future<void>.value();
  bool _ready = false;

  Future<void> initialize() async {
    if (_ready || (!Platform.isAndroid && !Platform.isIOS)) return;
    try {
      zones.initializeTimeZones();
      await _plugin.initialize(
        settings: const InitializationSettings(
          android: AndroidInitializationSettings('ic_notification'),
          iOS: DarwinInitializationSettings(
            requestAlertPermission: false,
            requestSoundPermission: false,
            requestBadgePermission: false,
          ),
        ),
      );
      _ready = true;
      _subscription = _repository
          .watchEntries(_filter)
          .listen((_) => _queueUpdate(), onError: (Object _) {});
      _lifecycle = AppLifecycleListener(onResume: _queueUpdate);
      _preferences.addListener(_queueUpdate);
      await synchronize();
    } on Exception {
      // Reminder records remain available even if the OS service fails.
    }
  }

  void _queueUpdate() {
    _debounce?.cancel();
    _debounce = Timer(
      const Duration(milliseconds: 250),
      () => unawaited(synchronize()),
    );
  }

  Future<NotificationPermission> permission() async {
    if (!_ready) return NotificationPermission.unavailable;
    try {
      final android = _plugin
          .resolvePlatformSpecificImplementation<
            AndroidFlutterLocalNotificationsPlugin
          >();
      final ios = _plugin
          .resolvePlatformSpecificImplementation<
            IOSFlutterLocalNotificationsPlugin
          >();
      final iosStatus = await ios?.checkPermissions();
      final enabled =
          await android?.areNotificationsEnabled() ??
          (iosStatus != null &&
              (iosStatus.isEnabled || iosStatus.isProvisionalEnabled));
      return enabled
          ? NotificationPermission.enabled
          : NotificationPermission.disabled;
    } on Exception {
      return NotificationPermission.unavailable;
    }
  }

  Future<NotificationPermission> requestPermission() async {
    if (!_ready) return NotificationPermission.unavailable;
    try {
      await _plugin
          .resolvePlatformSpecificImplementation<
            AndroidFlutterLocalNotificationsPlugin
          >()
          ?.requestNotificationsPermission();
      await _plugin
          .resolvePlatformSpecificImplementation<
            IOSFlutterLocalNotificationsPlugin
          >()
          ?.requestPermissions(alert: true, badge: false, sound: true);
      await synchronize();
      return await permission();
    } on Exception {
      return NotificationPermission.unavailable;
    }
  }

  Future<void> synchronize() {
    if (!_ready) return Future.value();
    _tail = _tail.then((_) async {
      if (!_ready) return;
      try {
        await _reconcile();
      } on Exception {
        // A subsequent edit or foreground transition retries synchronization.
      }
    });
    return _tail;
  }

  Future<void> _reconcile() async {
    final pending = await _plugin.pendingNotificationRequests();
    final desired =
        <int, ({Entry entry, tz.TZDateTime date, String fingerprint})>{};
    if (_preferences.remindersEnabled &&
        await permission() == NotificationPermission.enabled) {
      final zone = tz.getLocation(
        (await FlutterTimezone.getLocalTimezone()).identifier,
      );
      final now = tz.TZDateTime.now(zone);
      final schedule = <({Entry entry, tz.TZDateTime date})>[];
      var offset = 0;
      while (true) {
        final page = await _repository.pageEntries(
          EntryFilter(
            kinds: _filter.kinds,
            completed: false,
            offset: offset,
            limit: _filter.limit,
          ),
        );
        for (final entry in page) {
          for (final date in reminderDates(
            entry,
            _preferences.reminderOffsets,
            now,
          )) {
            schedule.add((entry: entry, date: date));
          }
        }
        if (page.length < _filter.limit) break;
        offset += page.length;
      }
      schedule.sort((a, b) => a.date.compareTo(b.date));
      // iOS stores up to 64 pending notifications per app.
      for (final item in schedule.take(Platform.isIOS ? 60 : 400)) {
        final digest = sha256.convert(
          utf8.encode(
            jsonEncode([
              item.entry.id,
              item.date.millisecondsSinceEpoch,
              zone.name,
              item.entry.title,
            ]),
          ),
        );
        final bytes = Uint8List.fromList(digest.bytes);
        var id = ByteData.sublistView(bytes).getUint32(0) & 0x7fffffff;
        while (desired.containsKey(id)) {
          id = (id + 1) & 0x7fffffff;
        }
        desired[id] = (
          entry: item.entry,
          date: item.date,
          fingerprint: '$_prefix$digest',
        );
      }
    }

    final unchanged = <int>{};
    for (final item in pending) {
      if (!(item.payload?.startsWith(_prefix) ?? false)) continue;
      if (desired[item.id]?.fingerprint == item.payload) {
        unchanged.add(item.id);
      } else {
        await _plugin.cancel(id: item.id);
      }
    }
    for (final item in desired.entries) {
      if (unchanged.contains(item.key)) continue;
      await _plugin.zonedSchedule(
        id: item.key,
        title: 'OdoLoom reminder',
        body: item.value.entry.title,
        scheduledDate: item.value.date,
        notificationDetails: const NotificationDetails(
          android: AndroidNotificationDetails(
            'garage_reminders',
            'Garage reminders',
            channelDescription:
                'Scheduled service, renewal and expiry reminders',
            visibility: NotificationVisibility.private,
          ),
          iOS: DarwinNotificationDetails(),
        ),
        androidScheduleMode: AndroidScheduleMode.inexactAllowWhileIdle,
        payload: item.value.fingerprint,
      );
    }
  }

  static List<tz.TZDateTime> reminderDates(
    Entry entry,
    List<int> defaultOffsets,
    tz.TZDateTime now,
  ) {
    if (entry.completed || entry.dueDate == null) return const [];
    final due = entry.dueDate!;
    final overrides = entry.details['offsets'];
    final offsets = overrides == null
        ? defaultOffsets
        : overrides
              .split(',')
              .map(int.tryParse)
              .whereType<int>()
              .where(Preferences.notificationOffsetOptions.contains)
              .toList();
    final snoozeValue = DateTime.tryParse(entry.details['snoozedUntil'] ?? '');
    final snooze = snoozeValue == null
        ? null
        : tz.TZDateTime.from(snoozeValue, now.location);
    final dates = {
      for (final offset in offsets)
        tz.TZDateTime(now.location, due.year, due.month, due.day - offset, 9),
      ?snooze,
    };
    return dates
        .where(
          (date) =>
              date.isAfter(now) && (snooze == null || !date.isBefore(snooze)),
        )
        .toList()
      ..sort();
  }

  Future<void> dispose() async {
    _ready = false;
    _debounce?.cancel();
    _lifecycle?.dispose();
    _preferences.removeListener(_queueUpdate);
    await _subscription?.cancel();
    await _tail;
  }
}
