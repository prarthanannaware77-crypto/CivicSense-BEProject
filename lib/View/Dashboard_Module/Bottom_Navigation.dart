import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:super_x/View/Dashboard_Module/Add_New_Issue_Screen.dart';
import 'package:super_x/View/Dashboard_Module/Home_Screen.dart';
import 'package:super_x/View/Dashboard_Module/Services_Screen.dart';
import 'package:super_x/View/Dashboard_Module/notification_Screen.dart';
import 'package:super_x/View/Dashboard_Module/profile_Screen.dart';

class BottomNavigation extends StatefulWidget {
  const BottomNavigation({super.key});

  @override
  State<BottomNavigation> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<BottomNavigation> {
  int bottomTabSelectIndex = 0;
  List<Widget> bottomContent = [
    HomeScreen1(),
    ServicesScreen(),
    AddnewissueScreen(),
    NotificationScreen(),
    ProfileScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: bottomContent[bottomTabSelectIndex],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: bottomTabSelectIndex,
        backgroundColor: Colors.white,
        selectedItemColor: Colors.black,
        unselectedItemColor: Colors.black,
        selectedLabelStyle: GoogleFonts.poppins(
          color: Colors.black,
          fontWeight: FontWeight.w600,
          fontSize: 11,
        ),
        type: BottomNavigationBarType.shifting,
        onTap: (index) {
          bottomTabSelectIndex = index;
          setState(() {});
        },
        items: [
          BottomNavigationBarItem(
            icon: Icon(Icons.home_outlined, color: Colors.black),
            label: "Home",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.assignment_outlined, color: Colors.black),
            label: "My Issues",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.add_circle_outline_rounded, color: Colors.black),
            label: "Report Issue",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.notifications_none_outlined, color: Colors.black),
            label: "Notification",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.account_circle_outlined, color: Colors.black),
            label: "Profile",
          ),
        ],
      ),
    );
  }
}
