import 'package:bo_sand/utils/app_images.dart';
import 'package:bo_sand/views/custom_widgets/custom_button.dart';
import 'package:bo_sand/views/custom_widgets/custom_snackbar.dart';
import 'package:bo_sand/views/screens/workout/controller/workout_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:responsive_sizer/responsive_sizer.dart';
import '../../../utils/app_colors.dart';
import '../../../utils/app_styles.dart';
import 'package:bo_sand/views/custom_widgets/custom_header.dart';

class ExerciseDetailsScreen extends GetView<WorkoutController> {
  const ExerciseDetailsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    controller.note.text = controller.exerciseInfo.value.note ?? '';
    print(controller.exerciseInfo.value.gvid);
    return SafeArea(
      child: Scaffold(
        appBar: CustomAppBar(title: controller.exerciseInfo.value.name),
        backgroundColor: kScaffoldColor,
        body: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(height: getHeight(10)),
              Image.asset(
                controller.exerciseInfo.value.gvideo != null
                    ? 'assets/exercise_images/${controller.exerciseInfo.value.gvideo}'
                    : kMale1,
                width: Get.width,
              ),

              // Image.asset(
              //   kMale1,
              //   width: Get.width,
              // ),
              SizedBox(height: getHeight(8)),
              Center(
                child: Text(
                  'Coaching Cues',
                  style: AppStyles.normalTextStyle()
                      .copyWith(fontSize: 18.sp, fontWeight: FontWeight.bold),
                ),
              ),
              SizedBox(
                height: getHeight(6),
              ),
              Padding(
                padding: EdgeInsets.symmetric(horizontal: getWidth(18)),
                child: Container(
                  width: double.infinity,
                  decoration: BoxDecoration(
                      // color: kWhiteColor.withOpacity(0.3),
                      color: kSecondaryColor,
                      borderRadius: BorderRadius.circular(16)),
                  child: Padding(
                    padding: EdgeInsets.symmetric(
                        horizontal: getWidth(30), vertical: getHeight(10)),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisAlignment: MainAxisAlignment.start,
                      children: [
                        Text(
                          'Description',
                          style: AppStyles.normalTextStyle().copyWith(
                              fontSize: 16.sp, fontWeight: FontWeight.w700),
                        ),
                        SizedBox(
                          height: getHeight(2),
                        ),
                        Text(
                          controller.exerciseInfo.value.description,
                          style: AppStyles.normalTextStyle()
                              .copyWith(fontSize: 14.sp),
                        ),
                        SizedBox(
                          height: getHeight(4),
                        ),
                        // Text(
                        //   'Sets',
                        //   style: AppStyles.normalTextStyle().copyWith(
                        //       fontSize: 16.sp, fontWeight: FontWeight.w700),
                        // ),
                        // SizedBox(
                        //   height: getHeight(2),
                        // ),
                        // Text(
                        //   '${exercise['Sets']}' ?? '',
                        //   style: AppStyles.normalTextStyle()
                        //       .copyWith(fontSize: 14.sp),
                        // ),
                        SizedBox(
                          height: getHeight(4),
                        ),
                        Text(
                          'Equipment',
                          style: AppStyles.normalTextStyle().copyWith(
                              fontSize: 16.sp, fontWeight: FontWeight.w700),
                        ),
                        SizedBox(
                          height: getHeight(2),
                        ),
                        Text(
                          controller.exerciseInfo.value.equipment,
                          style: AppStyles.normalTextStyle()
                              .copyWith(fontSize: 14.sp),
                        ),
                        SizedBox(
                          height: getHeight(4),
                        ),
                        Text(
                          'Setup',
                          style: AppStyles.normalTextStyle().copyWith(
                              fontSize: 16.sp, fontWeight: FontWeight.w700),
                        ),
                        SizedBox(
                          height: getHeight(2),
                        ),
                        Text(
                          controller.exerciseInfo.value.setup ?? '',
                          style: AppStyles.normalTextStyle()
                              .copyWith(fontSize: 14.sp),
                        ),
                        SizedBox(
                          height: getHeight(4),
                        ),
                        Text(
                          'Start Up Position',
                          style: AppStyles.normalTextStyle().copyWith(
                              fontSize: 16.sp, fontWeight: FontWeight.w700),
                        ),
                        SizedBox(
                          height: getHeight(2),
                        ),
                        Text(
                          controller.exerciseInfo.value.startingPosition ?? '',
                          style: AppStyles.normalTextStyle()
                              .copyWith(fontSize: 14.sp),
                        ),
                        SizedBox(
                          height: getHeight(4),
                        ),
                        Text(
                          'Execution',
                          style: AppStyles.normalTextStyle().copyWith(
                              fontSize: 16.sp, fontWeight: FontWeight.w700),
                        ),
                        SizedBox(
                          height: getHeight(2),
                        ),
                        Text(
                          controller.exerciseInfo.value.execution ?? '',
                          style: AppStyles.normalTextStyle()
                              .copyWith(fontSize: 14.sp),
                        ),
                        SizedBox(
                          height: getHeight(4),
                        ),
                        Text(
                          'Return',
                          style: AppStyles.normalTextStyle().copyWith(
                              fontSize: 16.sp, fontWeight: FontWeight.w700),
                        ),
                        SizedBox(
                          height: getHeight(2),
                        ),
                        Text(
                          controller.exerciseInfo.value.returnPhase ?? '',
                          style: AppStyles.normalTextStyle()
                              .copyWith(fontSize: 14.sp),
                        ),
                        SizedBox(
                          height: getHeight(4),
                        ),
                        Text(
                          'Tips',
                          style: AppStyles.normalTextStyle().copyWith(
                              fontSize: 16.sp, fontWeight: FontWeight.w700),
                        ),
                        SizedBox(
                          height: getHeight(2),
                        ),
                        Text(
                          controller.exerciseInfo.value.tips ?? '',
                          style: AppStyles.normalTextStyle()
                              .copyWith(fontSize: 14.sp),
                        ),
                        SizedBox(
                          height: getHeight(4),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
              SizedBox(
                height: getHeight(8),
              ),
              Center(
                child: Text(
                  'Muscles Worked',
                  style: AppStyles.normalTextStyle()
                      .copyWith(fontSize: 18.sp, fontWeight: FontWeight.bold),
                ),
              ),
              SizedBox(
                height: getHeight(6),
              ),
              Padding(
                padding: EdgeInsets.symmetric(horizontal: getWidth(18)),
                child: Container(
                  width: double.infinity,
                  decoration: BoxDecoration(
                      // color: kWhiteColor.withOpacity(0.3),
                      color: kSecondaryColor,
                      borderRadius: BorderRadius.circular(16)),
                  child: Padding(
                    padding: EdgeInsets.symmetric(
                        horizontal: getWidth(30), vertical: getHeight(10)),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisAlignment: MainAxisAlignment.start,
                      children: [
                        Text(
                          'Target Muscle Group',
                          style: AppStyles.normalTextStyle().copyWith(
                              fontSize: 16.sp, fontWeight: FontWeight.w700),
                        ),
                        SizedBox(
                          height: getHeight(2),
                        ),
                        for (var item in controller
                            .exerciseInfo.value.targetMuscleGroup) ...[
                          Text(
                            item,
                            style: AppStyles.normalTextStyle()
                                .copyWith(fontSize: 14.sp),
                          ),
                          SizedBox(
                            height: getHeight(2),
                          ),
                        ],
                        SizedBox(
                          height: getHeight(4),
                        ),
                        Text(
                          'Synergist Muscle Group',
                          style: AppStyles.normalTextStyle().copyWith(
                              fontSize: 16.sp, fontWeight: FontWeight.w700),
                        ),
                        SizedBox(
                          height: getHeight(2),
                        ),
                        for (int i = 0;
                            i <
                                controller.exerciseInfo.value
                                    .synergistMuscleGroup!.length;
                            i++) ...[
                          Text(
                            controller
                                .exerciseInfo.value.synergistMuscleGroup![i],
                            style: AppStyles.normalTextStyle()
                                .copyWith(fontSize: 14.sp),
                          ),
                          SizedBox(
                            height: getHeight(2),
                          ),
                        ],
                      ],
                    ),
                  ),
                ),
              ),
              SizedBox(
                height: getHeight(8),
              ),
              Center(
                child: Text(
                  'Exercise Notes',
                  style: AppStyles.normalTextStyle()
                      .copyWith(fontSize: 18.sp, fontWeight: FontWeight.w700),
                ),
              ),
              SizedBox(
                height: getHeight(6),
              ),
              Padding(
                padding: EdgeInsets.symmetric(horizontal: getWidth(20)),
                child: TextField(
                  controller: controller.note,
                  style: AppStyles.normalTextStyle().copyWith(fontSize: 14.sp),
                  decoration: InputDecoration(
                    fillColor: kSecondaryColor,
                    filled: true,
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide: BorderSide.none,
                    ),
                    hintText: 'Enter your notes here...',
                    hintStyle: AppStyles.normalTextStyle()
                        .copyWith(fontSize: 14.sp, color: Colors.grey),
                    suffixIcon: Container(
                      width: getWidth(20),
                      padding: const EdgeInsets.all(16),
                      child: Image.asset(
                        kEditIcon,
                        width: getWidth(12),
                        height: getWidth(12),
                      ),
                    ),
                  ),
                ),
              ),
              SizedBox(
                height: getHeight(16),
              ),
              Center(
                child: GestureDetector(
                  onTap: () async {
                    if (controller.note.text == '') {
                      showCustomSnackbar(
                          "Error", "Please enter the note for your exercise");
                    } else {
                      print(controller.exerciseInfo.value.id);
                      controller.handleAddExerciseNote(
                          controller.exerciseInfo.value.id,
                          controller.note.text.trim());
                    }
                  },
                  child: GradientButton(
                    image: "",
                    backgroundColor: kPrimaryColor,
                    borderColor: kPrimaryColor,
                    width: getWidth(120),
                    showIcon: false,
                    useSpace: false,
                    height: Adaptive.sp(24),
                    margin: EdgeInsets.symmetric(horizontal: Adaptive.sp(12)),
                    useWithExpanded: false,
                    fontStyle:
                        AppStyles.buttonTextStyle().copyWith(fontSize: 14.sp),
                    text: "Add Note",
                    borderRadius: 6,
                  ),
                ),
              ),
              SizedBox(height: getHeight(16)),
            ],
          ),
        ),
      ),
    );
  }
}
