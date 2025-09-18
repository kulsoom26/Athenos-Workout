import 'package:bo_sand/utils/app_colors.dart';
import 'package:bo_sand/utils/app_strings.dart';
import 'package:bo_sand/views/custom_widgets/custom_snackbar.dart';
import 'package:bo_sand/web_services/auth_services.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class ForgotPasswordController extends GetxController {
  final formKeyForgotPassword = GlobalKey<FormState>();
  final formKeyResetPassword = GlobalKey<FormState>();
  TextEditingController emailControllerForgot = TextEditingController();
  TextEditingController newPassword = TextEditingController();
  TextEditingController confirmNewPassword = TextEditingController();
  RxString otp = ''.obs;
  RxBool isPasswordShow1 = true.obs;
  RxBool isPasswordShow2 = true.obs;
  final AuthService _service = AuthService();

  void onForgotButton() async {
    Get.dialog(
      const Center(child: CircularProgressIndicator()),
      barrierDismissible: false,
    );
    var result = await _service.forgotPassword(
      email: emailControllerForgot.text.trim(),
    );
    Get.back();
    if (result is bool) {
      showCustomSnackbar(
        "Success",
        "Please check your email: ${emailControllerForgot.text.trim()} for OTP",
        backgroundColor: kGreenColor1,
      );
      Get.toNamed(kOtpVerificationScreenRoute);
      return;
    }
    showCustomSnackbar(
      "Error",
      result.toString(),
    );
  }

  void onOtpSubmit() async {
    Get.dialog(
      const Center(child: CircularProgressIndicator()),
      barrierDismissible: false,
    );
    var result = await _service.verifyOTP(
      email: emailControllerForgot.text.trim(),
      otp: otp.value,
    );
    Get.back();
    if (result is bool) {
      showCustomSnackbar(
        "Success",
        "OTP verified successfully!",
        backgroundColor: kGreenColor1,
      );
       Get.toNamed(kResetPasswordScreenRoute);
      return;
    }
    showCustomSnackbar(
      "Error",
      result.toString(),
    );
  }

  void onConfirmPassword() async {
    Get.dialog(
      const Center(child: CircularProgressIndicator()),
      barrierDismissible: false,
    );
    var result = await _service.createNewPassword(
        email: emailControllerForgot.text.trim(),
        newPassword: newPassword.text);
    Get.back();
    if (result is bool) {
      showCustomSnackbar(
        "Success",
        "Password change successful",
        backgroundColor: kGreenColor1,
      );
      Get.close(3);
      return;
    }
    showCustomSnackbar(
      "Error",
      result.toString(),
    );
  }
}
