import 'package:bo_sand/utils/app_images.dart';
import 'package:bo_sand/utils/app_strings.dart';
import 'package:bo_sand/views/custom_widgets/custom_textfield.dart';
import 'package:bo_sand/views/screens/custom_program/controller/custom_program_controller.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import '../../../utils/app_colors.dart';
import '../../../utils/app_styles.dart';

class CustomProgramScreen extends GetView<CustomProgramController> {
  const CustomProgramScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: kScaffoldColor,
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: getWidth(20)),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              SizedBox(
                height: getHeight(71),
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
                      'Program Name',
                      style:
                          AppStyles.normalTextStyle().copyWith(fontSize: 15.sp),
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
                        textEditingController: controller.nameController,
                        textInputType: TextInputType.emailAddress),
                  ],
                ),
              ),
              SizedBox(
                height: getHeight(20),
              ),
              Obx(
                () => Column(
                  children: [
                    for (int dayIndex = 0;
                        dayIndex < controller.days.length;
                        dayIndex++) ...[
                      Align(
                        alignment: Alignment.topLeft,
                        child: Text(
                          controller.days[dayIndex]['day'],
                          style: AppStyles.normalTextStyle().copyWith(
                              fontSize: 18.sp, fontWeight: FontWeight.w500),
                        ),
                      ),
                      SizedBox(height: getHeight(15)),
                      for (int exIndex = 0;
                          exIndex <
                              controller.days[dayIndex]['exercises'].length;
                          exIndex++) ...[
                        buildExerciseContainer(controller, dayIndex, exIndex),
                        SizedBox(
                          height: getHeight(10),
                        ),
                      ],
                      SizedBox(
                        height: getHeight(10),
                      ),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          buildButton('Add Exercise', Icons.add,
                              () => controller.addExercise(dayIndex)),
                          SizedBox(width: getWidth(10)),
                          if (dayIndex == controller.days.length - 1)
                            buildButton('Add Day', Icons.calendar_month,
                                controller.addNewDay),
                        ],
                      ),
                    ]
                  ],
                ),
              ),
              SizedBox(
                height: getHeight(23),
              ),
              Center(
                child: GestureDetector(
                  onTap: () {
                    controller.createProgram();
                  },
                  child: Container(
                    width: getWidth(156),
                    height: getHeight(56),
                    decoration: BoxDecoration(
                        color: kPrimaryColor,
                        borderRadius: BorderRadius.circular(19)),
                    child: Center(
                      child: Text(
                        'Save',
                        style: AppStyles.buttonTextStyle(),
                      ),
                    ),
                  ),
                ),
              )
            ],
          ),
        ),
      ),
    );
  }

  Widget buildExerciseContainer(
      CustomProgramController controller, int dayIndex, int exIndex) {
    var exercise = controller.days[dayIndex]['exercises'][exIndex];

    return Container(
      width: getWidth(343),
      decoration: BoxDecoration(
        color: kSecondaryColor,
        borderRadius: BorderRadius.circular(8),
      ),
      child: Padding(
        padding: EdgeInsets.symmetric(
            horizontal: getWidth(12), vertical: getHeight(13)),
        child: Column(
          children: [
            Obx(
              () => GestureDetector(
                onTap: () {
                  Get.toNamed(kSwapExerciseScreenRoute, arguments: {
                    "isCustom": true,
                    "customDayIndex": dayIndex,
                    "customExIndex": exIndex,
                  });
                },
                child: Container(
                  padding: EdgeInsets.symmetric(
                    horizontal: getWidth(12),
                    vertical: getHeight(13),
                  ),
                  decoration: BoxDecoration(
                    color: kSecondaryColor,
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        controller.days[dayIndex]['exercises'][exIndex]['name']
                                .toString()
                                .isNotEmpty
                            ? controller.days[dayIndex]['exercises'][exIndex]
                                    ['name']
                                .toString()
                            : 'Select Exercise',
                        style: AppStyles.normalTextStyle().copyWith(
                          fontSize: 13.sp,
                          color: kWhiteColor,
                        ),
                      ),
                      const Icon(
                        Icons.keyboard_arrow_right,
                        color: kWhiteColor,
                      ),
                    ],
                  ),
                ),
              ),
            ),

            // Obx(
            //   () => DropdownButtonHideUnderline(
            //     child: DropdownButton2<String>(
            //       value: controller.exercisesList
            //               .any((e) => e.id == exercise['id'])
            //           ? exercise['id']
            //           : null,
            //       hint: Text(
            //         'Select Exercise',
            //         style: AppStyles.normalTextStyle().copyWith(
            //           fontSize: 13.sp,
            //           color: kWhiteColor,
            //         ),
            //       ),
            //       items: controller.exercisesList.map((exerciseModel) {
            //         return DropdownMenuItem<String>(
            //           value: exerciseModel.id,
            //           child: Text(
            //             exerciseModel.name,
            //             style: AppStyles.normalTextStyle().copyWith(
            //               fontSize: 13.sp,
            //               color: kWhiteColor,
            //             ),
            //           ),
            //         );
            //       }).toList(),
            //       onChanged: (String? newValue) {
            //         if (newValue != null) {
            //           var selected = controller.exercisesList
            //               .firstWhere((e) => e.id == newValue);
            //           exercise['id'] = selected.id;
            //           exercise['name'] = selected.name;
            //         }
            //       },
            //       dropdownStyleData: DropdownStyleData(
            //         maxHeight: getHeight(300),
            //         width: getWidth(340),
            //         offset: const Offset(-13, 8),
            //         decoration: BoxDecoration(
            //           color: kSecondaryColor,
            //           borderRadius: BorderRadius.circular(12),
            //         ),
            //       ),
            //       menuItemStyleData: MenuItemStyleData(
            //         padding: EdgeInsets.symmetric(horizontal: getWidth(12)),
            //       ),
            //       iconStyleData: IconStyleData(
            //         icon: const Icon(
            //           Icons.keyboard_arrow_down,
            //           color: kWhiteColor,
            //         ),
            //         iconSize: 20.sp,
            //       ),
            //       isExpanded: true,
            //     ),
            //   ),
            // ),
            SizedBox(height: getHeight(20)),
            buildSetsRepsRow(controller, exercise['sets'], exercise['reps']),
            SizedBox(height: getHeight(20)),
            Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                GestureDetector(
                  onTap: () =>
                      controller.days[dayIndex]['exercises'].removeAt(exIndex),
                  child: Image.asset(
                    kDeleteIcon,
                    width: getWidth(17),
                  ),
                ),
              ],
            )
          ],
        ),
      ),
    );
  }

  Widget buildSetsRepsRow(
      CustomProgramController controller, RxInt sets, RxInt reps) {
    return Container(
      width: getWidth(319),
      height: getHeight(68),
      padding: EdgeInsets.symmetric(horizontal: getWidth(10)),
      decoration: BoxDecoration(
        color: kButtonTextColor,
        borderRadius: BorderRadius.circular(8),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          buildCounterColumn('Sets', sets, controller),
          SizedBox(width: getWidth(20)),
          Image.asset(kLineIcon, height: getHeight(50)),
          SizedBox(width: getWidth(20)),
          buildCounterColumn('Reps', reps, controller),
        ],
      ),
    );
  }

  Widget buildCounterColumn(
      String label, RxInt count, CustomProgramController controller) {
    return Expanded(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Text(label,
              style: AppStyles.normalTextStyle().copyWith(fontSize: 14)),
          const SizedBox(height: 5),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              GestureDetector(
                  onTap: () => controller.decrement(count),
                  child: const Icon(Icons.remove, color: kWhiteColor)),
              Text('${count.value}',
                  style: AppStyles.normalTextStyle().copyWith(fontSize: 16)),
              GestureDetector(
                  onTap: () => controller.increment(count),
                  child: const Icon(Icons.add, color: kWhiteColor)),
            ],
          ),
        ],
      ),
    );
  }

  Widget buildButton(String text, IconData icon, VoidCallback onTap) =>
      GestureDetector(
        onTap: onTap,
        child: Container(
          width: getWidth(121),
          height: getHeight(30),
          decoration: BoxDecoration(
              color: kSecondaryColor, borderRadius: BorderRadius.circular(22)),
          child: Center(
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(icon, color: kPrimaryColor, size: 15),
                const SizedBox(width: 2),
                Text(text, style: AppStyles.normalTextStyle())
              ],
            ),
          ),
        ),
      );
}
