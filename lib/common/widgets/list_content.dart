import 'package:flutter/material.dart';
import 'package:transparent_image/transparent_image.dart';

import '../../core/configs/theme/app_colors.dart';
import '../../presentation/detail_product/detail_product.dart';

class ListContent extends StatelessWidget {
  const ListContent({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 10),
      child: GestureDetector(
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => const DetailProduct(),
            ),
          );
        },
        child: Material(
          color: Colors.transparent, // Bỏ màu nền để chỉ có hiệu ứng ripple
          child: InkWell(
            borderRadius: BorderRadius.circular(
                5), // Đảm bảo ripple effect nằm trong hình tròn
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => const DetailProduct(),
                ),
              );
            },
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  clipBehavior: Clip.hardEdge,
                  width: double.infinity,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(5),
                  ),
                  child: AspectRatio(
                    aspectRatio: 1.8,
                    child: FadeInImage.memoryNetwork(
                      placeholder: kTransparentImage,
                      fit: BoxFit.cover,
                      image:
                          'https://images.unsplash.com/photo-1511690656952-34342bb7c2f2?q=80&w=500&auto=format&fit=crop&ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D',
                    ),
                  ),
                ),
                const SizedBox(
                    height: 8), // Thêm khoảng cách giữa ảnh và văn bản
                const Text(
                  'Xôi chiên nhà Sushi',
                  style: TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.bold,
                    color: Colors.black,
                  ),
                  overflow: TextOverflow.ellipsis,
                ),
                const Row(
                  children: [
                    Icon(
                      Icons.location_on,
                      size: 16,
                      color: AppColors.red,
                    ),
                    Expanded(
                      child: Text(
                        'Thống Nhất, Đồng Nai',
                        style: TextStyle(fontSize: 12),
                        overflow: TextOverflow.ellipsis,
                        maxLines: 1,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
