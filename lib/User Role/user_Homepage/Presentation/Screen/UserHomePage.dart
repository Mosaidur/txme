import 'package:flutter/material.dart';

import '../../../Profile/Presentation/Screen/profilePage.dart';
import 'HomeScreenWidgets.dart';

class UserHomePage extends StatefulWidget {
  const UserHomePage({super.key});

  @override
  State<UserHomePage> createState() => _UserHomePageState();
}

class _UserHomePageState extends State<UserHomePage> {
  int _selectedIndex = 0;

  final List<Widget> _pages = [
    HomeDashboardPage(),
    Center(child: Text('Bookings Page', style: TextStyle(fontSize: 22))),
    Center(child: Text('Message Page', style: TextStyle(fontSize: 22))),
    ProfilePage(),
  ];

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: _pages[_selectedIndex],
      bottomNavigationBar: Padding(
        padding: const EdgeInsets.only(bottom: 15,top: 15),
        child: BottomNavigationBar(
          backgroundColor: Colors.white70,
          currentIndex: _selectedIndex,
          onTap: _onItemTapped,
          // type: BottomNavigationBarType.fixed,
          selectedItemColor: const Color(0xFFFF5A36),
          unselectedItemColor: Colors.grey,

          showUnselectedLabels: true,
          items: const [
            BottomNavigationBarItem(
              icon: Icon(Icons.home_outlined),
              activeIcon: Icon(Icons.home),
              label: 'Home',
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.calendar_today_outlined),
              activeIcon: Icon(Icons.calendar_today),
              label: 'Bookings',
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.message_outlined),
              activeIcon: Icon(Icons.message),
              label: 'Message',
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.person_outline),
              activeIcon: Icon(Icons.person),
              label: 'Profile',
            ),
          ],
        ),
      ),
    );
  }
}
