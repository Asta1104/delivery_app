import 'package:flutter/material.dart';
import 'package:carousel_slider/carousel_slider.dart';

class BannerCard extends StatefulWidget {
  const BannerCard({super.key});

  @override
  State<BannerCard> createState() => _BannerCardState();
}

class _BannerCardState extends State<BannerCard> {
  final List<String> banners = [
    "assets/images/foodmenu.png",
    "assets/images/burger.png",
    // "assets/images/chicken.png",
    // "assets/images/fivestar.png",
  ];

  @override
  Widget build(BuildContext context) {
    return CarouselSlider(
      items: banners.map((path) {
        return Padding(
          padding: const EdgeInsets.symmetric(horizontal: 6),
          child: ClipRRect(
            borderRadius: BorderRadiusGeometry.circular(12),
            child: Image.asset(path, fit: BoxFit.cover, width: double.infinity),
          ),
        );
      }).toList(),
      options: CarouselOptions(
        aspectRatio: 16 / 7,
        enlargeCenterPage: true,
        enlargeStrategy: CenterPageEnlargeStrategy.height,
        viewportFraction: 0.9,
        autoPlay: true,
        autoPlayInterval: const Duration(seconds: 3),
        autoPlayAnimationDuration: Duration(milliseconds: 800),
        enableInfiniteScroll: true,
      ),
    );
  }
}
