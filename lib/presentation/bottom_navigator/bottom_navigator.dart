import 'package:curved_navigation_bar/curved_navigation_bar.dart';

import 'package:flutter/material.dart';

import '../../core/configs/theme/app_colors.dart';
import '../home/pages/home.dart';
import '../profile/profile.dart';
import '../save/save.dart';

class BottomNavigator extends StatefulWidget {
  const BottomNavigator({super.key});

  @override
  State<BottomNavigator> createState() => _BottomNavigatorState();
}

class _BottomNavigatorState extends State<BottomNavigator> {
  static const List<Widget> pages = [SavePage(), HomePage(), ProfilePage()];
  int currentTabIndex = 1;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: pages[currentTabIndex],
      bottomNavigationBar: CurvedNavigationBar(
        height: 50,
        color: AppColors.orange,
        backgroundColor: Colors.white,
        index: currentTabIndex,
        animationDuration: const Duration(milliseconds: 300),
        onTap: (int index) {
          setState(() {
            currentTabIndex = index;
          });
        },
        items: const [
          Icon(
            Icons.bookmark_rounded,
            color: Colors.white,
          ),
          Icon(
            Icons.home_rounded,
            color: Colors.white,
          ),
          Icon(
            Icons.person_rounded,
            color: Colors.white,
          ),
        ],
      ),
    );
  }
}
