import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:super_x/View/Dashboard_Module/my_issue_Screen.dart';
import 'package:super_x/View/Dashboard_Module/notification_Screen.dart';
import 'package:super_x/View/Dashboard_Module/profile_info_page.dart';
import 'package:super_x/View/Landing_Module/Landing_page.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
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
    final Color accentBlue = const Color(0xFF1379CD);

    return Scaffold(
      backgroundColor: const Color(0xfff8fafc),
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 1,
        title: Text(
          "Profile",
          style: GoogleFonts.poppins(
            color: Colors.black,
            fontWeight: FontWeight.w600,
            fontSize: 20,
          ),
        ),
        automaticallyImplyLeading: false,
        centerTitle: true,
      ),
      body:
          isLoading
              ? Center(child: Center(child: CircularProgressIndicator()))
              : Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 22.0,
                  vertical: 12,
                ),
                child: Column(
                  children: [
                    GestureDetector(
                      onTap: () {
                        UserProfile sampleUser = UserProfile(
                          name: "Rahul Sharma",
                          email: "rahul.sharma@example.com",
                          phone: "+91 9876543210",
                          profileImageUrl:
                              "https://example.com/profiles/rahul.jpg",
                        );
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) {
                              return ProfileInfoPage(user: sampleUser);
                            },
                          ),
                        );
                      },
                      child: Container(
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          border: Border.all(
                            color: accentBlue.withOpacity(0.12),
                            width: 4,
                          ),
                          boxShadow: [
                            BoxShadow(
                              color: accentBlue.withOpacity(0.08),
                              blurRadius: 18,
                              offset: const Offset(0, 7),
                            ),
                          ],
                        ),
                        child: const CircleAvatar(
                          radius: 57,
                          backgroundColor: Colors.white,
                          backgroundImage: AssetImage(
                            "assets/images/profile_pic.png",
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(height: 22),
                    Text(
                      "Shivam Kolekar",
                      style: GoogleFonts.poppins(
                        fontSize: 22,
                        fontWeight: FontWeight.w600,
                        color: Colors.blueGrey,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      "shivamkolekar8@gmail.com",
                      style: GoogleFonts.poppins(
                        fontSize: 14,
                        color: Colors.grey,
                        fontWeight: FontWeight.w400,
                      ),
                    ),
                    const SizedBox(height: 26),
                    Divider(color: Colors.blueGrey[100], thickness: 1.2),
                    const SizedBox(height: 13),
                    ProfileOptionTile(
                      icon: Icons.edit_outlined,
                      title: "Edit Profile",
                      color: accentBlue,
                      onTap: () {
                        UserProfile sampleUser = UserProfile(
                          name: "Rahul Sharma",
                          email: "rahul.sharma@example.com",
                          phone: "+91 9876543210",
                          profileImageUrl:
                              "https://example.com/profiles/rahul.jpg",
                        );
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) {
                              return ProfileInfoPage(user: sampleUser);
                            },
                          ),
                        );
                      },
                    ),
                    ProfileOptionTile(
                      icon: Icons.insights_outlined,
                      title: "My Issues",
                      color: accentBlue,
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => MyIssueTrackingBody(),
                          ),
                        );
                      },
                    ),
                    ProfileOptionTile(
                      icon: Icons.notifications_none_outlined,
                      title: "Notification",
                      color: accentBlue,
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => NotificationScreen(),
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
                                      style: GoogleFonts.poppins(
                                        color: Colors.white,
                                      ),
                                    ),
                                    onPressed: () async {
                                      SharedPreferences sharedPreferences =
                                          await SharedPreferences.getInstance();
                                      await sharedPreferences.clear();
                                      Navigator.pushAndRemoveUntil(
                                        context,
                                        MaterialPageRoute(
                                          builder: (context) => LandingPage(),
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
                    const Spacer(),
                  ],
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
      elevation: 0,
      color: Colors.white,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
      margin: const EdgeInsets.symmetric(vertical: 5),
      child: ListTile(
        contentPadding: const EdgeInsets.symmetric(horizontal: 15, vertical: 3),
        leading: Icon(icon, color: color, size: 23),
        title: Text(
          title,
          style: GoogleFonts.poppins(
            fontSize: 16.7,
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
