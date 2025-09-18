import 'package:bo_sand/views/screens/tools/controller/tools_controller.dart';
import 'package:dropdown_button2/dropdown_button2.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:responsive_sizer/responsive_sizer.dart';
import '../../../utils/app_colors.dart';
import '../../../utils/app_styles.dart';
import 'package:bo_sand/views/custom_widgets/custom_header.dart';

import '../../custom_widgets/custom_button.dart';

class ProteinCalculatorScreen extends GetView<ToolsController> {
  const ProteinCalculatorScreen({super.key});

  @override
  Widget build(BuildContext context) {
    void heightPicker() {
      showDialog(
        context: context,
        builder: (BuildContext context) {
          RxInt selectedFt = 5.obs;
          RxInt selectedInch = 10.obs;
          RxInt selectedCm = 170.obs;

          return AlertDialog(
            backgroundColor: kSecondaryColor,
            contentPadding: EdgeInsets.symmetric(
              horizontal: getWidth(15),
              vertical: getHeight(20),
            ),
            title: Text(
              'Height',
              style: AppStyles.normalTextStyle()
                  .copyWith(fontSize: 16.sp, fontWeight: FontWeight.w600),
            ),
            content: Obx(() {
              return Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Stack(
                    alignment: Alignment.center,
                    children: [
                      Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          const Divider(color: kDividerColor, thickness: 1),
                          SizedBox(height: getHeight(40)),
                          const Divider(color: kDividerColor, thickness: 1),
                        ],
                      ),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Expanded(
                            child: Stack(
                              alignment: Alignment.center,
                              children: [
                                if (controller.selectedHeightUnit.value ==
                                    "ft.in")
                                  Row(
                                    children: [
                                      Expanded(
                                        child: SizedBox(
                                          height: getHeight(120),
                                          child:
                                              ListWheelScrollView.useDelegate(
                                            physics: const FixedExtentScrollPhysics(),
                                            controller:
                                                FixedExtentScrollController(
                                                    initialItem:
                                                        selectedFt.value),
                                            itemExtent: getHeight(40),
                                            onSelectedItemChanged: (value) {
                                              selectedFt.value = value;
                                            },
                                            childDelegate:
                                                ListWheelChildBuilderDelegate(
                                              builder: (context, index) {
                                                return Center(
                                                  child: Text(
                                                    "$index'",
                                                    style: AppStyles
                                                            .normalTextStyle()
                                                        .copyWith(
                                                            color: index ==
                                                                    selectedFt
                                                                        .value
                                                                ? kPrimaryColor
                                                                : kDividerColor,
                                                            fontSize: 16.sp,
                                                            fontWeight:
                                                                FontWeight
                                                                    .bold),
                                                  ),
                                                );
                                              },
                                              childCount: controller.ft.length,
                                            ),
                                          ),
                                        ),
                                      ),
                                      // Inch List
                                      Expanded(
                                        child: SizedBox(
                                          height: getHeight(
                                              120), // Constrain the height
                                          child:
                                              ListWheelScrollView.useDelegate(
                                            physics: const FixedExtentScrollPhysics(),
                                            controller:
                                                FixedExtentScrollController(
                                                    initialItem:
                                                        selectedInch.value),
                                            itemExtent: getHeight(40),
                                            onSelectedItemChanged: (value) {
                                              selectedInch.value = value;
                                            },
                                            childDelegate:
                                                ListWheelChildBuilderDelegate(
                                              builder: (context, index) {
                                                return Center(
                                                  child: Text(
                                                    '$index"',
                                                    style: AppStyles
                                                            .normalTextStyle()
                                                        .copyWith(
                                                            color: index ==
                                                                    selectedInch
                                                                        .value
                                                                ? kPrimaryColor
                                                                : kDividerColor,
                                                            fontSize: 16.sp,
                                                            fontWeight:
                                                                FontWeight
                                                                    .bold),
                                                  ),
                                                );
                                              },
                                              childCount:
                                                  controller.inch.length,
                                            ),
                                          ),
                                        ),
                                      ),
                                    ],
                                  )
                                else
                                  // CM List
                                  SizedBox(
                                    height:
                                        getHeight(120), // Constrain the height
                                    child: ListWheelScrollView.useDelegate(
                                      physics: const FixedExtentScrollPhysics(),
                                      controller: FixedExtentScrollController(
                                          initialItem: selectedCm.value),
                                      itemExtent: getHeight(40),
                                      onSelectedItemChanged: (value) {
                                        selectedCm.value = value;
                                      },
                                      childDelegate:
                                          ListWheelChildBuilderDelegate(
                                        builder: (context, index) {
                                          return Center(
                                            child: Text(
                                              "$index cm",
                                              style: AppStyles.normalTextStyle()
                                                  .copyWith(
                                                      color: index ==
                                                              selectedCm.value
                                                          ? kPrimaryColor
                                                          : Colors.grey,
                                                      fontSize: 16.sp,
                                                      fontWeight:
                                                          FontWeight.bold),
                                            ),
                                          );
                                        },
                                        childCount: controller.cm.length,
                                      ),
                                    ),
                                  ),
                              ],
                            ),
                          ),
                          SizedBox(width: getWidth(20)),
                          Column(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              SizedBox(
                                height: getHeight(50),
                              ),
                              GestureDetector(
                                onTap: () => controller
                                    .selectedHeightUnit.value = "ft.in",
                                child: Text(
                                  "ft.in",
                                  style: AppStyles.pricingTextStyle().copyWith(
                                      color:
                                          controller.selectedHeightUnit.value ==
                                                  "ft.in"
                                              ? kPrimaryColor
                                              : kDividerColor,
                                      fontSize: 16.sp,
                                      fontWeight: FontWeight.bold),
                                ),
                              ),
                              SizedBox(
                                height: getHeight(30),
                              ),
                              GestureDetector(
                                onTap: () =>
                                    controller.selectedHeightUnit.value = "cm",
                                child: Text(
                                  "cm",
                                  style: AppStyles.pricingTextStyle().copyWith(
                                      color:
                                          controller.selectedHeightUnit.value ==
                                                  "cm"
                                              ? kPrimaryColor
                                              : Colors.grey,
                                      fontSize: 16.sp,
                                      fontWeight: FontWeight.bold),
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ],
                  ),
                ],
              );
            }),
            actions: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  GestureDetector(
                    onTap: () async {
                      Get.back();
                    },
                    child: GradientButton(
                      image: "",
                      backgroundColor: Colors.transparent,
                      borderColor: kTextfieldBgColor,
                      width: getWidth(120),
                      showIcon: false,
                      useSpace: false,
                      height: Adaptive.sp(27),
                      margin: EdgeInsets.symmetric(horizontal: Adaptive.sp(12)),
                      useWithExpanded: false,
                      fontStyle: AppStyles.buttonTextStyle().copyWith(
                          color: kTextfieldBgColor,
                          fontSize: 16.sp,
                          fontWeight: FontWeight.normal),
                      text: "Cancel",
                      borderRadius: 12,
                    ),
                  ),
                  SizedBox(
                    width: getWidth(20),
                  ),
                  GestureDetector(
                    onTap: () async {
                      if (controller.selectedHeightUnit.value == "ft.in") {
                        controller.height.text =
                            "${selectedFt.value}' ${selectedInch.value}\"";
                      } else {
                        controller.height.text = "${selectedCm.value}";
                      }
                      Get.back();
                    },
                    child: GradientButton(
                      image: "",
                      backgroundColor: kPrimaryColor,
                      borderColor: kPrimaryColor,
                      width: getWidth(120),
                      showIcon: false,
                      useSpace: false,
                      height: Adaptive.sp(27),
                      margin: EdgeInsets.symmetric(horizontal: Adaptive.sp(12)),
                      useWithExpanded: false,
                      fontStyle: AppStyles.buttonTextStyle().copyWith(
                          fontWeight: FontWeight.normal, fontSize: 16.sp),
                      text: "Save",
                      borderRadius: 12,
                    ),
                  ),
                ],
              )
            ],
          );
        },
      );
    }
    return SafeArea(
      child: Scaffold(
        appBar: const CustomAppBar(title: 'Protein Calculator'),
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
                    'Calculate your estimated daily protein intake',
                    style: AppStyles.normalTextStyle()
                        .copyWith(fontSize: 16.sp, fontWeight: FontWeight.w500),
                  ),
                ),
              SizedBox(height: getHeight(148)),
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
                          'Days you workout',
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
    () => DropdownButtonHideUnderline(
      child: DropdownButton2<int>(
        value: controller.daysSelected.value == 0
            ? null
            : controller.daysSelected.value, // Null if no value selected
        onChanged: (value) {
          if (value != null) {
            controller.days.text = value.toString();
            controller.daysSelected.value = value;
          }
        },
        hint: Text(
          'Select day',
          style: AppStyles.normalTextStyle().copyWith(
            fontSize: 13.sp,
            color: kInactiveColor, // Hint color
          ),
        ),
        items: List.generate(
          5, // Generate only 5 items (2 to 6)
          (index) => DropdownMenuItem<int>(
            value: index + 2, // Start from 2
            child: Text(
              '${index + 2} day${index + 2 > 1 ? "s" : ""}',
              style: AppStyles.normalTextStyle().copyWith(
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
          padding: EdgeInsets.symmetric(horizontal: getWidth(12)),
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
                    SizedBox(
                      height: getHeight(10),
                    ),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          'Your Height',
                          style: AppStyles.normalTextStyle()
                              .copyWith(color: kWhiteColor, fontSize: 15.sp),
                        ),
                        GestureDetector(
                          onTap: () {
                            heightPicker();
                          },
                          child: Container(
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
                                    onTap: () {
                                      heightPicker();
                                    },
                                    controller: controller.height,
                                    keyboardType: TextInputType.number,
                                    readOnly: true,
                                    decoration: InputDecoration(
                                      hintText: 'Enter Height',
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
                                  child: Obx(
                                    () => Text(
                                      controller.selectedHeightUnit.value,
                                      style:
                                          AppStyles.normalTextStyle().copyWith(
                                        fontSize: 13.sp,
                                        color: kWhiteColor,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                  ),
                                ),
                              ],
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
                    if (controller.days.text != '' &&
                        controller.height.text != '') {
                      controller.calculateProteinIntake();
                    }
                    if (controller.days.text == '' ||
                        controller.height.text == '') {
                      Get.snackbar(
                          'Invalid Input', 'Please enter height and no of days working out',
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
                  'Estimated daily protein intake',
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
                          controller.ans.value,
                          style: AppStyles.normalTextStyle()
                              .copyWith(color: kPrimaryColor, fontSize: 17.sp),
                        )),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
