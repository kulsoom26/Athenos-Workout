import 'package:bo_sand/utils/app_strings.dart';
import 'package:bo_sand/views/screens/custom_program/controller/custom_program_controller.dart';
import 'package:collection/collection.dart';
import 'package:bo_sand/views/screens/workout/controller/workout_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:responsive_sizer/responsive_sizer.dart';
import '../../../utils/app_colors.dart';
import '../../../utils/app_styles.dart';
import 'package:bo_sand/views/custom_widgets/custom_header.dart';

import '../../custom_widgets/custom_button.dart';

class SwapExerciseScreen extends GetView<WorkoutController> {
  const SwapExerciseScreen({super.key});

  @override
  Widget build(BuildContext context) {
    controller.setSwapExerciseArguments();
    print(controller.swapDayIndex);
    print(controller.swapExerciseIndex);
    print(controller.isCustom.value);
    return SafeArea(
      child: Scaffold(
        appBar: const CustomAppBar(title: 'Exercises'),
        backgroundColor: kScaffoldColor,
        body: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            SizedBox(height: getHeight(27)),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: getWidth(12)),
              child: TextField(
                style: AppStyles.normalTextStyle().copyWith(fontSize: 15.sp),
                controller: controller.searchController,
                onChanged: (value) {
                  controller.searchExercises(value);
                },
                decoration: InputDecoration(
                  filled: true,
                  fillColor: kSecondaryColor,
                  hintText: 'Search for exercises',
                  hintStyle: AppStyles.hintTextStyle().copyWith(
                      color: const Color(0xFF828B98), fontSize: 15.sp),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(13),
                    borderSide: BorderSide.none,
                  ),
                  contentPadding:
                      const EdgeInsets.symmetric(vertical: 15, horizontal: 20),
                  prefixIcon:
                      const Icon(Icons.search, color: Color(0xFF828B98)),
                ),
              ),
            ),
            SizedBox(height: getHeight(21)),
            Obx(() {
              return SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Row(
                  children: controller.targetMuscles.map((muscle) {
                    final isSelected = controller.selected2.value == muscle;
                    return Padding(
                      padding: EdgeInsets.symmetric(horizontal: getWidth(8)),
                      child: GestureDetector(
                        onTap: () => controller.filterByTargetMuscle(muscle),
                        child: Container(
                          height: getHeight(30),
                          padding:
                              EdgeInsets.symmetric(horizontal: getWidth(15)),
                          decoration: BoxDecoration(
                            color: isSelected ? kPrimaryColor : kSecondaryColor,
                            borderRadius: BorderRadius.circular(20),
                          ),
                          child: Center(
                            child: Text(
                              muscle,
                              style: AppStyles.normalTextStyle().copyWith(
                                color:
                                    isSelected ? kSecondaryColor : kWhiteColor,
                                fontSize: 14.sp,
                                fontWeight: isSelected
                                    ? FontWeight.bold
                                    : FontWeight.normal,
                              ),
                            ),
                          ),
                        ),
                      ),
                    );
                  }).toList(),
                ),
              );
            }),
            SizedBox(height: getHeight(21)),
            Expanded(
              child: Obx(() {
                final groupedByMuscle = groupBy(
                    controller.filteredList, (exercise) => exercise.category);

                return ListView(
                  children: groupedByMuscle.entries.map((entry) {
                    return Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Padding(
                          padding: EdgeInsets.symmetric(
                              horizontal: getWidth(12), vertical: 10),
                          child: Text(
                            entry.key, // Muscle group name
                            style: AppStyles.normalTextStyle()
                                .copyWith(fontSize: 18.sp),
                          ),
                        ),
                        Column(
                          children: entry.value.map((exercise) {
                            return Padding(
                              padding: EdgeInsets.symmetric(
                                  horizontal: getWidth(18),
                                  vertical: getHeight(9)),
                              child: Container(
                                decoration: BoxDecoration(
                                  color: kSecondaryColor,
                                  borderRadius: BorderRadius.circular(19),
                                ),
                                child: ListTile(
                                  contentPadding: EdgeInsets.symmetric(
                                      horizontal: getWidth(14)),
                                  title: Text(
                                    exercise.name,
                                    style: AppStyles.normalTextStyle()
                                        .copyWith(fontSize: 15.sp),
                                  ),
                                  trailing: const Icon(
                                    Icons.arrow_forward_ios,
                                    color: kWhiteColor,
                                    size: 20,
                                  ),
                                  onTap: () async {
                                    if (!controller.isCustom.value) {
                                      controller.swappingExerciseId.value =
                                          exercise.id;
                                      await controller.swapExercise(
                                          controller.swapDayIndex.value,
                                          controller.swapExerciseIndex.value,
                                          exercise.id);
                                    } else {
                                      final CustomProgramController cont =
                                          Get.find<CustomProgramController>();
                                      cont.days[controller.customDayIndex.value]
                                                  ['exercises']
                                              [controller.customExIndex.value]
                                          ['id'] = exercise.id;
                                      cont.days[controller.customDayIndex.value]
                                                  ['exercises']
                                              [controller.customExIndex.value]
                                          ['name'] = exercise.name;
                                      Get.back();
                                    }
                                  },
                                ),
                              ),
                            );
                          }).toList(),
                        ),
                      ],
                    );
                  }).toList(),
                );
              }),
            )
          ],
        ),
        bottomNavigationBar: Padding(
          padding: const EdgeInsets.all(16),
          child: GestureDetector(
            onTap: () async {
              Get.toNamed(kAddNewExerciseScreenRoute);
            },
            child: GradientButton(
              image: "",
              backgroundColor: kPrimaryColor,
              borderColor: kPrimaryColor,
              width: double.infinity,
              showIcon: false,
              useSpace: false,
              height: Adaptive.sp(29),
              margin: EdgeInsets.symmetric(horizontal: Adaptive.sp(12)),
              useWithExpanded: false,
              fontStyle: AppStyles.buttonTextStyle(),
              text: "+ Add Exercise ",
              borderRadius: 19,
            ),
          ),
        ),
      ),
    );
  }
}
