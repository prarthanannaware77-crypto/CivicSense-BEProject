import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class AddnewissueScreen extends StatefulWidget {
  const AddnewissueScreen({super.key});

  @override
  State<AddnewissueScreen> createState() => _AddnewissueScreenState();
}

class _AddnewissueScreenState extends State<AddnewissueScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            SizedBox(height: 20),
            Row(
              children: [
                Padding(
                  padding: const EdgeInsets.only(left: 25, top: 10),
                  child: Text(
                    "Add New Issue",
                    style: GoogleFonts.poppins(
                      color: Colors.black,
                      fontWeight: FontWeight.w500,
                      fontSize: 23,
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
