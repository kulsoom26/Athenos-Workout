import 'package:bo_sand/utils/app_images.dart';
import 'package:bo_sand/views/screens/settings/controller/settings_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:responsive_sizer/responsive_sizer.dart';
import '../../../utils/app_colors.dart';
import '../../../utils/app_styles.dart';
import 'package:bo_sand/views/custom_widgets/custom_header.dart';

import '../../custom_widgets/custom_button.dart';

class OurProgramsScreen extends GetView<SettingsController> {
  const OurProgramsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    controller.fetchProgram();
    void confirm(String id) {
      showDialog(
        context: context,
        builder: (BuildContext context) {
          return AlertDialog(
            backgroundColor: kSecondaryColor,
            contentPadding: EdgeInsets.symmetric(
                horizontal: getWidth(15), vertical: getHeight(20)),
            icon: Row(
              children: [
                const Spacer(),
                Text(
                  'Change Program',
                  style: AppStyles.normalTextStyle()
                      .copyWith(fontSize: 15.sp, fontWeight: FontWeight.w600),
                ),
                const Spacer(),
                GestureDetector(
                  onTap: () {
                    Get.back();
                  },
                  child: Container(
                    width: getWidth(20),
                    height: getHeight(20),
                    decoration: BoxDecoration(
                      color: kWhiteColor,
                      borderRadius: BorderRadius.circular(11),
                    ),
                    child: Center(
                      child: Icon(
                        Icons.close,
                        color: kSecondaryColor,
                        size: 15.sp,
                      ),
                    ),
                  ),
                ),
              ],
            ),
            content: SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  const Divider(
                    color: kWhiteColor,
                  ),
                  SizedBox(
                    height: getHeight(15),
                  ),
                  Text(
                    'Do you want to change the program? Your current selection will be discarded.',
                    textAlign: TextAlign.center,
                    style: AppStyles.normalTextStyle().copyWith(
                      fontWeight: FontWeight.w600,
                      fontSize: 16.sp,
                      color: kWhiteColor,
                    ),
                  ),
                  SizedBox(
                    height: getHeight(20),
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Obx(
                        () => controller.isSwitchingProgram.value
                            ? const Center(
                                child: CircularProgressIndicator(),
                              )
                            : GestureDetector(
                                onTap: () async {
                                  Get.back();
                                },
                                child: GradientButton(
                                  image: "",
                                  backgroundColor: kScaffoldColor,
                                  borderColor: kScaffoldColor,
                                  width: getWidth(130),
                                  showIcon: false,
                                  useSpace: false,
                                  height: Adaptive.sp(27),
                                  margin: EdgeInsets.symmetric(
                                      horizontal: Adaptive.sp(12)),
                                  useWithExpanded: false,
                                  fontStyle: AppStyles.buttonTextStyle()
                                      .copyWith(color: kWhiteColor),
                                  text: "Cancel",
                                  borderRadius: 12,
                                ),
                              ),
                      ),
                      Obx(
                        () => controller.isSwitchingProgram.value
                            ? const Center(
                                child: CircularProgressIndicator(),
                              )
                            : GestureDetector(
                                onTap: () async {
                                  controller.switchUserProgram(id);
                                },
                                child: GradientButton(
                                  image: "",
                                  backgroundColor: kPrimaryColor,
                                  borderColor: kPrimaryColor,
                                  width: getWidth(130),
                                  showIcon: false,
                                  useSpace: false,
                                  height: Adaptive.sp(27),
                                  margin: EdgeInsets.symmetric(
                                      horizontal: Adaptive.sp(12)),
                                  useWithExpanded: false,
                                  fontStyle: AppStyles.buttonTextStyle(),
                                  text: "Yes",
                                  borderRadius: 12,
                                ),
                              ),
                      ),
                    ],
                  )
                ],
              ),
            ),
          );
        },
      );
    }

    return SafeArea(
      child: Scaffold(
        appBar: const CustomAppBar(title: 'Our Programs'),
        backgroundColor: kScaffoldColor,
        body: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            SizedBox(
              height: getHeight(20),
            ),
            Obx(() {
              return SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Row(
                  children: controller.daysList.map((days) {
                    final isSelected = controller.selected.value == days;
                    return Padding(
                      padding: EdgeInsets.symmetric(horizontal: getWidth(8)),
                      child: GestureDetector(
                        onTap: () {
                          controller.selected.value = days;
                          controller.updateFilteredPrograms();
                        },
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
                              days,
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
            SizedBox(
              height: getHeight(20),
            ),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: getWidth(16)),
              child: Obx(() => Text(
                    '${controller.selected.value} Per Week',
                    style:
                        AppStyles.normalTextStyle().copyWith(fontSize: 17.sp),
                  )),
            ),
            SizedBox(
              height: getHeight(12),
            ),
            Obx(
              () => controller.isLoading.value
                  ? const Center(
                      child: CircularProgressIndicator(),
                    )
                  : Expanded(
                      child: Padding(
                        padding: EdgeInsets.symmetric(horizontal: getWidth(16)),
                        child: ListView.builder(
                          itemCount: controller.filteredPrograms.length,
                          itemBuilder: (context, index) {
                            final item = controller.filteredPrograms[index];

                            final isLeftAligned =
                                item['color'] == kPrimaryColor ||
                                    item['color'] == kRedColor;

                            return Column(
                              children: [
                                GestureDetector(
                                  onTap: () {
                                    confirm(item['id']);
                                    print(item['id']);
                                  },
                                  child: Container(
                                    width: getWidth(360),
                                    padding: EdgeInsets.symmetric(
                                        horizontal: getWidth(21),
                                        vertical: getHeight(8)),
                                    margin: EdgeInsets.symmetric(
                                        vertical: getHeight(8)),
                                    decoration: BoxDecoration(
                                      color: kSecondaryColor,
                                      borderRadius: BorderRadius.circular(10),
                                    ),
                                    child: Row(
                                      mainAxisAlignment: isLeftAligned
                                          ? MainAxisAlignment.start
                                          : MainAxisAlignment.end,
                                      children: [
                                        if (isLeftAligned)
                                          Image.asset(
                                            kLineIcon,
                                            height: getHeight(53),
                                            color: item['color'],
                                          ),
                                        SizedBox(
                                          width: getWidth(10),
                                        ),
                                        Column(
                                          crossAxisAlignment: isLeftAligned
                                              ? CrossAxisAlignment.start
                                              : CrossAxisAlignment.end,
                                          children: [
                                            Text(
                                              item['title'],
                                              style: AppStyles.normalTextStyle()
                                                  .copyWith(
                                                      fontSize: 16.sp,
                                                      fontWeight:
                                                          FontWeight.bold),
                                            ),
                                            const SizedBox(height: 5),
                                            Text(
                                              item['subtitle'],
                                              style: AppStyles.normalTextStyle()
                                                  .copyWith(fontSize: 15.sp),
                                            ),
                                          ],
                                        ),
                                        SizedBox(
                                          width: getWidth(10),
                                        ),
                                        if (!isLeftAligned)
                                          Image.asset(
                                            kLineIcon,
                                            height: getHeight(53),
                                            color: item['color'],
                                          ),
                                      ],
                                    ),
                                  ),
                                ),
                              ],
                            );
                          },
                        ),
                      ),
                    ),
            ),
          ],
        ),
      ),
    );
  }
}
