import 'package:bo_sand/views/custom_widgets/custom_snackbar.dart';
import 'package:bo_sand/views/screens/workout/controller/workout_controller.dart';
import 'package:dropdown_button2/dropdown_button2.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:responsive_sizer/responsive_sizer.dart';
import '../../../utils/app_colors.dart';
import '../../../utils/app_styles.dart';
import 'package:bo_sand/views/custom_widgets/custom_header.dart';

import '../../custom_widgets/custom_button.dart';
import '../../custom_widgets/custom_textfield.dart';

class AddNewExerciseScreen extends GetView<WorkoutController> {
  const AddNewExerciseScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        appBar: const CustomAppBar(title: 'Add Exercise'),
        backgroundColor: kScaffoldColor,
        body: Padding(
          padding: EdgeInsets.symmetric(horizontal: getWidth(25)),
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                SizedBox(
                  height: getHeight(50),
                ),
                Container(
                  width: getWidth(343),
                  height: getHeight(122),
                  padding: const EdgeInsets.all(10),
                  decoration: BoxDecoration(
                    color: kSecondaryColor,
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Column(
                    children: [
                      Text(
                        'Exercise Name',
                        style: AppStyles.normalTextStyle()
                            .copyWith(fontSize: 15.sp),
                      ),
                      SizedBox(
                        height: getHeight(20),
                      ),
                      CustomTextFormField(
                          bgColor: kScaffoldColor,
                          hint: "Enter Exercise Name",
                          validator: (text) {
                            return null;
                          },
                          isPassword: false,
                          textEditingController: controller.exerciseName,
                          textInputType: TextInputType.emailAddress),
                    ],
                  ),
                ),
                SizedBox(
                  height: getHeight(20),
                ),
                Container(
                  width: getWidth(343),
                  height: getHeight(122),
                  padding: const EdgeInsets.all(10),
                  decoration: BoxDecoration(
                    color: kSecondaryColor,
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Column(
                    children: [
                      Text(
                        'Target Muscle Group',
                        style: AppStyles.normalTextStyle()
                            .copyWith(fontSize: 15.sp),
                      ),
                      SizedBox(
                        height: getHeight(20),
                      ),
                      Container(
                        width: getWidth(320),
                        height: getHeight(54),
                        decoration: BoxDecoration(
                            color: kScaffoldColor,
                            borderRadius: BorderRadius.circular(12),
                            border:
                                Border.all(color: kTextfieldBgColor, width: 1)),
                        padding: EdgeInsets.symmetric(horizontal: getWidth(12)),
                        child: Obx(
                          () => DropdownButtonHideUnderline(
                            child: DropdownButton2<String>(
                              value: controller.targetMuscle.value.isNotEmpty
                                  ? controller.targetMuscle.value
                                  : null,
                              hint: Text(
                                'Select Target Muscle Group',
                                style: AppStyles.normalTextStyle().copyWith(
                                  fontSize: 13.sp,
                                  color: kWhiteColor,
                                ),
                              ),
                              items: [
                                'Chest',
                                'Shoulder',
                                'Lats',
                                'Core',
                                'Back',
                                'Triceps',
                                'Quads',
                                'Biceps',
                                'Glutes',
                                'Calves',
                                'Forearms',
                                'Hamstrings',
                                'Traps',
                                'Plyometric',
                                'Cardio'
                              ].map((String gender) {
                                return DropdownMenuItem<String>(
                                  value: gender,
                                  child: Text(
                                    gender,
                                    style: AppStyles.normalTextStyle().copyWith(
                                      fontSize: 13.sp,
                                      color: kWhiteColor,
                                    ),
                                  ),
                                );
                              }).toList(),
                              onChanged: (String? newValue) {
                                if (newValue != null) {
                                  controller.targetMuscle.value = newValue;
                                }
                              },
                              dropdownStyleData: DropdownStyleData(
                                maxHeight: getHeight(300),
                                width: getWidth(320),
                                offset: const Offset(-13, 8),
                                decoration: BoxDecoration(
                                  color: kSecondaryColor,
                                  borderRadius: BorderRadius.circular(12),
                                ),
                              ),
                              menuItemStyleData: MenuItemStyleData(
                                padding: EdgeInsets.symmetric(
                                    horizontal: getWidth(12)),
                              ),
                              iconStyleData: IconStyleData(
                                icon: const Icon(
                                  Icons.keyboard_arrow_down,
                                  color: kWhiteColor,
                                ),
                                iconSize: 20.sp,
                              ),
                              isExpanded: true,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                SizedBox(
                  height: getHeight(20),
                ),
                Container(
                  width: getWidth(343),
                  height: getHeight(122),
                  padding: const EdgeInsets.all(10),
                  decoration: BoxDecoration(
                    color: kSecondaryColor,
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Column(
                    children: [
                      Text(
                        'System',
                        style: AppStyles.normalTextStyle()
                            .copyWith(fontSize: 15.sp),
                      ),
                      SizedBox(
                        height: getHeight(20),
                      ),
                      Container(
                        width: getWidth(320),
                        height: getHeight(54),
                        decoration: BoxDecoration(
                            color: kScaffoldColor,
                            borderRadius: BorderRadius.circular(12),
                            border:
                                Border.all(color: kTextfieldBgColor, width: 1)),
                        padding: EdgeInsets.symmetric(horizontal: getWidth(12)),
                        child: Obx(
                          () => DropdownButtonHideUnderline(
                            child: DropdownButton2<String>(
                              value: controller.category.value.isNotEmpty
                                  ? controller.category.value
                                  : null,
                              hint: Text(
                                'Select your system',
                                style: AppStyles.normalTextStyle().copyWith(
                                  fontSize: 13.sp,
                                  color: kWhiteColor,
                                ),
                              ),
                              items: [
                                'Weight & Reps',
                                'Weight & Time',
                                'Distance & Time',
                                
                              ].map((String gender) {
                                return DropdownMenuItem<String>(
                                  value: gender,
                                  child: Text(
                                    gender,
                                    style: AppStyles.normalTextStyle().copyWith(
                                      fontSize: 13.sp,
                                      color: kWhiteColor,
                                    ),
                                  ),
                                );
                              }).toList(),
                              onChanged: (String? newValue) {
                                if (newValue != null) {
                                  controller.category.value = newValue;
                                }
                              },
                              dropdownStyleData: DropdownStyleData(
                                maxHeight: getHeight(300),
                                width: getWidth(320),
                                offset: const Offset(-13, 8),
                                decoration: BoxDecoration(
                                  color: kSecondaryColor,
                                  borderRadius: BorderRadius.circular(12),
                                ),
                              ),
                              menuItemStyleData: MenuItemStyleData(
                                padding: EdgeInsets.symmetric(
                                    horizontal: getWidth(12)),
                              ),
                              iconStyleData: IconStyleData(
                                icon: const Icon(
                                  Icons.keyboard_arrow_down,
                                  color: kWhiteColor,
                                ),
                                iconSize: 20.sp,
                              ),
                              isExpanded: true,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                SizedBox(
                  height: getHeight(20),
                ),
                // Container(
                //   width: getWidth(343),
                //   height: getHeight(122),
                //   padding: const EdgeInsets.all(10),
                //   decoration: BoxDecoration(
                //     color: kSecondaryColor,
                //     borderRadius: BorderRadius.circular(10),
                //   ),
                //   child: Column(
                //     children: [
                //       Text(
                //         'Equipment',
                //         style: AppStyles.normalTextStyle()
                //             .copyWith(fontSize: 15.sp),
                //       ),
                //       SizedBox(
                //         height: getHeight(20),
                //       ),
                //       Container(
                //         width: getWidth(320),
                //         height: getHeight(54),
                //         decoration: BoxDecoration(
                //             color: kScaffoldColor,
                //             borderRadius: BorderRadius.circular(12),
                //             border:
                //                 Border.all(color: kTextfieldBgColor, width: 1)),
                //         padding: EdgeInsets.symmetric(horizontal: getWidth(12)),
                //         child: Obx(
                //           () => DropdownButtonHideUnderline(
                //             child: DropdownButton2<String>(
                //               value: controller.equipment.value.isNotEmpty
                //                   ? controller.equipment.value
                //                   : null,
                //               hint: Text(
                //                 'Select Your Equipment',
                //                 style: AppStyles.normalTextStyle().copyWith(
                //                   fontSize: 13.sp,
                //                   color: kWhiteColor,
                //                 ),
                //               ),
                //               items: [
                //                 'Free Weights',
                //                 'Body Weight',
                //                 'Machine',
                //                 'Cable',
                //                 'None'
                //               ].map((String gender) {
                //                 return DropdownMenuItem<String>(
                //                   value: gender,
                //                   child: Text(
                //                     gender,
                //                     style: AppStyles.normalTextStyle().copyWith(
                //                       fontSize: 13.sp,
                //                       color: kWhiteColor,
                //                     ),
                //                   ),
                //                 );
                //               }).toList(),
                //               onChanged: (String? newValue) {
                //                 if (newValue != null) {
                //                   controller.equipment.value = newValue;
                //                 }
                //               },
                //               dropdownStyleData: DropdownStyleData(
                //                 maxHeight: getHeight(300),
                //                 width: getWidth(320),
                //                 offset: const Offset(-13, 8),
                //                 decoration: BoxDecoration(
                //                   color: kSecondaryColor,
                //                   borderRadius: BorderRadius.circular(12),
                //                 ),
                //               ),
                //               menuItemStyleData: MenuItemStyleData(
                //                 padding: EdgeInsets.symmetric(
                //                     horizontal: getWidth(12)),
                //               ),
                //               iconStyleData: IconStyleData(
                //                 icon: const Icon(
                //                   Icons.keyboard_arrow_down,
                //                   color: kWhiteColor,
                //                 ),
                //                 iconSize: 20.sp,
                //               ),
                //               isExpanded: true,
                //             ),
                //           ),
                //         ),
                //       ),
                //     ],
                //   ),
                // )
              
              ],
            ),
          ),
        ),
        bottomNavigationBar: Padding(
          padding: const EdgeInsets.all(16),
          child: GestureDetector(
            onTap: () async {
              if (controller.category.value == '' ||
                  controller.targetMuscle.value == '' ||
                  // controller.equipment.value == '' ||
                  controller.exerciseName.text == '') {
                showCustomSnackbar("Error", "All fields are required!");
              } else {
                controller.handleAddExercise(
                    controller.exerciseName.text.trim(),
                    // controller.equipment.value,
                    controller.category.value,
                    controller.targetMuscle.value
                    );
              }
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
