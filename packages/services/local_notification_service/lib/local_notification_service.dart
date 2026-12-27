import 'package:anemia_core/anemia_core.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:flutter_timezone/flutter_timezone.dart';
import 'package:timezone/data/latest.dart' as tz;
import 'package:timezone/timezone.dart' as tz;

class LocalNotificationService {
  static final LocalNotificationService _instance =
      LocalNotificationService._internal();

  factory LocalNotificationService() => _instance;

  LocalNotificationService._internal();

  final FlutterLocalNotificationsPlugin _notificationsPlugin =
      FlutterLocalNotificationsPlugin();
  final AnemiaLogger _logger = const AnemiaLogger('LocalNotificationService');

  String snoozeTitle = 'Snoozed reminder';
  String snoozeBody = 'Time for your medication (after snooze)';
  String snoozeActionTitle = 'Snooze (10 mins)';

  Future<void> init({
    String? snoozeTitle,
    String? snoozeBody,
    String? snoozeActionTitle,
  }) async {
    if (snoozeTitle != null) this.snoozeTitle = snoozeTitle;
    if (snoozeBody != null) this.snoozeBody = snoozeBody;
    if (snoozeActionTitle != null) this.snoozeActionTitle = snoozeActionTitle;

    tz.initializeTimeZones();
    try {
      final timezoneInfo = await FlutterTimezone.getLocalTimezone();
      tz.setLocalLocation(tz.getLocation(timezoneInfo.identifier));
    } catch (e) {
      _logger.warning('Could not get local timezone, defaulting: $e');
    }

    const AndroidInitializationSettings initializationSettingsAndroid =
        AndroidInitializationSettings('@mipmap/ic_launcher');

    const DarwinInitializationSettings initializationSettingsIOS =
        DarwinInitializationSettings(
          requestAlertPermission: false,
          requestBadgePermission: false,
          requestSoundPermission: false,
        );

    const InitializationSettings initializationSettings =
        InitializationSettings(
          android: initializationSettingsAndroid,
          iOS: initializationSettingsIOS,
        );

    await _notificationsPlugin.initialize(
      initializationSettings,
      onDidReceiveNotificationResponse: _onNotificationTap,
    );
    _logger.info('LocalNotificationService initialized successfully');
  }

  Future<bool> requestPermissions() async {
    final android = _notificationsPlugin
        .resolvePlatformSpecificImplementation<
          AndroidFlutterLocalNotificationsPlugin
        >();
    final ios = _notificationsPlugin
        .resolvePlatformSpecificImplementation<
          IOSFlutterLocalNotificationsPlugin
        >();

    bool granted = false;
    if (android != null) {
      granted = await android.requestNotificationsPermission() ?? false;
      try {
        await android.requestExactAlarmsPermission();
      } catch (e) {
        _logger.warning(
          'requestExactAlarmsPermission not available or failed: $e',
        );
      }
    }
    if (ios != null) {
      granted =
          await ios.requestPermissions(alert: true, badge: true, sound: true) ??
          false;
    }
    return granted;
  }

  void _onNotificationTap(NotificationResponse response) {
    if (response.actionId == 'snooze') {
      final now = DateTime.now().add(const Duration(minutes: 10));
      const details = NotificationDetails(
        android: AndroidNotificationDetails(
          'medicine_reminders',
          'Medicine Reminders',
          importance: Importance.max,
          priority: Priority.high,
        ),
        iOS: DarwinNotificationDetails(),
      );

      try {
        _notificationsPlugin.zonedSchedule(
          response.id ?? 999,
          snoozeTitle,
          snoozeBody,
          tz.TZDateTime.from(now, tz.local),
          details,
          androidScheduleMode: AndroidScheduleMode.exactAllowWhileIdle,
          uiLocalNotificationDateInterpretation:
              UILocalNotificationDateInterpretation.absoluteTime,
        );
      } catch (e) {
        _logger.warning(
          'Failed to schedule exact snooze, falling back to inexact: $e',
        );
        try {
          _notificationsPlugin.zonedSchedule(
            response.id ?? 999,
            snoozeTitle,
            snoozeBody,
            tz.TZDateTime.from(now, tz.local),
            details,
            androidScheduleMode: AndroidScheduleMode.inexactAllowWhileIdle,
            uiLocalNotificationDateInterpretation:
                UILocalNotificationDateInterpretation.absoluteTime,
          );
        } catch (inner) {
          _logger.error('Failed to schedule snooze reminder: $inner');
        }
      }
    }
  }

