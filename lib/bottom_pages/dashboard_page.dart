import 'package:findback/bottom_pages/home_page.dart';
import 'package:findback/bottom_pages/message_page.dart';
import 'package:findback/bottom_pages/notification_page.dart';
import 'package:findback/bottom_pages/profile_page.dart';
import 'package:findback/bottom_pages/reports_page.dart';
import 'package:flutter/material.dart';

class DashboardPage extends StatefulWidget {
  const DashboardPage({super.key});

  @override
  State<DashboardPage> createState() => _Dashboard2PageState();
}

class _Dashboard2PageState extends State<DashboardPage> {
  int _selectedIndex = 0;

  static const Color _brandPurple = Color(0xFF6B3FA0);
  static const Color _softPurple = Color(0xFFEDE7F6);
  static const Color _mutedText = Color(0xFF6E6E73);
  static const Color _dotOrange = Color(0xFFF59E0B);

  final List<Widget> lstBottomScreen = [
    const HomePage(),
    const ReportsPage(),
    const MessagePage(),
    const NotificationPage(),
    const ProfilePage(),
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
              onTap: () => setState(() => _selectedIndex = 3),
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
      body: IndexedStack(index: _selectedIndex, children: lstBottomScreen),
      bottomNavigationBar: Container(
        decoration: const BoxDecoration(
          color: Colors.white,
          border: Border(top: BorderSide(color: Color(0xFFF0F0F0), width: 1)),
        ),
        child: NavigationBar(
          height: 72,
          backgroundColor: Colors.white,
          surfaceTintColor: Colors.transparent,
          indicatorColor: _softPurple,
          labelBehavior: NavigationDestinationLabelBehavior.alwaysShow,
          selectedIndex: _selectedIndex,
          onDestinationSelected: (index) {
            setState(() {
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
              icon: Icon(Icons.chat_bubble_outline_rounded, color: _mutedText),
              selectedIcon: Icon(
                Icons.chat_bubble_outline_rounded,
                color: _brandPurple,
              ),
              label: 'Messages',
            ),
            NavigationDestination(
              icon: Icon(Icons.notifications_none_rounded, color: _mutedText),
              selectedIcon: Icon(
                Icons.notifications_none_rounded,
                color: _brandPurple,
              ),
              label: 'Notifications',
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
