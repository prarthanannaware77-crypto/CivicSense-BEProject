import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:lottie/lottie.dart';
import 'package:super_x/View/Login_Module/Login_with_Email_Password/Login_Screen.dart';
import 'package:super_x/View/Login_Module/Login_with_Email_Password/Sign_Up_Screen.dart';
import 'package:super_x/View/Login_Module/Login_with_phone_Number/Login_with_phone_Screen.dart';

class LandingPage extends StatefulWidget {
  const LandingPage({super.key});

  @override
  State<LandingPage> createState() => _LandingPageState();
}

class _LandingPageState extends State<LandingPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SingleChildScrollView(
        child: Container(
          height: MediaQuery.of(context).size.height,
          width: double.infinity,
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              colors: [Color(0xfff8f9fa), Color(0xffe6f0ff)],
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
            ),
          ),
          child: Column(
            children: [
              Padding(
                padding: const EdgeInsets.only(right: 10, left: 10, top: 110),
                child: Lottie.asset(
                  "assets/Lottie_Animation/Welcome Screen.json",
                ),
              ),
              Text(
                "Welcome to Civic Connect",
                style: GoogleFonts.poppins(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                ),
              ),
              SizedBox(height: 50),
              GestureDetector(
                onTap: () {
                  Navigator.push(
                    context,
                    PageRouteBuilder(
                      pageBuilder: (_, __, ___) => const LoginScreen(),
                      transitionsBuilder: (_, animation, __, child) {
                        return FadeTransition(opacity: animation, child: child);
                      },
                      transitionDuration: const Duration(milliseconds: 300),
                    ),
                  );
                },
                child: Hero(
                  tag: "login_btn",
                  child: Container(
                    height: 60,
                    width: MediaQuery.of(context).size.width * 0.88,
                    decoration: BoxDecoration(
                      color: const Color.fromARGB(255, 19, 121, 205),
                      borderRadius: BorderRadius.circular(20),
                      boxShadow: [
                        BoxShadow(color: Colors.black26, blurRadius: 4),
                      ],
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(
                          Icons.email_outlined,
                          color: const Color.fromARGB(255, 245, 242, 242),
                          size: 26,
                        ),
                        SizedBox(width: 10),
                        Text(
                          "Login With Email & Password",
                          style: GoogleFonts.poppins(
                            color: const Color.fromARGB(255, 245, 242, 242),
                            fontSize: 15,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
              SizedBox(height: 23),
              GestureDetector(
                onTap: () {
                  Navigator.push(
                    context,
                    PageRouteBuilder(
                      pageBuilder: (_, __, ___) => const LoginWithPhone(),
                      transitionsBuilder: (_, animation, __, child) {
                        return FadeTransition(opacity: animation, child: child);
                      },
                      transitionDuration: const Duration(milliseconds: 300),
                    ),
                  );
                },
                child: Container(
                  height: 60,
                  width: MediaQuery.of(context).size.width * 0.88,
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      colors: [Color(0xfff8f9fa), Color(0xffe6f0ff)],
                      begin: Alignment.topCenter,
                      end: Alignment.bottomCenter,
                    ),
                    border: Border.all(
                      color: const Color.fromARGB(255, 19, 121, 205),
                    ),
                    borderRadius: BorderRadius.circular(20),
                    boxShadow: [
                      BoxShadow(color: Colors.black26, blurRadius: 4),
                    ],
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(
                        Icons.mobile_friendly_outlined,
                        color: const Color.fromARGB(255, 19, 121, 205),
                        size: 26,
                      ),
                      SizedBox(width: 10),
                      Text(
                        "Login With Phone Number",
                        style: GoogleFonts.poppins(
                          color: const Color.fromARGB(255, 19, 121, 205),
                          fontSize: 15,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              SizedBox(height: 23),
              GestureDetector(
                onTap: () {},
                child: Container(
                  height: 60,
                  width: MediaQuery.of(context).size.width * 0.88,
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      colors: [Color(0xfff8f9fa), Color(0xffe6f0ff)],
                      begin: Alignment.topCenter,
                      end: Alignment.bottomCenter,
                    ),
                    border: Border.all(
                      color: const Color.fromARGB(255, 19, 121, 205),
                    ),
                    borderRadius: BorderRadius.circular(20),
                    boxShadow: [
                      BoxShadow(color: Colors.black26, blurRadius: 4),
                    ],
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Image.asset(
                        "assets/Images/google-logo.png",
                        height: 56,
                        width: 56,
                      ),
                      SizedBox(width: 2),
                      Text(
                        "Sign in With Google",
                        style: GoogleFonts.poppins(
                          color: const Color.fromARGB(255, 19, 121, 205),
                          fontSize: 15,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              SizedBox(height: 25),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    "Don't have an account?",
                    style: GoogleFonts.poppins(
                      color: Colors.black54,
                      fontSize: 15,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  SizedBox(width: 5),
                  GestureDetector(
                    onTap: () {
                      Navigator.push(
                        context,
                        PageRouteBuilder(
                          pageBuilder: (_, __, ___) => const SignUpScreen(),
                          transitionsBuilder: (_, animation, __, child) {
                            return FadeTransition(
                              opacity: animation,
                              child: child,
                            );
                          },
                          transitionDuration: const Duration(milliseconds: 300),
                        ),
                      );
                    },
                    child: Text(
                      " Sign Up",
                      style: GoogleFonts.poppins(
                        color: const Color.fromARGB(255, 19, 121, 205),
                        fontSize: 15,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
