import 'package:flutter/material.dart';

import '../../../../User Role/Chat/Presentation/Screen/ChatList.dart';
import '../../../../User Role/Profile/Presentation/Screen/profilePage.dart';
import '../../../../User Role/user_Homepage/Presentation/Screen/AppoinmentScreen.dart';
import '../../../../User Role/user_Homepage/Presentation/Screen/HomeScreenWidgets.dart';
import '../../../Provider Profile/Presentation/Screen/ProviderProfile.dart';
import 'ProviderHomeScreen.dart';


class ServiceProviderHomePage extends StatefulWidget {
  const ServiceProviderHomePage({super.key});

  @override
  State<ServiceProviderHomePage> createState() => _ServiceProviderHomePageState();
}

class _ServiceProviderHomePageState extends State<ServiceProviderHomePage> {
  int _selectedIndex = 0;

  final List<Widget> _pages = [
    ProviderHomeScreen(),
    AppointmentsPage(),
    ChatListPage(),
    ProviderProfilePage(),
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
        padding: const EdgeInsets.only(bottom: 15, top: 15),
        child: BottomNavigationBar(
          backgroundColor: Colors.white70,
          currentIndex: _selectedIndex,
          onTap: _onItemTapped,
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
