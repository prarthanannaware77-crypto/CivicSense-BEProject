import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class HomeScreen1 extends StatefulWidget {
  const HomeScreen1({super.key});

  @override
  State<HomeScreen1> createState() => _HomeScreen1State();
}

class _HomeScreen1State extends State<HomeScreen1> {
  final FirebaseFirestore firebaseFirestore = FirebaseFirestore.instance;

  @override
  void initState() {
    super.initState();
  }

  // bool isLoading = true;
  // late UserSignUp obj;

  // getuserDataforsignup() async {
  //   QuerySnapshot querySnapshot =
  //       await _firebaseFirestore.collection("sign_up").get();

  //   for (int i = 0; i < querySnapshot.docs.length; i++) {
  //     var data = querySnapshot.docs[i];
  //     UserSignUp signUp = UserSignUp(
  //       email: data['email'],
  //       firstname: data['firstName'],
  //       lastname: data['lastName'],
  //       password: data['password'],
  //       phone: data['phoneNumber'],
  //       username: data['userName'],
  //     );
  //     obj = signUp;
  //     isLoading = false;
  //     setState(() {});
  //   }
  // }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            SizedBox(height: 19),
            Row(
              children: [
                Padding(
                  padding: const EdgeInsets.only(left: 25, top: 5),
                  child: Text(
                    "Hello,",
                    style: GoogleFonts.roboto(
                      color: Colors.black,
                      fontWeight: FontWeight.w600,
                      fontSize: 22,
                    ),
                  ),
                ),
              ],
            ),
            Row(
              children: [
                Padding(
                  padding: const EdgeInsets.only(left: 25),
                  child: Text(
                    "",
                    style: GoogleFonts.roboto(
                      color: const Color.fromARGB(255, 14, 88, 148),
                      fontWeight: FontWeight.w700,
                      fontSize: 27,
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
