import 'package:flutter/material.dart';

import '../theme/app_colors.dart';
import '../theme/theme.dart';

class BottomNavBar extends StatefulWidget {
  final Function(int) onTap;
  const BottomNavBar({super.key, required this.onTap});

  @override
  State<BottomNavBar> createState() => _BottomNavBarState();
}

class _BottomNavBarState extends State<BottomNavBar> {
  int currentIndex = 0;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 100,
      padding: const EdgeInsets.only(left: 18,top: 10,bottom: 10),
      decoration: const BoxDecoration(
        color: AppColors.white,
        boxShadow: [
          BoxShadow(color: Colors.black12, blurRadius: 4),
        ],
      ),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              _navItem(
                index: 0,
                icon: "assets/icons/home.png",
                activeIcon: "assets/icons/home-a.png",
                label: "Home",
              ),
              _navItem(
                index: 1,
                icon: "assets/icons/explore.png",
                activeIcon: "assets/icons/explore-a.png",
                label: "Explore",
              ),
              _navItem(
                index: 2,
                icon: "assets/icons/rent.png",
                activeIcon: "assets/icons/rent-a.png",
                label: "Rentals",
              ),
              _navItem(
                index: 3,
                icon: "assets/icons/fav.png",
                activeIcon: "assets/icons/fav-a.png",
                label: "Favourites",
              ),

              Container(
                padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
                decoration: BoxDecoration(
                  color: Colors.greenAccent.shade400,
                  borderRadius: const BorderRadius.only(
                    topLeft: Radius.circular(20),
                    bottomLeft: Radius.circular(20),
                  ),
                ),
                child:  Text(
                  "Switch To \n Provider",
                  style: AppTextStyles.semiBold(12, color: AppColors.white),
                ),
              ),
              //SizedBox(height: 2,)
            ],
          ),
          const SizedBox(height: 10),

        ],
      ),

    );
  }

  Widget _navItem({
    required int index,
    required String icon,
    required String activeIcon,
    required String label,
  }) {
    final bool isActive = index == currentIndex;

    return GestureDetector(
      onTap: () {
        setState(() => currentIndex = index);

        widget.onTap(index);
      },
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            height: 3,
            width: 30,
            margin: const EdgeInsets.only(bottom: 4),
            decoration: BoxDecoration(
              color: isActive ? Colors.black : Colors.transparent,
              borderRadius: BorderRadius.circular(20),
            ),
          ),

          Image.asset(
            isActive ? activeIcon : icon,
            height: 18,
          ),

          Text(
            label,
            style: TextStyle(
              color: isActive ? AppColors.orange : AppColors.grey,
              fontSize: 12,
              fontWeight: isActive ? FontWeight.bold : FontWeight.normal,
            ),
          ),
        ],
      ),
    );
  }
}
