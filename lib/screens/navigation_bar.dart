import 'package:flutter/material.dart';
import 'package:smart_expnase_tracker/screens/add_ecpanse.dart';
import 'package:smart_expnase_tracker/screens/home_screen.dart';
import 'package:smart_expnase_tracker/screens/peofile_screen.dart';


class HomePageWithNavBar extends StatefulWidget {
  const HomePageWithNavBar({super.key});

  @override
  State<HomePageWithNavBar> createState() => _HomePageWithNavBarState();
}

class _HomePageWithNavBarState extends State<HomePageWithNavBar> {
  int _currentIndex = 0;

  // Screens for each tab
  final List<Widget> _screens = [
    HomeScreen(),
    AddExpenseScreen(),
    ProfileScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _screens[_currentIndex], // show selected screen
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _currentIndex,
        selectedItemColor: Color(0xff3AA89D),
        unselectedItemColor: Colors.grey,
        backgroundColor: Colors.white,
        type: BottomNavigationBarType.fixed,
        onTap: (index) {
          setState(() {
            _currentIndex = index; // update current tab
          });
        },
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.home),
            label: 'Home',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.add_circle),
            label: 'Add Expense',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.person),
            label: 'Profile',
          ),
        ],
      ),
    );
  }
}