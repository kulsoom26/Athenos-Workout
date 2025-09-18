import 'package:bo_sand/views/screens/tools/controller/tools_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:responsive_sizer/responsive_sizer.dart';
import '../../../utils/app_colors.dart';
import '../../../utils/app_styles.dart';
import 'package:bo_sand/views/custom_widgets/custom_header.dart';

import '../../custom_widgets/custom_button.dart';
import 'package:dropdown_button2/dropdown_button2.dart';

class RMCalculatorScreen extends GetView<ToolsController> {
  const RMCalculatorScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        appBar: const CustomAppBar(title: '1RM Calculator'),
        backgroundColor: kScaffoldColor,
        body: Padding(
          padding: EdgeInsets.symmetric(horizontal: getWidth(25)),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(height: getHeight(53)),
              Center(
                child: Text(
                  textAlign: TextAlign.center,
                  'Select weight that you estimate will lead to failure around the 6th repetition. Then perform the exercise and count the reps until you reach failure.',
                  style: AppStyles.normalTextStyle()
                      .copyWith(fontSize: 16.sp, fontWeight: FontWeight.w500),
                ),
              ),
              SizedBox(
                height: getHeight(61),
              ),
              Container(
                width: getWidth(343),
                height: getHeight(122),
                padding: EdgeInsets.symmetric(
                    horizontal: getWidth(10), vertical: getHeight(10)),
                decoration: BoxDecoration(
                    color: kSecondaryColor,
                    borderRadius: BorderRadius.circular(10)),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          'Weight Lifted',
                          style: AppStyles.normalTextStyle()
                              .copyWith(color: kWhiteColor, fontSize: 15.sp),
                        ),
                        Container(
                          width: getWidth(160),
                          height: getHeight(44),
                          decoration: BoxDecoration(
                            color: kScaffoldColor,
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: Row(
                            children: [
                              Expanded(
                                child: TextField(
                                  controller: controller.weightrm,
                                  keyboardType: TextInputType.number,
                                  decoration: InputDecoration(
                                    hintText: 'Enter Weight',
                                    hintStyle:
                                        AppStyles.normalTextStyle().copyWith(
                                      fontSize: 13.sp,
                                      color: kWhiteColor,
                                    ),
                                    contentPadding: EdgeInsets.symmetric(
                                        horizontal: getWidth(12)),
                                    isCollapsed: true,
                                    border: InputBorder.none,
                                    enabledBorder: InputBorder.none,
                                    focusedBorder: InputBorder.none,
                                  ),
                                  style: AppStyles.normalTextStyle().copyWith(
                                    fontSize: 13.sp,
                                  ),
                                ),
                              ),
                              Padding(
                                padding: EdgeInsets.only(right: getWidth(12)),
                                child: Text(
                                  GetStorage().read('unit'),
                                  style: AppStyles.normalTextStyle().copyWith(
                                    fontSize: 13.sp,
                                    color: kWhiteColor,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                    SizedBox(
                      height: getHeight(10),
                    ),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          'Reps Performed',
                          style: AppStyles.normalTextStyle()
                              .copyWith(color: kWhiteColor, fontSize: 15.sp),
                        ),
                        Container(
                          width: getWidth(160),
                          height: getHeight(44),
                          decoration: BoxDecoration(
                            color: kScaffoldColor,
                            borderRadius: BorderRadius.circular(12),
                          ),
                          padding:
                              EdgeInsets.symmetric(horizontal: getWidth(12)),
                          child: Obx(
                            () => DropdownButtonHideUnderline(
                              child: DropdownButton2<int>(
                                value: controller.selectedReps.value >= 3
                                    ? controller.selectedReps
                                        .value // Ensure selected value is valid
                                    : null, // Set to null if no valid value is selected
                                onChanged: (value) {
                                  if (value != null) {
                                    controller.selectedReps.value = value;
                                  }
                                },
                                hint: Text(
                                  'Select reps', // Default hint text
                                  style: AppStyles.normalTextStyle().copyWith(
                                    fontSize: 13.sp,
                                    color: kWhiteColor.withOpacity(0.6),
                                  ),
                                ),
                                items: List.generate(
                                  18, // 18 items excluding "1 rep" and "2 reps"
                                  (index) => DropdownMenuItem<int>(
                                    value: index + 3, // Start from 3 reps
                                    child: Text(
                                      '${index + 3} reps',
                                      style:
                                          AppStyles.normalTextStyle().copyWith(
                                        fontSize: 13.sp,
                                        color: kWhiteColor,
                                      ),
                                    ),
                                  ),
                                ),
                                dropdownStyleData: DropdownStyleData(
                                  maxHeight: getHeight(300),
                                  width: getWidth(160),
                                  offset: const Offset(-13, -5),
                                  decoration: BoxDecoration(
                                    color: kScaffoldColor,
                                    borderRadius: BorderRadius.circular(12),
                                  ),
                                ),
                                menuItemStyleData: MenuItemStyleData(
                                  padding: EdgeInsets.symmetric(
                                      horizontal: getWidth(12)),
                                ),
                                iconStyleData: IconStyleData(
                                  icon: const Icon(
                                    Icons.arrow_drop_down,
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
                  ],
                ),
              ),
              SizedBox(
                height: getHeight(30),
              ),
              Center(
                child: GestureDetector(
                  onTap: () async {
                    if (controller.weightrm.text != '' &&
                        controller.selectedReps.value != 0) {
                      controller.calculate1RM();
                    }
                    if (controller.weightrm.text == '' ||
                        controller.selectedReps.value == 0) {
                      Get.snackbar(
                          'Invalid Input', 'Please enter weight and reps',
                          backgroundColor: kSecondaryColor,
                          colorText: kWhiteColor);
                    }
                  },
                  child: GradientButton(
                    image: "",
                    backgroundColor: kPrimaryColor,
                    borderColor: kPrimaryColor,
                    width: getWidth(250),
                    showIcon: false,
                    useSpace: false,
                    height: Adaptive.sp(29),
                    margin: EdgeInsets.symmetric(horizontal: Adaptive.sp(12)),
                    useWithExpanded: false,
                    fontStyle: AppStyles.buttonTextStyle(),
                    text: "Calculate",
                    borderRadius: 19,
                  ),
                ),
              ),
              SizedBox(
                height: getHeight(40),
              ),
              Center(
                child: Text(
                  textAlign: TextAlign.center,
                  'Estimated 1 rep max',
                  style: AppStyles.normalTextStyle()
                      .copyWith(fontSize: 16.sp, fontWeight: FontWeight.w500),
                ),
              ),
              SizedBox(
                height: getHeight(12),
              ),
              Center(
                child: Container(
                  width: getWidth(166),
                  height: getHeight(49),
                  decoration: BoxDecoration(
                      color: kSecondaryColor,
                      borderRadius: BorderRadius.circular(10)),
                  child: Center(
                    child: Obx(() => Text(
                          controller.ansKg.value,
                          style: AppStyles.normalTextStyle()
                              .copyWith(color: kPrimaryColor, fontSize: 17.sp),
                        )),
                  ),
                ),
              ),
              SizedBox(
                height: getHeight(12),
              ),
              // Center(
              //   child: Container(
              //     width: getWidth(166),
              //     height: getHeight(49),
              //     decoration: BoxDecoration(
              //         color: kSecondaryColor,
              //         borderRadius: BorderRadius.circular(10)),
              //     child: Center(
              //       child: Obx(() => Text(
              //             controller.ansLbs.value,
              //             style: AppStyles.normalTextStyle()
              //                 .copyWith(fontSize: 17.sp),
              //           )),
              //     ),
              //   ),
              // )
            ],
          ),
        ),
      ),
    );
  }
}
