import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:rental/theme/app_colors.dart';
import 'package:rental/theme/theme.dart';
import 'package:rental/widgets/home_card.dart';

import '../widgets/app_bar.dart';
import '../widgets/bottom_nav_bar.dart';
import '../widgets/car_product_card.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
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
                textc:AppColors.black,
              ),
              HomeCard(),
            SizedBox(height: 10,),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Text("Similer Searches",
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
