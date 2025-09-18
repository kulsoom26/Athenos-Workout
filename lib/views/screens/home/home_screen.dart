import 'package:bo_sand/utils/app_images.dart';
import 'package:bo_sand/utils/app_strings.dart';
import 'package:bo_sand/views/custom_widgets/custom_button.dart';
import 'package:bo_sand/views/custom_widgets/custom_header.dart';
import 'package:bo_sand/views/screens/home/controller/home_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:responsive_sizer/responsive_sizer.dart';
import '../../../utils/app_colors.dart';
import '../../../utils/app_styles.dart';

class HomeScreen extends GetView<HomeController> {
  const HomeScreen({super.key, required Map<String, dynamic> arguments});

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      backgroundColor: kScaffoldColor,
      appBar: CustomAppBar(
        title: 'Schedule',
        showBackButton: false,
        actions: [
          GestureDetector(
            onTap: () async {
              controller.startDay();
            },
            child: GradientButton(
              image: "",
              backgroundColor: kPrimaryColor,
              borderColor: kPrimaryColor,
              width: getWidth(85),
              showIcon: false,
              useSpace: false,
              height: Adaptive.sp(22),
              margin: EdgeInsets.symmetric(horizontal: Adaptive.sp(12)),
              useWithExpanded: false,
              fontStyle: AppStyles.buttonTextStyle().copyWith(fontSize: 14.sp),
              text: "Start Day",
              borderRadius: 10,
            ),
          ),
          Obx(
            () => controller.isLoading.value
                ? const Center(
                    child: CircularProgressIndicator(),
                  )
                : Padding(
                    padding:
                        EdgeInsets.only(left: getWidth(5), right: getWidth(10)),
                    child: GestureDetector(
                      onTap: () async {
                        controller.startOverProgram();
                      },
                      child: GradientButton(
                        image: "",
                        backgroundColor: kPrimaryColor,
                        borderColor: kPrimaryColor,
                        width: getWidth(100),
                        showIcon: false,
                        useSpace: false,
                        height: Adaptive.sp(22),
                        margin:
                            EdgeInsets.symmetric(horizontal: Adaptive.sp(12)),
                        useWithExpanded: false,
                        fontStyle: AppStyles.buttonTextStyle()
                            .copyWith(fontSize: 14.sp),
                        text: "Next Week",
                        borderRadius: 10,
                      ),
                    ),
                  ),
          ),
        ],
      ),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(height: getHeight(27)),
          Expanded(
            child: Obx(() {
              final userProgram = controller.userProgram.value;

              if (userProgram == null || userProgram.days.isEmpty) {
                return Center(
                  child: Text('No program data available',
                      style: AppStyles.normalTextStyle()
                          .copyWith(fontSize: 16.sp)),
                );
              }

              return ListView.builder(
                itemCount: userProgram.days.length,
                itemBuilder: (context, index) {
                  final day = userProgram.days[index];
                  String status = day.status == 'completed'
                      ? 'Completed'
                      : day.status == 'in-progress'
                          ? 'In-Progress'
                          : 'Not Started';

                  return Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Padding(
                        padding: EdgeInsets.symmetric(
                            horizontal: getWidth(12), vertical: 10),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              'Day ${day.day}',
                              style: AppStyles.normalTextStyle()
                                  .copyWith(fontSize: 18.sp),
                            ),
                            Container(
                              padding: EdgeInsets.symmetric(
                                  horizontal: getWidth(10),
                                  vertical: getHeight(5)),
                              decoration: BoxDecoration(
                                color: day.status == 'completed'
                                    ? kPrimaryColor
                                    : day.status == 'in-progress'
                                        ? kPrimaryColor.withOpacity(0.6)
                                        : kSecondaryColor,
                                borderRadius: BorderRadius.circular(12),
                              ),
                              child: Text(
                                status,
                                style: AppStyles.normalTextStyle().copyWith(
                                    color: day.status == 'completed'
                                        ? kSecondaryColor
                                        : kWhiteColor,
                                    fontWeight: FontWeight.bold),
                              ),
                            ),
                          ],
                        ),
                      ),
                      Column(
                        children: day.exercises.map((exerciseDay) {
                          bool isNextExercise = false;
                          if (day.status == 'in-progress') {
                            int firstIncompleteIndex =
                                day.exercises.indexWhere((e) => !e.completed);
                            isNextExercise =
                                day.exercises.indexOf(exerciseDay) ==
                                    firstIncompleteIndex;
                          }

                          return Padding(
                            padding: EdgeInsets.symmetric(
                                horizontal: getWidth(18),
                                vertical: getHeight(9)),
                            child: Container(
                              decoration: BoxDecoration(
                                color: isNextExercise
                                    ? kPrimaryColor
                                    : kSecondaryColor,
                                borderRadius: BorderRadius.circular(19),
                              ),
                              child: ListTile(
                                contentPadding: EdgeInsets.symmetric(
                                    horizontal: getWidth(14)),
                                title: Text(
                                  exerciseDay.exercise.name,
                                  style: AppStyles.normalTextStyle().copyWith(
                                    fontSize: 15.sp,
                                    color: isNextExercise
                                        ? kSecondaryColor
                                        : kWhiteColor,
                                  ),
                                ),
                                trailing: GestureDetector(
                                  onTap: controller.currentUser.value.paidUser ? () {
                                    print(day.day - 1);
                                    print(day.exercises.indexOf(exerciseDay));
                                    Get.toNamed(kSwapExerciseScreenRoute,
                                        arguments: {
                                          "dayIndex": day.day - 1,
                                          "exerciseIndex": day.exercises
                                              .indexOf(exerciseDay),
                                          "isCustom": false
                                        });
                                  }: (){
                                    Get.toNamed(kSubscriptionScreenRoute);
                                  },
                                  child: Container(
                                    height: getHeight(35),
                                    padding: EdgeInsets.symmetric(
                                        horizontal: getWidth(10)),
                                    child: Image.asset(
                                      kSwapIcon,
                                      width: getWidth(16),
                                      color: isNextExercise ||
                                              exerciseDay.completed
                                          ? kSecondaryColor
                                          : kWhiteColor,
                                    ),
                                  ),
                                ),
                                onTap: () {
                                  print(index);
                                  if (day.status == 'in-progress') {
                                    Get.toNamed(kWorkoutScreenRoute,
                                        arguments: index);
                                  } else{
                                    controller.startDay();
                                  }
                                 
                                },
                              ),
                            ),
                          );
                        }).toList(),
                      ),
                      SizedBox(height: getHeight(30)),
                    ],
                  );
                },
              );
            }),
          ),
        ],
      ),
    );
  }
}
