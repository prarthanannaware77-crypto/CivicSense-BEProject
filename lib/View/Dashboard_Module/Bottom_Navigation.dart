import 'package:flutter/material.dart';
import 'package:super_x/View/Dashboard_Module/Add_New_Issue_Screen.dart';
import 'package:super_x/View/Dashboard_Module/Home_Screen.dart';
import 'package:super_x/View/Dashboard_Module/community_Screen.dart';
import 'package:super_x/View/Dashboard_Module/profile_Screen.dart';

class FloatingBottomNavigation extends StatefulWidget {
  const FloatingBottomNavigation({super.key});
  @override
  State createState() => _FloatingBottomNavigationState();
}

class _FloatingBottomNavigationState extends State<FloatingBottomNavigation> {
  int _selectedIndex = 0;

  final List<Widget> _pages = [
    HomeScreen(),
    CommunityPage(),
    ReportScreen(isarrowback: false),
    ProfileScreen(isarrowback: false),
  ];

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _pages[_selectedIndex],
      bottomNavigationBar: BottomAppBar(
        color: Colors.white,
        notchMargin: 8,
        child: SizedBox(
          height: 60,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              _buildTabItem(icon: Icons.home_rounded, index: 0, label: 'Home'),
              _buildTabItem(
                icon: Icons.group,
                index: 1,
                label: 'Community Post',
              ),
              _buildTabItem(
                icon: Icons.add_circle_outline_rounded,
                index: 2,
                label: 'Add Isuee',
              ),
              _buildTabItem(icon: Icons.person, index: 3, label: 'Profile'),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildTabItem({
    required IconData icon,
    required int index,
    required String label,
  }) {
    Color color =
        _selectedIndex == index
            ? const Color.fromARGB(255, 27, 99, 158)
            : Colors.grey;
    return InkWell(
      onTap: () => _onItemTapped(index),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(icon, color: color),
          Text(
            label,
            style: TextStyle(
              color: color,
              fontSize: 12,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }
}
