import 'dart:async';

import 'package:flutter/material.dart';

import '../../../core/configs/theme/app_colors.dart';
import '../../bottom_navigator/bottom_navigator.dart';

class LogoSplashScreen extends StatefulWidget {
  const LogoSplashScreen({super.key});

  @override
  State<LogoSplashScreen> createState() => _LogoSplashScreenState();
}

class _LogoSplashScreenState extends State<LogoSplashScreen> {
  @override
  void initState() {
    super.initState();
    loadSplashScreen();
  }

  void loadSplashScreen() async {
    Timer(const Duration(milliseconds: 1000), () async {
      Navigator.pushReplacement(context,
          MaterialPageRoute(builder: (context) => const BottomNavigator()));
    });
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      color: AppColors.white,
      child: Center(
        child: Image.asset(
          'assets/images/pro_logo.png',
          width: (MediaQuery.of(context).size.width) / 1.2,
        ),
      ),
    );
  }
}
