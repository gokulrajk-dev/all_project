import 'package:flutter/material.dart';

import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: const HomePage(),
    );
  }
}


class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> with WidgetsBindingObserver {

  @override
  void initState() {
    super.initState();

    // Register observer
    WidgetsBinding.instance.addObserver(this);
    print("🔵 App Started");
  }

  @override
  void dispose() {
    // Remove observer
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    print("📌 APP LIFECYCLE: $state");

    if (state == AppLifecycleState.paused) {
      print("⏸ App moved to background");
      _saveData();
    }

    if (state == AppLifecycleState.resumed) {
      print("▶ App is back to foreground");
      _refreshData();
    }

    if (state == AppLifecycleState.inactive) {
      print("⚠ App is Inactive (incoming call / notification)");
    }
  }

  void _saveData() {
    print("💾 Saving unsaved data...");
    // Example: save to SharedPreferences or local DB
  }

  void _refreshData() {
    print("🔄 Refresh UI data...");
    // Example: fetch latest API or refresh GetX controller
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Lifecycle Demo"),
      ),
      body: const Center(
        child: Text(
          "Minimize the app and check your logs!",
          style: TextStyle(fontSize: 18),
        ),
      ),
    );
  }
}
