import 'dart:async';

import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';

import '../../../core/configs/theme/app_colors.dart';
import 'logo_splash.dart';

class SplashPage extends StatefulWidget {
  const SplashPage({super.key});

  @override
  State<SplashPage> createState() => _SplashPageState();
}

class _SplashPageState extends State<SplashPage> {
  @override
  void initState() {
    super.initState();
    loadSplashScreen();
  }

  void loadSplashScreen() async {
    Timer(const Duration(milliseconds: 2800), () async {
      Navigator.pushReplacement(context,
          MaterialPageRoute(builder: (context) => const LogoSplashScreen()));
    });
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      color: AppColors.white,
      width: (MediaQuery.of(context).size.width) / 2,
      child: Center(
        child: Lottie.asset('assets/animations/Animation - 1721960395983.json'),
      ),
    );
  }
}
