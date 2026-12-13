import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

import 'package:super_x/View/Dashboard_Module/my_issue_Screen.dart';
import 'package:super_x/View/Dashboard_Module/notification_Screen.dart';
import 'package:super_x/View/Dashboard_Module/profile_info_page.dart';
import 'package:super_x/View/Landing_Module/Landing_page.dart';

class ProfileScreen extends StatefulWidget {
  bool isarrowback = false;

  ProfileScreen({super.key, required this.isarrowback});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen>
    with SingleTickerProviderStateMixin {
  bool isLoading = true;

  String userName = "User";
  String userEmail = "";
  String userPhone = "";

  late AnimationController _controller;
  late Animation<double> _fadeAnimation;

  @override
  void initState() {
    super.initState();

    _loadUserProfile();

    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 900),
    );

    _fadeAnimation = CurvedAnimation(
      parent: _controller,
      curve: Curves.easeInOut,
    );

    _controller.forward();
  }

  // Fetch logged-in user's profile from Firebase
  Future<void> _loadUserProfile() async {
    try {
      User? currentUser = FirebaseAuth.instance.currentUser;

      if (currentUser == null) {
        return;
      }

      DocumentSnapshot userDocument =
          await FirebaseFirestore.instance
              .collection('users')
              .doc(currentUser.uid)
              .get();

      if (userDocument.exists) {
        Map<String, dynamic> userData =
            userDocument.data() as Map<String, dynamic>;

        String firstName = userData['firstName'] ?? "";
        String lastName = userData['lastName'] ?? "";

        if (!mounted) return;

        setState(() {
          userName = "$firstName $lastName".trim();

          if (userName.isEmpty) {
            userName =
                userData['userName'] ?? currentUser.displayName ?? "User";
          }

          userEmail = userData['email'] ?? currentUser.email ?? "";

          userPhone = userData['phoneNumber'] ?? currentUser.phoneNumber ?? "";

          isLoading = false;
        });
      } else {
        if (!mounted) return;

        setState(() {
          userName = currentUser.displayName ?? "User";
          userEmail = currentUser.email ?? "";
          userPhone = currentUser.phoneNumber ?? "";
          isLoading = false;
        });
      }
    } catch (e) {
      debugPrint("Error fetching profile: $e");

      if (!mounted) return;

      setState(() {
        isLoading = false;
      });
    }
  }

  // Open profile information screen
  void _openProfileInfo() {
    UserProfile currentUser = UserProfile(
      name: userName,
      email: userEmail,
      phone: userPhone,
    );

    Navigator.push(
      context,
      PageRouteBuilder(
        transitionDuration: const Duration(milliseconds: 600),
        pageBuilder: (_, __, ___) => ProfileInfoPage(user: currentUser),
        transitionsBuilder:
            (_, animation, __, child) =>
                FadeTransition(opacity: animation, child: child),
      ),
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final Color accentBlue = const Color(0xFF1379CD);

    return FadeTransition(
      opacity: _fadeAnimation,
      child: Scaffold(
        backgroundColor: const Color(0xfff8fafc),

        appBar: AppBar(
          backgroundColor: Colors.white,
          elevation: 0.5,
          title: Text(
            "Profile",
            style: GoogleFonts.poppins(
              color: Colors.black87,
              fontWeight: FontWeight.w600,
              fontSize: 20,
            ),
          ),
          centerTitle: true,
        ),

        body: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 18),
          child: Column(
            children: [
              GestureDetector(
                onTap: _openProfileInfo,
                child: Container(
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      colors: [Colors.blue.shade300, Colors.blue.shade600],
                    ),
                    shape: BoxShape.circle,
                    boxShadow: [
                      BoxShadow(
                        color: Colors.blue.withOpacity(0.15),
                        blurRadius: 18,
                        offset: const Offset(0, 7),
                      ),
                    ],
                  ),
                  child: const CircleAvatar(
                    radius: 58,
                    backgroundColor: Colors.white,
                    backgroundImage: AssetImage(
                      "assets/images/profile_pic.png",
                    ),
                  ),
                ),
              ),

              const SizedBox(height: 16),

              Text(
                isLoading ? "Loading..." : userName,
                style: GoogleFonts.poppins(
                  fontSize: 22,
                  fontWeight: FontWeight.w600,
                  color: Colors.blueGrey[800],
                ),
              ),

              const SizedBox(height: 4),

              Text(
                userEmail,
                style: GoogleFonts.poppins(
                  fontSize: 14,
                  color: Colors.grey[600],
                  fontWeight: FontWeight.w400,
                ),
              ),

              const SizedBox(height: 26),

              Divider(color: Colors.blueGrey[100], thickness: 1.2),

              const SizedBox(height: 16),

              ProfileOptionTile(
                icon: Icons.edit_outlined,
                title: "Edit Profile",
                color: accentBlue,
                onTap: _openProfileInfo,
              ),

              ProfileOptionTile(
                icon: Icons.insights_outlined,
                title: "My Issues",
                color: accentBlue,
                onTap: () {
                  Navigator.push(
                    context,
                    PageRouteBuilder(
                      transitionDuration: const Duration(milliseconds: 600),
                      pageBuilder: (_, __, ___) => const MyIssueTrackingBody(),
                      transitionsBuilder:
                          (_, animation, __, child) =>
                              FadeTransition(opacity: animation, child: child),
                    ),
                  );
                },
              ),

              ProfileOptionTile(
                icon: Icons.notifications_none_outlined,
                title: "Notifications",
                color: accentBlue,
                onTap: () {
                  Navigator.push(
                    context,
                    PageRouteBuilder(
                      transitionDuration: const Duration(milliseconds: 600),
                      pageBuilder: (_, __, ___) => const NotificationScreen(),
                      transitionsBuilder:
                          (_, animation, __, child) =>
                              FadeTransition(opacity: animation, child: child),
                    ),
                  );
                },
              ),

              ProfileOptionTile(
                icon: Icons.logout_outlined,
                title: "Logout",
                color: Colors.red.shade600,
                onTap: () {
                  showDialog(
                    context: context,
                    builder:
                        (context) => AlertDialog(
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(17),
                          ),
                          title: Text(
                            "Logout",
                            style: GoogleFonts.poppins(
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          content: Text(
                            "Are you sure you want to logout?",
                            style: GoogleFonts.poppins(),
                          ),
                          actions: [
                            TextButton(
                              onPressed: () => Navigator.pop(context),
                              child: Text(
                                "Cancel",
                                style: GoogleFonts.poppins(
                                  color: Colors.grey[700],
                                ),
                              ),
                            ),

                            ElevatedButton(
                              style: ElevatedButton.styleFrom(
                                backgroundColor: Colors.red.shade600,
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(11),
                                ),
                              ),
                              child: Text(
                                "Logout",
                                style: GoogleFonts.poppins(color: Colors.white),
                              ),
                              onPressed: () async {
                                await FirebaseAuth.instance.signOut();

                                SharedPreferences prefs =
                                    await SharedPreferences.getInstance();

                                await prefs.clear();

                                if (!context.mounted) return;

                                Navigator.pushAndRemoveUntil(
                                  context,
                                  PageRouteBuilder(
                                    transitionDuration: const Duration(
                                      milliseconds: 700,
                                    ),
                                    pageBuilder:
                                        (_, __, ___) => const LandingPage(),
                                    transitionsBuilder:
                                        (_, animation, __, child) =>
                                            FadeTransition(
                                              opacity: animation,
                                              child: child,
                                            ),
                                  ),
                                  (route) => false,
                                );
                              },
                            ),
                          ],
                        ),
                  );
                },
              ),

              const SizedBox(height: 10),
            ],
          ),
        ),
      ),
    );
  }
}

class ProfileOptionTile extends StatelessWidget {
  final IconData icon;
  final String title;
  final Color color;
  final VoidCallback onTap;

  const ProfileOptionTile({
    super.key,
    required this.icon,
    required this.title,
    required this.color,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 2,
      color: Colors.white,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
      margin: const EdgeInsets.symmetric(vertical: 6),
      child: ListTile(
        contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 5),
        leading: Icon(icon, color: color, size: 24),
        title: Text(
          title,
          style: GoogleFonts.poppins(
            fontSize: 16.5,
            fontWeight: FontWeight.w500,
            color: Colors.blueGrey[800],
          ),
        ),
        trailing: Icon(
          Icons.arrow_forward_ios,
          size: 16,
          color: Colors.grey[400],
        ),
        onTap: onTap,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
      ),
    );
  }
}
