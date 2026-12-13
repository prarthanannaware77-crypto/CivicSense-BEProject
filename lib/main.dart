import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:super_x/View/Landing_Module/Splash_Screen.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(
    options: FirebaseOptions(
      apiKey: "AIzaSyC5xpo_SUY0BYO7RUKRgbalzTB6pAdRQ-4",
      appId: "1:492538418981:android:94cc3622902de393602ccc",
      messagingSenderId: "492538418981",
      projectId: "civic-connect-c6285",
    ),
  );
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      title: "Civic Issue Reporting",
      debugShowCheckedModeBanner: false,
      home: SplashScreen(),
    );
  }
}
