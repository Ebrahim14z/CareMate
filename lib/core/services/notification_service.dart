// import 'package:flutter_local_notifications/flutter_local_notifications.dart';
// import 'package:timezone/data/latest.dart';
// import 'package:timezone/timezone.dart' as tz;
// import 'package:timezone/data/latest.dart' as tz;

// final FlutterLocalNotificationsPlugin flutterLocalNotificationsPlugin =
//     FlutterLocalNotificationsPlugin();

// class NotificationService {
//   static final FlutterLocalNotificationsPlugin notifications =
//       FlutterLocalNotificationsPlugin();

//   static Future init() async {
//     const android = AndroidInitializationSettings('@mipmap/ic_launcher');
//     const settings = InitializationSettings(android: android);

//     await notifications.initialize(settings);

//     // 🔥 دي أهم سطر ناقص
//     tz.initializeTimeZones();
//   }

//   static Future schedule({
//     required String id,
//     required String title,
//     required String body,
//     required DateTime dateTime,
//   }) async {
//     final tzTime = tz.TZDateTime.local(
//       dateTime.year,
//       dateTime.month,
//       dateTime.day,
//       dateTime.hour,
//       dateTime.minute,
//       dateTime.second,
//     );

//     print("🔥 SCHEDULE TZ TIME: $tzTime");

//     await notifications.zonedSchedule(
//       id.hashCode,
//       title,
//       body,
//       tzTime,
//       const NotificationDetails(
//         android: AndroidNotificationDetails(
//           'pill_channel',
//           'Pill Reminder',
//           importance: Importance.max,
//           priority: Priority.high,
//         ),
//       ),
//       androidScheduleMode: AndroidScheduleMode.exactAllowWhileIdle,
//     );
//   }

//   static Future cancel(String id) async {
//     await notifications.cancel(id.hashCode);
//   }

//   static Future requestPermission() async {
//     await notifications
//         .resolvePlatformSpecificImplementation<
//           AndroidFlutterLocalNotificationsPlugin
//         >()
//         ?.requestNotificationsPermission();
//   }

//   static Future test() async {
//     await notifications.show(
//       0,
//       "Test 🔥",
//       "Notification works",
//       const NotificationDetails(
//         android: AndroidNotificationDetails(
//           'pill_channel',
//           'Pill Reminder',
//           importance: Importance.max,
//           priority: Priority.high,
//         ),
//       ),
//     );
//   }
// }
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:timezone/timezone.dart' as tz;
import 'package:timezone/data/latest.dart' as tz;

class NotificationService {
  static final FlutterLocalNotificationsPlugin notifications =
      FlutterLocalNotificationsPlugin();

  /// 🔥 INIT
  static Future init() async {
    const android = AndroidInitializationSettings('@mipmap/ic_launcher');

    const settings = InitializationSettings(android: android);

    await notifications.initialize(settings);

    // timezone init
    tz.initializeTimeZones();

    // permission (Android 13+)
    await requestPermission();
  }

  /// 🔥 SCHEDULE NOTIFICATION
  static Future schedule({
    required String id,
    required String title,
    required String body,
    required DateTime dateTime,
  }) async {
    final tzTime = tz.TZDateTime.from(dateTime, tz.local);

    print("🔥 SCHEDULE TZ TIME: $tzTime");

    await notifications.zonedSchedule(
      id.hashCode,
      title,
      body,
      tzTime,
      const NotificationDetails(
        android: AndroidNotificationDetails(
          'pill_channel',
          'Pill Reminder',
          channelDescription: 'Medication Reminder',
          importance: Importance.max,
          priority: Priority.high,
        ),
      ),
      androidScheduleMode: AndroidScheduleMode.exactAllowWhileIdle,
    );
  }

  /// 🔥 CANCEL
  static Future cancel(String id) async {
    await notifications.cancel(id.hashCode);
  }

  /// 🔥 PERMISSION
  static Future requestPermission() async {
    await notifications
        .resolvePlatformSpecificImplementation<
          AndroidFlutterLocalNotificationsPlugin
        >()
        ?.requestNotificationsPermission();
  }

  /// 🔥 TEST
  static Future test() async {
    await notifications.show(
      0,
      "Test 🔥",
      "Notification works",
      const NotificationDetails(
        android: AndroidNotificationDetails(
          'pill_channel',
          'Pill Reminder',
          channelDescription: 'Medication Reminder',
          importance: Importance.max,
          priority: Priority.high,
        ),
      ),
    );
  }
}
