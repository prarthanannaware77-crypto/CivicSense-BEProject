import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class IssueNearMeScreen extends StatefulWidget {
  const IssueNearMeScreen({super.key});

  @override
  State<IssueNearMeScreen> createState() => _IssueNearMeScreenState();
}

class _IssueNearMeScreenState extends State<IssueNearMeScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          "Issue Near Me",
          style: GoogleFonts.poppins(color: Colors.black),
        ),
      ),
      body: SafeArea(child: Column(children: [])),
    );
  }
}
