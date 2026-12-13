
import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:lottie/lottie.dart';

import 'package:super_x/Controller/Login_Controller.dart';
import 'package:super_x/Custom_Wdgets/Show_Snckbar.dart';
import 'package:super_x/View/Dashboard_Module/Bottom_Navigation.dart';
import 'package:super_x/View/Admin_Module/admin_bottom_bar.dart';
import 'package:super_x/View/Login_Module/Login_with_Email_Password/Sign_Up_Screen.dart';
import 'package:super_x/View/Login_Module/Login_with_Email_Password/forgot_password_Screen.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  bool _isVisible = true;
  bool isloder = false;

  final TextEditingController _emailController =
      TextEditingController();

  final TextEditingController _passwordController =
      TextEditingController();

  final LoginController _loginController = LoginController();

  void clearController() {
    _emailController.clear();
    _passwordController.clear();
  }

  // Email and Password Login
  Future<void> userlogin() async {
    if (isloder) return;

    if (_emailController.text.trim().isEmpty ||
        _passwordController.text.isEmpty) {
      ShowSnckbar().showSnackBar(
        context,
        "All fields are required",
        bgcolor: Colors.red,
      );
      return;
    }

    setState(() {
      isloder = true;
    });

    try {
      // Step 1: Login through Firebase Authentication.
      UserCredential userCredential =
          await _loginController.loginWithEmailPassword(
        email: _emailController.text.trim(),
        password: _passwordController.text,
      );

      // Step 2: Get authenticated user.
      User? currentUser = userCredential.user;

      if (currentUser == null) {
        throw Exception("User authentication failed.");
      }

      // Step 3: Fetch user data from Firestore.
      DocumentSnapshot userDocument =
          await FirebaseFirestore.instance
              .collection('users')
              .doc(currentUser.uid)
              .get();

      if (!mounted) return;

      // Step 4: Check whether user document exists.
      if (!userDocument.exists) {
        ShowSnckbar().showSnackBar(
          context,
          "User profile not found.",
          bgcolor: Colors.red,
        );
        return;
      }

      // Step 5: Get user role.
      Map<String, dynamic> userData =
          userDocument.data() as Map<String, dynamic>;

      String role = (userData['role'] ?? '')
          .toString()
          .trim()
          .toLowerCase();

      // Step 6: Navigate according to role.
      Widget nextScreen;

      if (role == "admin") {
        nextScreen = const AdminBottomBar();
      } else if (role == "user") {
        nextScreen = const FloatingBottomNavigation();
      } else {
        ShowSnckbar().showSnackBar(
          context,
          "User role not configured. Contact administrator.",
          bgcolor: Colors.red,
        );
        return;
      }

      ShowSnckbar().showSnackBar(
        context,
        "Login Successfully",
        bgcolor: Colors.green,
      );

      clearController();

      Navigator.pushReplacement(
        context,
        PageRouteBuilder(
          pageBuilder: (_, __, ___) => nextScreen,
          transitionsBuilder: (_, animation, __, child) {
            return FadeTransition(
              opacity: animation,
              child: child,
            );
          },
          transitionDuration:
              const Duration(milliseconds: 300),
        ),
      );
    } on FirebaseAuthException catch (error) {
      if (!mounted) return;

      String message;

      switch (error.code) {
        case "wrong-password":
          message = "Wrong Password";
          break;

        case "user-not-found":
          message = "User not found";
          break;

        case "invalid-email":
          message = "The email address is badly formatted.";
          break;

        case "invalid-credential":
          message = "Invalid email or password.";
          break;

        case "user-disabled":
          message = "This account has been disabled.";
          break;

        default:
          message = error.message ?? "Something went wrong.";
      }

      ShowSnckbar().showSnackBar(
        context,
        message,
        bgcolor: Colors.red,
      );
    } catch (error) {
      if (!mounted) return;

      ShowSnckbar().showSnackBar(
        context,
        "Something went wrong. Please try again.",
        bgcolor: Colors.red,
      );
    } finally {
      if (mounted) {
        setState(() {
          isloder = false;
        });
      }
    }
  }

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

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
              colors: [
                Color(0xfff8f9fa),
                Color(0xffe6f0ff),
              ],
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
            ),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              const SizedBox(height: 20),

              // Back Button
              Row(
                children: [
                  Padding(
                    padding: const EdgeInsets.only(
                      left: 20,
                      top: 40,
                    ),
                    child: GestureDetector(
                      onTap: () {
                        Navigator.pop(context);
                      },
                      child: Container(
                        height: 50,
                        width: 50,
                        decoration: BoxDecoration(
                          color: Colors.black12,
                          borderRadius:
                              BorderRadius.circular(22),
                        ),
                        child: const Icon(
                          Icons.arrow_back_ios_new,
                        ),
                      ),
                    ),
                  ),
                ],
              ),

              // Lottie Animation
              Lottie.asset(
                "assets/Lottie_Animation/Login lottie yellow.json",
                height: 180,
                repeat: true,
              ),

              const SizedBox(height: 20),

              // Heading
              Text(
                "Welcome Back 👋",
                style: GoogleFonts.poppins(
                  fontSize: 26,
                  fontWeight: FontWeight.bold,
                  color: Colors.black87,
                ),
              ),

              const SizedBox(height: 8),

              Padding(
                padding:
                    const EdgeInsets.symmetric(horizontal: 25),
                child: Text(
                  "Raise your voice for a better city.\nReport civic issues and be the change!",
                  textAlign: TextAlign.center,
                  style: GoogleFonts.poppins(
                    fontSize: 15,
                    fontWeight: FontWeight.w400,
                    color: Colors.grey[700],
                  ),
                ),
              ),

              const SizedBox(height: 40),

              // Email Field
              Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 25,
                  vertical: 8,
                ),
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 400),
                  curve: Curves.easeInOut,
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(25),
                    boxShadow: const [
                      BoxShadow(
                        color: Colors.black12,
                        blurRadius: 6,
                        offset: Offset(0, 3),
                      ),
                    ],
                  ),
                  child: TextField(
                    controller: _emailController,
                    keyboardType: TextInputType.emailAddress,
                    decoration: const InputDecoration(
                      contentPadding:
                          EdgeInsets.symmetric(vertical: 18),
                      hintText: "Email",
                      border: InputBorder.none,
                      prefixIcon: Icon(
                        Icons.email_outlined,
                        color: Colors.deepPurple,
                      ),
                    ),
                  ),
                ),
              ),

              // Password Field
              Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 25,
                  vertical: 8,
                ),
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 400),
                  curve: Curves.easeInOut,
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(25),
                    boxShadow: const [
                      BoxShadow(
                        color: Colors.black12,
                        blurRadius: 6,
                        offset: Offset(0, 3),
                      ),
                    ],
                  ),
                  child: TextField(
                    controller: _passwordController,
                    obscureText: _isVisible,
                    decoration: InputDecoration(
                      contentPadding:
                          const EdgeInsets.symmetric(vertical: 18),
                      hintText: "Password",
                      border: InputBorder.none,
                      prefixIcon: const Icon(
                        Icons.lock_outline,
                        color: Colors.deepPurple,
                      ),
                      suffixIcon: IconButton(
                        onPressed: () {
                          setState(() {
                            _isVisible = !_isVisible;
                          });
                        },
                        icon: Icon(
                          _isVisible
                              ? Icons.visibility_off
                              : Icons.visibility,
                          color: Colors.deepPurple,
                        ),
                      ),
                    ),
                  ),
                ),
              ),

              // Forgot Password
              Padding(
                padding: const EdgeInsets.only(
                  right: 30,
                  top: 10,
                ),
                child: Align(
                  alignment: Alignment.centerRight,
                  child: GestureDetector(
                    onTap: () {
                      Navigator.push(
                        context,
                        PageRouteBuilder(
                          pageBuilder: (_, __, ___) =>
                              const ForgotPasswordScreen(),
                          transitionsBuilder:
                              (_, animation, __, child) {
                            return FadeTransition(
                              opacity: animation,
                              child: child,
                            );
                          },
                          transitionDuration:
                              const Duration(milliseconds: 300),
                        ),
                      );
                    },
                    child: Text(
                      "Forgot Password?",
                      style: GoogleFonts.poppins(
                        color: Colors.deepPurple,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ),
                ),
              ),

              const SizedBox(height: 30),

              // Sign In Button
              Padding(
                padding:
                    const EdgeInsets.symmetric(horizontal: 25),
                child: GestureDetector(
                  onTap: isloder ? null : userlogin,
                  child: Container(
                    height: 55,
                    alignment: Alignment.center,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(25),
                      gradient: const LinearGradient(
                        colors: [
                          Color(0xFF1379CD),
                          Color(0xFF3B82F6),
                        ],
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                      ),
                      boxShadow: const [
                        BoxShadow(
                          color: Colors.black26,
                          blurRadius: 5,
                          offset: Offset(0, 3),
                        ),
                      ],
                    ),
                    child: isloder
                        ? Row(
                            mainAxisAlignment:
                                MainAxisAlignment.center,
                            children: [
                              const SizedBox(
                                width: 22,
                                height: 22,
                                child: CircularProgressIndicator(
                                  color: Colors.white,
                                  strokeWidth: 2.5,
                                ),
                              ),
                              const SizedBox(width: 12),
                              Text(
                                "Sign In...",
                                style: GoogleFonts.poppins(
                                  fontSize: 16,
                                  color: Colors.white,
                                ),
                              ),
                            ],
                          )
                        : Text(
                            "Sign In",
                            style: GoogleFonts.poppins(
                              fontSize: 18,
                              fontWeight: FontWeight.w600,
                              color: Colors.white,
                            ),
                          ),
                  ),
                ),
              ),

              const SizedBox(height: 20),

              // Create New Account Button
              Padding(
                padding:
                    const EdgeInsets.symmetric(horizontal: 25),
                child: GestureDetector(
                  onTap: () {
                    Navigator.push(
                      context,
                      PageRouteBuilder(
                        pageBuilder: (_, __, ___) =>
                            const SignUpScreen(),
                        transitionsBuilder:
                            (_, animation, __, child) {
                          return FadeTransition(
                            opacity: animation,
                            child: child,
                          );
                        },
                        transitionDuration:
                            const Duration(milliseconds: 300),
                      ),
                    );
                  },
                  child: Container(
                    height: 55,
                    alignment: Alignment.center,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(25),
                      border: Border.all(color: Colors.black38),
                      gradient: const LinearGradient(
                        colors: [
                          Color(0xfff8f9fa),
                          Color(0xffe6f0ff),
                        ],
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                      ),
                    ),
                    child: Text(
                      "Create New Account",
                      style: GoogleFonts.poppins(
                        color: Colors.black87,
                        fontSize: 17,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
