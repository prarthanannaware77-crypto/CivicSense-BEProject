
import 'package:flutter/material.dart';

import 'package:super_x/View/Admin_Module/admin_dashboard_screen.dart';
import 'package:super_x/View/Admin_Module/complaint_management_screen.dart';
import 'package:super_x/View/Admin_Module/verification_queue_screen.dart';
import 'package:super_x/View/Admin_Module/analytics_screen.dart';

class AdminBottomBar extends StatefulWidget {
  const AdminBottomBar({super.key});

  @override
  State<AdminBottomBar> createState() => _AdminBottomBarState();
}

class _AdminBottomBarState extends State<AdminBottomBar> {

  int _selectedIndex = 0;

  final List<Widget> _pages = [
    const AdminDashboardScreen(),
    const ComplaintManagementScreen(),
    const VerificationQueueScreen(),
    const AnalyticsScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _pages[_selectedIndex],

      bottomNavigationBar: BottomAppBar(
        color: Colors.white,
        elevation: 8,
        child: SizedBox(
          height: 65,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [

              _buildNavItem(
                Icons.dashboard_outlined,
                "Dashboard",
                0,
              ),

              _buildNavItem(
                Icons.report_problem_outlined,
                "Complaints",
                1,
              ),

              _buildNavItem(
                Icons.fact_check_outlined,
                "Verification",
                2,
              ),

              _buildNavItem(
                Icons.analytics_outlined,
                "Analytics",
                3,
              ),

            ],
          ),
        ),
      ),
    );
  }

  Widget _buildNavItem(
    IconData icon,
    String title,
    int index,
  ) {
    bool isSelected = _selectedIndex == index;

    return Expanded(
      child: InkWell(
        onTap: () {
          setState(() {
            _selectedIndex = index;
          });
        },
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [

            Icon(
              icon,
              size: 25,
              color: isSelected
                  ? Colors.blueAccent
                  : Colors.grey,
            ),

            const SizedBox(height: 4),

            Text(
              title,
              style: TextStyle(
                fontSize: 11,
                fontWeight: isSelected
                    ? FontWeight.w600
                    : FontWeight.w400,
                color: isSelected
                    ? Colors.blueAccent
                    : Colors.grey,
              ),
            ),

          ],
        ),
      ),
    );
  }
}
