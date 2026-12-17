import 'package:findback/utils/my_snackbar_utils.dart';
import 'package:flutter/material.dart';

class DashboardPage extends StatefulWidget {
  const DashboardPage({super.key});

  @override
  State<DashboardPage> createState() => _DashboardPageState();
}

class _DashboardPageState extends State<DashboardPage> {
  int _selectedIndex = 0;

  static const Color _brandPurple = Color(0xFF6B4272);
  static const Color _lightPurpleBg = Color(0xFFEAE3EE);

  final List<String> _tabNames = const [
    'Home',
    'Reports',
    'Messages',
    'Notifications',
    'Profile',
  ];

  final List<Widget> _pages = const [
    Center(child: Text('Home')),
    Center(child: Text('Reports')),
    Center(child: Text('Messages')),
    Center(child: Text('Notifications')),
    Center(child: Text('Profile')),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Column(
          children: [
            // Top Logo & Notification Bell Header
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Row(
                    children: [
                      Icon(
                        Icons.center_focus_weak,
                        color: _brandPurple,
                        size: 28,
                      ),
                      SizedBox(width: 8),
                      Text(
                        'FindBack',
                        style: TextStyle(
                          fontSize: 22,
                          fontWeight: FontWeight.bold,
                          color: Color(0xFF1E1E1E),
                        ),
                      ),
                    ],
                  ),
                  Container(
                    width: 42,
                    height: 42,
                    decoration: const BoxDecoration(
                      color: _lightPurpleBg,
                      shape: BoxShape.circle,
                    ),
                    child: Stack(
                      alignment: Alignment.center,
                      children: [
                        IconButton(
                          padding: EdgeInsets.zero,
                          onPressed: () {
                            setState(() {
                              _selectedIndex = 3; // jump to Notifications tab
                            });
                            showMySnackBar(
                              context: context,
                              message: 'Showing your notifications',
                              icon: Icons.notifications_outlined,
                            );
                          },
                          icon: const Icon(
                            Icons.notifications_outlined,
                            color: Color(0xFF1E1E1E),
                            size: 22,
                          ),
                        ),
                        Positioned(
                          top: 10,
                          right: 11,
                          child: Container(
                            width: 7,
                            height: 7,
                            decoration: const BoxDecoration(
                              color: Color(0xFFE09F5A),
                              shape: BoxShape.circle,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),

            // Active Tab Content (placeholder for now)
            Expanded(
              child: _pages[_selectedIndex],
            ),
          ],
        ),
      ),

      // Bottom Navigation Bar
      bottomNavigationBar: NavigationBarTheme(
        data: NavigationBarThemeData(
          indicatorColor: _lightPurpleBg,
          labelTextStyle: WidgetStateProperty.resolveWith((states) {
            if (states.contains(WidgetState.selected)) {
              return const TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w600,
                color: _brandPurple,
              );
            }
            return const TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.normal,
              color: Color(0xFF666666),
            );
          }),
        ),
        child: NavigationBar(
          selectedIndex: _selectedIndex,
          backgroundColor: Colors.white,
          surfaceTintColor: Colors.transparent,
          elevation: 0,
          onDestinationSelected: (index) {
            setState(() {
              _selectedIndex = index;
            });
            showMySnackBar(
              context: context,
              message: 'Switched to ${_tabNames[index]}',
            );
          },
          destinations: const [
            NavigationDestination(
              icon: Icon(Icons.home_outlined, color: Color(0xFF666666)),
              selectedIcon: Icon(Icons.home_outlined, color: _brandPurple),
              label: 'Home',
            ),
            NavigationDestination(
              icon: Icon(Icons.assignment_outlined, color: Color(0xFF666666)),
              selectedIcon:
                  Icon(Icons.assignment_outlined, color: _brandPurple),
              label: 'Reports',
            ),
            NavigationDestination(
              icon: Icon(Icons.chat_bubble_outline, color: Color(0xFF666666)),
              selectedIcon:
                  Icon(Icons.chat_bubble_outline, color: _brandPurple),
              label: 'Messages',
            ),
            NavigationDestination(
              icon:
                  Icon(Icons.notifications_outlined, color: Color(0xFF666666)),
              selectedIcon:
                  Icon(Icons.notifications_outlined, color: _brandPurple),
              label: 'Notifications',
            ),
            NavigationDestination(
              icon: Icon(Icons.person_outline, color: Color(0xFF666666)),
              selectedIcon: Icon(Icons.person_outline, color: _brandPurple),
              label: 'Profile',
            ),
          ],
        ),
      ),
    );
  }
}