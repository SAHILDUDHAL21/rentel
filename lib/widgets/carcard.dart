import 'package:flutter/material.dart';

class CategoryCard extends StatelessWidget {
  final List<String> images;
  final String title;
  final String count;

  const CategoryCard({
    super.key,
    required this.images,
    required this.title,
    required this.count,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
     // height: 40,
      //padding: const EdgeInsets.symmetric(horizontal: 5, vertical: 5),
      decoration: BoxDecoration(
        color: const Color(0xFFFCE5E7),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 5, vertical: 5),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            SizedBox(
              height: 65,

              child: Stack(
                clipBehavior: Clip.none,
                children: [
                  Row(
                    children: [
                      Expanded(
                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(8),
                          child: Image.asset(
                            images.length > 0 ? images[0] : '',
                            height: 79,
                            width: 79,
                            fit: BoxFit.cover,
                          ),
                        ),
                      ),
                      const SizedBox(width: 5),
                      Expanded(
                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(8),
                          child: Image.asset(
                            images.length > 1 ? images[1] : '',
                            height: 79,
                            fit: BoxFit.cover,
                          ),
                        ),
                      ),
                    ],
                  ),
                  //SizedBox(height: 70,),
                  Align(
                    alignment: Alignment.topCenter,
                    child: Transform.translate(
                      offset: const Offset(0, 52),
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 10, vertical: 5),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(30),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withOpacity(0.08),
                              blurRadius: 6,
                              offset: const Offset(0, 2),
                            )
                          ],
                        ),
                        child: Text(
                          "+ $count more",
                          style: const TextStyle(
                            fontSize: 9,
                            fontWeight: FontWeight.w600,
                            color: Color(0xFFFB6A4F),
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 14),
            Text(
              title,
              textAlign: TextAlign.center,
              style: const TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w600,
                color: Colors.black87,
              ),
            ),
          ],
        ),
      ),
    );
  }
}


class CategoryGridSection extends StatelessWidget {
  const CategoryGridSection({super.key});

  @override
  Widget build(BuildContext context) {
    return GridView.count(
      padding: EdgeInsets.zero,
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      crossAxisCount: 3,
      crossAxisSpacing: 10,
      mainAxisSpacing: 12,
      childAspectRatio: 0.91,
      children: const [
        CategoryCard(
          images: ["assets/cars/cars1.png", "assets/cars/car2.png"],
          title: "Favourites",
          count: "9",
        ),
        CategoryCard(
          images: ["assets/cars/car3.png", "assets/cars/car4.png"],
          title: "Campers",
          count: "12",
        ),
        CategoryCard(
          images: ["assets/cars/car5.png", "assets/cars/car6.png"],
          title: "Suv’s",
          count: "21",
        ),
        CategoryCard(
          images: ["assets/cars/car7.png", "assets/cars/car8.png"],
          title: "off-roader\nvehicles",
          count: "19",
        ),
        CategoryCard(
          images: ["assets/cars/car9.png", "assets/cars/car10.png"],
          title: "sports cars",
          count: "11",
        ),
        CategoryCard(
          images: ["assets/cars/car11.png", "assets/cars/car12.png"],
          title: "convertibles",
          count: "4",
        ),
      ],
    );
  }
}
