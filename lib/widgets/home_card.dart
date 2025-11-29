import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class HomeCard extends StatelessWidget {
  const HomeCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      //width: MediaQuery.of(context).size.width,
      height: 210,
      decoration: BoxDecoration(
        //color: Colors.red,
        image: DecorationImage(
          image: AssetImage("assets/images/bg.jpeg"),
          fit: BoxFit.cover,
        ),
      ),
      child: Padding(
        padding: const EdgeInsets.only(left: 20,right: 20),
        child: Column(
          children: [
            Text(
              "Rent an Experience",
              style: TextStyle(
                fontSize: 28,
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
            ),
            Text(
              "From cars to campers - explore the world your way",
              style: TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w400,
                color: Colors.white.withOpacity(0.9),
              ),
            ),
            SizedBox(height: 10,),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                 Image.asset("assets/images/car.png", height: 120,),
                SizedBox(width: 7,),
                Image.asset("assets/images/suv.png", height: 120,),
                SizedBox(width: 7,),
                Image.asset("assets/images/campers.png",height: 120,),
              ],
            )

          ],
        ),
      ),
    );
  }
}

