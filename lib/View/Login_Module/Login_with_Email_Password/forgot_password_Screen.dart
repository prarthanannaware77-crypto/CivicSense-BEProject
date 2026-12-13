
import 'dart:developer';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:lottie/lottie.dart';
import 'package:super_x/Custom_Wdgets/Show_Snckbar.dart';

class ForgotPasswordScreen extends StatefulWidget {
  const ForgotPasswordScreen({super.key});

  @override
  State<ForgotPasswordScreen> createState() => _ForgotPasswordScreenState();
}

class _ForgotPasswordScreenState extends State<ForgotPasswordScreen> {
  final TextEditingController _emailController = TextEditingController();
  final FirebaseAuth _firebaseAuth = FirebaseAuth.instance;

  bool isloading = false;

  void clearcontroller() {
    _emailController.clear();
  }

  void passwordReset() async {
    if (isloading) return;

    if (_emailController.text.trim().isNotEmpty) {
      setState(() {
        isloading = true;
      });

      try {
        await _firebaseAuth.sendPasswordResetEmail(
          email: _emailController.text.trim(),
        );

        if (!mounted) return;

        ShowSnckbar().showSnackBar(
          context,
          "Password Reset Link sent - Check Your Email",
          bgcolor: Colors.green,
        );

        clearcontroller();

      } on FirebaseAuthException catch (error) {
        log(error.message.toString());
        log("Error: $error");

        if (!mounted) return;

        if (error.code == "invalid-email") {
          ShowSnckbar().showSnackBar(
            context,
            "The email address is badly formatted.",
            bgcolor: Colors.red,
          );
        } else if (error.code == "user-not-found") {
          ShowSnckbar().showSnackBar(
            context,
            "No account found with this email.",
            bgcolor: Colors.red,
          );
        } else if (error.code == "too-many-requests") {
          ShowSnckbar().showSnackBar(
            context,
            "Too many requests. Please try again later.",
            bgcolor: Colors.red,
          );
        } else if (error.code == "network-request-failed") {
          ShowSnckbar().showSnackBar(
            context,
            "Please check your internet connection.",
            bgcolor: Colors.red,
          );
        } else {
          ShowSnckbar().showSnackBar(
            context,
            error.message ?? "Something Went Wrong",
            bgcolor: Colors.red,
          );
        }
      } catch (error) {
        log("Password Reset Error: $error");

        if (!mounted) return;

        ShowSnckbar().showSnackBar(
          context,
          "Something Went Wrong. Please try again.",
          bgcolor: Colors.red,
        );
      } finally {
        if (mounted) {
          setState(() {
            isloading = false;
          });
        }
      }
    } else {
      ShowSnckbar().showSnackBar(
        context,
        "Email is required",
        bgcolor: Colors.red,
      );
    }
  }

  @override
  void dispose() {
    _emailController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xfff8f9fa),
      body: Container(
        height: MediaQuery.of(context).size.height,
        width: double.infinity,
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Color(0xfff8f9fa), Color(0xffe6f0ff)],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              SizedBox(height: 20),
              Row(
                children: [
                  Padding(
                    padding: const EdgeInsets.only(left: 20, top: 40),
                    child: GestureDetector(
                      onTap: () {
                        Navigator.pop(context);
                      },
                      child: Container(
                        height: 50,
                        width: 50,
                        decoration: BoxDecoration(
                          color: Colors.black12,
                          borderRadius: BorderRadius.circular(22),
                        ),
                        child: Icon(Icons.arrow_back_ios_new),
                      ),
                    ),
                  ),
                ],
              ),
              SizedBox(height: 30),
              Lottie.asset("assets/Lottie_Animation/Forgot Password.json"),
              Row(
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  Expanded(
                    child: Padding(
                      padding: const EdgeInsets.only(
                        left: 20,
                        top: 5,
                        right: 20,
                      ),
                      child: Text(
                        'Enter your email to receive password reset instructions',
                        style: GoogleFonts.poppins(
                          fontSize: 16,
                          color: Colors.grey[700],
                        ),
                        textAlign: TextAlign.center,
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 30),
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
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black12,
                        blurRadius: 6,
                        offset: const Offset(0, 3),
                      ),
                    ],
                  ),
                  child: TextField(
                    controller: _emailController,
                    keyboardType: TextInputType.emailAddress,
                    decoration: InputDecoration(
                      contentPadding: const EdgeInsets.symmetric(vertical: 18),
                      hintText: "Email",
                      border: InputBorder.none,
                      prefixIcon: const Icon(
                        Icons.email_outlined,
                        color: Colors.deepPurple,
                      ),
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 25),
              Padding(
                padding: const EdgeInsets.only(left: 20, right: 20),
                child: SizedBox(
                  width: double.infinity,
                  height: 55,
                  child: Container(
                    decoration: BoxDecoration(
                      gradient: const LinearGradient(
                        colors: [Color(0xFF1379CD), Color(0xFF3B82F6)],
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                      ),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black26,
                          blurRadius: 5,
                          offset: Offset(0, 3),
                        ),
                      ],
                      borderRadius: BorderRadius.circular(25),
                    ),
                    child: ElevatedButton(
                      onPressed: isloading ? null : passwordReset,
                      style: ElevatedButton.styleFrom(
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(25),
                        ),
                        padding: const EdgeInsets.symmetric(vertical: 12),
                        backgroundColor: Colors.transparent,
                        shadowColor: Colors.transparent,
                        disabledBackgroundColor: Colors.transparent,
                      ),
                      child:
                          isloading
                              ? Row(
                                mainAxisAlignment: MainAxisAlignment.center,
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
                                    "Sending Reset Link...",
                                    style: GoogleFonts.poppins(
                                      fontSize: 16,
                                      color: Colors.white,
                                    ),
                                  ),
                                ],
                              )
                              : Text(
                                'Reset Password',
                                style: GoogleFonts.poppins(
                                  color: Colors.white,
                                  fontSize: 16,
                                  fontWeight: FontWeight.w600,
                                ),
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
