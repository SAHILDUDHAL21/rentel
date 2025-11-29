import 'package:flutter/material.dart';

import '../theme/app_colors.dart';

class CarProductCard extends StatefulWidget {
  final String imagePath;
  final String name;
  final bool isImported;
  final double rating;
  //final bool added = false;


  const CarProductCard({
    super.key,
    required this.imagePath,
    required this.name,
    required this.isImported,
    required this.rating,
  });

  @override
  State<CarProductCard> createState() => _CarProductCardState();
}

class _CarProductCardState extends State<CarProductCard> {
  bool liked = false;
  bool added =false;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 125,
      padding: const EdgeInsets.all(5),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.08),
            blurRadius: 8,
            offset: const Offset(0, 4),
          ),
        ],
      ),

      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [

          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [

              if (widget.isImported)
                ClipRRect(
                  borderRadius: const BorderRadius.only(
                    topLeft: Radius.circular(20),
                  ),
                  child: Image.asset(
                    "assets/icons/imported_tag.png",
                    height: 22,
                    fit: BoxFit.cover,
                  ),
                )

              else
                const SizedBox(width: 1),

              GestureDetector(
                onTap: () {
                  setState(() => liked = !liked);
                },
                child: Image.asset(
                  liked
                      ? "assets/icons/heart_liked.png"
                      : "assets/icons/heart_unliked.png",
                  height: 16,
                ),
              ),
            ],
          ),

          const SizedBox(height: 6),

          ClipRRect(
            borderRadius: BorderRadius.circular(12),
            child: Image.asset(
              widget.imagePath,
              height: 70,
              width: double.infinity,
              fit: BoxFit.contain,
            ),
          ),

          //const SizedBox(height: 6),

          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const SizedBox(width: 45,),
              GestureDetector(
                onTap: () {
                  setState(() {
                    added = !added;
                  });
                },
                child: Image.asset(
                  added
                      ? "assets/icons/qty_control.png"
                      : "assets/icons/add_button.png",
                  width: 70,height: 40,
                ),
              ),
            ],
          ),


          const SizedBox(height: 8),

          Text(
            widget.name,
            overflow: TextOverflow.ellipsis,
            style: const TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.w900,
              color: AppColors.black,
            ),
          ),

          const SizedBox(height: 8),

        Row(
          children: [
            Expanded(
              child: Wrap(
                spacing: 2,
                runSpacing: 2,
                children: [
                  ...List.generate(
                    widget.rating.floor(),
                        (index) => Image.asset(
                      "assets/icons/star.png",
                      width: 10,
                      height: 10,
                    ),
                  ),

                  if (widget.rating - widget.rating.floor() >= 0.5)
                    Opacity(
                      opacity: 0.5,
                      child: Image.asset(
                        "assets/icons/star.png",
                        width: 10,
                        height: 10,
                      ),
                    ),
                ],
              ),
            ),

            const SizedBox(width: 4),

            Text(
              "${widget.rating}",
              style: const TextStyle(fontSize: 11,),
            ),
          ],
        ),



        const SizedBox(height: 4),

          const Row(
            children: [
              Text(
                " र999999     ",
                style: TextStyle(fontSize: 11, color: Colors.black, fontWeight: FontWeight.bold),
              ),
              Text(
                "↓25%",
                style: TextStyle(fontSize: 11, color: Colors.black54),
              ),
            ],
          ),
        ],
      ),
    );
  }
}



class CarTemplate extends StatelessWidget {
  const CarTemplate({super.key});

  @override
  Widget build(BuildContext context) {
    return const Padding(
      padding: EdgeInsets.symmetric(horizontal: 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(height: 10),

          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(
              children: [
                CarProductCard(
                  imagePath: "assets/images/defender.png",
                  name: "Land Rover\nDefender",
                  isImported: true,
                  rating: 5,
                ),
                SizedBox(width: 8),
                CarProductCard(
                  imagePath: "assets/images/toyota.png",
                  name: "Toyota Fortuner \n1.5L Turbo",
                  isImported: false,
                  rating: 5,
                ),
                SizedBox(width: 8),
                CarProductCard(
                  imagePath: "assets/images/tucson.png",
                  name: "Hyundai Tucson\nMidsize-SUV",
                  isImported: false,
                  rating: 5,
                ),
              ],
            ),
          ),

          SizedBox(height: 5),
        ],
      ),
    );
  }
}
