import 'package:ekoseller/core/constant/image_path.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../../constant/app_color.dart';
import '../../constant/svg_path.dart';

class CustomNavBar extends StatelessWidget {
  final int currentIndex;
  final ValueChanged<int> onTabSelected;

  const CustomNavBar({
    super.key,
    required this.currentIndex,
    required this.onTabSelected,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 80,
      decoration: BoxDecoration(
        color: AppColor.navBackgroundColor,
        boxShadow: [
          BoxShadow(
            color: Colors.black12,
            blurRadius: 5,
            offset: Offset(0, -2),
          ),
        ],
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          _buildTabItem( index: 0),
          _buildTabItem( index: 1),
          _buildTabItem( index: 2),
          _buildTabItem( index: 3),
        ],
      ),
    );
  }

  Widget _buildTabItem({ required int index}) {
    final isSelected = index == currentIndex;
    return Expanded(
      child: SizedBox(

        height: 90,
        child: GestureDetector(
            onTap: () => onTabSelected(index),
            child: SvgPicture.asset(bottomNavImage[index], fit: BoxFit.scaleDown, color: isSelected? AppColor.primaryColor: null, )
        ),
      ),
    );
  }
}