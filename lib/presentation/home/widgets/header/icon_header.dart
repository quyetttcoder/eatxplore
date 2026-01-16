import 'package:flutter/material.dart';

class IconHeader extends StatelessWidget {
  const IconHeader({super.key, this.notificationCount});
  final int? notificationCount;
  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        IconButton(
          onPressed: () {},
          icon: const Icon(
            Icons.notifications_outlined,
            size: 30,
            color: Colors.black,
          ),
        ),
        notifiIcon(),
      ],
    );
  }

  Widget notifiIcon() {
    if (notificationCount != null && notificationCount! > 0) {
      return Positioned(
        top: 0,
        right: 0,
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
          decoration: BoxDecoration(
            color: Colors.red,
            borderRadius: BorderRadius.circular(50),
          ),
          constraints: const BoxConstraints(
            minHeight: 16,
            minWidth: 16,
          ),
          child: Text(
            notificationCount.toString(),
            style: const TextStyle(
              fontSize: 14,
              color: Colors.white,
            ),
            textAlign: TextAlign.center,
          ),
        ),
      );
    }
    return IconButton(
      onPressed: () {},
      icon: const Icon(
        Icons.notifications_outlined,
        size: 30,
        color: Colors.black,
      ),
    );
  }
}
