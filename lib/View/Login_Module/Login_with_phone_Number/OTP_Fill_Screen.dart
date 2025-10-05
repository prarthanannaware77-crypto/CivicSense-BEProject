import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:super_x/Custom_Wdgets/Show_Snckbar.dart';
import 'package:super_x/View/Dashboard_Module/Bottom_Navigation.dart'
    show BottomNavigation;

class OtpFillScreen extends StatefulWidget {
  final String getotp;

  const OtpFillScreen({super.key, required this.getotp});

  @override
  State<OtpFillScreen> createState() => _OtpFillScreenState();
}

class _OtpFillScreenState extends State<OtpFillScreen> {
  String verificationId = "";
  @override
  void initState() {
    verificationId = widget.getotp;
    super.initState();
  }

  final TextEditingController _otpController = TextEditingController();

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
                    decoration: InputDecoration(
                      contentPadding: const EdgeInsets.symmetric(vertical: 18),
                      hintText: "Enter 6 Digit OTP",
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
                  onTap: () async {
                    if (_otpController.text.trim().isEmpty) {
                      ShowSnckbar().showSnackBar(
                        context,
                        "Send OTP is required",
                        bgcolor: Colors.red,
                      );
                    } else {
                      try {
                        PhoneAuthCredential phoneAuthCredential =
                            await PhoneAuthProvider.credential(
                              verificationId: verificationId,
                              smsCode: _otpController.text.trim(),
                            );
                        await FirebaseAuth.instance
                            .signInWithCredential(phoneAuthCredential)
                            .then((route) {
                              return Navigator.of(context).pushAndRemoveUntil(
                                MaterialPageRoute(
                                  builder: (context) {
                                    return BottomNavigation();
                                  },
                                ),
                                (route) {
                                  return false;
                                },
                              );
                            });
                      } catch (error) {
                        ShowSnckbar().showSnackBar(
                          context,
                          "Something Went Wrong",
                          bgcolor: Colors.red,
                        );
                      }
                    }
                    setState(() {});
                  },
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
                    child: Text(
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
