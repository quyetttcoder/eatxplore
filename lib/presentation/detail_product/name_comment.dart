import 'package:flutter/material.dart';

import '../../core/configs/theme/app_colors.dart';

class NameAndComment extends StatelessWidget {
  const NameAndComment({super.key});

  @override
  Widget build(BuildContext context) {
    // const itemTextStyle = TextStyle(fontSize: 16, fontWeight: FontWeight.bold);
    const itemCountStyle = TextStyle(fontSize: 16, fontWeight: FontWeight.bold);

    Widget buildItem(IconData icon, String count, String label) {
      return Column(
        children: [
          Icon(icon),
          Text(count, style: itemCountStyle),
          Text(label),
        ],
      );
    }

    return Column(
      children: [
        Container(
          width: double.infinity,
          color: Colors.white,
          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 15),
          child: const Text(
            'Lẩu Cá Thác Lác Tươi Đặc Biệt - Phan Phú Tiên',
            style: TextStyle(
              fontSize: 17,
              fontWeight: FontWeight.bold,
              color: Colors.black,
            ),
          ),
        ),
        Container(
          width: double.infinity,
          color: Colors.white,
          margin: const EdgeInsets.only(top: 0.5),
          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 10),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              buildItem(Icons.favorite_border_outlined, '150', 'Thích'),
              buildItem(Icons.chat_bubble_outline, '50', 'Đánh giá'),
              buildItem(Icons.bookmark_add_outlined, '8', 'Lưu lại'),
              buildItem(Icons.share, '5', 'Chia sẻ'),
              Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: AppColors.orange,
                  borderRadius: BorderRadius.circular(30),
                ),
                child: const Text(
                  '7.3',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
              ),
            ],
          ),
        ),
        Container(
          width: double.infinity,
          color: Colors.white,
          margin: const EdgeInsets.only(top: 0.5),
          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 10),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Chưa mở cửa',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: Colors.grey,
                    ),
                  ),
                  Text(
                    '9:00 - 22:00',
                    style: TextStyle(fontWeight: FontWeight.w500),
                  ),
                ],
              ),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 5),
                decoration: BoxDecoration(
                  color: Colors.grey[300],
                  borderRadius: BorderRadius.circular(3),
                ),
                child: const Row(
                  children: [
                    Icon(Icons.phone_in_talk_rounded),
                    Text(
                      'Liên hệ',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.w500,
                      ),
                      textAlign: TextAlign.center,
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
