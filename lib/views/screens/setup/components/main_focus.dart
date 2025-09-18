import 'package:bo_sand/utils/app_colors.dart';
import 'package:bo_sand/views/custom_widgets/custom_tile.dart';
import 'package:bo_sand/views/screens/setup/controller/setup_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:responsive_sizer/responsive_sizer.dart';

import '../../../../utils/app_styles.dart';
import '../../../custom_widgets/custom_button.dart';

class MainFocusWidget extends StatelessWidget {
  MainFocusWidget({
    required this.controller,
    super.key,
  });
  SetupController controller;
  final specificGoals = {
    'Bro Split': 'broSplit',
    'Full Body': 'fullBody',
    'Pull-Push Legs/Upper Lower': 'pullPush',
    'Focus Abs': 'focusAbs',
    'Focus Back & Shoulder': 'focusBackShoulders',
    'Focus Chest & Arms': 'focusChestArms',
    'Focus Legs': 'focusLegs',
    'Focus Glute': 'focusGlute',
  };

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: getWidth(25)),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          //  Center(
          //   child: Text(
          //     'Athenos',
          //     style: AppStyles.headingTextStyle().copyWith(letterSpacing: 5),
          //   ),
          // ),
          // Center(
          //   child: Text(
          //     'Workout programs',
          //     style: AppStyles.subHeadingTextStyle(),
          //   ),
          // ),
          SizedBox(
            height: getHeight(127),
          ),
          SizedBox(height: getHeight(131)),
          Center(
            child: Text(
              'Balance between or add focus to a specific muscle group',
              style: AppStyles.subHeadingTextStyle(),
            ),
          ),
          SizedBox(height: getHeight(36)),
          SizedBox(
            height: getHeight(420),
            child: Obx(
              () => ListView.builder(
                padding: EdgeInsets.zero,
                itemCount: controller.mainFocusList.length,
                itemBuilder: (context, index) {
                  final goalItem = controller.mainFocusList[index];
                  final title = goalItem['title'] ?? '';
                  final subtitle = goalItem['subtitle'] ?? '';
                  return Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      GestureDetector(
                        onTap: () {
                          controller.mainFocus.value = specificGoals[title] ?? title;
                          print(controller.mainFocus.value);
                          // controller.mainFocusList.clear();
                          // controller.updateMainFocusList();
                        },
                        child: Obx(
                          () => CustomTile(
                            title: title,
                            subtitle: subtitle,
                            color: controller.mainFocus.value ==(specificGoals[title] ?? title)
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
          SizedBox(height: getHeight(8)),
          GestureDetector(
            onTap: () async {
              if (controller.mainFocus.value.isEmpty) {
                Get.snackbar('Error!!', 'Please select a focus area',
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
