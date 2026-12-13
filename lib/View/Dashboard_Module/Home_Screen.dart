import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:lottie/lottie.dart';
import 'package:super_x/View/Dashboard_Module/Add_New_Issue_Screen.dart';
import 'package:super_x/View/Dashboard_Module/chat_Bot_Screen.dart';
import 'package:super_x/View/Dashboard_Module/issue_near_me_screen.dart';
import 'package:super_x/View/Dashboard_Module/my_issue_Screen.dart';
import 'package:super_x/View/Dashboard_Module/profile_Screen.dart';
import 'package:super_x/View/Dashboard_Module/resently_added_issue_details.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen>
    with SingleTickerProviderStateMixin {
  bool isLoading = true;
  late AnimationController _controller;
  late Animation<double> _fadeAnimation;

  List<Map<String, String>> recentlyAddedIssues = [
    {
      "title": "Pothole on Main Street",
      "image":
          "https://images.hindustantimes.com/rf/image_size_640x362/HT/p1/2015/06/19/Incoming/Pictures/1360745_Wallpaper2.jpg",
      "description":
          "Large pothole causing issues for vehiclesLarge pothole causing issues for vehiclesLarge pothole causing issues for vehiclesLarge pothole causing issues for vehiclesLarge pothole causing issues for vehiclesLarge pothole causing issues for vehiclesLarge pothole causing issues for vehicles.",
      "date": "2025-10-01",
      "Location": "Pune, Maharashtra",
    },
    {
      "title": "Broken Street Light",
      "image":
          "https://images.hindustantimes.com/rf/image_size_640x362/HT/p1/2015/06/19/Incoming/Pictures/1360745_Wallpaper2.jpg",
      "description": "Street light not functioning near park area.",
      "date": "2025-10-03",
      "Location": "Mumbai",
    },
    {
      "title": "Overflowing Garbage Bin",
      "image":
          "https://images.hindustantimes.com/rf/image_size_640x362/HT/p1/2015/06/19/Incoming/Pictures/1360745_Wallpaper2.jpg",
      "description": "Garbage not collected for the last 3 days.",
      "date": "2025-10-05",
      "Location": "Nagpur",
    },
  ];

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1200),
    );
    _fadeAnimation = CurvedAnimation(parent: _controller, curve: Curves.easeIn);
    Future.delayed(Duration(milliseconds: 0), () {
      setState(() => isLoading = false);
      _controller.forward();
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  Widget buildCivicCard({
    required String title,
    required String subtitle,
    required IconData icon,
    required List<Color> colors,
    required VoidCallback onTap,
  }) {
    return FadeTransition(
      opacity: _fadeAnimation,
      child: GestureDetector(
        onTap: onTap,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 1200),
          curve: Curves.easeIn,
          height: 110,
          width: 170,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(22),
            gradient: LinearGradient(colors: colors),
            boxShadow: [
              BoxShadow(
                color: colors.last.withOpacity(0.5),
                blurRadius: 10,
                offset: const Offset(0, 6),
              ),
            ],
          ),
          child: Row(
            children: [
              Padding(
                padding: const EdgeInsets.only(left: 15),
                child: Icon(icon, color: Colors.white, size: 30),
              ),
              Expanded(
                child: Padding(
                  padding: const EdgeInsets.only(top: 20, left: 15),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        title,
                        style: GoogleFonts.poppins(
                          color: Colors.white,
                          fontWeight: FontWeight.w700,
                          fontSize: 15,
                        ),
                      ),
                      Text(
                        subtitle,
                        style: GoogleFonts.poppins(
                          color: Colors.white70,
                          fontWeight: FontWeight.w400,
                          fontSize: 12,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return FadeTransition(
      opacity: _fadeAnimation,
      child: Scaffold(
        body: SingleChildScrollView(
          child: Column(
            children: [
              Container(
                height: 200,
                width: double.infinity,
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [Colors.blue.shade400, Colors.green.shade300],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                  borderRadius: const BorderRadius.only(
                    bottomLeft: Radius.circular(40),
                    bottomRight: Radius.circular(40),
                  ),
                ),
                child: Stack(
                  children: [
                    Align(
                      alignment: Alignment.bottomLeft,
                      child: Padding(
                        padding: const EdgeInsets.all(20),
                        child: Row(
                          children: [
                            GestureDetector(
                              onTap: () {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder:
                                        (_) => ProfileScreen(isarrowback: true),
                                  ),
                                );
                              },
                              child: const CircleAvatar(
                                radius: 30,
                                backgroundColor: Colors.white,
                                child: Icon(Icons.person, color: Colors.blue),
                              ),
                            ),
                            const SizedBox(width: 15),
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                SizedBox(height: 50),
                                Text(
                                  "Hi, Mangesh 👋",
                                  style: GoogleFonts.poppins(
                                    color: Colors.white,
                                    fontSize: 20,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                                Text(
                                  "Let's make our city better!",
                                  style: GoogleFonts.poppins(
                                    color: Colors.white70,
                                    fontSize: 14,
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 25),

              // 🔹 Awareness Banner
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(25),
                  child: Container(
                    decoration: BoxDecoration(
                      color: Colors.white,
                      boxShadow: [
                        BoxShadow(
                          blurRadius: 2,
                          color: Colors.black,
                          spreadRadius: 2,
                        ),
                      ],
                    ),
                    child: Image.asset(
                      "assets/Images/Civic-Engagement--removebg-preview.png",
                    ),
                  ),
                ),
              ),

              const SizedBox(height: 30),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: Wrap(
                  spacing: 12,
                  runSpacing: 12,
                  children: [
                    buildCivicCard(
                      title: "Report Issue",
                      subtitle: "Raise problems quickly",
                      icon: Icons.report_problem_rounded,
                      colors: [
                        Colors.orange.shade400,
                        Colors.redAccent.shade200,
                      ],
                      onTap:
                          () => Navigator.push(
                            context,
                            PageRouteBuilder(
                              pageBuilder:
                                  (_, __, ___) =>
                                      ReportScreen(isarrowback: true),
                              transitionsBuilder: (_, animation, __, child) {
                                return FadeTransition(
                                  opacity: animation,
                                  child: child,
                                );
                              },
                              transitionDuration: const Duration(
                                milliseconds: 500,
                              ),
                            ),
                          ),
                    ),
                    buildCivicCard(
                      title: "Nearby Issues",
                      subtitle: "See local problems",
                      icon: Icons.location_on_outlined,
                      colors: [
                        Colors.blue.shade400,
                        Colors.blueAccent.shade200,
                      ],
                      onTap:
                          () => Navigator.push(
                            context,
                            PageRouteBuilder(
                              pageBuilder:
                                  (_, __, ___) => const IssueNearMeScreen(),
                              transitionsBuilder: (_, animation, __, child) {
                                return FadeTransition(
                                  opacity: animation,
                                  child: child,
                                );
                              },
                              transitionDuration: const Duration(
                                milliseconds: 600,
                              ),
                            ),
                          ),
                    ),
                    buildCivicCard(
                      title: "My Reports",
                      subtitle: "Track your complaints",
                      icon: Icons.folder_open_rounded,
                      colors: [
                        Colors.purple.shade400,
                        Colors.pinkAccent.shade200,
                      ],
                      onTap:
                          () => Navigator.push(
                            context,
                            PageRouteBuilder(
                              pageBuilder:
                                  (_, __, ___) => const MyIssueTrackingBody(),
                              transitionsBuilder: (_, animation, __, child) {
                                return FadeTransition(
                                  opacity: animation,
                                  child: child,
                                );
                              },
                              transitionDuration: const Duration(
                                milliseconds: 600,
                              ),
                            ),
                          ),
                    ),
                    buildCivicCard(
                      title: "Civic Alerts & News",
                      subtitle: "Stay updated",
                      icon: Icons.notifications_active_rounded,
                      colors: [
                        Colors.teal.shade400,
                        Colors.greenAccent.shade400,
                      ],
                      onTap: () {},
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 25),
              Divider(thickness: 0.8, color: Colors.grey.shade300),
              const SizedBox(height: 15),

              // 🔹 Recently Added Issues
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: Align(
                  alignment: Alignment.centerLeft,
                  child: Text(
                    "Recently Added Issues",
                    style: GoogleFonts.poppins(
                      fontSize: 18,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ),

              const SizedBox(height: 10),
              recentlyAddedIssues.isEmpty
                  ? Lottie.asset(
                    "assets/Lottie_Animation/no data found (1).json",
                    height: 250,
                  )
                  : SizedBox(
                    height: 380,
                    child: ListView.builder(
                      scrollDirection: Axis.horizontal,
                      physics: const BouncingScrollPhysics(),
                      itemCount: recentlyAddedIssues.length,
                      itemBuilder: (context, index) {
                        final issue = recentlyAddedIssues[index];
                        return GestureDetector(
                          onTap:
                              () => Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (_) => IssueDetailPage(issue: issue),
                                ),
                              ),
                          child: AnimatedContainer(
                            duration: const Duration(milliseconds: 500),
                            margin: const EdgeInsets.all(12),
                            width: 320,
                            decoration: BoxDecoration(
                              gradient: LinearGradient(
                                colors: [Colors.white, Colors.grey.shade100],
                                begin: Alignment.topLeft,
                                end: Alignment.bottomRight,
                              ),
                              borderRadius: BorderRadius.circular(20),
                              boxShadow: [
                                BoxShadow(
                                  color: Colors.black26,
                                  blurRadius: 6,
                                  offset: const Offset(0, 3),
                                ),
                              ],
                            ),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                ClipRRect(
                                  borderRadius: const BorderRadius.only(
                                    topLeft: Radius.circular(20),
                                    topRight: Radius.circular(20),
                                  ),
                                  child: Image.network(
                                    issue['image'] ?? "",
                                    height: 180,
                                    width: double.infinity,
                                    fit: BoxFit.cover,
                                  ),
                                ),
                                Padding(
                                  padding: const EdgeInsets.all(12),
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        issue['title'] ?? "",
                                        style: GoogleFonts.poppins(
                                          fontSize: 17,
                                          fontWeight: FontWeight.w700,
                                        ),
                                      ),
                                      const SizedBox(height: 5),
                                      Text(
                                        maxLines: 2,
                                        issue['description'] ?? "",
                                        style: GoogleFonts.poppins(
                                          fontSize: 14,
                                          color: Colors.black87,
                                        ),
                                      ),
                                      const SizedBox(height: 10),
                                      Row(
                                        mainAxisAlignment:
                                            MainAxisAlignment.spaceBetween,
                                        children: [
                                          Text(
                                            issue['date'] ?? "",
                                            style: GoogleFonts.poppins(
                                              fontSize: 13,
                                              color: Colors.grey.shade600,
                                            ),
                                          ),
                                          Row(
                                            children: [
                                              const Icon(
                                                Icons.location_pin,
                                                size: 16,
                                                color: Colors.redAccent,
                                              ),
                                              const SizedBox(width: 3),
                                              Text(
                                                issue['Location'] ?? "",
                                                style: GoogleFonts.poppins(
                                                  fontSize: 13,
                                                  color: Colors.grey.shade600,
                                                ),
                                              ),
                                            ],
                                          ),
                                        ],
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                          ),
                        );
                      },
                    ),
                  ),
              const SizedBox(height: 20),
              Padding(
                padding: const EdgeInsets.only(left: 15, right: 15),
                child: Container(
                  margin: const EdgeInsets.only(bottom: 20),
                  padding: const EdgeInsets.symmetric(
                    vertical: 20,
                    horizontal: 16,
                  ),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(16),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.grey.shade400,
                        blurRadius: 8,
                        offset: const Offset(0, 4),
                      ),
                    ],
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    children: [
                      _buildStatusItem("Reported", "12", Colors.orange),
                      _buildStatusItem("Resolved", "8", Colors.green),
                      _buildStatusItem("Pending", "4", Colors.red),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
        floatingActionButton: FloatingActionButton(
          onPressed: () {
            Navigator.push(
              context,
              PageRouteBuilder(
                pageBuilder: (_, __, ___) => ChatBotScreen(),
                transitionsBuilder: (_, animation, __, child) {
                  return FadeTransition(opacity: animation, child: child);
                },
              ),
            );
          },
          backgroundColor: const Color(0xFF0078D7),
          elevation: 6,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(50),
          ),
          child: const Icon(
            Icons.smart_toy_sharp,
            color: Colors.white,
            size: 30,
          ),
        ),
      ),
    );
  }

  Widget _buildStatusItem(String title, String count, Color color) {
    return Column(
      children: [
        Text(
          count,
          style: GoogleFonts.poppins(
            fontSize: 20,
            fontWeight: FontWeight.w700,
            color: color,
          ),
        ),
        const SizedBox(height: 4),
        Text(
          title,
          style: GoogleFonts.poppins(fontSize: 14, color: Colors.black87),
        ),
      ],
    );
  }
}
