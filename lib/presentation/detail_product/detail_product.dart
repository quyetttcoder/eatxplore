import 'package:flutter/material.dart';
import 'package:transparent_image/transparent_image.dart';

import '../../common/widgets/ios_back_btn.dart';
import 'best_saler.dart';
import 'location.dart';
import 'name_comment.dart';
import 'near_by.dart';
import 'ratings_and_comment.dart';

class DetailProduct extends StatefulWidget {
  const DetailProduct({super.key});

  @override
  State<DetailProduct> createState() => _DetailProductState();
}

class _DetailProductState extends State<DetailProduct> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          Expanded(
            child: Stack(
              children: [
                SizedBox(
                  child: FadeInImage.memoryNetwork(
                    width: double.infinity,
                    placeholder: kTransparentImage,
                    fit: BoxFit.cover,
                    image:
                        'https://cdn.pixabay.com/photo/2020/03/28/14/52/egg-4977357_640.jpg',
                  ),
                ),
                const IosBackBtn(),
              ],
            ),
          ),
          Expanded(
            flex: 3,
            child: SingleChildScrollView(
              child: Container(
                color: Colors.grey[300],
                width: double.infinity,
                child: const Column(
                  children: [
                    NameAndComment(),
                    Location(),
                    BestSaler(),
                    NearBy(),
                    RatingsAndComment(),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
