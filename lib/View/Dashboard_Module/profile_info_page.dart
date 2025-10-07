import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class UserProfile {
  final String name;
  final String email;
  final String phone;
  final String? profileImageUrl;

  UserProfile({
    required this.name,
    required this.email,
    required this.phone,
    this.profileImageUrl,
  });
}

class ProfileInfoPage extends StatelessWidget {
  final UserProfile user;

  const ProfileInfoPage({super.key, required this.user});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Profile Information'),
        actions: [IconButton(icon: Icon(Icons.edit), onPressed: () {})],
      ),
      body: Padding(
        padding: EdgeInsets.all(24),
        child: Column(
          children: [
            CircleAvatar(
              radius: 60,
              backgroundImage:
                  user.profileImageUrl != null
                      ? NetworkImage(user.profileImageUrl!)
                      : null,
              child:
                  user.profileImageUrl == null
                      ? Icon(Icons.person, size: 60)
                      : null,
            ),
            SizedBox(height: 24),

            Row(
              children: [
                Icon(Icons.person),
                SizedBox(width: 12),
                Text(
                  user.name,
                  style: GoogleFonts.roboto(
                    fontSize: 20,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
            Divider(height: 20),

            Row(
              children: [
                Icon(Icons.email),
                SizedBox(width: 12),
                Text(user.email, style: GoogleFonts.roboto(fontSize: 16)),
              ],
            ),
            Divider(height: 20),

            Row(
              children: [
                Icon(Icons.phone),
                SizedBox(width: 12),
                Text(user.phone, style: GoogleFonts.roboto(fontSize: 16)),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
