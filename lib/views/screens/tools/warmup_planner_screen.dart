import 'package:bo_sand/views/screens/tools/controller/tools_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:responsive_sizer/responsive_sizer.dart';
import '../../../utils/app_colors.dart';
import '../../../utils/app_styles.dart';
import 'package:bo_sand/views/custom_widgets/custom_header.dart';

class WarmupPlannerScreen extends GetView<ToolsController> {
  const WarmupPlannerScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        appBar: const CustomAppBar(title: 'Warmup Planner'),
        backgroundColor: kScaffoldColor,
        body: Padding(
          padding: EdgeInsets.symmetric(horizontal: getWidth(25)),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(height: getHeight(69)),
              Container(
                width: getWidth(343),
                height: getHeight(68),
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
                          'Target Weight',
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
                                  controller: controller.targetWeight,
                                  onChanged: (value) {
                                    controller.updateWeights();
                                  },
                                  keyboardType: TextInputType.number,
                                  decoration: InputDecoration(
                                    hintText: 'Enter target weight',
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
                  ],
                ),
              ),
              SizedBox(height: getHeight(91)),
              Container(
                width: getWidth(343),
                height: getHeight(190),
                decoration: BoxDecoration(
                    color: kSecondaryColor,
                    borderRadius: BorderRadius.circular(10)),
                padding: const EdgeInsets.all(16),
                child: Obx(() => ListView.builder(
                      itemCount: controller.warmupSets.length,
                      itemBuilder: (context, index) {
                        double targetWeight = controller
                                .targetWeight.value.text.isNotEmpty
                            ? double.parse(controller.targetWeight.value.text)
                            : 0;
                        String weightText;
                        switch (index) {
                          case 0:
                            weightText =
                                "${(targetWeight * 0.5).toStringAsFixed(1)} kg";
                            break;
                          case 1:
                            weightText =
                                "${(targetWeight * 0.7).toStringAsFixed(1)} kg";
                            break;
                          case 2:
                            weightText =
                                "${(targetWeight * 0.9).toStringAsFixed(1)} kg";
                            break;
                          default:
                            weightText = "0 kg";
                        }

                        return Padding(
                            padding: EdgeInsets.only(bottom: getHeight(12)),
                            child: GestureDetector(
                              onTap: () {
                                if (weightText != '0.0 kg') {
                                  controller.toggleDone(index);
                                } else {
                                  Get.snackbar(
                                      'Error', 'Please enter target weight',
                                      backgroundColor: kSecondaryColor,
                                      colorText: kWhiteColor);
                                }
                              },
                              child: Obx(
                                () => Container(
                                  width: getWidth(319),
                                  height: getHeight(44),
                                  decoration: BoxDecoration(
                                    color: kScaffoldColor,
                                    borderRadius: BorderRadius.circular(8),
                                  ),
                                  child: Padding(
                                    padding:
                                        EdgeInsets.only(left: getWidth(10)),
                                    child: Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.spaceBetween,
                                      children: [
                                        Padding(
                                          padding: EdgeInsets.only(
                                              left: getWidth(16)),
                                          child: Text(
                                            weightText,
                                            style: AppStyles.normalTextStyle()
                                                .copyWith(
                                                    color:
                                                        controller.isDone[index]
                                                            ? kWhiteColor
                                                            : kInactiveColor,
                                                    fontSize: 15.sp),
                                          ),
                                        ),
                                        SizedBox(
                                          height: getHeight(35),
                                          child: VerticalDivider(
                                            color: kPrimaryColor,
                                            thickness: 1,
                                            width: getWidth(10),
                                          ),
                                        ),
                                        Text(
                                          controller.warmupSets[index]['reps']!,
                                          style: AppStyles.normalTextStyle()
                                              .copyWith(
                                                  color:
                                                      controller.isDone[index]
                                                          ? kWhiteColor
                                                          : kInactiveColor,
                                                  fontSize: 15.sp),
                                        ),
                                        Container(
                                          height: getHeight(45),
                                          width: getWidth(80),
                                          decoration: BoxDecoration(
                                            color: controller.isDone[index]
                                                ? kPrimaryColor
                                                : kNotDOneColor,
                                            borderRadius:
                                                const BorderRadius.only(
                                              topRight: Radius.circular(10),
                                              bottomRight: Radius.circular(10),
                                            ),
                                          ),
                                          child: Center(
                                            child: Text(
                                              'DONE',
                                              style: AppStyles.normalTextStyle()
                                                  .copyWith(
                                                      fontSize: 15.sp,
                                                      color: kButtonTextColor),
                                            ),
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                              ),
                            ));
                      },
                    )),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
