import 'package:bo_sand/utils/app_colors.dart';
import 'package:bo_sand/views/custom_widgets/custom_tile.dart';
import 'package:bo_sand/views/screens/setup/controller/setup_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:responsive_sizer/responsive_sizer.dart';

import '../../../../utils/app_styles.dart';
import '../../../custom_widgets/custom_button.dart';

class GoalWidget extends StatelessWidget {
  GoalWidget({
    required this.controller,
    super.key,
  });
  SetupController controller;

  @override
  Widget build(BuildContext context) {
    final goalMapping = {
      'Fat Loss & Toning': 'FullBodyToning',
      'Strength': 'Strength',
      'Hypertrophy': 'Hypertrophy',
      'Shredded': 'Shredded',
      'Build Strength': 'BuildStrength',
    };

    return Padding(
      padding: EdgeInsets.symmetric(horizontal: getWidth(25)),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(height: getHeight(127)),
          // Center(
          //   child: Text(
          //     'Athenos',
          //     // style: AppStyles.logoTextStyle().copyWith(letterSpacing: 6),
          //     style: AppStyles.headingTextStyle().copyWith(letterSpacing: 5),
          //   ),
          // ),
          // Center(
          //   child: Text(
          //     'Workout programs',
          //     // style: AppStyles.logoSubtitleTextStyle(),
          //     style: AppStyles.subHeadingTextStyle(),
          //   ),
          // ),
          SizedBox(height: getHeight(131)),
          Center(
            child: Text(
              'What’s your desired gym goal?',
              style: AppStyles.subHeadingTextStyle(),
            ),
          ),
          SizedBox(height: getHeight(36)),
          SizedBox(
            height: getHeight(246),
            child: Obx(
              () => ListView.builder(
                padding: EdgeInsets.zero,
                itemCount: controller.genderBaseGoals.length,
                itemBuilder: (context, index) {
                  final goalItem = controller.genderBaseGoals[index];
                  final title = goalItem['title'] ?? '';
                  final subtitle = goalItem['subtitle'] ?? '';
                  return Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      GestureDetector(
                        onTap: () {
                          controller.goal.value = goalMapping[title] ?? title;
                          print(controller.goal.value);
                        },
                        child: Obx(
                          () => CustomTile(
                            title: title,
                            subtitle: subtitle,
                            color: controller.goal.value ==
                                    (goalMapping[title] ?? title)
                                ? kPrimaryColor
                                : kTextfieldBgColor,
                          ),
                        ),
                      ),
                      SizedBox(height: getHeight(24)),
                    ],
                  );
                },
              ),
            ),
          ),
          SizedBox(height: getHeight(200)),
          GestureDetector(
            onTap: () async {
              if (controller.goal.value.isEmpty) {
                Get.snackbar('Error!!', 'Please select a goal',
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
