import 'package:bo_sand/utils/app_images.dart';
import 'package:bo_sand/views/screens/custom_program/custom_program_screen.dart';
import 'package:bo_sand/views/screens/settings/settings_screen.dart';
import 'package:bo_sand/views/screens/subscription/subscription_screen.dart';
import 'package:bo_sand/views/screens/tools/tools_screen.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../utils/app_colors.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../utils/app_styles.dart';
import 'controller/bottom_navbar_controller.dart';

class BottomNavbarScreen extends GetView<BottomNavbarController> {
  const BottomNavbarScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // final Map<String, dynamic> args = Get.arguments ?? {};
    // final String? gender = args['gender'];
    // final int? days = args['noOfDays'];
    // final String? goal = args['goal'];
    // final String? mainFocus = args['mainFocus'];
    return Scaffold(
      backgroundColor: kWhiteColor,
      body: Obx(() => IndexedStack(
            index: controller.selectedIndex.value,
            children: controller.currentUser.value.paidUser ? [
              controller.buildHomeScreenWithArgs(),
              const CustomProgramScreen(),
              const ToolsScreen(),
              const SettingsScreen(),
            ]: [
              controller.buildHomeScreenWithArgs(),
              const SubscriptionScreen(),
              const ToolsScreen(),
              const SettingsScreen(),
            ],
          )),
      bottomNavigationBar: Obx(() => Container(
            height: 89.h,
            decoration: BoxDecoration(
              color: kSecondaryColor,
              boxShadow: [
                BoxShadow(
                  color: kPrimaryColor.withOpacity(0.1),
                  blurRadius: 5,
                  offset: const Offset(0, 0),
                ),
              ],
            ),
            child: BottomNavigationBar(
              currentIndex: controller.selectedIndex.value,
              onTap: (index) => controller.updateIndex(index),
              type: BottomNavigationBarType.fixed,
              backgroundColor: kSecondaryColor,
              selectedItemColor: kPrimaryColor,
              unselectedItemColor: kWhiteColor.withOpacity(0.4),
              showSelectedLabels: true,
              showUnselectedLabels: true,
              selectedLabelStyle:
                  AppStyles.normalTextStyle().copyWith(color: kPrimaryColor),
              unselectedLabelStyle: AppStyles.normalTextStyle(),
              items: [
                BottomNavigationBarItem(
                  icon: Image.asset(
                    kWorkoutIcon,
                    width: 22.w,
                    color: controller.selectedIndex.value == 0
                        ? kPrimaryColor
                        : kWhiteColor.withOpacity(0.4),
                    height: 24.h,
                  ),
                  label: 'Workout',
                ),
                BottomNavigationBarItem(
                  icon: Image.asset(
                    kCustomIcon,
                    width: 21.w,
                    height: 24.h,
                    color: controller.selectedIndex.value == 1
                        ? kPrimaryColor
                        : kWhiteColor.withOpacity(0.4),
                  ),
                  label: 'Custom',
                ),
                BottomNavigationBarItem(
                  icon: Image.asset(
                    kToolIcon,
                    width: 24.w,
                    height: 24.h,
                    color: controller.selectedIndex.value == 2
                        ? kPrimaryColor
                        : kWhiteColor.withOpacity(0.4),
                  ),
                  label: 'Tools',
                ),
                BottomNavigationBarItem(
                  icon: Image.asset(
                    kProfileIcon,
                    width: 22.w,
                    height: 24.h,
                    color: controller.selectedIndex.value == 3
                        ? kPrimaryColor
                        : kWhiteColor.withOpacity(0.4),
                  ),
                  label: 'Account',
                ),
              ],
            ),
          )),
    );
  }
}
