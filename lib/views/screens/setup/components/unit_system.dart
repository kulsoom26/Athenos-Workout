import 'package:bo_sand/utils/app_colors.dart';
import 'package:bo_sand/utils/app_strings.dart';
import 'package:bo_sand/views/screens/setup/controller/setup_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:responsive_sizer/responsive_sizer.dart';
import '../../../../utils/app_styles.dart';
import '../../../custom_widgets/custom_button.dart';

class UnitSystemWidget extends StatelessWidget {
  const UnitSystemWidget({
    required this.controller,
    super.key,
  });

  final SetupController controller;

  @override
  Widget build(BuildContext context) {
    controller.weightController.addListener(() {
      if (!controller.weightController.text.endsWith(controller.unit.value)) {
        String textWithoutUnit = controller.weightController.text
            .replaceAll(controller.unit.value, '')
            .trim();
        controller.weightController.text =
            '${textWithoutUnit.isEmpty ? '' : textWithoutUnit} ${controller.unit.value}';
        controller.weightController.selection = TextSelection.fromPosition(
            TextPosition(offset: controller.weightController.text.length - controller.unit.value.length - 1));
      }
    });

    return Padding(
      padding: EdgeInsets.symmetric(horizontal: getWidth(25)),
      child: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(height: getHeight(150)),
            Center(
              child: Text(
                'Pick Unit System',
                style: AppStyles.normalTextStyle()
                    .copyWith(fontSize: 19.sp, letterSpacing: 3),
              ),
            ),
            SizedBox(height: getHeight(6)),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Obx(
                  () => GestureDetector(
                    onTap: () {
                      if (controller.unit.value == 'lbs') {
                        controller.weightDouble.value *= 0.453592;
                      }
                      controller.unit.value = 'kg';
                      controller.weightController.text =
                          '${controller.weightDouble.value.toStringAsFixed(1)} ${controller.unit.value}';
                      GetStorage().write('unit', 'kg');
                    },
                    child: _buildUnitToggle('kg'),
                  ),
                ),
                Obx(
                  () => GestureDetector(
                    onTap: () {
                      if (controller.unit.value == 'kg') {
                        controller.weightDouble.value *= 2.20462;
                      }
                      controller.unit.value = 'lbs';
                      controller.weightController.text =
                          '${controller.weightDouble.value.toStringAsFixed(1)} ${controller.unit.value}';
                      GetStorage().write('unit', 'lbs');
                    },
                    child: _buildUnitToggle('lbs'),
                  ),
                ),
              ],
            ),
            SizedBox(height: getHeight(145)),
            Center(
              child: Text(
                'What’s your body weight',
                style: AppStyles.normalTextStyle()
                    .copyWith(fontSize: 19.sp, letterSpacing: 3),
              ),
            ),
            SizedBox(height: getHeight(6)),
            Center(
              child: Text(
                'Used to calculate burned calories',
                style: AppStyles.subHeadingTextStyle().copyWith(
                  fontSize: 16.sp,
                ),
              ),
            ),
            SizedBox(height: getHeight(6)),
            Center(
              child: TextField(
                controller: controller.weightController,
                keyboardType: TextInputType.number,
                onChanged: (text) {
                  String textWithoutUnit = text.replaceAll(controller.unit.value, '').trim();
                  if (textWithoutUnit.isNotEmpty) {
                    controller.weightDouble.value = double.tryParse(textWithoutUnit) ?? 0.0;
                  }
                },
                style: AppStyles.logoSubtitleTextStyle().copyWith(
                  color: kPrimaryColor,
                  fontWeight: FontWeight.normal,
                ),
                textAlign: TextAlign.center,
                decoration: InputDecoration(
                  hintText: 'Enter weight',
                  hintStyle: AppStyles.hintTextStyle(),
                  contentPadding: EdgeInsets.symmetric(
                    vertical: getHeight(15),
                    horizontal: getWidth(14),
                  ),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10),
                    borderSide: const BorderSide(color: kPrimaryColor, width: 1.5),
                  ),
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10),
                    borderSide: const BorderSide(color: kPrimaryColor, width: 1.5),
                  ),
                ),
              ),
            ),
            SizedBox(height: getHeight(255)),
            GestureDetector(
              onTap: () async {
                if (controller.unit.value == '') {
                  Get.snackbar('Error!!', 'Please select the unit',
                      backgroundColor: kWhiteColor);
                  return;
                }
                Get.toNamed(kPricingScreenRoute);
                
              },
              child: GradientButton(
                borderRadiusGeometry: BorderRadius.circular(19),
                image: "",
                backgroundColor: kPrimaryColor,
                borderColor: kPrimaryColor,
                width: getWidth(343),
                showIcon: false,
                useSpace: false,
                height: getHeight(56),
                margin: EdgeInsets.symmetric(horizontal: Adaptive.sp(12)),
                useWithExpanded: false,
                fontStyle: AppStyles.buttonTextStyle(),
                text: "Build My Plan",
                borderRadius: 19,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildUnitToggle(String unit) {
    return Container(
      width: getWidth(166),
      height: getHeight(49),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(10),
        color: kSecondaryColor,
        border: Border.all(
          color: controller.unit.value == unit ? kPrimaryColor : kSecondaryColor,
        ),
      ),
      child: Center(
        child: Text(
          unit,
          style: AppStyles.normalTextStyle().copyWith(
            fontSize: 16.sp,
            color: kWhiteColor,
          ),
        ),
      ),
    );
  }
}
