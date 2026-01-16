import 'package:flutter/material.dart';

class BestSaler extends StatelessWidget {
  const BestSaler({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      margin: const EdgeInsets.only(top: 8),
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 20),
      color: Colors.white,
      child: const Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Bán chạy',
                style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: Colors.black),
              ),
              Text(
                'Xem tất cả',
                style: TextStyle(
                  fontSize: 18,
                  color: Colors.blue,
                ),
              )
            ],
          ),
          SizedBox(height: 20),
          BestSellerItem(
            imageUrl:
                'https://cdn.pixabay.com/photo/2020/03/28/14/52/egg-4977357_640.jpg',
            title: 'Cuốn sẵn lụi heo bánh cuốn Tây Sơn (loại đặc biệt)',
            description:
                'Là 2 cuốn sẵn lụi heo, loại đặc biệt. (Hãy nhập mã khuyến mãi nhé). Cảm ơn quý khách.',
            price: '60.000đ',
          ),
          SizedBox(height: 15),
          BestSellerItem(
            imageUrl:
                'https://cdn.pixabay.com/photo/2020/03/28/14/52/egg-4977357_640.jpg',
            title: 'Cuốn sẵn lụi heo bánh cuốn Tây Sơn (loại đặc biệt)',
            description:
                'Là 2 cuốn sẵn lụi heo, loại đặc biệt. (Hãy nhập mã khuyến mãi nhé). Cảm ơn quý khách.',
            price: '60.000đ',
          ),
          SizedBox(height: 15),
          BestSellerItem(
            imageUrl:
                'https://cdn.pixabay.com/photo/2020/03/28/14/52/egg-4977357_640.jpg',
            title: 'Cuốn sẵn lụi heo bánh cuốn Tây Sơn (loại đặc biệt)',
            description:
                'Là 2 cuốn sẵn lụi heo, loại đặc biệt. (Hãy nhập mã khuyến mãi nhé). Cảm ơn quý khách.',
            price: '60.000đ',
          ),
        ],
      ),
    );
  }
}

class BestSellerItem extends StatelessWidget {
  final String imageUrl;
  final String title;
  final String description;
  final String price;

  const BestSellerItem({
    required this.imageUrl,
    required this.title,
    required this.description,
    required this.price,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        border: Border(
          bottom: BorderSide(
            color: Colors.grey,
            width: 0.5,
          ),
        ),
      ),
      padding: const EdgeInsets.only(bottom: 10),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Image.network(
            imageUrl,
            width: 40,
            height: 40,
            fit: BoxFit.cover,
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                Text(
                  description,
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w400,
                    color: Colors.grey,
                  ),
                ),
                Text(
                  price,
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w400,
                    color: Colors.black,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
