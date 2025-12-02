import 'package:flutter/material.dart';
import 'package:google_nav_bar/google_nav_bar.dart';

import 'package:transactionproject/screen/financialreport.dart';
import 'package:transactionproject/screen/home_screen.dart';
import 'package:transactionproject/screen/peson_screen.dart';

class BottombarScreen extends StatefulWidget {
  const BottombarScreen({super.key});

  @override
  State<BottombarScreen> createState() => _BottombarScreenState();
}

class _BottombarScreenState extends State<BottombarScreen> {
  int selectedIndex = 0;

  final List<Widget> pages = const [
    HomeScreen(),
    Financialreport(),
    PersonScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: pages[selectedIndex],

      bottomNavigationBar: Container(
        color: Colors.white,
        padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 10),
        child: GNav(
          gap: 8,
          backgroundColor: Colors.white,
          color: Colors.grey[600],
          activeColor: Colors.white,
          tabBackgroundColor: Colors.deepPurple,
          padding: const EdgeInsets.all(12),
          selectedIndex: selectedIndex,
          onTabChange: (index) {
            setState(() {
              selectedIndex = index;
            });
          },
          tabs: const [
            GButton(
              icon: Icons.home,
              text: 'Home',
            ),
            GButton(
              icon: Icons.bar_chart,
              text: 'Chart',
            ),
            GButton(
              icon: Icons.person,
              text: 'Person',
            ),
          ],
        ),
      ),
    );
  }
}
