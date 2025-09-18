import 'package:bo_sand/views/screens/auth/controller/forgot_password_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:responsive_sizer/responsive_sizer.dart';
import '../../../utils/app_colors.dart';
import '../../../utils/app_images.dart';
import '../../../utils/app_styles.dart';
import '../../custom_widgets/custom_button.dart';
import '../../custom_widgets/custom_textfield.dart';

class ResetPasswordScreen extends GetView<ForgotPasswordController> {
  const ResetPasswordScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: kScaffoldColor,
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: getWidth(25)),
        child: Form(
          key: controller.formKeyResetPassword,
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(
                  height: getHeight(150),
                ),
                Center(
                    child: Text(
                  'Reset. Revive. Rise.',
                  style:
                      AppStyles.headingTextStyle().copyWith(letterSpacing: 2, fontSize: 22.sp),
                )),
                SizedBox(
                  height: getHeight(8),
                ),
                Center(
                  child: Text(
                    'Strong moves start with secure steps!',
                    style: AppStyles.subHeadingTextStyle(),
                  ),
                ),
                SizedBox(
                  height: getHeight(73),
                ),
                
                SizedBox(
                  height: getHeight(34),
                ),
                Obx(
                  () => CustomTextFormField(
                    prefixIcon: Padding(
                      padding: EdgeInsets.only(
                          left: getWidth(15), right: getWidth(5)),
                      child: Image.asset(
                        kPasswordIcon,
                        width: getWidth(24),
                        height: getHeight(24),
                      ),
                    ),
                    hint: "New Password",
                    textEditingController: controller.newPassword,
                    isPassword: true,
                    isPasswordVisible: controller.isPasswordShow1.value,
                    textInputType: TextInputType.visiblePassword,
                    validator: (text) {
                      if (text == null || text.isEmpty) {
                        return "Enter valid password";
                      } else if (text.length < 8) {
                        return "Password should be atleast 8 characters";
                      }
                      return null;
                    },
                    onPressSuffix: () {
                      controller.isPasswordShow1.value =
                          !controller.isPasswordShow1.value;
                    },
                  ),
                ),
                SizedBox(
                  height: Adaptive.sp(14),
                ),
                Obx(
                  () => CustomTextFormField(
                    prefixIcon: Padding(
                      padding: EdgeInsets.only(
                          left: getWidth(15), right: getWidth(5)),
                      child: Image.asset(
                        kPasswordIcon,
                        width: getWidth(24),
                        height: getHeight(24),
                      ),
                    ),
                    hint: "Confirm New Password",
                    textEditingController: controller.confirmNewPassword,
                    isPassword: true,
                    isPasswordVisible: controller.isPasswordShow2.value,
                    textInputType: TextInputType.visiblePassword,
                    validator: (text) {
                      if (text == null || text.isEmpty) {
                        return "Enter valid password";
                      } else if (text.length < 8) {
                        return "Password should be atleast 8 characters";
                      } else if (text != controller.newPassword.text){
                        return "Passwords do not match";
                      }
                      return null;
                    },
                    onPressSuffix: () {
                      controller.isPasswordShow2.value =
                          !controller.isPasswordShow2.value;
                    },
                  ),
                ),
                SizedBox(
                  height: getHeight(310),
                ),
                GestureDetector(
                  onTap: () async {
                    if (controller.formKeyResetPassword.currentState!
                        .validate()) {
                      controller.onConfirmPassword();
                    }
                  },
                  child: GradientButton(
                    image: "",
                    backgroundColor: kPrimaryColor,
                    borderColor: kPrimaryColor,
                    width: double.infinity,
                    showIcon: false,
                    useSpace: false,
                    height: Adaptive.sp(29),
                    margin: EdgeInsets.symmetric(horizontal: Adaptive.sp(12)),
                    useWithExpanded: false,
                    fontStyle: AppStyles.buttonTextStyle(),
                    text: "Reset Password",
                    borderRadius: 19,
                  ),
                ),
                // SizedBox(height: getHeight(31),),
                // GestureDetector(
                //   onTap: () async {
                //     Get.back();
                //   },
                //   child: GradientButton(
                //     image: "",
                //     backgroundColor: Colors.transparent,
                //     borderColor: kPrimaryColor,
                //     width: double.infinity,
                //     showIcon: false,
                //     useSpace: false,
                //     height: Adaptive.sp(29),
                //     margin: EdgeInsets.symmetric(horizontal: Adaptive.sp(12)),
                //     useWithExpanded: false,
                //     fontStyle: AppStyles.buttonTextStyle().copyWith(color: kPrimaryColor),
                //     text: "Back",
                //     borderRadius: 19,
                //   ),
                // ),
                
              ],
            ),
          ),
        ),
      ),
    );
  }
}
