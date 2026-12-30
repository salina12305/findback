import 'package:findback/admin_bottom_pages%20/admin_claims_page.dart';
import 'package:findback/admin_bottom_pages%20/admin_home_page%20copy.dart';
import 'package:findback/admin_bottom_pages%20/admin_notification_page.dart';
import 'package:findback/admin_bottom_pages%20/admin_profile_page.dart';
import 'package:findback/admin_bottom_pages%20/admin_reports_page.dart';
import 'package:findback/admin_bottom_pages%20/admin_users_page.dart';
import 'package:flutter/material.dart';

class AdminDashboardPage extends StatefulWidget {
  const AdminDashboardPage({super.key});

  @override
  State<AdminDashboardPage> createState() => _Dashboard2PageState();
}

class _Dashboard2PageState extends State<AdminDashboardPage> {
  int _selectedIndex = 0;
  bool _showNotifications = false;

  static const Color _brandPurple = Color(0xFF6B3FA0);
  static const Color _softPurple = Color(0xFFEDE7F6);
  static const Color _mutedText = Color(0xFF6E6E73);
  static const Color _dotOrange = Color(0xFFF59E0B);

  final List<Widget> lstBottomScreen = [
    const AdminHomePage(),
    const AdminReportsPage(),
    const AdminClaimsPage(),
    const AdminUsersPage(),
    const AdminProfilePage(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        centerTitle: true,
        backgroundColor: Colors.white,
        elevation: 0,
        scrolledUnderElevation: 0,
        automaticallyImplyLeading: false,
        titleSpacing: 16,
        title: Row(
          children: [
            Image.asset('assets/images/logo.jpg', width: 28, height: 28),
            const SizedBox(width: 8),
            const Text(
              'FindBack',
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
                color: Color(0xFF1E1E1E),
              ),
            ),
          ],
        ),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 16),
            child: InkWell(
              borderRadius: BorderRadius.circular(24),
              onTap: () =>
                  setState(() => _showNotifications = !_showNotifications),
              child: Stack(
                clipBehavior: Clip.none,
                children: [
                  Container(
                    width: 44,
                    height: 44,
                    decoration: const BoxDecoration(
                      color: _softPurple,
                      shape: BoxShape.circle,
                    ),
                    child: const Icon(
                      Icons.notifications_none_rounded,
                      color: Color(0xFF1E1E1E),
                      size: 22,
                    ),
                  ),
                  Positioned(
                    top: 9,
                    right: 11,
                    child: Container(
                      width: 8,
                      height: 8,
                      decoration: const BoxDecoration(
                        color: _dotOrange,
                        shape: BoxShape.circle,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
      body: _showNotifications
          ? const AdminNotificationPage()
          : IndexedStack(index: _selectedIndex, children: lstBottomScreen),
      bottomNavigationBar: Container(
        decoration: const BoxDecoration(
          color: Colors.white,
          border: Border(top: BorderSide(color: Color(0xFFF0F0F0), width: 1)),
        ),
        child: NavigationBar(
          height: 72,
          // backgroundColor: Colors.white,
          surfaceTintColor: Colors.transparent,
          indicatorColor: _softPurple,
          labelBehavior: NavigationDestinationLabelBehavior.alwaysShow,
          selectedIndex: _selectedIndex,
          onDestinationSelected: (index) {
            setState(() {
              _showNotifications = false;
              _selectedIndex = index;
            });
          },
          destinations: const [
            NavigationDestination(
              icon: Icon(Icons.home_outlined, color: _mutedText),
              selectedIcon: Icon(Icons.home_outlined, color: _brandPurple),
              label: 'Home',
            ),
            NavigationDestination(
              icon: Icon(Icons.assignment_outlined, color: _mutedText),
              selectedIcon: Icon(
                Icons.assignment_outlined,
                color: _brandPurple,
              ),
              label: 'Reports',
            ),
            NavigationDestination(
              icon: Icon(Icons.verified_user_outlined, color: _mutedText),
              selectedIcon: Icon(
                Icons.verified_user_outlined,
                color: _brandPurple,
              ),
              label: 'Claims',
            ),
            NavigationDestination(
              icon: Icon(Icons.people_outline, color: _mutedText),
              selectedIcon: Icon(Icons.people_outline, color: _brandPurple),
              label: 'Users',
            ),
            NavigationDestination(
              icon: Icon(Icons.person_outline_rounded, color: _mutedText),
              selectedIcon: Icon(
                Icons.person_outline_rounded,
                color: _brandPurple,
              ),
              label: 'Profile',
            ),
          ],
        ),
      ),
    );
  }
}
