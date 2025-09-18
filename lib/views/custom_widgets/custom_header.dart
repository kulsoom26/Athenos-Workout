import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:bo_sand/utils/app_styles.dart';
import 'package:responsive_sizer/responsive_sizer.dart';
import 'package:bo_sand/utils/app_colors.dart';

class CustomAppBar extends StatelessWidget implements PreferredSizeWidget {
  final String title;
  final bool showBackButton;
  final Color? backgroundColor;
  final List<Widget>? actions;

  const CustomAppBar({
    super.key,
    required this.title,
    this.showBackButton = true,
    this.backgroundColor,
    this.actions,
  });

  @override
  Widget build(BuildContext context) {
    return AppBar(
      backgroundColor: backgroundColor ?? kSecondaryColor,
      surfaceTintColor: kSecondaryColor,
      elevation: 0,
      centerTitle: false,
      automaticallyImplyLeading: showBackButton,
      leadingWidth: getWidth(46),
      leading: showBackButton
          ? IconButton(
              icon: Icon(
                Icons.keyboard_arrow_left,
                size: 24.sp,
                color: kWhiteColor,
              ),
              onPressed: () {
                Get.back();
              },
            )
          : null,
      actions: actions,
      title: Text(
        title,
        style: AppStyles.appbarTextStyle().copyWith(
          fontWeight: FontWeight.w500,
        ),
      ),
    );
  }

  @override
  Size get preferredSize => Size.fromHeight(getHeight(60));
}
