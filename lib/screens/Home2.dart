import 'package:flutter/material.dart';
import 'package:rental/theme/app_colors.dart';
import 'package:rental/widgets/bannerpage.dart';
import 'package:rental/widgets/home_card.dart';
import '../theme/theme.dart';
import '../widgets/app_bar.dart';
import '../widgets/bottom_nav_bar.dart';
import '../widgets/carcard.dart';
import '../widgets/floatingcart.dart';

class HomePage2 extends StatefulWidget {
  const HomePage2({super.key});

  @override
  State<HomePage2> createState() => _HomePage2State();
}

class _HomePage2State extends State<HomePage2> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children:  [
                CustAppBar(
                  color1: AppColors.appbar11,
                  color2: AppColors.appbar22,
                  textc: AppColors.black,
                ),
                LuxuryBanner(),
                SizedBox(height: 15),
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: 20),
                  child: Text(
                    "Top Selections",
                    style: AppTextStyles.bold(17),
                  ),
                ),
                SizedBox(height: 12),
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: 20),
                  child: CategoryGridSection(),
                ),
                SizedBox(height: 150),
              ],
            ),
          ),
          FloatingCart(),
        ],
      ),
      //bottomNavigationBar: BottomNavBar(onTap: (int index) {}),
    );
  }
}
