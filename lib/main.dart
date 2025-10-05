import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:super_x/View/Landing_Module/Splash_Screen.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(
    options: FirebaseOptions(
      apiKey: "AIzaSyCPXmz-aVxjqvqgmA4Tuf7xyEnC9lpU5Ks",
      appId: "1:997037010645:android:55e933d3a29d65da7afc5c",
      messagingSenderId: "997037010645",
      projectId: "civic-issue-app-1e61d",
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
