import 'package:bo_sand/utils/app_images.dart';
import 'package:bo_sand/views/custom_widgets/custom_snackbar.dart';
import 'package:bo_sand/views/screens/profile/controller/profile_controller.dart';
import 'package:dropdown_button2/dropdown_button2.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:responsive_sizer/responsive_sizer.dart';
import '../../../utils/app_colors.dart';
import '../../../utils/app_styles.dart';

import '../../custom_widgets/custom_button.dart';
import '../../custom_widgets/custom_header.dart';

class ProfileScreen extends GetView<ProfileController> {
  const ProfileScreen({super.key});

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
                                            physics:
                                                const FixedExtentScrollPhysics(),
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
                                            physics:
                                                const FixedExtentScrollPhysics(),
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
                            controller.heightInCm.value = (selectedFt.value * 30.48 + selectedInch.value * 2.54);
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

    return Scaffold(
      appBar: const CustomAppBar(title: 'My Profile'),
      backgroundColor: kScaffoldColor,
      body: Obx(
        () => controller.isLoading.value
            ? const Center(
                child: CircularProgressIndicator(),
              )
            : SingleChildScrollView(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    SizedBox(height: getHeight(60)),
                    Center(
                      child: Image.asset(
                        kLogo,
                        width: getWidth(102),
                        height: getHeight(148),
                      ),
                    ),
                    Center(
                      child: Text(
                        'ATHENOS',
                        style: AppStyles.splashScreenTextStyle()
                            .copyWith(letterSpacing: -1, fontSize: 24.sp),
                      ),
                    ),
                    Center(
                      child: Text(
                        'WORKOUT',
                        style: AppStyles.splashScreenTextStyle()
                            .copyWith(letterSpacing: 10, fontSize: 19.sp),
                      ),
                    ),
                    SizedBox(
                      height: getHeight(50),
                    ),
                    Center(
                      child: Container(
                        width: getWidth(334),
                        padding: EdgeInsets.symmetric(
                            horizontal: getWidth(10), vertical: getHeight(10)),
                        height: getHeight(338),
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
                                  'Name',
                                  style: AppStyles.normalTextStyle().copyWith(
                                      color: kWhiteColor, fontSize: 15.sp),
                                ),
                                Container(
                                  width: getWidth(160),
                                  height: getHeight(44),
                                  decoration: BoxDecoration(
                                      color: kScaffoldColor,
                                      borderRadius: BorderRadius.circular(12)),
                                  child: TextField(
                                    controller: controller.name,
                                    keyboardType: TextInputType.text,
                                    decoration: InputDecoration(
                                      isDense: true,
                                      hintText: 'Enter Name',
                                      hintStyle: AppStyles.normalTextStyle()
                                          .copyWith(
                                              fontSize: 13.sp,
                                              color: kWhiteColor),
                                      contentPadding: EdgeInsets.symmetric(
                                          horizontal: getWidth(12),
                                          vertical: getHeight(13)),
                                      isCollapsed: true,
                                      border: InputBorder.none,
                                      enabledBorder: InputBorder.none,
                                      focusedBorder: InputBorder.none,
                                    ),
                                    style: AppStyles.normalTextStyle()
                                        .copyWith(fontSize: 13.sp),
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
                                  'Age',
                                  style: AppStyles.normalTextStyle().copyWith(
                                      color: kWhiteColor, fontSize: 15.sp),
                                ),
                                GestureDetector(
                                  onTap: () async {
                                    final DateTime? selectedDate =
                                        await showDialog<DateTime>(
                                      context: context,
                                      builder: (BuildContext context) {
                                        DateTime tempDate = DateTime.now();
                                        return AlertDialog(
                                          backgroundColor: kSecondaryColor,
                                          shape: RoundedRectangleBorder(
                                            borderRadius:
                                                BorderRadius.circular(12),
                                          ),
                                          contentPadding:
                                              EdgeInsets.all(getHeight(10)),
                                          content: SizedBox(
                                            height: getHeight(300),
                                            child: Column(
                                              children: [
                                                Expanded(
                                                  child: StatefulBuilder(
                                                    builder:
                                                        (context, setState) {
                                                      return CupertinoTheme(
                                                        data:
                                                            CupertinoThemeData(
                                                          textTheme:
                                                              CupertinoTextThemeData(
                                                            dateTimePickerTextStyle:
                                                                TextStyle(
                                                              color:
                                                                  kPrimaryColor, // Default unselected color
                                                              fontSize: 16.sp,
                                                            ),
                                                          ),
                                                        ),
                                                        child:
                                                            CupertinoDatePicker(
                                                          mode:
                                                              CupertinoDatePickerMode
                                                                  .date,
                                                          initialDateTime:
                                                              tempDate,
                                                          maximumDate:
                                                              DateTime.now(),
                                                          minimumDate:
                                                              DateTime(1900),
                                                          onDateTimeChanged:
                                                              (DateTime date) {
                                                            setState(() {
                                                              tempDate = date;
                                                            });
                                                          },
                                                        ),
                                                      );
                                                    },
                                                  ),
                                                ),
                                                SizedBox(height: getHeight(10)),
                                                Row(
                                                  mainAxisAlignment:
                                                      MainAxisAlignment
                                                          .spaceBetween,
                                                  children: [
                                                    GestureDetector(
                                                      onTap: () async {
                                                        Navigator.of(context)
                                                            .pop(); // Close dialog without saving
                                                      },
                                                      child: GradientButton(
                                                        image: "",
                                                        backgroundColor:
                                                            Colors.transparent,
                                                        borderColor:
                                                            kTextfieldBgColor,
                                                        width: getWidth(120),
                                                        showIcon: false,
                                                        useSpace: false,
                                                        height: Adaptive.sp(27),
                                                        margin: EdgeInsets
                                                            .symmetric(
                                                                horizontal:
                                                                    Adaptive.sp(
                                                                        12)),
                                                        useWithExpanded: false,
                                                        fontStyle: AppStyles
                                                                .buttonTextStyle()
                                                            .copyWith(
                                                          color:
                                                              kTextfieldBgColor,
                                                          fontSize: 16.sp,
                                                          fontWeight:
                                                              FontWeight.normal,
                                                        ),
                                                        text: "Cancel",
                                                        borderRadius: 12,
                                                      ),
                                                    ),
                                                    SizedBox(
                                                        width: getWidth(20)),
                                                    GestureDetector(
                                                      onTap: () async {
                                                        Navigator.of(context).pop(
                                                            tempDate); // Return selected date
                                                      },
                                                      child: GradientButton(
                                                        image: "",
                                                        backgroundColor:
                                                            kPrimaryColor,
                                                        borderColor:
                                                            kPrimaryColor,
                                                        width: getWidth(120),
                                                        showIcon: false,
                                                        useSpace: false,
                                                        height: Adaptive.sp(27),
                                                        margin: EdgeInsets
                                                            .symmetric(
                                                                horizontal:
                                                                    Adaptive.sp(
                                                                        12)),
                                                        useWithExpanded: false,
                                                        fontStyle: AppStyles
                                                                .buttonTextStyle()
                                                            .copyWith(
                                                          fontWeight:
                                                              FontWeight.normal,
                                                          fontSize: 16.sp,
                                                        ),
                                                        text: "Save",
                                                        borderRadius: 12,
                                                      ),
                                                    ),
                                                  ],
                                                ),
                                              ],
                                            ),
                                          ),
                                        );
                                      },
                                    );

                                    if (selectedDate != null) {
                                      controller.selectedDateText.value =
                                          "${selectedDate.day}-${selectedDate.month}-${selectedDate.year}";
                                    }
                                  },
                                  child: Container(
                                    width: getWidth(160),
                                    height: getHeight(44),
                                    decoration: BoxDecoration(
                                      color: kScaffoldColor,
                                      borderRadius: BorderRadius.circular(12),
                                    ),
                                    alignment: Alignment.centerLeft,
                                    padding: EdgeInsets.symmetric(
                                        horizontal: getWidth(12)),
                                    child: Obx(
                                      () => Text(
                                        controller.selectedDateText.value,
                                        style: AppStyles.normalTextStyle()
                                            .copyWith(
                                          fontSize: 13.sp,
                                          color: controller
                                                      .selectedDateText.value ==
                                                  'Enter Age'
                                              ? kWhiteColor.withOpacity(0.6)
                                              : kWhiteColor,
                                        ),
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
                                  'Gender',
                                  style: AppStyles.normalTextStyle().copyWith(
                                      color: kWhiteColor, fontSize: 15.sp),
                                ),
                                Container(
                                  width: getWidth(160),
                                  height: getHeight(44),
                                  decoration: BoxDecoration(
                                    color: kScaffoldColor,
                                    borderRadius: BorderRadius.circular(12),
                                  ),
                                  padding: EdgeInsets.symmetric(
                                      horizontal: getWidth(12)),
                                  child: Obx(
                                    () => DropdownButtonHideUnderline(
                                      child: DropdownButton2<String>(
                                        value:
                                            controller.gender.value.isNotEmpty
                                                ? controller.gender.value
                                                : null,
                                        hint: Text(
                                          'Select Gender',
                                          style: AppStyles.normalTextStyle()
                                              .copyWith(
                                            fontSize: 13.sp,
                                            color: kWhiteColor,
                                          ),
                                        ),
                                        items: ['Male', 'Female']
                                            .map((String gender) {
                                          return DropdownMenuItem<String>(
                                            value: gender,
                                            child: Text(
                                              gender,
                                              style: AppStyles.normalTextStyle()
                                                  .copyWith(
                                                fontSize: 13.sp,
                                                color: kWhiteColor,
                                              ),
                                            ),
                                          );
                                        }).toList(),
                                        onChanged: (String? newValue) {
                                          if (newValue != null) {
                                            controller.gender.value = newValue;
                                          }
                                        },
                                        dropdownStyleData: DropdownStyleData(
                                          maxHeight: getHeight(120),
                                          width: getWidth(160),
                                          offset: const Offset(-13, -5),
                                          decoration: BoxDecoration(
                                            color: kSecondaryColor,
                                            borderRadius:
                                                BorderRadius.circular(12),
                                          ),
                                        ),
                                        menuItemStyleData: MenuItemStyleData(
                                          padding: EdgeInsets.symmetric(
                                              horizontal: getWidth(12)),
                                        ),
                                        iconStyleData: IconStyleData(
                                          icon: const Icon(
                                            Icons.arrow_drop_down,
                                            color: kPrimaryColor,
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
                                  'Units',
                                  style: AppStyles.normalTextStyle().copyWith(
                                      color: kWhiteColor, fontSize: 15.sp),
                                ),
                                Container(
                                  width: getWidth(160),
                                  height: getHeight(44),
                                  decoration: BoxDecoration(
                                    color: kScaffoldColor,
                                    borderRadius: BorderRadius.circular(12),
                                  ),
                                  padding: EdgeInsets.symmetric(
                                      horizontal: getWidth(12)),
                                  child: Obx(
                                    () => DropdownButtonHideUnderline(
                                      child: DropdownButton2<String>(
                                        value: controller.units.value.isNotEmpty
                                            ? controller.units.value
                                            : null,
                                        hint: Text(
                                          'Select Units',
                                          style: AppStyles.normalTextStyle()
                                              .copyWith(
                                            fontSize: 13.sp,
                                            color: kWhiteColor,
                                          ),
                                        ),
                                        items: ['kg', 'lbs'].map((String unit) {
                                          return DropdownMenuItem<String>(
                                            value: unit,
                                            child: Text(
                                              unit,
                                              style: AppStyles.normalTextStyle()
                                                  .copyWith(
                                                fontSize: 13.sp,
                                                color: kWhiteColor,
                                              ),
                                            ),
                                          );
                                        }).toList(),
                                        onChanged: (String? newValue) {
                                          if (newValue != null &&
                                              newValue !=
                                                  controller.units.value) {
                                            if (controller
                                                .weight.text.isNotEmpty) {
                                              double weight = double.tryParse(
                                                      controller.weight.text) ??
                                                  0.0;
                                              if (newValue == 'kg') {
                                                weight *= 0.453592;
                                              } else {
                                                weight /= 0.453592;
                                              }
                                              controller.weight.text =
                                                  weight.toStringAsFixed(2);
                                            }
                                            if (controller
                                                .height.text.isNotEmpty) {
                                              if (newValue == 'kg') {
                                                final heightParts = controller
                                                    .height.text
                                                    .split("'");
                                                if (heightParts.length == 2) {
                                                  int feet = int.tryParse(
                                                          heightParts[0]) ??
                                                      0;
                                                  int inches = int.tryParse(
                                                          heightParts[1]) ??
                                                      0;
                                                  int totalInches =
                                                      (feet * 12) + inches;
                                                  double heightCm =
                                                      totalInches * 2.54;
                                                  controller.height.text =
                                                      heightCm
                                                          .toStringAsFixed(2);
                                                }
                                              } else {
                                                double heightCm =
                                                    double.tryParse(controller
                                                            .height.text) ??
                                                        0.0;
                                                double totalInches =
                                                    heightCm / 2.54;
                                                int feet = totalInches ~/ 12;
                                                int inches =
                                                    totalInches.round() % 12;
                                                controller.height.text =
                                                    "$feet'$inches";
                                              }
                                            }

                                            controller.units.value = newValue;
                                            GetStorage()
                                                .write('unit', newValue);
                                          }
                                        },
                                        dropdownStyleData: DropdownStyleData(
                                          maxHeight: getHeight(120),
                                          width: getWidth(160),
                                          offset: const Offset(-13, -5),
                                          decoration: BoxDecoration(
                                            color: kSecondaryColor,
                                            borderRadius:
                                                BorderRadius.circular(12),
                                          ),
                                        ),
                                        menuItemStyleData: MenuItemStyleData(
                                          padding: EdgeInsets.symmetric(
                                              horizontal: getWidth(12)),
                                        ),
                                        iconStyleData: IconStyleData(
                                          icon: const Icon(
                                            Icons.arrow_drop_down,
                                            color: kPrimaryColor,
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
                                  'Weight',
                                  style: AppStyles.normalTextStyle().copyWith(
                                      color: kWhiteColor, fontSize: 15.sp),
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
                                          controller: controller.weight,
                                          keyboardType: TextInputType.number,
                                          decoration: InputDecoration(
                                            hintText: 'Enter Weight',
                                            hintStyle:
                                                AppStyles.normalTextStyle()
                                                    .copyWith(
                                              fontSize: 13.sp,
                                              color: kWhiteColor,
                                            ),
                                            contentPadding:
                                                EdgeInsets.symmetric(
                                                    horizontal: getWidth(12)),
                                            isCollapsed: true,
                                            border: InputBorder.none,
                                            enabledBorder: InputBorder.none,
                                            focusedBorder: InputBorder.none,
                                          ),
                                          style: AppStyles.normalTextStyle()
                                              .copyWith(
                                            fontSize: 13.sp,
                                          ),
                                        ),
                                      ),
                                      Padding(
                                        padding: EdgeInsets.only(
                                            right: getWidth(12)),
                                        child: Obx(
                                          () => Text(
                                            controller.units.value,
                                            style: AppStyles.normalTextStyle()
                                                .copyWith(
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
                              ],
                            ),
                            SizedBox(
                              height: getHeight(10),
                            ),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text(
                                  'Height',
                                  style: AppStyles.normalTextStyle().copyWith(
                                      color: kWhiteColor, fontSize: 15.sp),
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
                                                  AppStyles.normalTextStyle()
                                                      .copyWith(
                                                fontSize: 13.sp,
                                                color: kWhiteColor,
                                              ),
                                              contentPadding:
                                                  EdgeInsets.symmetric(
                                                      horizontal: getWidth(12)),
                                              isCollapsed: true,
                                              border: InputBorder.none,
                                              enabledBorder: InputBorder.none,
                                              focusedBorder: InputBorder.none,
                                            ),
                                            style: AppStyles.normalTextStyle()
                                                .copyWith(
                                              fontSize: 13.sp,
                                            ),
                                          ),
                                        ),
                                        Padding(
                                          padding: EdgeInsets.only(
                                              right: getWidth(12)),
                                          child: Obx(
                                            () => Text(
                                              controller
                                                  .selectedHeightUnit.value,
                                              style: AppStyles.normalTextStyle()
                                                  .copyWith(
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
                    ),
                    SizedBox(
                      height: getHeight(20),
                    ),
                    Center(
                      child: GestureDetector(
                        onTap: () async {
                          if (controller.name.text == '') {
                            showCustomSnackbar(
                                "Error", "Please enter the name");
                          } else {
                            controller.updateProfile();
                          }
                        },
                        child: GradientButton(
                          image: "",
                          backgroundColor: kPrimaryColor,
                          borderColor: kPrimaryColor,
                          width: getWidth(170),
                          showIcon: false,
                          useSpace: false,
                          height: Adaptive.sp(29),
                          margin:
                              EdgeInsets.symmetric(horizontal: Adaptive.sp(12)),
                          useWithExpanded: false,
                          fontStyle: AppStyles.buttonTextStyle(),
                          text: "Update",
                          borderRadius: 19,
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
