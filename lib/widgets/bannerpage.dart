import 'package:flutter/material.dart';

import '../theme/app_colors.dart';
import '../theme/theme.dart';

class LuxuryBanner extends StatelessWidget {
  const LuxuryBanner({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 210,
      width: MediaQuery.of(context).size.width,
      //margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      decoration: BoxDecoration(
        //borderRadius: BorderRadius.circular(20),
        image: const DecorationImage(
          image: AssetImage("assets/images/bg2.jpeg"),
          fit: BoxFit.cover,
        ),
      ),
      child: Padding(
        padding: const EdgeInsets.only(left: 20,right: 20),
        child: Stack(
          clipBehavior: Clip.none,
          children: [
            Positioned(
              right: 0,
              bottom: 15,
              child: Image.asset(
                "assets/images/landrover.png",
                width: 200,
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Image.asset(
                    "assets/images/logo.png",
                    width: 57,
                  ),
                  const SizedBox(height: 19),
                  const Text(
                    "Drive Luxury",
                    style: const TextStyle(
                      fontFamily: "Lovage",
                      fontWeight: FontWeight.w400,
                      fontSize: 42,
                      height: 1.0,
                      letterSpacing: -0.41,
                      color: AppColors.white,
                    ),

                  ),
                  const SizedBox(height: 20),
                  Container(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 18, vertical: 10),
                    decoration: BoxDecoration(
                      color: AppColors.white,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child:  Text(
                      "Rent now",
                      style: AppTextStyles.medium(12, color: AppColors.orange),
                    ),
                  )
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
