import 'package:bo_sand/utils/app_colors.dart';
import 'package:bo_sand/views/custom_widgets/custom_tile.dart';
import 'package:bo_sand/views/screens/setup/controller/setup_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:responsive_sizer/responsive_sizer.dart';

import '../../../../utils/app_styles.dart';
import '../../../custom_widgets/custom_button.dart';

class Category extends StatelessWidget {
  Category({
    required this.category,
    required this.controller,
    super.key,
  });
  RxString category;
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
          
          SizedBox(
            height: getHeight(131),
          ),
          Center(
            child: Text(
              'Do you prefer balanced or focused workout on a specific muscle group? ',
              textAlign: TextAlign.center,
              style: AppStyles.subHeadingTextStyle(),
            ),
          ),
          SizedBox(
            height: getHeight(36),
          ),
          Obx(() => GestureDetector(
                onTap: () {
                  category.value = 'balanced';
                  controller.mainFocusList.clear();
                  controller.updateMainFocusList();
                },
                child: CustomTile(
                  title: 'Balanced',
                  subtitle: 'A balanced and full body workout',
                  color: category.value == 'balanced'
                      ? kPrimaryColor
                      : kTextfieldBgColor,
                ),
              )),
          SizedBox(
            height: getHeight(24),
          ),
          Obx(() => GestureDetector(
                onTap: () {
                  category.value = 'focused';
                  controller.mainFocusList.clear();
                  controller.updateMainFocusList();
                },
                child: CustomTile(
                  title: 'Focused',
                  subtitle: 'Focus on a specific muscle group',
                  color: category.value == 'focused'
                      ? kPrimaryColor
                      : kTextfieldBgColor,
                ),
              )),
          SizedBox(
            height: getHeight(270),
          ),
          GestureDetector(
            onTap: () async {
              if (category.value == '') {
                Get.snackbar('Error!!', 'Please select the training area',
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
