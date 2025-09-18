import 'package:bo_sand/utils/app_colors.dart';
import 'package:bo_sand/views/custom_widgets/custom_tile.dart';
import 'package:bo_sand/views/screens/setup/controller/setup_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:responsive_sizer/responsive_sizer.dart';

import '../../../../utils/app_styles.dart';
import '../../../custom_widgets/custom_button.dart';

class LevelWidget extends StatelessWidget {
  LevelWidget({
    required this.level,
    required this.controller,
    super.key,
  });
  RxString level;
  SetupController controller;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: getWidth(25)),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            height: getHeight(127),
          ),
          Center(
            child: Text(
              'Athenos',
              // style: AppStyles.logoTextStyle().copyWith(letterSpacing: 6),
              style: AppStyles.headingTextStyle().copyWith(letterSpacing: 5),
            ),
          ),
          Center(
            child: Text(
              'Workout programs',
              style: AppStyles.subHeadingTextStyle(),
            ),
          ),
          SizedBox(
            height: getHeight(51),
          ),
          Center(
            child: Text(
              'What’s your weight training experience?',
              style: AppStyles.subHeadingTextStyle(),
            ),
          ),
          SizedBox(
            height: getHeight(36),
          ),
          Obx(() => GestureDetector(
            onTap: (){
              level.value = 'beginner';
            },
            child: CustomTile(
                  title: 'Beginner',
                  subtitle: 'Little experience in proper form and technique',
                  color: level.value == 'beginner'
                      ? kPrimaryColor
                      : kTextfieldBgColor,
                ),
          )),
          SizedBox(
            height: getHeight(24),
          ),
          Obx(() => GestureDetector(
            onTap: (){
              level.value = 'intermediate';
            },
            child: CustomTile(
                  title: 'Intermediate',
                  subtitle: 'Familiar with basic exercises and proper form',
                  color: level.value == 'intermediate'
                      ? kPrimaryColor
                      : kTextfieldBgColor,
                ),
          )),
          SizedBox(
            height: getHeight(24),
          ),
          Obx(() => GestureDetector(
            onTap: (){
              level.value = 'advanced';
            },
            child: CustomTile(
                  title: 'Advanced',
                  subtitle: 'Know how to structure and adapt workouts',
                  color: level.value == 'advanced'
                      ? kPrimaryColor
                      : kTextfieldBgColor,
                ),
          )),
          SizedBox(
            height: getHeight(200),
          ),
          GestureDetector(
            onTap: () async {
              if (level.value == '') {
                Get.snackbar('Error!!', 'Please select the training experience',
                    backgroundColor: kWhiteColor);
                return;
              }
              controller.nextPage();
            },
            child: GradientButton(
              borderRadiusGeometry: BorderRadius.circular(19),
              image: "",
              backgroundColor: kPrimaryColor,
              borderColor: kPrimaryColor,
              width: getWidth(343),
              showIcon: false,
              useSpace: false,
              height: getHeight(56),
              margin: EdgeInsets.symmetric(horizontal: Adaptive.sp(12)),
              useWithExpanded: false,
              fontStyle: AppStyles.buttonTextStyle(),
              text: "Next",
              borderRadius: 19,
            ),
          ),
        ],
      ),
    );
  }
}
