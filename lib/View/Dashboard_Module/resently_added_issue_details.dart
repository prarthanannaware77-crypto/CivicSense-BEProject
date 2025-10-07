import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class ResentlyAddedIssueDetails extends StatefulWidget {
  const ResentlyAddedIssueDetails({super.key});

  @override
  State<ResentlyAddedIssueDetails> createState() =>
      _ResentlyAddedIssueDetailsState();
}

class _ResentlyAddedIssueDetailsState extends State<ResentlyAddedIssueDetails> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          "Resently Added Issues",
          style: GoogleFonts.poppins(color: Colors.black),
        ),
      ),
      body: SafeArea(child: Column(children: [
           
          ],
        )),
    );
  }
}
