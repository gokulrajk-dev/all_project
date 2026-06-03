// // import 'package:flutter/material.dart';
// // import 'package:google_map/maps/google_maps.dart';
// //
// // void main() {
// //   runApp(const MyApp());
// // }
// //
// // class MyApp extends StatelessWidget {
// //   const MyApp({super.key});
// //
// //   // This widget is the root of your application.
// //   @override
// //   Widget build(BuildContext context) {
// //     return MaterialApp(
// //       debugShowCheckedModeBanner: false,
// //       title: 'Flutter Demo',
// //       theme: ThemeData(
// //         // This is the theme of your application.
// //         //
// //         // TRY THIS: Try running your application with "flutter run". You'll see
// //         // the application has a purple toolbar. Then, without quitting the app,
// //         // try changing the seedColor in the colorScheme below to Colors.green
// //         // and then invoke "hot reload" (save your changes or press the "hot
// //         // reload" button in a Flutter-supported IDE, or press "r" if you used
// //         // the command line to start the app).
// //         //
// //         // Notice that the counter didn't reset back to zero; the application
// //         // state is not lost during the reload. To reset the state, use hot
// //         // restart instead.
// //         //
// //         // This works for code too, not just values: Most code changes can be
// //         // tested with just a hot reload.
// //         colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
// //         useMaterial3: true,
// //       ),
// //       home: MapRouteApp(),
// //     );
// //   }
// // }
// //

