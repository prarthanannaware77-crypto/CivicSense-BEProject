
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:super_x/Custom_Wdgets/Show_Snckbar.dart';
import 'package:super_x/View/Dashboard_Module/Bottom_Navigation.dart';

class OtpFillScreen extends StatefulWidget {
  final String getotp;

  const OtpFillScreen({super.key, required this.getotp});

  @override
  State<OtpFillScreen> createState() => _OtpFillScreenState();
}

class _OtpFillScreenState extends State<OtpFillScreen> {
  String verificationId = "";

  final TextEditingController _otpController = TextEditingController();

  bool isloading = false;

  @override
  void initState() {
    super.initState();
    verificationId = widget.getotp;
  }

  Future<void> verifyOTP() async {
    String otp = _otpController.text.trim();

    if (otp.isEmpty) {
      ShowSnckbar().showSnackBar(
        context,
        "OTP is required",
        bgcolor: Colors.red,
      );
      return;
    } else if (!RegExp(r'^[0-9]{6}$').hasMatch(otp)) {
      ShowSnckbar().showSnackBar(
        context,
        "Please enter a valid 6 digit OTP",
        bgcolor: Colors.red,
      );
      return;
    }

    if (isloading) return;

    setState(() {
      isloading = true;
    });

    try {
      PhoneAuthCredential phoneAuthCredential =
          PhoneAuthProvider.credential(
        verificationId: verificationId,
        smsCode: otp,
      );

      UserCredential userCredential =
          await FirebaseAuth.instance.signInWithCredential(
        phoneAuthCredential,
      );

      if (userCredential.user != null && mounted) {
        ShowSnckbar().showSnackBar(
          context,
          "Phone Number Verified Successfully",
          bgcolor: Colors.green,
        );

        Navigator.of(context).pushAndRemoveUntil(
          MaterialPageRoute(
            builder: (context) {
              return FloatingBottomNavigation();
            },
          ),
          (route) {
            return false;
          },
        );
      }
    } on FirebaseAuthException catch (error) {
      if (!mounted) return;

      if (error.code == "invalid-verification-code") {
        ShowSnckbar().showSnackBar(
          context,
          "Invalid OTP. Please enter the correct OTP",
          bgcolor: Colors.red,
        );
      } else if (error.code == "session-expired") {
        ShowSnckbar().showSnackBar(
          context,
          "OTP has expired. Please request a new OTP",
          bgcolor: Colors.red,
        );
      } else if (error.code == "invalid-verification-id") {
        ShowSnckbar().showSnackBar(
          context,
          "Invalid verification session. Please request OTP again",
          bgcolor: Colors.red,
        );
      } else {
        ShowSnckbar().showSnackBar(
          context,
          error.message ?? "Something went wrong",
          bgcolor: Colors.red,
        );
      }
    } catch (error) {
      if (!mounted) return;

      ShowSnckbar().showSnackBar(
        context,
        "Something Went Wrong",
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
    _otpController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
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
              Row(
                children: [
                  Padding(
                    padding: const EdgeInsets.only(left: 20, top: 80),
                    child: Text(
                      "Enter 6 digit OTP Code",
                      style: GoogleFonts.poppins(
                        color: Colors.black,
                        fontSize: 26,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ],
              ),
              Row(
                children: [
                  Padding(
                    padding: const EdgeInsets.only(left: 20, top: 20),
                    child: Text(
                      "Please enter the six digit OTP code that we \n have send to your phone Number",
                      style: GoogleFonts.poppins(
                        color: Colors.black,
                        fontSize: 15,
                        fontWeight: FontWeight.w300,
                      ),
                    ),
                  ),
                ],
              ),
              SizedBox(height: 40),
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
                    controller: _otpController,
                    keyboardType: TextInputType.number,
                    maxLength: 6,
                    decoration: InputDecoration(
                      contentPadding: const EdgeInsets.symmetric(vertical: 18),
                      hintText: "Enter 6 Digit OTP",
                      border: InputBorder.none,
                      counterText: "",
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
                  onTap: isloading ? null : verifyOTP,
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
                        ? const CircularProgressIndicator(
                            color: Colors.white,
                          )
                        : Text(
                            "Continue",
                            style: GoogleFonts.poppins(
                              color: const Color.fromARGB(255, 239, 236, 236),
                              fontSize: 18,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                  ),
                ),
              ),
              SizedBox(height: 25),
              Text(
                "Didn't receive OTP?",
                style: GoogleFonts.poppins(
                  color: Colors.black54,
                  fontSize: 15,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
