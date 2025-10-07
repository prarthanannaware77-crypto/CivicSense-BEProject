import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:lottie/lottie.dart';

class NotificationScreen extends StatefulWidget {
  const NotificationScreen({super.key});

  @override
  State<NotificationScreen> createState() => _NotificationScreenState();
}

class _NotificationScreenState extends State<NotificationScreen> {
  List<Map> notificationlist = [];

  bool isLoading = true;

  @override
  void initState() {
    super.initState();
    Future.delayed(const Duration(milliseconds: 800), () {
      setState(() {
        isLoading = false;
      });
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Notifications', style: GoogleFonts.poppins()),
      ),
      body:
          notificationlist.isEmpty || isLoading
              ? Center(
                child:
                    isLoading
                        ? Center(child: CircularProgressIndicator())
                        : SizedBox(
                          height: double.infinity,
                          width: double.infinity,
                          child: SizedBox(
                            height: 150,
                            width: double.infinity,
                            child: Lottie.asset(
                              "assets/Lottie_Animation/Notification Bell.json",
                            ),
                          ),
                        ),
              )
              : Center(child: Text('Notification tracking screen')),
    );
  }
}
