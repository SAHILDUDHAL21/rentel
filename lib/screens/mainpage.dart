import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:rental/screens/Home2.dart';

import '../widgets/bottom_nav_bar.dart';
import 'Home.dart';
import 'Home1.dart';

class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  int currentIndex = 0;

  final pages = [
    HomePage(),
    HomePage1(),
    HomePage2(),
    HomePage()

  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: pages[currentIndex],

      bottomNavigationBar: BottomNavBar(
        onTap: (index) {
          setState(() => currentIndex = index);
        },
      ),
    );
  }
}
