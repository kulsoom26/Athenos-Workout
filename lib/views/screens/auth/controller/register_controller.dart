import 'package:bo_sand/models/user_model.dart';
import 'package:bo_sand/utils/app_colors.dart';
import 'package:bo_sand/utils/app_strings.dart';
import 'package:bo_sand/views/custom_widgets/custom_snackbar.dart';
import 'package:bo_sand/web_services/auth_services.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class RegisterController extends GetxController {
  final formKeyRegister = GlobalKey<FormState>();
  TextEditingController emailControllerRegister = TextEditingController();
  TextEditingController passwordControllerRegister = TextEditingController();
  TextEditingController usernameControllerRegister = TextEditingController();
  RxBool isPasswordRegister = true.obs;
  final AuthService _service = AuthService();

  void register() async {
    Get.dialog(
      const Center(child: CircularProgressIndicator()),
      barrierDismissible: false,
    );
    UserModel userModel = UserModel.empty();
    userModel.email = emailControllerRegister.text.trim();
    userModel.name = usernameControllerRegister.text;
    userModel.password = passwordControllerRegister.text;
    var result = await _service.signUpUser(userModel: userModel);
    Get.back();
    if (result is UserModel) {
       showCustomSnackbar(
        "Success",
        "Logged in successfully!!",
        backgroundColor: kGreenColor1,
      );
      Get.offAllNamed(kSetupScreenRoute);
      return;
    }
    showCustomSnackbar(
      "Error",
      result.toString(),
    );
  }
}
