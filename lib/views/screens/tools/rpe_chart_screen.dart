import 'package:bo_sand/views/screens/tools/controller/tools_controller.dart';
import 'package:dropdown_button2/dropdown_button2.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:responsive_sizer/responsive_sizer.dart';
import '../../../utils/app_colors.dart';
import '../../../utils/app_styles.dart';
import 'package:bo_sand/views/custom_widgets/custom_header.dart';

class RpeChartScreen extends GetView<ToolsController> {
  const RpeChartScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        appBar: const CustomAppBar(title: 'RPE Chart'),
        backgroundColor: kScaffoldColor,
        body: Padding(
          padding: EdgeInsets.symmetric(horizontal: getWidth(25)),
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(height: getHeight(53)),
                Center(
                  child: Text(
                    textAlign: TextAlign.center,
                    'Plan your weight based on your estimated 1RM and the number of reps you intend to perform.',
                    style: AppStyles.normalTextStyle()
                        .copyWith(fontSize: 16.sp, fontWeight: FontWeight.w500),
                  ),
                ),
                SizedBox(height: getHeight(53)),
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
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            'Estimated 1RM',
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
                                    controller: controller.estimatedRm,
                                    onChanged: (value) =>
                                        controller.updateRpeData(
                                            value, controller.repsRpe1.value),
                                    keyboardType: TextInputType.number,
                                    decoration: InputDecoration(
                                      hintText: 'Enter estimated rm',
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
                          // Container(
                          //   width: getWidth(160),
                          //   height: getHeight(44),
                          //   decoration: BoxDecoration(
                          //       color: kScaffoldColor,
                          //       borderRadius: BorderRadius.circular(12)),
                          //   child: TextField(
                          //     controller: controller.estimatedRm,
                          // onChanged: (value) =>
                          //     controller.updateRpeData(value, controller.repsRpe1.value),
                          //     keyboardType: TextInputType.number,
                          //     decoration: InputDecoration(
                          //       isDense: true,
                          //       hintText: 'Enter estimated rm',
                          //       hintStyle: AppStyles.normalTextStyle().copyWith(
                          //           fontSize: 13.sp, color: kWhiteColor),
                          //       contentPadding: EdgeInsets.symmetric(
                          //           horizontal: getWidth(12),
                          //           vertical: getHeight(13)),
                          //       border: InputBorder.none,
                          //     ),
                          //     style: AppStyles.normalTextStyle()
                          //         .copyWith(fontSize: 14.sp),
                          //   ),
                          // ),
                        ],
                      ),
                      SizedBox(height: getHeight(10)),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            'Reps to Perform',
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
                            padding: EdgeInsets.symmetric(horizontal: getWidth(12)),
                            child: Obx(
                              ()=> DropdownButtonHideUnderline(
                                  child: DropdownButton2<int>(
                                    value: controller.repsChartSelected.value,
                                        // int.tryParse(controller.repsRpe.text) ??
                                        //     1,
                                    onChanged: (value) {
                                      if (value != null) {
                                        controller.repsRpe.text =
                                            value.toString();
                                        controller.repsChartSelected.value = value;
                                        controller.updateRpeData(
                                            controller.estimatedRm1.value,
                                            value.toString());
                                      }
                                    },
                                    items: List.generate(
                                      20,
                                      (index) => DropdownMenuItem<int>(
                                        value: index + 1,
                                        child: Text(
                                          '${index + 1} rep${index + 1 > 1 ? "s" : ""}',
                                          style: AppStyles.normalTextStyle()
                                              .copyWith(
                                            fontSize: 13.sp,
                                            color: kWhiteColor,
                                          ),
                                        ),
                                      ),
                                    ),
                                    dropdownStyleData: DropdownStyleData(
                                      maxHeight:
                                        getHeight(300),
                                    width: getWidth(160), 
                                    offset: const Offset(-13,
                                        -2),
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
                SizedBox(height: getHeight(10)),
                SizedBox(height: getHeight(53)),
                Container(
                  width: getWidth(343),
                  height: getHeight(43),
                  color: kSecondaryColor,
                  padding: EdgeInsets.symmetric(horizontal: getWidth(16)),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        'RPE',
                        style: AppStyles.normalTextStyle()
                            .copyWith(fontSize: 14.sp),
                      ),
                      Text(
                        '% of Max',
                        style: AppStyles.normalTextStyle()
                            .copyWith(fontSize: 14.sp),
                      ),
                      Text(
                        'Load',
                        style: AppStyles.normalTextStyle()
                            .copyWith(fontSize: 14.sp),
                      ),
                    ],
                  ),
                ),
                Obx(() => Column(
                      children: [
                        ...[10.0, 9.5, 9.0, 8.5, 8.0, 7.5, 7.0, 6.5, 6.0]
                            .asMap()
                            .entries
                            .map((entry) {
                          final index = entry.key;
                          final rpe = entry.value;
                          final reps =
                              int.tryParse(controller.repsRpe1.value) ?? 0;
                          final estimatedRm =
                              double.tryParse(controller.estimatedRm1.value) ??
                                  0;
                          final percentage =
                              controller.rpeChart[reps]?[rpe] ?? 0;
                          final load = estimatedRm * (percentage / 100);

                          return Container(
                            width: getWidth(343),
                            height: getHeight(43),
                            color: index % 2 != 0
                                ? kSecondaryColor
                                : Colors.transparent,
                            padding:
                                EdgeInsets.symmetric(horizontal: getWidth(16)),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text(rpe.toString(),
                                    style: AppStyles.normalTextStyle()
                                        .copyWith(fontSize: 14.sp)),
                                Text('${percentage.toStringAsFixed(1)}%',
                                    style: AppStyles.normalTextStyle()
                                        .copyWith(fontSize: 14.sp)),
                                Text('${load.toStringAsFixed(1)} ${GetStorage().read('unit')}',
                                    style: AppStyles.normalTextStyle()
                                        .copyWith(fontSize: 14.sp)),
                              ],
                            ),
                          );
                        }),
                      ],
                    )),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