// import 'package:flutter/material.dart';
//
// void main() {
//   runApp(MyApp());
// }
//
// class MyApp extends StatelessWidget {
//   @override
//   Widget build(BuildContext context) {
//     return MaterialApp(
//       debugShowCheckedModeBanner: false,
//       home: HomeScreen(),
//     );
//   }
// }
//
// class HomeScreen extends StatefulWidget {
//   @override
//   _HomeScreenState createState() => _HomeScreenState();
// }
//
// class _HomeScreenState extends State<HomeScreen> {
//   int _selectedIndex = 0; // For the bottom navigation bar
//   int _selectedTabIndex = 0; // For the upper bottom bar (secondary tab bar)
//
//   // List of pages for the bottom navigation bar
//   static List<Widget> _pages = <Widget>[
//     HomeContent(), // Home page content
//     const Center(child: Text('You Page')),
//     const Center(child: Text('Cart Page')),
//     const Center(child: Text('Menu Page')),
//     const Center(child: Text('Rufus Page')),
//   ];
//
//   void _onItemTapped(int index) {
//     setState(() {
//       _selectedIndex = index;
//     });
//   }
//
//   void _onTabTapped(int index) {
//     setState(() {
//       _selectedTabIndex = index;
//     });
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       body: Column(
//         children: [
//           // Main content area (replace with your grid of categories)
//           Expanded(
//             child: _pages[_selectedIndex],
//           ),
//           // Upper bottom bar (secondary tab bar)
//           Container(
//             color: Colors.white,
//             padding: EdgeInsets.symmetric(vertical: 8.0),
//             child: Row(
//               mainAxisAlignment: MainAxisAlignment.spaceEvenly,
//               children: [
//                 _buildTabButton('Orders', 0),
//                 _buildTabButton('Buy Again', 1),
//                 _buildTabButton('Account', 2),
//                 _buildTabButton('Lists', 3),
//               ],
//             ),
//           ),
//         ],
//       ),
//       // Bottom navigation bar
//       bottomNavigationBar: BottomNavigationBar(
//         items: const <BottomNavigationBarItem>[
//           BottomNavigationBarItem(
//             icon: Icon(Icons.home),
//             label: 'Home',
//           ),
//           BottomNavigationBarItem(
//             icon: Icon(Icons.person),
//             label: 'You',
//           ),
//           BottomNavigationBarItem(
//             icon: Icon(Icons.shopping_cart),
//             label: 'Cart',
//           ),
//           BottomNavigationBarItem(
//             icon: Icon(Icons.menu),
//             label: 'Menu',
//           ),
//           BottomNavigationBarItem(
//             icon: Icon(Icons.pets),
//             label: 'Rufus',
//           ),
//         ],
//         currentIndex: _selectedIndex,
//         selectedItemColor: Colors.teal,
//         unselectedItemColor: Colors.grey,
//         onTap: _onItemTapped,
//         type: BottomNavigationBarType.fixed,
//       ),
//     );
//   }
//
//   // Helper method to build the buttons for the upper bottom bar
//   Widget _buildTabButton(String title, int index) {
//     return Expanded(
//       child: TextButton(
//         onPressed: () => _onTabTapped(index),
//         child: Text(
//           title,
//           style: TextStyle(
//             color: _selectedTabIndex == index ? Colors.teal : Colors.grey,
//             fontWeight: _selectedTabIndex == index ? FontWeight.bold : FontWeight.normal,
//           ),
//         ),
//       ),
//     );
//   }
// }
//
// // Placeholder for the Home page content (grid of categories)
// class HomeContent extends StatelessWidget {
//   @override
//   Widget build(BuildContext context) {
//     return SingleChildScrollView(
//       child: Column(
//         children: [
//           // Search bar
//           Padding(
//             padding: const EdgeInsets.all(8.0),
//             child: TextField(
//               decoration: InputDecoration(
//                 hintText: 'Search or ask a question',
//                 prefixIcon: Icon(Icons.search),
//                 border: OutlineInputBorder(
//                   borderRadius: BorderRadius.circular(10),
//                 ),
//               ),
//             ),
//           ),
//           // Grid of categories
//           GridView.count(
//             crossAxisCount: 3,
//             shrinkWrap: true,
//             physics: NeverScrollableScrollPhysics(),
//             padding: EdgeInsets.all(8.0),
//             crossAxisSpacing: 8.0,
//             mainAxisSpacing: 8.0,
//             children: [
//               _buildCategoryCard('Amazon Pay', Icons.payment),
//               _buildCategoryCard('Mobiles, Electronics & Alexa', Icons.phone_android),
//               _buildCategoryCard('Amazon Bazaar', Icons.store),
//               _buildCategoryCard('Deals & Savings', Icons.local_offer),
//               _buildCategoryCard('Grocery & Pet Supplies', Icons.local_grocery_store),
//               _buildCategoryCard('miniTV, Video & Music', Icons.tv),
//               _buildCategoryCard('Fashion & Beauty', Icons.style),
//               _buildCategoryCard('Home, Furniture & Decor', Icons.home),
//               _buildCategoryCard('Prime', Icons.star),
//               _buildCategoryCard('Pharmacy, Health & Household', Icons.local_pharmacy),
//               _buildCategoryCard('Games & Live Shopping', Icons.videogame_asset),
//               _buildCategoryCard('Toys, Children & Baby', Icons.toys),
//             ],
//           ),
//         ],
//       ),
//     );
//   }
//
//   // Helper method to build category cards
//   Widget _buildCategoryCard(String title, IconData icon) {
//     return Card(
//       elevation: 2,
//       child: Column(
//         mainAxisAlignment: MainAxisAlignment.center,
//         children: [
//           Icon(icon, size: 40, color: Colors.teal),
//           SizedBox(height: 8),
//           Text(
//             title,
//             textAlign: TextAlign.center,
//             style: TextStyle(fontSize: 12),
//           ),
//         ],
//       ),
//     );
//   }
// }



// import 'package:flutter/material.dart';
// import '';
//
// void main(){
//   runApp(notify());
// }
//
// class notify extends StatefulWidget {
//   const notify({super.key});
//
//   @override
//   State<notify> createState() => _notifyState();
// }
//
// class _notifyState extends State<notify> {
//   @override
//   Widget build(BuildContext context) {
//     return MaterialApp(
//       home: Scaffold(
//         appBar: AppBar(),
//         body: Center(
//           child: Container(
//             child: Column(
//               mainAxisAlignment: MainAxisAlignment.center,
//               children: [
//                 ElevatedButton(onPressed: ()=> NotificationApi.showNotification(
//
//                 ),
//               child: Text("simple notification")),
//                 ElevatedButton(onPressed: (){}, child: Text("simple notification")),
//                 ElevatedButton(onPressed: (){}, child: Text("simple notification")),
//               ],
//             ),
//           ),
//         ),
//       ),
//     );
//   }
// }

import 'package:flutter/material.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:timezone/data/latest.dart' as tz;
import 'package:timezone/timezone.dart' as tz;

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  tz.initializeTimeZones(); // Initialize timezone data
  await initializeNotifications(); // Await notification setup
  runApp(const MyApp());
}

