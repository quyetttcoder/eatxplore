import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';

class BannersController extends StatefulWidget {
  const BannersController({super.key});
  @override
  State<BannersController> createState() => _BannersControllerState();
}

class _BannersControllerState extends State<BannersController> {
  final List<String> images = [
    'https://cdn.pixabay.com/photo/2020/03/28/14/52/egg-4977357_640.jpg',
    'https://cdn.pixabay.com/photo/2017/07/14/15/06/english-food-2504097_640.jpg',
    'https://cdn.pixabay.com/photo/2020/03/25/02/31/rolls-4965915_640.jpg',
  ];

  int _current = 0;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Stack(
          children: [
            CarouselSlider.builder(
              itemCount: images.length,
              options: CarouselOptions(
                scrollDirection: Axis.horizontal,
                autoPlay: true,
                autoPlayInterval: const Duration(seconds: 8),
                enableInfiniteScroll: true,
                viewportFraction: 1,
                aspectRatio: 2.3,
                onPageChanged: (index, reason) {
                  setState(() {
                    _current = index;
                  });
                },
              ),
              itemBuilder: (BuildContext context, int index, int realIndex) {
                return Stack(
                  children: [
                    Container(
                      margin: const EdgeInsets.only(
                          bottom: 10, right: 10, left: 10),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(10),
                        image: DecorationImage(
                          image: NetworkImage(images[index]),
                          fit: BoxFit.cover,
                        ),
                      ),
                    ),
                  ],
                );
              },
            ),
            Positioned(
              bottom: 20,
              left: 0,
              right: 0,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: images.map((url) {
                  int index = images.indexOf(url);
                  return Container(
                    width: 10.0,
                    height: 8.0,
                    margin: const EdgeInsets.symmetric(horizontal: 2.0),
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: _current == index ? Colors.white : Colors.grey,
                    ),
                  );
                }).toList(),
              ),
            ),
          ],
        ),
      ],
    );
  }
}
