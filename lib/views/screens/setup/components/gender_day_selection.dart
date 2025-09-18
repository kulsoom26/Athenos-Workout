import 'package:bo_sand/utils/app_colors.dart';
import 'package:bo_sand/views/screens/setup/controller/setup_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:responsive_sizer/responsive_sizer.dart';

import '../../../../utils/app_styles.dart';
import '../../../custom_widgets/custom_button.dart';

class GenderDaysWidget extends StatelessWidget {
  GenderDaysWidget({
    required this.gender,
    required this.noOfDays,
    required this.controller,
    super.key,
  });
  RxString gender;
  RxInt noOfDays;
  SetupController controller;

  @override
  Widget build(BuildContext context) {
    
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: getWidth(25)),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            height: getHeight(150),
          ),
          Center(
            child: Text(
              'Gender Specific Program',
              style: AppStyles.normalTextStyle()
                  .copyWith(fontSize: 19.sp, letterSpacing: 3),
            ),
          ),
          SizedBox(
            height: getHeight(6),
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Obx(
                () => GestureDetector(
                  onTap: () {
                    gender.value = 'Male';
                    controller.genderBaseGoals.clear();
                    controller.genderBaseGoals.add({'title': 'Hyperthrophy', 'subtitle':'Increase muscle size'});
                    controller.genderBaseGoals.add({'title': 'Shredded', 'subtitle':'Improve body physique'});
                    controller.genderBaseGoals.add({'title': 'Build Strength', 'subtitle':'Develope maximal strength'});
                    print(controller.gender.value);
                  },
                  child: Container(
                    width: getWidth(166),
                    height: getHeight(49),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(10),
                      color: kSecondaryColor,
                      border: Border.all(
                        color: gender.value == 'Male'
                                ? kPrimaryColor : kSecondaryColor
                      )
                    ),
                    child: Center(
                      child: Text(
                        'MALE',
                        style: AppStyles.normalTextStyle().copyWith(
                            color: kWhiteColor, fontSize: 14.sp),
                      ),
                    ),
                  ),
                ),
              ),
              Obx(
                () => GestureDetector(
                  onTap: () {
                    gender.value = 'Female';
                    controller.genderBaseGoals.clear();
                    controller.genderBaseGoals.add({'title': 'Fat Loss & Toning', 'subtitle':'Improve body physique'});
                    controller.genderBaseGoals.add({'title': 'Strength', 'subtitle':'Develope maximal strength'});
                    print(controller.gender.value);
                  },
                  child: Container(
                    width: getWidth(166),
                    height: getHeight(49),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(10),
                      color: kSecondaryColor,
                      border: Border.all(
                        color: gender.value == 'Female'
                                ? kPrimaryColor:kSecondaryColor
                      )
                    ),
                    child: Center(
                      child: Text(
                        'FEMALE',
                        style: AppStyles.normalTextStyle().copyWith(
                            color: kWhiteColor, fontSize: 14.sp),
                      ),
                    ),
                  ),
                ),
              )
            ],
          ),
          SizedBox(
            height: getHeight(114),
          ),
          Center(
            child: Text(
              'Select number of training days ',
              style: AppStyles.subHeadingTextStyle().copyWith(
                fontSize: 17.sp,
              ),
            ),
          ),
          Center(
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  'per week',
                  style: AppStyles.subHeadingTextStyle().copyWith(
                    fontSize: 17.sp,
                  ),
                ),
              
              ],
            ),
          ),
          SizedBox(height: getHeight(30),),
          Center(child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Obx(
                ()=> GestureDetector(
                  onTap: (){
                    noOfDays.value = 2;
                  },
                  child: Container(
                    width: getWidth(60),
                    height: getHeight(58),
                    decoration: BoxDecoration(
                      color: kSecondaryColor,
                      border: Border.all(
                        color: noOfDays.value == 2 ? kPrimaryColor:kSecondaryColor,
                        width: 1.5
                      ),
                      borderRadius: BorderRadius.circular(12)
                    ),
                    child: Center(
                      child: Text('2', style: AppStyles.logoSubtitleTextStyle().copyWith(
                        color: kWhiteColor,
                        fontSize: noOfDays.value == 2 ? 18.sp : 16.sp
                      ),),
                    ),
                  ),
                ),
              ),
              Obx(
                ()=> GestureDetector(
                  onTap: (){
                    noOfDays.value = 3;
                  },
                  child: Container(
                    width: getWidth(60),
                    height: getHeight(58),
                    decoration: BoxDecoration(
                      color: kSecondaryColor,
                      border: Border.all(
                        color:noOfDays.value == 3 ? kPrimaryColor:kSecondaryColor,
                        width: 1.5
                      ),
                      borderRadius: BorderRadius.circular(12)
                    ),
                    child: Center(
                      child: Text('3', style: AppStyles.logoSubtitleTextStyle().copyWith(
                        color:kWhiteColor,
                        fontSize: noOfDays.value == 3 ? 18.sp : 16.sp
                      ),),
                    ),
                  ),
                ),
              ),
              Obx(
                ()=> GestureDetector(
                  onTap: (){
                    noOfDays.value = 4;
                  },
                  child: Container(
                    width: getWidth(60),
                    height: getHeight(58),
                    decoration: BoxDecoration(
                      color: kSecondaryColor,
                      border: Border.all(
                        color:noOfDays.value == 4 ? kPrimaryColor:kSecondaryColor,
                        width: 1.5
                      ),
                      borderRadius: BorderRadius.circular(12)
                    ),
                    child: Center(
                      child: Text('4', style: AppStyles.logoSubtitleTextStyle().copyWith(
                        color: kWhiteColor,
                        fontSize: noOfDays.value == 4 ? 18.sp : 16.sp
                      ),),
                    ),
                  ),
                ),
              ),
              Obx(
                ()=> GestureDetector(
                  onTap: (){
                    noOfDays.value = 5;
                  },
                  child: Container(
                    width: getWidth(60),
                    height: getHeight(58),
                    decoration: BoxDecoration(
                      color: kSecondaryColor,
                      border: Border.all(
                        color: noOfDays.value == 5 ? kPrimaryColor:kSecondaryColor,
                        width: 1.5
                      ),
                      borderRadius: BorderRadius.circular(12)
                    ),
                    child: Center(
                      child: Text('5', style: AppStyles.logoSubtitleTextStyle().copyWith(
                        color: kWhiteColor,
                        fontSize: noOfDays.value == 5 ? 18.sp : 16.sp
                      ),),
                    ),
                  ),
                ),
              ),
              Obx(
                ()=> GestureDetector(
                  onTap: (){
                    noOfDays.value = 6;
                  },
                  child: Container(
                    width: getWidth(60),
                    height: getHeight(58),
                    decoration: BoxDecoration(
                      color: kSecondaryColor,
                      border: Border.all(
                        color: noOfDays.value == 6 ? kPrimaryColor:kSecondaryColor,
                        width: 1.5
                      ),
                      borderRadius: BorderRadius.circular(12)
                    ),
                    child: Center(
                      child: Text('6', style: AppStyles.logoSubtitleTextStyle().copyWith(
                        color: kWhiteColor,
                        fontSize: noOfDays.value == 6 ? 18.sp : 16.sp
                      ),),
                    ),
                  ),
                ),
              )
            ],
          )),
          SizedBox(height: getHeight(265),),
          GestureDetector(
                  onTap: () async {
                    if(gender.value == ''){
                      Get.snackbar('Error!!', 'Please select gender', backgroundColor: kWhiteColor);
                      return;
                    }
                    if(noOfDays.value == 0){
                      Get.snackbar('Error!!', 'Please select No. of days', backgroundColor: kWhiteColor);
                      return;
                    }
                    controller.nextPage();
                    print("Clickkkkkkkkk");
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
                    text: "Next",
                    borderRadius: 19,
                  ),
                ),
        ],
      ),
    );
  }

  void showDisclaimerDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return Dialog(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(10),
          ),
          child: Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(10),
                color: kSecondaryColor),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Stack(
                  children: [
                    Center(
                      child: Text(
                        'Disclaimer',
                        style: AppStyles.normalTextStyle().copyWith(
                            fontSize: 17.sp,
                            color: Colors.white,
                            fontWeight: FontWeight.w500),
                      ),
                    ),
                    Positioned(
                      right: getWidth(0),
                      child: GestureDetector(
                        onTap: () {
                          Navigator.of(context).pop();
                        },
                        child: const CircleAvatar(
                          backgroundColor: kWhiteColor,
                          radius: 12,
                          child: Center(
                            child: Icon(
                              Icons.close,
                              color: kSecondaryColor,
                              size: 14,
                            ),
                          ),
                        ),
                      ),
                    )
                  ],
                ),
                SizedBox(height: getHeight(7)),
                const Divider(
                  color: kWhiteColor,
                ),
                SizedBox(height: getHeight(11)),
                Text(
                  'We offer one free program, the rest are included in our premium model.',
                  style: AppStyles.normalTextStyle().copyWith(
                    fontSize: 15.sp,
                    color: Colors.white,
                  ),
                  textAlign: TextAlign.center,
                ),
                SizedBox(height: getHeight(11)),
                GestureDetector(
                  onTap: () async {
                    
                  },
                  child: GradientButton(
                    image: "",
                    backgroundColor: kButtonTextColor,
                    borderColor: kPrimaryColor,
                    borderRadiusGeometry: BorderRadius.circular(12),
                    width: getWidth(218),
                    showIcon: false,
                    useSpace: false,
                    height: getHeight(34),
                    margin: EdgeInsets.symmetric(horizontal: Adaptive.sp(12)),
                    useWithExpanded: false,
                    fontStyle: AppStyles.buttonTextStyle().copyWith(color: kWhiteColor, fontSize: 16.sp, fontWeight: FontWeight.w500),
                    text: "View Plan",
                    borderRadius: 19,
                  ),
                ),
                
              ],
            ),
          ),
        );
      },
    );
  }
}
