import 'package:flutter/material.dart';

import '../detail_product/detail_product.dart';

class SavePage extends StatefulWidget {
  const SavePage({super.key});

  @override
  State<SavePage> createState() => _SavePageState();
}

class _SavePageState extends State<SavePage> {
  final List<Map<String, String>> savedItems = [
    {
      'title': 'Cuốn sẵn lụi heo bánh cuốn Tây Sơn (loại đặc biệt)',
      'address': '432 Nguyễn Văn Khối, P.9, Quận Gò Vấp. TP. HCM',
      'imageUrl':
          'https://cdn.pixabay.com/photo/2020/03/28/14/52/egg-4977357_640.jpg'
    },
    {
      'title': 'Cuốn sẵn lụi heo bánh cuốn Tây Sơn (loại đặc biệt)',
      'address': '432 Nguyễn Văn Khối, P.9, Quận Gò Vấp. TP. HCM',
      'imageUrl':
          'https://cdn.pixabay.com/photo/2020/03/28/14/52/egg-4977357_640.jpg'
    },
    {
      'title': 'Cuốn sẵn lụi heo bánh cuốn Tây Sơn (loại đặc biệt)',
      'address': '432 Nguyễn Văn Khối, P.9, Quận Gò Vấp. TP. HCM',
      'imageUrl':
          'https://cdn.pixabay.com/photo/2020/03/28/14/52/egg-4977357_640.jpg'
    },
    {
      'title': 'Cuốn sẵn lụi heo bánh cuốn Tây Sơn (loại đặc biệt)',
      'address': '432 Nguyễn Văn Khối, P.9, Quận Gò Vấp. TP. HCM',
      'imageUrl':
          'https://cdn.pixabay.com/photo/2020/03/28/14/52/egg-4977357_640.jpg'
    },
    {
      'title': 'Cuốn sẵn lụi heo bánh cuốn Tây Sơn (loại đặc biệt)',
      'address': '432 Nguyễn Văn Khối, P.9, Quận Gò Vấp. TP. HCM',
      'imageUrl':
          'https://cdn.pixabay.com/photo/2020/03/28/14/52/egg-4977357_640.jpg'
    },
    {
      'title': 'Cuốn sẵn lụi heo bánh cuốn Tây Sơn (loại đặc biệt)',
      'address': '432 Nguyễn Văn Khối, P.9, Quận Gò Vấp. TP. HCM',
      'imageUrl':
          'https://cdn.pixabay.com/photo/2020/03/28/14/52/egg-4977357_640.jpg'
    },
  ];

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Column(
        children: [
          Container(
            padding: const EdgeInsets.all(10),
            child: const Center(
              child: Text(
                'Danh mục đã lưu',
                style: TextStyle(
                  fontSize: 25,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),
            ),
          ),
          Expanded(
            child: Container(
              color: Colors.white,
              child: ListView.builder(
                padding: const EdgeInsets.all(10),
                itemCount: savedItems.length,
                itemBuilder: (context, index) {
                  final item = savedItems[index];
                  return Material(
                    color: Colors.transparent,
                    child: InkWell(
                      borderRadius: BorderRadius.circular(5),
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => const DetailProduct(),
                          ),
                        );
                      },
                      child: Container(
                        margin: const EdgeInsets.only(top: 15),
                        padding: const EdgeInsets.only(bottom: 15),
                        decoration: const BoxDecoration(
                          border: Border(
                            bottom: BorderSide(
                              color: Colors.grey,
                              width: 0.5,
                            ),
                          ),
                        ),
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Image.network(
                              item['imageUrl']!,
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
                                    item['title']!,
                                    style: const TextStyle(
                                      fontSize: 16,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                  const SizedBox(height: 5),
                                  Row(
                                    children: [
                                      const Icon(
                                        Icons.location_on,
                                        color: Colors.red,
                                        size: 16,
                                      ),
                                      const SizedBox(width: 5),
                                      Expanded(
                                        child: Text(
                                          item['address']!,
                                          style: const TextStyle(
                                            fontSize: 16,
                                            fontWeight: FontWeight.w200,
                                            color: Colors.grey,
                                            overflow: TextOverflow.ellipsis,
                                          ),
                                        ),
                                      ),
                                    ],
                                  )
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  );
                },
              ),
            ),
          ),
        ],
      ),
    );
  }
}
