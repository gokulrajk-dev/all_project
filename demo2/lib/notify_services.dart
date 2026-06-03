import 'package:flutter_local_notifications/flutter_local_notifications.dart';

class Notifservice {
  final notificationPlugin = FlutterLocalNotificationsPlugin();
  bool _isInitialized = false;

  bool get isInitialized => _isInitialized;

//   INITISLIZED

  Future<void> initnotification() async {
    const initSettingAndroid =
    AndroidInitializationSettings('@mipmap/ic_launcher');
    const initSetting = InitializationSettings(
      android: initSettingAndroid,
    );
    await notificationPlugin.initialize(initSetting);
  }

  NotificationDetails notificationDetails() {
    return const NotificationDetails(
        android: AndroidNotificationDetails(
            'daily_channel_id',
            'daily Notification',
            channelDescription: 'daily notifcation channel',
            importance: Importance.max,
            priority: Priority.high
        ));
  }


Future<void> showNotification({
  int id = 0,
  String? title,
  String? body
}) async {
  return notificationPlugin.show(id, title, body, const NotificationDetails());
}

}
