import 'package:flutter/material.dart';

class FeaturedCarCard extends StatelessWidget {
  final String imagePath;

  const FeaturedCarCard({
    super.key,
    required this.imagePath,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 7),
      child: Image.asset(
        imagePath,

        width: 110,
        fit: BoxFit.cover,
      ),
    );
  }
}

class FeaturedCarList extends StatelessWidget {
  const FeaturedCarList({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Row(
        children: const [
          FeaturedCarCard(imagePath: "assets/images/audi.png"),
          FeaturedCarCard(imagePath: "assets/images/bmw.png"),
          FeaturedCarCard(imagePath: "assets/images/mercedes.png"),
          FeaturedCarCard(imagePath: "assets/images/bmw.png"),
          FeaturedCarCard(imagePath: "assets/images/bmw.png"),
        ],
      ),
    );
  }
}
