import 'package:bo_sand/views/screens/auth/controller/login_controller.dart';
import 'package:flutter/material.dart';
import 'package:get_storage/get_storage.dart';
import 'package:responsive_sizer/responsive_sizer.dart';
import 'package:validators/validators.dart';
import 'package:get/get.dart';
import '../../../utils/app_colors.dart';
import '../../../utils/app_images.dart';
import '../../../utils/app_strings.dart';
import '../../../utils/app_styles.dart';
import '../../custom_widgets/custom_button.dart';
import '../../custom_widgets/custom_textfield.dart';


class LoginScreen extends GetView<LoginController> {
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: kScaffoldColor,
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: getWidth(25)),
        child: Form(
          key: controller.formKey,
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(
                  height: getHeight(150),
                ),
                Center(
                    child: Text(
                  'Welcome Back',
                  style:
                      AppStyles.headingTextStyle().copyWith(letterSpacing: 5),
                )),
                SizedBox(
                  height: getHeight(8),
                ),
                Center(
                  child: Text(
                    'You’re a champion - keep pushing it!',
                    style: AppStyles.subHeadingTextStyle(),
                  ),
                ),
                SizedBox(
                  height: getHeight(89),
                ),
                Text(
                  'Log In',
                  style: AppStyles.titleTextStyle(),
                ),
                SizedBox(
                  height: getHeight(30),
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
                        return "Please enter a valid email address";
                      } else {
                        if (isEmail(text)) {
                          return null;
                        }
                        return "Please enter a valid email address";
                      }
                    },
                    isPassword: false,
                    textEditingController: controller.emailControllerLogin,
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
                    textEditingController: controller.passwordControllerLogin,
                    isPassword: true,
                    isPasswordVisible: controller.isPassword.value,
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
                      controller.isPassword.value =
                          !controller.isPassword.value;
                    },
                  ),
                ),
                SizedBox(
                  height: Adaptive.sp(14),
                ),
                Align(
                  alignment: Alignment.topRight,
                  child: GestureDetector(
                    onTap: () {
                      Get.toNamed(kForgotPasswordScreenRoute);
                    },
                    child: Text('Forgot Password?',
                        style: AppStyles.normalTextStyle()
                            .copyWith(color: kPrimaryColor)),
                  ),
                ),
                SizedBox(
                  height: getHeight(132),
                ),
                GestureDetector(
                  onTap: () async {
                    if (controller.formKey.currentState!.validate()) {
                      GetStorage().write('unit', 'kg');
                      controller.login();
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
                    text: "Log In",
                    borderRadius: 19,
                  ),
                ),
                SizedBox(
                  height: getHeight(24),
                ),
                Center(
                  child: RichText(
                    text: TextSpan(
                        text: "Don’t have an account? ",
                        style: AppStyles.normalTextStyle().copyWith(
                            fontSize: 15.sp, fontWeight: FontWeight.w500),
                        children: [
                          WidgetSpan(
                              child: GestureDetector(
                            onTap: () {
                              Get.back();
                            },
                            child: Text("Sign Up",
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