// Initialize the notification plugin globally
final FlutterLocalNotificationsPlugin flutterLocalNotificationsPlugin =
FlutterLocalNotificationsPlugin();

Future<void> initializeNotifications() async {
  // Android settings
  const AndroidInitializationSettings androidSettings =
  AndroidInitializationSettings('ic_notification'); // Icon must exist in drawable

  // iOS settings
  const DarwinInitializationSettings iosSettings = DarwinInitializationSettings(
    requestAlertPermission: true,
    requestBadgePermission: true,
    requestSoundPermission: true,
  );

  // Combine settings
  const InitializationSettings initializationSettings = InitializationSettings(
    android: androidSettings,
    iOS: iosSettings,
  );

  // Initialize the plugin
  bool? initialized = await flutterLocalNotificationsPlugin.initialize(
    initializationSettings,
    onDidReceiveNotificationResponse: (NotificationResponse response) async {
      debugPrint('Notification tapped with payload: ${response.payload}');
    },
  );
  debugPrint('Notifications initialized: $initialized');

  // Request Android 13+ permissions
  final androidPlugin = flutterLocalNotificationsPlugin
      .resolvePlatformSpecificImplementation<AndroidFlutterLocalNotificationsPlugin>();
  if (androidPlugin != null) {
    bool? granted = await androidPlugin.requestNotificationsPermission();
    debugPrint('Android permission granted: $granted');
  }

  // Request iOS permissions
  final iosPlugin = flutterLocalNotificationsPlugin
      .resolvePlatformSpecificImplementation<IOSFlutterLocalNotificationsPlugin>();
  if (iosPlugin != null) {
    bool? granted = await iosPlugin.requestPermissions(
      alert: true,
      badge: true,
      sound: true,
    );
    debugPrint('iOS permission granted: $granted');
  }
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: const NotificationScreen(),
    );
  }
}

class NotificationScreen extends StatelessWidget {
  const NotificationScreen({super.key});

  // Show immediate notification
  Future<void> _showNotification() async {
    debugPrint('Attempting to show immediate notification');

    const AndroidNotificationDetails androidDetails = AndroidNotificationDetails(
      'channel_id',
      'Channel Name',
      channelDescription: 'Channel for local notifications',
      importance: Importance.max,
      priority: Priority.high,
      showWhen: true,
    );

    const DarwinNotificationDetails iosDetails = DarwinNotificationDetails(
      presentAlert: true,
      presentBadge: true,
      presentSound: true,
    );

    const NotificationDetails notificationDetails = NotificationDetails(
      android: androidDetails,
      iOS: iosDetails,
    );

    await flutterLocalNotificationsPlugin.show(
      0, // Unique ID for immediate notification
      'Immediate Notification',
      'This is an immediate notification!',
      notificationDetails,
      payload: 'immediate_payload',
    );

    debugPrint('Immediate notification sent');
  }

  // Schedule a notification
  Future<void> _scheduleNotification() async {
    debugPrint('Attempting to schedule notification');

    const AndroidNotificationDetails androidDetails = AndroidNotificationDetails(
      'channel_id',
      'Channel Name',
      channelDescription: 'Channel for local notifications',
      importance: Importance.max,
      priority: Priority.high,
      showWhen: true,
    );

    const DarwinNotificationDetails iosDetails = DarwinNotificationDetails(
      presentAlert: true,
      presentBadge: true,
      presentSound: true,
    );

    const NotificationDetails notificationDetails = NotificationDetails(
      android: androidDetails,
      iOS: iosDetails,
    );

    // Schedule 10 seconds from now in a specific timezone
    final location = tz.getLocation('America/New_York');
    final scheduledTime = tz.TZDateTime.now(location).add(const Duration(seconds: 10));

    await flutterLocalNotificationsPlugin.zonedSchedule(
      1, // Unique ID for scheduled notification
      'Scheduled Notification',
      'This will appear in 10 seconds!',
      scheduledTime,
      notificationDetails,
      androidScheduleMode: AndroidScheduleMode.exactAllowWhileIdle,
      payload: 'scheduled_payload',
    );

    debugPrint('Notification scheduled for: $scheduledTime');
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Local Notifications Demo'),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            ElevatedButton(
              onPressed: _showNotification,
              child: const Text('Show Immediate Notification'),
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: _scheduleNotification,
              child: const Text('Schedule Notification (10 sec)'),
            ),
          ],
        ),
      ),
    );
  }
}