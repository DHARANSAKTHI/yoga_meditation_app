import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:path_provider/path_provider.dart';
import 'package:timezone/timezone.dart' as tz;
import 'package:yoga_meditation_app/utlis/apputils.dart';

class NotificationService {
  static final FlutterLocalNotificationsPlugin _plugin =
      FlutterLocalNotificationsPlugin();

  // Initialize the plugin and notification channel
  static Future<void> initialize() async {
    const androidSettings = AndroidInitializationSettings(
      '@mipmap/ic_launcher',
    );
    const initSettings = InitializationSettings(android: androidSettings);

    await _plugin.initialize(initSettings);

    // ✅ Create the notification channel (required for Android 13+)
    const androidChannel = AndroidNotificationChannel(
      'morning_reminder', // ID
      'Morning Reminder', // Name
      description: 'Reminder to practice yoga in the morning',
      importance: Importance.high,
    );

    final androidPlugin = _plugin
        .resolvePlatformSpecificImplementation<
          AndroidFlutterLocalNotificationsPlugin
        >();

    await androidPlugin?.createNotificationChannel(androidChannel);
  }

  // Request permission (Android 13+)
  static Future<bool> requestPermission() async {
    if (!Platform.isAndroid) return false;

    final androidPlugin = _plugin
        .resolvePlatformSpecificImplementation<
          AndroidFlutterLocalNotificationsPlugin
        >();

    final granted = await androidPlugin?.areNotificationsEnabled();
    if(granted == true) {
      NotificationService().scheduleYogaReminders();
    }
    if (granted == false) {
      final result = await androidPlugin?.requestNotificationsPermission();
      if (result ?? false) {

        AppUtils().getHiveBox().put('reminder_enabled', true);

        NotificationService().scheduleYogaReminders();
      } else {
         AppUtils().getHiveBox().put('reminder_enabled', false);
      }
      return result ?? false;
    }

    return true;
  }

  // Schedule a test notification 5 seconds from now
  static Future<void> scheduleTestNotification() async {
    final scheduledDate = tz.TZDateTime.now(tz.local).add(Duration(seconds: 5));

    await _plugin.show(
      0,
      '🔔 Test Notification',
      'This is a test to confirm notifications are working.',
      const NotificationDetails(
        android: AndroidNotificationDetails(
          'test_channel', // Unique ID for this channel
          'Test Channel',
          channelDescription: 'Used for immediate notification testing',
          importance: Importance.high,
          priority: Priority.high,
        ),
      ),
    );
  }

  static Future<void> scheduleNotificationIn5Seconds() async {
    final tz.TZDateTime now = tz.TZDateTime.now(tz.local);
    final tz.TZDateTime scheduledDate = now.add(const Duration(seconds: 5));

    await _plugin.zonedSchedule(
      0,
      '⏰ Quick Reminder',
      'This notification is 5 seconds late!',
      scheduledDate,
      const NotificationDetails(
        android: AndroidNotificationDetails(
          'quick_reminder_channel',
          'Quick Reminder Channel',
          channelDescription: 'Channel for quick reminders',
          importance: Importance.high,
          priority: Priority.high,
        ),
      ),
      androidScheduleMode: AndroidScheduleMode.inexact,
    );
  }

  // Cancel all scheduled notifications
  static Future<void> cancelAll() async {
    await _plugin.cancelAll();
  }

  // Schedules the notification and shows feedback
  static void schedule(BuildContext context) async {
    final allowed = await NotificationService.requestPermission();

    if (allowed) {
      await NotificationService.scheduleNotificationIn5Seconds();
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('✅ Reminder scheduled in 5 seconds')),
      );
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('❌ Notification permission denied'),
          backgroundColor: Colors.red,
        ),
      );
    }
  }

  Future<void> handleReminderToggle(BuildContext context) async {
    final hasPermission = await requestPermission();

    if (hasPermission) {
      // ✅ Schedule notifications
      //await scheduleYogaReminders();

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text("✅ Reminders activated!"),
          backgroundColor: Colors.green,
        ),
      );
    } else {
      // ❌ Do not schedule
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            "⚠️ Notification permission denied. Cannot set reminders.",
          ),
          backgroundColor: Colors.red,
        ),
      );
    }
  }

  tz.TZDateTime _nextInstanceOfTime(int hour, int minute) {
    final tz.TZDateTime now = tz.TZDateTime.now(tz.local);
    tz.TZDateTime scheduled = tz.TZDateTime(
      tz.local,
      now.year,
      now.month,
      now.day,
      hour,
      minute,
    );
    if (scheduled.isBefore(now)) {
      scheduled = scheduled.add(const Duration(days: 1));
    }
    return scheduled;
  }

  Future<void> scheduleYogaReminders() async {
  // Cancel existing to prevent duplication
  await _plugin.cancelAll();

  // Save the image file to use as icon
  final String largeIconPath = await _downloadAndSaveFile(
    'lib/assets/image/meditation.png',
    'meditation.png',
  );

  var name = AppUtils().getHiveBox().get("name") ?? "Murali";

  await _plugin.zonedSchedule(
    0,
    '🌅 Good Morning, $name!',
    'Start your day with peace — 6 AM yoga awaits you 🧘‍♂️',
    _nextInstanceOfTime(6, 0),
    NotificationDetails(
      android: AndroidNotificationDetails(
        'morning_reminder',
        'Morning Reminder',
        channelDescription: 'Daily morning yoga reminder',
        importance: Importance.high,
        priority: Priority.high,
        icon: 'notification',
        largeIcon: FilePathAndroidBitmap(largeIconPath),
        styleInformation: BigTextStyleInformation(
          'Start your day with peace — 6 AM yoga awaits you 🧘‍♂️',
        ),
      ),
    ),
    matchDateTimeComponents: DateTimeComponents.time,
    androidScheduleMode: AndroidScheduleMode.exactAllowWhileIdle,
  );

  await _plugin.zonedSchedule(
    2,
    '🌇 Evening Calm',
    'Unwind with your 8 PM yoga or meditation session 🌙',
    _nextInstanceOfTime(23, 21),
    NotificationDetails(
      android: AndroidNotificationDetails(
        'evening_reminder',
        'Evening Reminder',
        channelDescription: 'Reminder for evening relaxation at 8 PM',
        importance: Importance.high,
        priority: Priority.high,
          icon: 'notification',
        largeIcon: FilePathAndroidBitmap(largeIconPath),
        styleInformation: BigTextStyleInformation(
          'Unwind with your 8 PM yoga or meditation session 🌙',
        ),
      ),
    ),
    matchDateTimeComponents: DateTimeComponents.time,
    androidScheduleMode: AndroidScheduleMode.exactAllowWhileIdle,
  );
}






  Future<String> _downloadAndSaveFile(String assetPath, String fileName) async {
    final byteData = await rootBundle.load(assetPath);
    final file = File(
      '${(await getApplicationDocumentsDirectory()).path}/$fileName',
    );
    await file.writeAsBytes(byteData.buffer.asUint8List());
    return file.path;
  }
}
