import 'package:bo_sand/views/screens/auth/controller/forgot_password_controller.dart';
import 'package:flutter/material.dart';
import 'package:responsive_sizer/responsive_sizer.dart';
import 'package:validators/validators.dart';
import 'package:get/get.dart';
import '../../../utils/app_colors.dart';
import '../../../utils/app_images.dart';
import '../../../utils/app_styles.dart';
import '../../custom_widgets/custom_button.dart';
import '../../custom_widgets/custom_textfield.dart';


class ForgotPasswordScreen extends GetView<ForgotPasswordController> {
  const ForgotPasswordScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: kScaffoldColor,
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: getWidth(25)),
        child: Form(
          key: controller.formKeyForgotPassword,
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(
                  height: getHeight(150),
                ),
                Center(
                    child: Text(
                  'A CHAMPION',
                  style:
                      AppStyles.headingTextStyle().copyWith(letterSpacing: 5),
                )),
                SizedBox(
                  height: getHeight(8),
                ),
                Center(
                  child: Text(
                    'Remembers reps, not passwords!',
                    style: AppStyles.subHeadingTextStyle(),
                  ),
                ),
                SizedBox(
                  height: getHeight(73),
                ),
                Text(
                  'Reset Password',
                  style: AppStyles.titleTextStyle(),
                ),
                SizedBox(height: getHeight(8),),
                Text('Enter your registered email address, we will send a link to reset password.',style: AppStyles.subHeadingTextStyle().copyWith(fontSize: 16.sp)),
                SizedBox(
                  height: getHeight(34),
                ),
                
                CustomTextFormField(
                    hint: "Enter your email",
                    prefixIcon: Padding(
                      padding: EdgeInsets.only(
                          left: getWidth(15), right: getWidth(5)),
                      child: Image.asset(
                        kEmailIcon,
                        width: getWidth(24),
                        height: getHeight(24),
                      ),
                    ),
                    validator: (text) {
                      if (text == null) {
                        return "Please enter a valid email address";
                      } else {
                        if (isEmail(text)) {
                          return null;
                        }
                        return "Please enter a valid email address";
                      }
                    },
                    isPassword: false,
                    textEditingController: controller.emailControllerForgot,
                    textInputType: TextInputType.emailAddress),
                SizedBox(
                  height: getHeight(176),
                ),
                GestureDetector(
                  onTap: () async {
                    if (controller.formKeyForgotPassword.currentState!
                        .validate()) {
                     controller.onForgotButton();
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
                    text: "Verify",
                    borderRadius: 19,
                  ),
                ),
                SizedBox(height: getHeight(31),),
                GestureDetector(
                  onTap: () async {
                    Get.back();
                  },
                  child: GradientButton(
                    image: "",
                    backgroundColor: Colors.transparent,
                    borderColor: kPrimaryColor,
                    width: double.infinity,
                    showIcon: false,
                    useSpace: false,
                    height: Adaptive.sp(29),
                    margin: EdgeInsets.symmetric(horizontal: Adaptive.sp(12)),
                    useWithExpanded: false,
                    fontStyle: AppStyles.buttonTextStyle().copyWith(color: kPrimaryColor),
                    text: "Back",
                    borderRadius: 19,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
