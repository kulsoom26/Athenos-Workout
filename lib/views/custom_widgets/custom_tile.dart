import 'package:bo_sand/utils/app_colors.dart';
import 'package:bo_sand/utils/app_styles.dart';
import 'package:flutter/material.dart';
import 'package:responsive_sizer/responsive_sizer.dart';

class CustomTile extends StatelessWidget {
  CustomTile({
    required this.title,
    required this.subtitle,
    required this.color,
    super.key});
    Color color;
    String title;
    String subtitle;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: getWidth(343),
      height: getHeight(66),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(13),
        color:color,
      ),
      child: Padding(padding: EdgeInsets.symmetric(horizontal: getWidth(16)),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(title, style: AppStyles.subHeadingTextStyle().copyWith(color: kHintColor, fontWeight: FontWeight.bold),),
          Text(subtitle, style: AppStyles.subHeadingTextStyle().copyWith(color: kHintColor, fontSize: 14.sp, fontWeight: FontWeight.w500),)
        ],
      ),
      ),
    );
  }
}