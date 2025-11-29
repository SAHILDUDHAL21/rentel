import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:rental/theme/app_colors.dart';
import 'package:rental/theme/theme.dart';
import 'package:rental/widgets/home_card.dart';

import '../widgets/app_bar.dart';
import '../widgets/bottom_nav_bar.dart';
import '../widgets/car_product_card.dart';
import '../widgets/featured.dart';

class HomePage1 extends StatefulWidget {
  const HomePage1({super.key});

  @override
  State<HomePage1> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage1> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
     // appBar: ,
        body: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              CustAppBar(
                color1: AppColors.appbar1,
                color2: AppColors.appbar2,
                textc:AppColors.white,
              ),
              //HomeCard(),
              SizedBox(height: 10,),
              Padding(
                padding: const EdgeInsets.all(13.0),
                child: FeaturedCarList(),
              ),
            SizedBox(height: 10,),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Text("Top Picks",
                style: AppTextStyles.bold(17),),
            ),
              //SizedBox(height: 10,),
              CarTemplate(),
              CarTemplate(),
              //BottomNavBar(onTap: (int ) {  },)
            ],
          ),
        ),
      //bottomNavigationBar: BottomNavBar(onTap: (int ) {  },),
    );
  }
}
