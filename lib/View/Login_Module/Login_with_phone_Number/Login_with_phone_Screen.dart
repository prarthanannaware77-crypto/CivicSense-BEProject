
import 'dart:developer';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:lottie/lottie.dart';
import 'package:super_x/Custom_Wdgets/Show_Snckbar.dart';
import 'package:super_x/View/Login_Module/Login_with_phone_Number/OTP_Fill_Screen.dart';

class LoginWithPhone extends StatefulWidget {
  const LoginWithPhone({super.key});

  @override
  State<LoginWithPhone> createState() => _LoginWithPhoneState();
}

class _LoginWithPhoneState extends State<LoginWithPhone> {
  final TextEditingController _phonenumbercontroller =
      TextEditingController();

  final FirebaseAuth _firebaseAuth = FirebaseAuth.instance;

  bool isloading = false;

  Future<void> verifyPhoneNumber() async {
    if (isloading) return;

    String phonenumber = _phonenumbercontroller.text.trim();

    if (phonenumber.isEmpty) {
      ShowSnckbar().showSnackBar(
        context,
        "Phone Number is required",
        bgcolor: Colors.red,
      );
      return;
    } else if (!RegExp(r'^[0-9]{10}$').hasMatch(phonenumber)) {
      ShowSnckbar().showSnackBar(
        context,
        "Enter a valid 10 digit Phone Number",
        bgcolor: Colors.red,
      );
      return;
    }

    setState(() {
      isloading = true;
    });

    try {
      await _firebaseAuth.verifyPhoneNumber(
        phoneNumber: "+91$phonenumber",

        // Automatically verifies the phone number when supported.
        verificationCompleted: (PhoneAuthCredential phoneCredential) async {
          try {
            await _firebaseAuth.signInWithCredential(phoneCredential);

            if (!mounted) return;

            ShowSnckbar().showSnackBar(
              context,
              "Phone Number Verified Successfully",
              bgcolor: Colors.green,
            );
          } on FirebaseAuthException catch (error) {
            log("Automatic Verification Error: ${error.code}");
          }
        },

        // Verification failed.
        verificationFailed: (FirebaseAuthException error) {
          log("Phone Verification Error: ${error.code}");

          if (!mounted) return;

          String message;

          switch (error.code) {
            case "invalid-phone-number":
              message = "Invalid Phone Number";
              break;

            case "too-many-requests":
              message = "Too many requests. Try again later.";
              break;

            case "quota-exceeded":
              message = "SMS quota exceeded. Try again later.";
              break;

            case "app-not-authorized":
              message = "This app is not authorized for phone verification.";
              break;

            default:
              message = error.message ?? "Phone verification failed.";
          }

          ShowSnckbar().showSnackBar(
            context,
            message,
            bgcolor: Colors.red,
          );
        },

        // OTP successfully sent.
        codeSent: (String verificationId, int? resendToken) {
          if (!mounted) return;

          ShowSnckbar().showSnackBar(
            context,
            "OTP Sent Successfully",
            bgcolor: Colors.green,
          );

          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) {
                return OtpFillScreen(getotp: verificationId);
              },
            ),
          );
        },

        // OTP auto retrieval timeout.
        codeAutoRetrievalTimeout: (String verificationId) {
          log("OTP Auto Retrieval Timeout");
        },

        timeout: const Duration(seconds: 60),
      );
    } on FirebaseAuthException catch (error) {
      log("Firebase Error: ${error.code}");

      if (!mounted) return;

      ShowSnckbar().showSnackBar(
        context,
        error.message ?? "Something went wrong.",
        bgcolor: Colors.red,
      );
    } catch (error) {
      log("Phone Login Error: $error");

      if (!mounted) return;

      ShowSnckbar().showSnackBar(
        context,
        "Something went wrong. Please try again.",
        bgcolor: Colors.red,
      );
    } finally {
      if (mounted) {
        setState(() {
          isloading = false;
        });
      }
    }
  }

  @override
  void dispose() {
    _phonenumbercontroller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Container(
        height: MediaQuery.of(context).size.height,
        width: MediaQuery.of(context).size.width,
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Color(0xfff8f9fa), Color(0xffe6f0ff)],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        child: SingleChildScrollView(
          child: Column(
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
              Padding(
                padding: const EdgeInsets.only(top: 50),
                child: Lottie.asset(
                  "assets/Lottie_Animation/Verification Code - OTP V2.json",
                ),
              ),
              SizedBox(height: 8),
              Text(
                "OTP Verification",
                style: GoogleFonts.poppins(
                  fontSize: 30,
                  fontWeight: FontWeight.w600,
                ),
              ),
              SizedBox(height: 8),
              Text(
                "We will send a one time SMS message.",
                style: GoogleFonts.poppins(
                  fontSize: 15,
                  fontWeight: FontWeight.w400,
                ),
              ),
              SizedBox(height: 14),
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
                    controller: _phonenumbercontroller,
                    keyboardType: TextInputType.phone,
                    maxLength: 10,
                    decoration: InputDecoration(
                      contentPadding: const EdgeInsets.symmetric(vertical: 18),
                      hintText: "Enter Phone Number",
                      counterText: "",
                      border: InputBorder.none,
                      prefixIcon: const Icon(
                        Icons.mobile_friendly,
                        color: Colors.deepPurple,
                      ),
                    ),
                  ),
                ),
              ),
              Padding(
                padding: const EdgeInsets.only(right: 20, top: 20, left: 20),
                child: GestureDetector(
                  onTap: isloading ? null : verifyPhoneNumber,
                  child: Container(
                    height: 55,
                    alignment: Alignment.center,
                    width: MediaQuery.of(context).size.width,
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
                    child: isloading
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
                                "Sending OTP...",
                                style: GoogleFonts.poppins(
                                  color: Colors.white,
                                  fontSize: 16,
                                ),
                              ),
                            ],
                          )
                        : Text(
                            "Get OTP",
                            style: GoogleFonts.poppins(
                              color: const Color.fromARGB(255, 239, 236, 236),
                              fontSize: 18,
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
