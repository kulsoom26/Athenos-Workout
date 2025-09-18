import 'dart:developer';

import 'package:bo_sand/utils/app_colors.dart';
import 'package:bo_sand/views/custom_widgets/custom_snackbar.dart';
import 'package:bo_sand/web_services/profile_services.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';

class ProfileController extends GetxController {
  RxString imagePath = ''.obs;
  TextEditingController name = TextEditingController();
  TextEditingController age = TextEditingController();
  TextEditingController weight = TextEditingController();
  TextEditingController height = TextEditingController();
  // TextEditingController units = TextEditingController();
  RxString units = 'kg'.obs;
  var selectedDateText = 'Enter Age'.obs;
  RxList<int> ft = List<int>.generate(9, (index) => index).obs;
  RxList<int> inch = List<int>.generate(12, (index) => index).obs;
  RxList<int> cm = List<int>.generate(274, (index) => index).obs;
  RxString selectedHeightUnit = "ft.in".obs;
  RxDouble heightInCm = 0.0.obs;
  final ProfileServices _services = ProfileServices();
  RxString gender = ''.obs;
  @override
  void onInit() async {
    super.onInit();
    await fetchUserProfile();
  }

  RxBool isLoading = false.obs;
  Future<void> fetchUserProfile() async {
    try {
      isLoading.value = true;

      final userData = await _services.getMyProfile();

      if (userData is String) {
        showCustomSnackbar(
          'Error',
          userData,
        );
        return;
      }
      final user = userData ?? {};

      name.text = user['name'] ?? '';
      selectedDateText.value = user['age']?.toString() ?? '';
      weight.text = user['weight']?.toString() ?? '';
      gender.value = user['gender'] ?? '';
      imagePath.value = user['profilePicture'] ?? '';
      selectedHeightUnit.value = user['heightUnit'] ?? 'ft.in';
      units.value = user['weightUnit'] ?? 'kg';

      if (selectedHeightUnit.value == 'ft.in') {
        double heightInCm = double.tryParse(user['height'].toString()) ?? 0.0;
        print(heightInCm);
        int totalInches = (heightInCm / 2.54).round();
        int feet = totalInches ~/ 12;
        int inches = totalInches % 12;

        height.text = "$feet' $inches\"";
      } else {
        height.text = user['height']?.toString() ?? '';
      }

      GetStorage().write('unit', units.value);
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> updateProfile() async {
    try {
      isLoading(true);
      double finalHeight;

      if (selectedHeightUnit.value == "ft.in") {
        finalHeight = heightInCm.value;
      } else {
        finalHeight = double.tryParse(height.text.trim()) ?? 0.0;
      }
      print(finalHeight);
    

      var result1 = await _services.updateProfile(body: {
        "name": name.text.trim(),
        "age": selectedDateText.value,
        "gender": gender.value,
        "weightUnit": units.value,
        "weight": int.tryParse(weight.text.trim()),
        "height": finalHeight,
        "heightUnit": selectedHeightUnit.value,
      });

      if (result1["success"] == false) {
        log("Profile Update Failed: ${result1["message"]}",
            name: "Profile Update");
        isLoading(false);
        showCustomSnackbar(
            "Error", result1["message"] ?? "Profile update failed.");
        return;
      }

      await fetchUserProfile();

      isLoading(false);
      showCustomSnackbar("Success", "Profile updated successfully!",
          backgroundColor: kGreenColor1);
    } catch (e) {
      isLoading(false);
      log("Error: $e", name: "Update Profile");
      showCustomSnackbar("Error", "Something went wrong. Please try again.");
    }
  }
}
