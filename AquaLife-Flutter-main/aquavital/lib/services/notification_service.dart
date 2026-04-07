import 'package:flutter/foundation.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:timezone/data/latest_all.dart' as tz;
import 'package:timezone/timezone.dart' as tz;
import '../models/reminder_model.dart';

/// Notification service for managing local push notifications
class NotificationService {
  static final NotificationService instance = NotificationService._init();
  final FlutterLocalNotificationsPlugin _notifications = FlutterLocalNotificationsPlugin();
  bool _isInitialized = false;

  NotificationService._init();

  Future<void> initialize() async {
    if (_isInitialized) return;

    // Timezone and Notifications are for mobile only
    if (!kIsWeb) {
      try {
        // Initialize timezone database
        tz.initializeTimeZones();
        tz.setLocalLocation(tz.getLocation('UTC'));

        const androidSettings = AndroidInitializationSettings('@mipmap/ic_launcher');
        const iosSettings = DarwinInitializationSettings(
          requestAlertPermission: true,
          requestBadgePermission: true,
          requestSoundPermission: true,
        );

        const initSettings = InitializationSettings(
          android: androidSettings,
          iOS: iosSettings,
        );

        await _notifications.initialize(initSettings);
      } catch (e) {
        debugPrint('Notification initialization failed: $e');
      }
    }

    _isInitialized = true;
  }

  Future<bool> requestPermissions() async {
    if (kIsWeb) return true;

    final androidPermission = await _notifications.resolvePlatformSpecificImplementation<
        AndroidFlutterLocalNotificationsPlugin>()?.requestNotificationsPermission();
    
    final iosPermission = await _notifications.resolvePlatformSpecificImplementation<
        IOSFlutterLocalNotificationsPlugin>()?.requestPermissions(
      alert: true,
      badge: true,
      sound: true,
    );

    return androidPermission == true || iosPermission == true;
  }

  /// Schedule a single reminder notification
  Future<int> scheduleReminder(ReminderModel reminder) async {
    if (kIsWeb) return 0;
    if (!_isInitialized) await initialize();

    final androidDetails = const AndroidNotificationDetails(
      'aquavital_channel',
      'AquaVital Notifications',
      channelDescription: 'Wellness and hydration reminders',
      importance: Importance.high,
      priority: Priority.high,
      icon: '@mipmap/ic_launcher',
    );

    const iosDetails = DarwinNotificationDetails(
      presentAlert: true,
      presentBadge: true,
      presentSound: true,
    );

    final details = NotificationDetails(
      android: androidDetails,
      iOS: iosDetails,
    );

    // Calculate next scheduled time
    final now = tz.TZDateTime.now(tz.local);
    var scheduledDate = tz.TZDateTime(
      tz.local,
      now.year,
      now.month,
      now.day,
      reminder.time.hour,
      reminder.time.minute,
    );

    // If time has passed today, schedule for tomorrow
    if (scheduledDate.isBefore(now)) {
      scheduledDate = scheduledDate.add(const Duration(days: 1));
    }

    final id = reminder.id ?? DateTime.now().millisecondsSinceEpoch ~/ 1000;

    await _notifications.zonedSchedule(
      id,
      reminder.title,
      reminder.description,
      scheduledDate,
      details,
      androidScheduleMode: AndroidScheduleMode.exactAllowWhileIdle,
      uiLocalNotificationDateInterpretation: UILocalNotificationDateInterpretation.absoluteTime,
      matchDateTimeComponents: DateTimeComponents.time,
    );

    return id;
  }

  /// Schedule reminders for active days only
  Future<void> scheduleWeeklyReminders(ReminderModel reminder) async {
    if (kIsWeb) return;
    if (!_isInitialized) await initialize();

    // Cancel any existing notification for this reminder
    await cancelReminder(reminder.id ?? 0);

    if (!reminder.isEnabled) return;

    await scheduleReminder(reminder);
  }

  /// Cancel a single notification
  Future<void> cancelReminder(int id) async {
    if (kIsWeb) return;
    await _notifications.cancel(id);
  }

  /// Cancel all notifications
  Future<void> cancelAllReminders() async {
    if (kIsWeb) return;
    await _notifications.cancelAll();
  }

  /// Show immediate notification (for testing or urgent alerts)
  Future<void> showImmediateNotification({
    required int id,
    required String title,
    required String body,
  }) async {
    if (kIsWeb) return;
    if (!_isInitialized) await initialize();

    const androidDetails = AndroidNotificationDetails(
      'aquavital_channel',
      'AquaVital Notifications',
      channelDescription: 'Wellness and hydration reminders',
      importance: Importance.high,
      priority: Priority.high,
    );

    const iosDetails = DarwinNotificationDetails(
      presentAlert: true,
      presentBadge: true,
      presentSound: true,
    );

    const details = NotificationDetails(
      android: androidDetails,
      iOS: iosDetails,
    );

    await _notifications.show(
      id,
      title,
      body,
      details,
    );
  }
}