  Future<void> scheduleMedicineReminder({
    required int id,
    required String title,
    required String body,
    required int hour,
    required int minute,
    required List<int> days,
    String? snoozeActionTitle,
  }) async {
    for (final day in days) {
      final scheduleDate = _nextInstanceOfWeekday(day, hour, minute);

      final details = NotificationDetails(
        android: AndroidNotificationDetails(
          'medicine_reminders',
          'Medicine Reminders',
          channelDescription: 'Notifications for medicine intake',
          importance: Importance.max,
          priority: Priority.high,
          actions: [
            AndroidNotificationAction(
              'snooze',
              snoozeActionTitle ?? this.snoozeActionTitle,
              showsUserInterface: true,
            ),
          ],
        ),
        iOS: const DarwinNotificationDetails(
          categoryIdentifier: 'medicine_category',
        ),
      );

      try {
        await _notificationsPlugin.zonedSchedule(
          id + day,
          title,
          body,
          scheduleDate,
          details,
          androidScheduleMode: AndroidScheduleMode.exactAllowWhileIdle,
          uiLocalNotificationDateInterpretation:
              UILocalNotificationDateInterpretation.absoluteTime,
          matchDateTimeComponents: DateTimeComponents.dayOfWeekAndTime,
        );
      } catch (e) {
        _logger.warning(
          'Exact alarm not permitted (day $day), falling back to inexactAllowWhileIdle: $e',
        );
        try {
          await _notificationsPlugin.zonedSchedule(
            id + day,
            title,
            body,
            scheduleDate,
            details,
            androidScheduleMode: AndroidScheduleMode.inexactAllowWhileIdle,
            uiLocalNotificationDateInterpretation:
                UILocalNotificationDateInterpretation.absoluteTime,
            matchDateTimeComponents: DateTimeComponents.dayOfWeekAndTime,
          );
        } catch (inner) {
          _logger.error(
            'Failed to schedule medicine reminder with inexact mode: $inner',
          );
        }
      }
    }
  }

  tz.TZDateTime _nextInstanceOfWeekday(int weekday, int hour, int minute) {
    final tz.TZDateTime now = tz.TZDateTime.now(tz.local);
    tz.TZDateTime scheduledDate = tz.TZDateTime(
      tz.local,
      now.year,
      now.month,
      now.day,
      hour,
      minute,
    );

    while (scheduledDate.weekday != weekday || scheduledDate.isBefore(now)) {
      scheduledDate = scheduledDate.add(const Duration(days: 1));
    }

    return scheduledDate;
  }

  Future<void> syncMedicineReminders(List<MedicineEntity> medicines) async {
    for (final med in medicines) {
      final parts = med.time.split(':');
      if (parts.length == 2) {
        final hour = int.tryParse(parts[0]) ?? 8;
        final minute = int.tryParse(parts[1]) ?? 0;
        final notifId = med.id.hashCode.abs() % 100000;
        await scheduleMedicineReminder(
          id: notifId,
          title: '💊 موعد دواء: ${med.name}',
          body: 'الجرعة: ${med.dose}',
          hour: hour,
          minute: minute,
          days: med.daysList,
        );
      }
    }
  }

  Future<void> cancelMedicineReminder(int id, List<int> days) async {
    for (final day in days) {
      await _notificationsPlugin.cancel(id + day);
    }
  }

  Future<void> cancelAllNotifications() async {
    await _notificationsPlugin.cancelAll();
  }
}
