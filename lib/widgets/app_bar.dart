import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import '../theme/app_colors.dart';
import '../theme/theme.dart';

class CustAppBar extends StatelessWidget {
  final Color color1;
  final Color color2;
  final Color textc;

  const CustAppBar({
    super.key,
    required this.color1,
    required this.color2,
    required this.textc,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 245,
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [color1,color2],
          stops: const [
            0.203, // 20.3%
            0.7103, // 71.03%
          ],
        ),
      ),
      child: Padding(
        padding: const EdgeInsets.all(10.0),
        child: Column(
          children: [
            SizedBox(height: 50),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Padding(
                  padding: const EdgeInsets.only(left: 20),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                       Text(
                        "Lorem Ipsum",
                        // style: TextStyle(
                        //   color: AppColors.white,
                        //   fontSize: 20,
                        //   fontWeight: FontWeight.bold,
                        // ),
                        style: AppTextStyles.semiBold(16),
                      ),
                      const SizedBox(height: 4),
                      Row(
                        children: [
                           Text(
                            "BEML Layout, Brookefield ",
                            style: AppTextStyles.semiBold(12),
                          ),
                          Image.asset("assets/icons/dropdown.png",
                              height: 5, color: AppColors.black),
                        ],
                      ),
                    ],
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.only(right: 20),
                  child: Row(
                    children: [
                      Image.asset(
                        "assets/icons/msg.png",
                        height: 30,
                        width: 30,
                      ),
                      SizedBox(
                        width: 10,
                      ),
                      Image.asset(
                        "assets/icons/profile.png",
                        height: 30,
                        width: 30,
                      ),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 12),
                decoration: BoxDecoration(
                  color: AppColors.white,
                  borderRadius: BorderRadius.circular(14),
                ),
                child: Row(
                  children: [
                    Image.asset("assets/icons/magnifyingglass.png",
                        height: 16, color: AppColors.black),
                    const SizedBox(width: 10),
                     Expanded(
                      child: TextField(
                        decoration: InputDecoration(
                          hintText: "Search",
                          hintStyle:
                              AppTextStyles.regular(14),
                          //fillColor: AppColors.grey,
                          border: InputBorder.none,
                        ),
                      ),
                    ),
                    Container(
                      height: 18,
                      width: 1,
                      color: Colors.grey.shade400,
                    ),
                    SizedBox(
                      width: 15,
                    ),
                    Image.asset("assets/icons/microphone.png",
                        height: 17, color: AppColors.black),
                  ],
                ),
              ),
            ),
            SizedBox(
              height: 15,
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 3),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  Expanded(
                    child: Column(
                      children: [
                        Opacity(opacity: 0.8,
                        child: Image.asset("assets/icons/all.png", height: 18,color: textc,)),
                        SizedBox(height: 4),
                        Text("All",
                            style: AppTextStyles.regular(12,
                                color:  textc,)),
                        SizedBox(height: 3),
                        //Container(height: 3, width: 35, color: Colors.transparent),
                      ],
                    ),
                  ),
                  Expanded(
                    child: Column(
                      children: [
                        Opacity(
                          opacity: 1,
                          child: Image.asset("assets/icons/travel.png",
                              height: 18, color: AppColors.orange),
                        ),
                        SizedBox(height: 4),
                        Text("Travel",
                            style: AppTextStyles.semiBold(12,
                                color: textc)),
                        SizedBox(height: 3),
                        Container(
                          height: 3,
                          width: 40,
                          decoration: BoxDecoration(
                            color: textc,
                            borderRadius: BorderRadius.only(
                                topLeft: Radius.circular(10),
                                topRight: Radius.circular(10)),
                          ),
                        ),
                      ],
                    ),
                  ),
                  Expanded(
                    child: Column(
                      children: [
                        Opacity(opacity: 0.8,
                        child: Image.asset("assets/icons/essentials.png", height: 18,color: textc,)),
                        SizedBox(height: 4),
                        Text("Essentials",
                            style: AppTextStyles.regular(12,
                                color: textc)),
                        SizedBox(height: 3),
                        Container(
                            height: 3, width: 35, color: Colors.transparent),
                      ],
                    ),
                  ),
                  Expanded(
                    child: Column(
                      children: [
                        Opacity(opacity: 0.8,
                        child: Image.asset("assets/icons/garden.png", height: 18,color: textc,)),
                        SizedBox(height: 4),
                        Text("Garden",
                            style:
                            AppTextStyles.regular(12,
                                color: textc)),
                        SizedBox(height: 3),
                        Container(
                            height: 3, width: 35, color: Colors.transparent),
                      ],
                    ),
                  ),
                  Expanded(
                    child: Column(
                      children: [
                        Opacity(opacity: 0.7,
                        child: Image.asset("assets/icons/tech.png", height: 18,color: textc,)),
                        SizedBox(height: 4),
                        Text("Tech",
                            style:
                            AppTextStyles.regular(12,
                                color: textc)),
                        SizedBox(height: 3),
                        Container(
                            height: 3, width: 35, color: Colors.transparent),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ], //collllllll
        ),
      ),
    );
  }
}
