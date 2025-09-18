import 'package:bo_sand/views/screens/setup/components/category.dart';
import 'package:bo_sand/views/screens/setup/components/goal.dart';
import 'package:bo_sand/views/screens/setup/components/level.dart';
import 'package:bo_sand/views/screens/setup/components/main_focus.dart';
import 'package:bo_sand/views/screens/setup/components/unit_system.dart';
import 'package:bo_sand/views/screens/setup/controller/setup_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';
import '../../../utils/app_colors.dart';
import '../../../utils/app_styles.dart';
import 'components/gender_day_selection.dart';

class SetupScreen extends GetView<SetupController> {
  const SetupScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: false,
      body: Stack(
        children: [
          PageView(
            padEnds: false,
            physics: const AlwaysScrollableScrollPhysics(),
            controller: controller.pageController,
            onPageChanged: controller.updatePageIndicator,
            children: [
              GenderDaysWidget(
                gender: controller.gender,
                noOfDays: controller.noOfDays,
                controller: controller,
              ),
              LevelWidget(
                level: controller.level,
                controller: controller,
              ),
              GoalWidget(
                controller: controller,
              ),
              Category(
                category: controller.category,
                controller: controller,
              ),
              MainFocusWidget(
                controller: controller,
              ),
              UnitSystemWidget(
                controller: controller,
              ),
            ],
          ),
          Positioned(
            bottom: getHeight(170),
            left: 0,
            right: 0,
            child: Center(
              child: SmoothPageIndicator(
                controller: controller.pageController,
                // onDotClicked: controller.dotNavigationClick,
                count: 6,
                effect: ExpandingDotsEffect(
                    activeDotColor: kPrimaryColor,
                    dotColor: kPaginationInactiveColor,
                    dotHeight: getHeight(8),
                    dotWidth: getWidth(8),
                    expansionFactor: 5.5),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
