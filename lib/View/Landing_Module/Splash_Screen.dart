import 'dart:async';
import 'dart:developer';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:lottie/lottie.dart';
import 'package:super_x/Controller/Login_Controller.dart';
import 'package:super_x/View/Dashboard_Module/Bottom_Navigation.dart';
import 'package:super_x/View/Dashboard_Module/onboarding_Screen.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen>
    with SingleTickerProviderStateMixin {
  @override
  void initState() {
    super.initState();

    _controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 2),
    );
    _scaleAnimation = CurvedAnimation(
      parent: _controller,
      curve: Curves.elasticOut,
    );
    _controller.forward();

    Future.delayed(Duration(seconds: 6), () {
      navigateToLandingPage();
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  late AnimationController _controller;
  late Animation<double> _scaleAnimation;

  void navigateToLandingPage() async {
    LoginController loginController = LoginController();
    await loginController.getUserData();
    log("${loginController.getUserData()}");
    if (loginController.isLoggedin) {
      Navigator.pushReplacement(
        context,
        PageRouteBuilder(
          pageBuilder: (_, __, ___) => const FloatingBottomNavigation(),
          transitionsBuilder: (_, animation, __, child) {
            return FadeTransition(opacity: animation, child: child);
          },
          transitionDuration: const Duration(milliseconds: 800),
        ),
      );

      log("${loginController.isLoggedin}");
    } else {
      Navigator.pushReplacement(
        context,
        PageRouteBuilder(
          pageBuilder: (_, __, ___) => const OnboardingScreen(),
          transitionsBuilder: (_, animation, __, child) {
            return FadeTransition(opacity: animation, child: child);
          },
          transitionDuration: const Duration(milliseconds: 800),
        ),
      );
      log("${loginController.isLoggedin}");
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        width: double.infinity,
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Color(0xffe6f0ff), Color(0xffcce0ff), Color(0xffb3d1ff)],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            ScaleTransition(
              scale: _scaleAnimation,
              child: Image.asset("assets/Images/public.png", height: 120),
            ),
            const SizedBox(height: 30),
            Text(
              "Welcome",
              style: GoogleFonts.poppins(
                fontSize: 24,
                fontWeight: FontWeight.w600,
                color: Colors.black87,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              "Civic Connect",
              style: GoogleFonts.poppins(
                fontSize: 32,
                fontWeight: FontWeight.bold,
                color: const Color(0xff1379cd),
              ),
            ),
            const SizedBox(height: 12),

            Text(
              "Connecting citizens with authorities",
              style: GoogleFonts.roboto(fontSize: 15, color: Colors.black54),
            ),
            const SizedBox(height: 40),
            Lottie.asset(
              "assets/Lottie_Animation/Loading animation blue.json",
              height: 80,
            ),
          ],
        ),
      ),
    );
  }
}
