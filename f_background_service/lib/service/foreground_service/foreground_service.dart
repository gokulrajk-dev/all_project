// import 'dart:async';
// import 'dart:ui';
//
// import 'package:flutter_background_service/flutter_background_service.dart';
// import 'package:shared_preferences/shared_preferences.dart';
//
// @pragma('vm:entry-point')
// void onStart(ServiceInstance service) async {
//   DartPluginRegistrant.ensureInitialized();
//
//   SharedPreferences perf = await SharedPreferences.getInstance();
//   int counter = perf.getInt('counter') ?? 0;
//
//   service.on('stopService').listen((data) {
//     service.stopSelf();
//   });
//
//   Timer.periodic(Duration(seconds: 1), (timer) async {
//     counter++;
//     await perf.setInt('counter', counter);
//
//     service.invoke("update", {"count": counter});
//
//     if (service is AndroidServiceInstance) {
//       if (await service.isForegroundService()) {
//         service.setForegroundNotificationInfo(
//             title: "⏱ Counter Running", content: 'content: $counter');
//       }
//     }
//   });
// }
//
// class Foreground_service {
//   static final FlutterBackgroundService _service = FlutterBackgroundService();
//
//   static Future<void> initilized() async {
//     _service.configure(
//         iosConfiguration: IosConfiguration(),
//         androidConfiguration: AndroidConfiguration(
//           onStart: onStart,
//           isForegroundMode: true,
//           autoStart: true,
//           notificationChannelId: 'foreground_service',
//           initialNotificationContent: 'please wait...',
//           foregroundServiceNotificationId: 999,
//         ));
//   }
//
//   static Future<void> start() async {
//     _service.startService();
//   }
//
//   static Future<void> stop() async {
//     _service.invoke('stopService');
//   }
//   static FlutterBackgroundService get service => _service;
// }


// import 'dart:async';
// import 'dart:ui';
//
// import 'package:flutter_background_service/flutter_background_service.dart';
// import 'package:flutter_background_service_android/flutter_background_service_android.dart';
// import 'package:flutter_local_notifications/flutter_local_notifications.dart';
// import 'package:shared_preferences/shared_preferences.dart';
//
//
// @pragma('vm:entry-point')
// void onStart(ServiceInstance service) async {
//   DartPluginRegistrant.ensureInitialized();
//
//   final prefs = await SharedPreferences.getInstance();
//   int counter = prefs.getInt('counter') ?? 0;
//
//
//
//
//   // Stop listener
//   service.on('stopService').listen((event) {
//     service.stopSelf();
//   });
//
//   // Counter loop
//   Timer.periodic(const Duration(seconds: 1), (timer) async {
//     counter++;
//     await prefs.setInt('counter', counter);
//
//     service.invoke("update", {"count": counter});
//
//     if (service is AndroidServiceInstance) {
//       service.setForegroundNotificationInfo(
//         title: "Counter Running",
//         content: "Count: $counter",
//       );
//     }
//   });
// }
//
//
// class Foreground_Service {
//   static final _service = FlutterBackgroundService();
//
//
//
//   static Future<void> initialize() async {
//
//     final notifications = FlutterLocalNotificationsPlugin();
//
//     const AndroidNotificationChannel channel = AndroidNotificationChannel(
//       'foreground_service',
//       'Foreground Service',
//       importance: Importance.high,
//     );
//
//     await notifications
//         .resolvePlatformSpecificImplementation<
//         AndroidFlutterLocalNotificationsPlugin>()
//         ?.createNotificationChannel(channel);
//
//     await _service.configure(
//       iosConfiguration: IosConfiguration(),
//       androidConfiguration: AndroidConfiguration(
//         onStart: onStart,
//         isForegroundMode: true,
//         autoStart: false,
//         notificationChannelId: 'foreground_service',
//         initialNotificationTitle: 'Starting...',
//         initialNotificationContent: 'Please wait...',
//         foregroundServiceNotificationId: 888,
//         // foregroundServiceTypes: [AndroidForegroundType.dataSync],
//       ),
//     );
//   }
//
//   static Future<void> start() async {
//     await _service.startService();
//   }
//
//   static Future<void> stop() async {
//     _service.invoke('stopService');
//   }
//
//   static FlutterBackgroundService get service => _service;
// }


