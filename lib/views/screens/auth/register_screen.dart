import 'package:bo_sand/utils/app_strings.dart';
import 'package:bo_sand/views/screens/auth/controller/register_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:responsive_sizer/responsive_sizer.dart';
import 'package:validators/validators.dart';

import '../../../utils/app_colors.dart';
import '../../../utils/app_images.dart';
import '../../../utils/app_styles.dart';
import '../../custom_widgets/custom_button.dart';
import '../../custom_widgets/custom_textfield.dart';

class RegisterScreen extends GetView<RegisterController> {
  const RegisterScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: kScaffoldColor,
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: getWidth(25)),
        child: Form(
          key: controller.formKeyRegister,
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(
                  height: getHeight(150),
                ),
                Center(
                    child: Text(
                  'A SINGLE REP',
                  style:
                      AppStyles.headingTextStyle().copyWith(letterSpacing: 5),
                )),
                SizedBox(
                  height: getHeight(8),
                ),
                Center(
                  child: Text(
                    'Is all it take to start Training!',
                    style: AppStyles.subHeadingTextStyle(),
                  ),
                ),
                SizedBox(
                  height: getHeight(56),
                ),
                Text(
                  'Sign Up',
                  style: AppStyles.titleTextStyle(),
                ),
                SizedBox(
                  height: getHeight(32),
                ),
                CustomTextFormField(
                    prefixIcon: Padding(
                      padding: EdgeInsets.only(
                          left: getWidth(15), right: getWidth(5)),
                      child: Image.asset(
                        kUserIcon,
                        width: getWidth(24),
                        height: getHeight(22),
                      ),
                    ),
                    hint: "First Name",
                    validator: (text) {
                      if (text == null) {
                        return "Please enter a name";
                      } else {
                        if (text != '') {
                          return null;
                        }
                        return "Please enter a valid name";
                      }
                    },
                    isPassword: false,
                    textEditingController:
                        controller.usernameControllerRegister,
                    textInputType: TextInputType.name),
                SizedBox(
                  height: getHeight(14),
                ),
                CustomTextFormField(
                    prefixIcon: Padding(
                      padding: EdgeInsets.only(
                          left: getWidth(15), right: getWidth(5)),
                      child: Image.asset(
                        kEmailIcon,
                        width: getWidth(24),
                        height: getHeight(24),
                      ),
                    ),
                    hint: "Email",

                    validator: (text) {
                      if (text == null) {
                        return "Please enter a valid email";
                      } else {
                        if (isEmail(text)) {
                          return null;
                        }
                        return "Please enter a valid email";
                      }
                    },
                    isPassword: false,
                    textEditingController: controller.emailControllerRegister,
                    textInputType: TextInputType.emailAddress),
                SizedBox(
                  height: getHeight(14),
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
                    hint: "Password",
                    textEditingController:
                        controller.passwordControllerRegister,
                    isPassword: true,
                    isPasswordVisible: controller.isPasswordRegister.value,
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
                      controller.isPasswordRegister.value =
                          !controller.isPasswordRegister.value;
                    },
                  ),
                ),
                SizedBox(
                  height: getHeight(32),
                ),
                Center(
                  child: RichText(
                    textAlign: TextAlign.center,
                    text: TextSpan(
                        text: "By clicking Sign up, you agree to the\n",
                        style: AppStyles.normalTextStyle().copyWith(
                            fontSize: 15.sp, fontWeight: FontWeight.w500),
                        children: [
                          WidgetSpan(
                              child: GestureDetector(
                                onTap: (){
                                  Get.toNamed(kTermsScreenRoute);
                                },
                                child: Text("Terms of use",
                                    style: AppStyles.normalTextStyle().copyWith(
                                      fontWeight: FontWeight.w500,
                                      color: kPrimaryColor,
                                      fontSize: 15.sp,
                                    )),
                              )),
                          WidgetSpan(
                              child: Text(" and ",
                                  style: AppStyles.normalTextStyle().copyWith(
                                    fontWeight: FontWeight.w500,
                                    color: kWhiteColor,
                                    fontSize: 15.sp,
                                  ))),
                          WidgetSpan(
                              child: GestureDetector(
                                onTap: (){
                                  Get.toNamed(kPrivacyPolicyScreenRoute);
                                },
                                child: Text("Privacy policy",
                                    style: AppStyles.normalTextStyle().copyWith(
                                      fontWeight: FontWeight.w500,
                                      color: kPrimaryColor,
                                      fontSize: 15.sp,
                                    )),
                              )),
                        ]),
                  ),
                ),
                SizedBox(
                  height: getHeight(33),
                ),
                GestureDetector(
                  onTap: () async {
                    if (controller.formKeyRegister.currentState!.validate()) {
                      controller.register();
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
                    text: "Sign Up",
                    borderRadius: 19,
                  ),
                ),
                SizedBox(
                  height: getHeight(24),
                ),
                Center(
                  child: RichText(
                    text: TextSpan(
                        text: "Already have an account? ",
                        style: AppStyles.normalTextStyle().copyWith(
                            fontSize: 15.sp, fontWeight: FontWeight.w500),
                        children: [
                          WidgetSpan(
                              child: GestureDetector(
                            onTap: () {
                              Get.toNamed(kLoginScreenRoute);
                            },
                            child: Text("Log In",
                                style: AppStyles.normalTextStyle().copyWith(
                                    fontWeight: FontWeight.w500,
                                    color: kPrimaryColor,
                                    fontSize: 15.sp,
                                    decorationStyle: TextDecorationStyle.solid,
                                    decorationColor: kPrimaryColor,
                                    decoration: TextDecoration.underline)),
                          ))
                        ]),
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
