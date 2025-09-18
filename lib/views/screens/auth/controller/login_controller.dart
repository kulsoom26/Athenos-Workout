import 'dart:developer';

import 'package:bo_sand/models/program_model.dart';
import 'package:bo_sand/models/user_model.dart';
import 'package:bo_sand/utils/app_colors.dart';
import 'package:bo_sand/utils/app_strings.dart';
import 'package:bo_sand/utils/session_management/session_management.dart';
import 'package:bo_sand/utils/session_management/session_token_keys.dart';
import 'package:bo_sand/views/custom_widgets/custom_snackbar.dart';
import 'package:bo_sand/web_services/auth_services.dart';
import 'package:bo_sand/web_services/program_services.dart'
    show ProgramServices;
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:purchases_flutter/purchases_flutter.dart';
import 'package:shared_preferences/shared_preferences.dart';

class LoginController extends GetxController {
  final formKey = GlobalKey<FormState>();
  TextEditingController emailControllerLogin = TextEditingController();
  TextEditingController passwordControllerLogin = TextEditingController();
  RxBool isPassword = true.obs;
  RxBool isRememberMe = false.obs;
  final AuthService _service = AuthService();
  final ProgramServices _programServices = ProgramServices();

  Rxn<ProgramModel> userProgram = Rxn<ProgramModel>();

  void login() async {
  Get.dialog(
    const Center(child: CircularProgressIndicator()),
    barrierDismissible: false,
  );

  var result = await _service.signInUser(
    email: emailControllerLogin.text.trim(),
    password: passwordControllerLogin.text.trim(),
  );

  Get.back();

  if (result is UserModel) {
    await configureRevenueCatForUser(result.userId);

    await SessionManagement().saveBoolSession(
      tokenKey: SessionTokenKeys.kIsRememberMeKey,
      tokenValue: true,
    );
    await fetchUserProgram();
  } else if (result is String) {
    log('Login failed: $result');
    showCustomSnackbar("Login Error", result);
  } else {
    log('Unexpected login response: $result');
    showCustomSnackbar("Login Error", "Something went wrong. Please try again.");
  }
}


  Future<void> configureRevenueCatForUser(String userId) async {
    try {
      await Purchases.logIn(userId);
      log("RevenueCat login successful for $userId");
    } catch (e) {
      log("RevenueCat login failed: $e");
    }
  }

  Future<void> fetchUserProgram() async {
    try {
      var response = await _programServices.getUserAssignedProgram();
      if (response != null) {
        showCustomSnackbar(
          "Success",
          "Logged in successfully!!",
          backgroundColor: kGreenColor1,
        );
        Get.offAllNamed(kBottomNavbarScreenRoute);
      } else {
        showCustomSnackbar(
          "Success",
          "Logged in successfully!!",
          backgroundColor: kGreenColor1,
        );
        Get.offAllNamed(kSetupScreenRoute);
      }
    } catch (e) {
      showCustomSnackbar("Error", e.toString());
    }
  }

  void loadEmail() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();

    String? email = prefs.getString('email');
    emailControllerLogin.text = email!;
  }
}