import 'dart:async';
import 'dart:ui';
import 'package:flutter_background_service/flutter_background_service.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:shared_preferences/shared_preferences.dart';

final FlutterLocalNotificationsPlugin notifications =
FlutterLocalNotificationsPlugin();

@pragma('vm:entry-point')
void onStart(ServiceInstance service) async {
  DartPluginRegistrant.ensureInitialized();

  final prefs = await SharedPreferences.getInstance();
  int counter = prefs.getInt('counter') ?? 0;
  int timers=prefs.getInt('user_number')??0;

  // Initialize notification plugin inside isolate
  await notifications.initialize(
    const InitializationSettings(
      android: AndroidInitializationSettings('@mipmap/ic_launcher'),
    ),
  );

  // Stop listener
  service.on('stopService').listen((event) {
    service.stopSelf();
  });

  // Counter loop
  Timer.periodic(const Duration(seconds: 1), (timer) async {
    counter++;
    if(timers!=0) {
      timers--;
    }
    await prefs.setInt('counter', counter);
    await prefs.setInt('user_number', timers);

    service.invoke("update", {"count": counter});
    service.invoke("timers", {"timere": timers});

    if (service is AndroidServiceInstance &&
        await service.isForegroundService()) {
      service.setForegroundNotificationInfo(
        title: "Counter Running",
        content: "Count: $counter",

      );
    }
    if (timers !=0 &&service is AndroidServiceInstance &&
        await service.isForegroundService()) {
      service.setForegroundNotificationInfo(
        title: "Counter Running",
        content: "Count: $timers",

      );
    }
    else if(service is AndroidServiceInstance &&
        await service.isForegroundService())
    {

      service.setForegroundNotificationInfo(
        title: "Counter Running",
        content: "timer complete",

      );
    }

  });
  // int lastShownTimer = -1;

  // Timer.periodic(const Duration(seconds: 1), (timer) async {
  //   counter++;
  //   if (timers > 0) timers--;
  //
  //   prefs.setInt('counter', counter);
  //   prefs.setInt('user_number', timers);
  //
  //   service.invoke("update", {"count": counter});
  //   service.invoke("timers", {"timere": timers});
  //
  //   if (service is AndroidServiceInstance &&
  //       await service.isForegroundService())
  //   {
  //     // 🔥 Only update if value changed
  //     if (timers != lastShownTimer) {
  //       lastShownTimer = timers;
  //
  //       if (timers > 0) {
  //         service.setForegroundNotificationInfo(
  //           title: "Timer Running",
  //           content: "Remaining: $timers minutes",
  //         );
  //       } else {
  //         service.setForegroundNotificationInfo(
  //           title: "Timer Completed",
  //           content: "Done!",
  //         );
  //       }
  //     }
  //   }
  // });

}

class Foreground_Service {
  static final _service = FlutterBackgroundService();

  static Future<void> initialize() async {

    await notifications
        .resolvePlatformSpecificImplementation<
        AndroidFlutterLocalNotificationsPlugin>()
        ?.requestNotificationsPermission();

    const AndroidNotificationChannel channel = AndroidNotificationChannel(
      'foreground_service',
      'Foreground Service',
      importance: Importance.high,
      // playSound: false,
    );

    await notifications
        .resolvePlatformSpecificImplementation<
        AndroidFlutterLocalNotificationsPlugin>()
        ?.createNotificationChannel(channel);

    await _service.configure(
      iosConfiguration: IosConfiguration(),
      androidConfiguration: AndroidConfiguration(
        onStart: onStart,
        isForegroundMode: true,
        autoStart: false,
        notificationChannelId: 'foreground_service',
        initialNotificationTitle: 'Counter Starting...',
        initialNotificationContent: 'Please wait...',
        foregroundServiceNotificationId: 888,
      ),
    );
  }

  static Future<void> start() async {
    await _service.startService();
  }

  static Future<void> stop() async {
    _service.invoke('stopService');
  }

  static FlutterBackgroundService get service => _service;
}
