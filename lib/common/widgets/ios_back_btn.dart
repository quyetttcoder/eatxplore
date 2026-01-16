import 'package:flutter/material.dart';

import '../../core/configs/theme/app_colors.dart';

class IosBackBtn extends StatelessWidget {
  const IosBackBtn({super.key});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => Navigator.pop(context),
      child: Container(
        margin: const EdgeInsets.symmetric(horizontal: 20, vertical: 30),
        padding: const EdgeInsets.all(10),
        decoration: BoxDecoration(
          color: AppColors.orange.withValues(),
          border: Border.all(color: Colors.white, width: 2),
          borderRadius: BorderRadius.circular(30),
        ),
        child: const Icon(
          Icons.arrow_back_ios_new_outlined,
          color: Colors.white,
        ),
      ),
    );
  }
}
