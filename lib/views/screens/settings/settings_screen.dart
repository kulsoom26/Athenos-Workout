import 'package:bo_sand/views/custom_widgets/custom_button.dart';
import 'package:bo_sand/views/screens/settings/controller/settings_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:responsive_sizer/responsive_sizer.dart';
import '../../../utils/app_colors.dart';
import '../../../utils/app_styles.dart';
import '../../custom_widgets/custom_header.dart';

class SettingsScreen extends GetView<SettingsController> {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const CustomAppBar(
        title: 'My Account',
        showBackButton: false,
      ),
      backgroundColor: kScaffoldColor,
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(height: getHeight(45)),
            Obx(() {
              return Column(
                children: List.generate(controller.accountList.length, (i) {
                  final item = controller.accountList[i];
                  return Padding(
                    padding: EdgeInsets.only(
                      left: getWidth(20),
                      right: getWidth(20),
                      bottom: getHeight(10),
                    ),
                    child: Container(
                      decoration: BoxDecoration(
                        color: kSecondaryColor,
                        borderRadius: BorderRadius.circular(19),
                      ),
                      child: ListTile(
                        leading: item['title'] == "Logout"
                            ? Icon(
                                Icons.logout,
                                size: getWidth(24),
                                color: kWhiteColor,
                              )
                            : item['title'] == "Deactivate Account"
                                ? Icon(
                                    Icons.delete_forever,
                                    size: getWidth(24),
                                    color: kWhiteColor,
                                  )
                                : Image.asset(
                                    item['image'],
                                    color: kWhiteColor,
                                    width: getWidth(24),
                                    height: getHeight(24),
                                  ),
                        title: Text(
                          item['title'],
                          style: AppStyles.normalTextStyle().copyWith(
                            fontSize: 16.sp,
                          ),
                        ),
                        trailing: const Icon(
                          Icons.keyboard_arrow_right,
                          color: kWhiteColor,
                        ),
                        onTap: item['title'] == "Contact Us"
                            ? () {
                                showDialog(
                                  context: context,
                                  builder: (BuildContext context) {
                                    return AlertDialog(
                                      backgroundColor: kSecondaryColor,
                                      contentPadding: EdgeInsets.symmetric(
                                        horizontal: getWidth(15),
                                        vertical: getHeight(20),
                                      ),
                                      title: Text(
                                        'mail: athenos@athenos.app',
                                        style: AppStyles.normalTextStyle()
                                            .copyWith(
                                          fontSize: 16.sp,
                                          fontWeight: FontWeight.w600,
                                        ),
                                      ),
                                    );
                                  },
                                );
                              }
                            : item['title'] == "Subscription"
                                ? () {
                                    showDialog(
                                      context: context,
                                      builder: (BuildContext context) {
                                        return AlertDialog(
                                          backgroundColor: kSecondaryColor,
                                          contentPadding: EdgeInsets.symmetric(
                                            horizontal: getWidth(15),
                                            vertical: getHeight(20),
                                          ),
                                          title: Text(
                                            controller.platform.value
                                                ? 'Your subscription is managed directly through the platform where you made the purchase on Google Play Store for Android.'
                                                : 'Your subscription is managed directly through the platform where you made the purchase on Apple App Store for iOS.',
                                            textAlign: TextAlign.center,
                                            style: AppStyles.normalTextStyle()
                                                .copyWith(
                                              fontSize: 16.sp,
                                              fontWeight: FontWeight.w600,
                                            ),
                                          ),
                                        );
                                      },
                                    );
                                  }
                                : item['title'] == "Logout"
                                    ? controller.logout
                                    : item['title'] == "Deactivate Account"
                                        ? (){
showDialog(
                                            context: context,
                                            builder: (BuildContext context) {
                                              return AlertDialog(
                                                backgroundColor:
                                                    kSecondaryColor,
                                                contentPadding:
                                                    EdgeInsets.symmetric(
                                                        horizontal:
                                                            getWidth(15),
                                                        vertical:
                                                            getHeight(20)),
                                                icon: Row(
                                                  children: [
                                                    const Spacer(),
                                                    Text(
                                                      'Delete Account?',
                                                      style: AppStyles
                                                              .normalTextStyle()
                                                          .copyWith(
                                                              fontSize: 15.sp,
                                                              fontWeight:
                                                                  FontWeight
                                                                      .w600),
                                                    ),
                                                    const Spacer(),
                                                    GestureDetector(
                                                      onTap: () {
                                                        Get.back();
                                                      },
                                                      child: Container(
                                                        width: getWidth(20),
                                                        height: getHeight(20),
                                                        decoration:
                                                            BoxDecoration(
                                                          color: kWhiteColor,
                                                          borderRadius:
                                                              BorderRadius
                                                                  .circular(11),
                                                        ),
                                                        child: Center(
                                                          child: Icon(
                                                            Icons.close,
                                                            color:
                                                                kSecondaryColor,
                                                            size: 15.sp,
                                                          ),
                                                        ),
                                                      ),
                                                    ),
                                                  ],
                                                ),
                                                content: SingleChildScrollView(
                                                  child: Column(
                                                    crossAxisAlignment:
                                                        CrossAxisAlignment
                                                            .start,
                                                    mainAxisAlignment:
                                                        MainAxisAlignment.start,
                                                    children: [
                                                      const Divider(
                                                        color: kWhiteColor,
                                                      ),
                                                      SizedBox(
                                                        height: getHeight(15),
                                                      ),
                                                      Text(
                                                        'Are you sure you want to delete your account?',
                                                        textAlign:
                                                            TextAlign.center,
                                                        style: AppStyles
                                                                .normalTextStyle()
                                                            .copyWith(
                                                          fontWeight:
                                                              FontWeight.w600,
                                                          fontSize: 16.sp,
                                                          color: kWhiteColor,
                                                        ),
                                                      ),
                                                      SizedBox(
                                                        height: getHeight(20),
                                                      ),
                                                      Row(
                                                        mainAxisAlignment:
                                                            MainAxisAlignment
                                                                .spaceBetween,
                                                        children: [
                                                          Obx(
                                                            () => controller
                                                                    .isDeleting
                                                                    .value
                                                                ? const Center(
                                                                    child:
                                                                        CircularProgressIndicator(),
                                                                  )
                                                                : GestureDetector(
                                                                    onTap:
                                                                        () async {
                                                                      Get.back();
                                                                    },
                                                                    child:
                                                                        GradientButton(
                                                                      image: "",
                                                                      backgroundColor:
                                                                          kScaffoldColor,
                                                                      borderColor:
                                                                          kScaffoldColor,
                                                                      width: getWidth(
                                                                          130),
                                                                      showIcon:
                                                                          false,
                                                                      useSpace:
                                                                          false,
                                                                      height:
                                                                          Adaptive.sp(
                                                                              27),
                                                                      margin: EdgeInsets.symmetric(
                                                                          horizontal:
                                                                              Adaptive.sp(12)),
                                                                      useWithExpanded:
                                                                          false,
                                                                      fontStyle: AppStyles
                                                                              .buttonTextStyle()
                                                                          .copyWith(
                                                                              color: kWhiteColor),
                                                                      text:
                                                                          "Cancel",
                                                                      borderRadius:
                                                                          12,
                                                                    ),
                                                                  ),
                                                          ),
                                                          Obx(
                                                            () => controller
                                                                    .isDeleting
                                                                    .value
                                                                ? const Center(
                                                                    child:
                                                                        CircularProgressIndicator(),
                                                                  )
                                                                : GestureDetector(
                                                                    onTap:
                                                                        () async {
                                                                          controller.isDeleting.value= true;
                                                                      controller
                                                                          .deleteAccount();
                                                                          controller.isDeleting.value= false;
                                                                    },
                                                                    child:
                                                                        GradientButton(
                                                                      image: "",
                                                                      backgroundColor:
                                                                          kPrimaryColor,
                                                                      borderColor:
                                                                          kPrimaryColor,
                                                                      width: getWidth(
                                                                          130),
                                                                      showIcon:
                                                                          false,
                                                                      useSpace:
                                                                          false,
                                                                      height:
                                                                          Adaptive.sp(
                                                                              27),
                                                                      margin: EdgeInsets.symmetric(
                                                                          horizontal:
                                                                              Adaptive.sp(12)),
                                                                      useWithExpanded:
                                                                          false,
                                                                      fontStyle:
                                                                          AppStyles
                                                                              .buttonTextStyle(),
                                                                      text:
                                                                          "Yes",
                                                                      borderRadius:
                                                                          12,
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

                                        : item['onTap'],
                        splashColor: Colors.transparent,
                        hoverColor: Colors.transparent,
                        focusColor: Colors.transparent,
                      ),
                    ),
                  );
                }),
              );
            }),
          ],
        ),
      ),
    );
  }
}
