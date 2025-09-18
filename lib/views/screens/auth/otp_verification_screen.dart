import 'package:bo_sand/views/screens/auth/controller/forgot_password_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:responsive_sizer/responsive_sizer.dart';
import '../../../utils/app_colors.dart';
import '../../../utils/app_styles.dart';
import '../../custom_widgets/custom_button.dart';
import 'package:pin_code_fields/pin_code_fields.dart';

class OtpVerificationScreen extends GetView<ForgotPasswordController> {
  const OtpVerificationScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: kScaffoldColor,
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: getWidth(25)),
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
                style: AppStyles.headingTextStyle().copyWith(letterSpacing: 5),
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
                'OTP Verification',
                style: AppStyles.titleTextStyle(),
              ),
              SizedBox(
                height: getHeight(8),
              ),
              Text('Please enter the 4-digit code sent to your email address',
                  style: AppStyles.subHeadingTextStyle()),
              SizedBox(
                height: getHeight(34),
              ),
              PinCodeTextField(
                appContext: context,
                length: 4,
                onChanged: (value) {
                  controller.otp.value = value;
                },
                keyboardType: TextInputType.number,
                textStyle:
                    AppStyles.appbarTextStyle().copyWith(fontSize: 18.sp),
                pinTheme: PinTheme(
                  activeColor: kPrimaryColor,
                  selectedColor: kPrimaryColor,
                  inactiveColor: kWhiteColor,
                  shape: PinCodeFieldShape.box,
                  borderRadius: BorderRadius.circular(8),
                  fieldHeight: getHeight(50),
                  fieldWidth: getWidth(50),
                ),
              ),
              SizedBox(
                height: getHeight(226),
              ),
              GestureDetector(
                onTap: () async {
                  if (controller.otp.value == '' || controller.otp.value.length <4) {
                    Get.snackbar('Error',
                        'Please enter the code to reset your password!',
                        backgroundColor: kSecondaryColor,
                        colorText: kWhiteColor);
                  } else{
                    // Get.toNamed(kResetPasswordScreenRoute);
                    controller.onOtpSubmit();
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
              // SizedBox(
              //   height: getHeight(31),
              // ),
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
              //     fontStyle: AppStyles.buttonTextStyle()
              //         .copyWith(color: kPrimaryColor),
              //     text: "Back",
              //     borderRadius: 19,
              //   ),
              // ),
            ],
          ),
        ),
      ),
    );
  }
}
