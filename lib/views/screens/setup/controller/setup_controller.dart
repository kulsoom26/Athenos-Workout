import 'dart:developer';

import 'package:bo_sand/utils/app_colors.dart';
import 'package:bo_sand/views/custom_widgets/custom_snackbar.dart';
import 'package:bo_sand/web_services/profile_services.dart';
import 'package:bo_sand/web_services/program_services.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';

class SetupController extends GetxController {
  @override
  void onInit() {
    super.onInit();
    GetStorage().write('unit', 'kg');
  }

  var isLoading = false.obs;
  final ProfileServices _services = ProfileServices();
  final ProgramServices _services1 = ProgramServices();

  RxString gender = 'Male'.obs;
  RxInt noOfDays = 0.obs;
  RxString level = ''.obs;
  RxString goal = ''.obs;
  RxString mainFocus = ''.obs;
  RxString unit = 'kg'.obs;
  RxInt weight = 0.obs;
  RxString category = ''.obs;
  RxDouble weightDouble = 0.0.obs;
  TextEditingController weightController = TextEditingController();
  final pageController = PageController();
  var genderBaseGoals = <Map<String, String>>[
    {'title': 'Hypertrophy', 'subtitle': 'Increase muscle size'},
    {'title': 'Shredded', 'subtitle': 'Improve body physique'},
    {'title': 'Build Strength', 'subtitle': 'Develope maximal strength'}
  ].obs;
  var mainFocusList = <Map<String, String>>[].obs;
  Rx<int> currentPageIndex = 0.obs;
  void updatePageIndicator(index) => currentPageIndex.value = index;

  void dotNavigationClick(index) {
    currentPageIndex.value = index;
    pageController.jumpToPage(index);
  }

  void nextPage() {
    if (currentPageIndex.value == 5) {
    } else {
      int page = currentPageIndex.value + 1;
      pageController.jumpToPage(page);
    }
  }

  void updateMainFocusList() {
    if (gender.value == 'Male') {
      if (goal.value == 'Hypertrophy') {
        if (category.value == 'balanced') {
          mainFocusList.value = [
            {
              'title': 'Bro Split',
              'subtitle': 'Focus on one muscle group per workout'
            },
            {
              'title': 'Full Body',
              'subtitle': 'Work all major muscles every session'
            },
            {
              'title': 'Pull-Push Legs/Upper Lower',
              'subtitle': 'Divide workouts by movements or body system'
            },
          ];
        }
        if (category.value == 'focused') {
          mainFocusList.value = [
            {
              'title': 'Focus Abs',
              'subtitle': 'Strengthen and define your core muscles'
            },
            {
              'title': 'Focus Back & Shoulder',
              'subtitle': 'Enhance posture and upper back definition'
            },
            {
              'title': 'Focus Chest & Arms',
              'subtitle': 'Build upper body strength and tone arms'
            },
            {
              'title': 'Focus Legs',
              'subtitle': 'Develope power and shape in your lower body'
            },
          ];
        }
      } else if (goal.value == 'Shredded') {
        if (category.value == 'balanced') {
          mainFocusList.value = [
            {
              'title': 'Bro Split',
              'subtitle': 'Focus on one muscle group per workout'
            },
            {
              'title': 'Full Body',
              'subtitle': 'Work all major muscles every session'
            },
            {
              'title': 'Pull-Push Legs/Upper Lower',
              'subtitle': 'Divide workouts by movements or body system'
            },
          ];
        }
        if (category.value == 'focused') {
          mainFocusList.value = [
            {
              'title': 'Focus Abs',
              'subtitle': 'Strengthen and define your core muscles'
            },
            {
              'title': 'Focus Back & Shoulder',
              'subtitle': 'Enhance posture and upper back definition'
            },
            {
              'title': 'Focus Chest & Arms',
              'subtitle': 'Build upper body strength and tone arms'
            },
            {
              'title': 'Focus Legs',
              'subtitle': 'Develope power and shape in your lower body'
            },
          ];
        }
      } else if (goal.value == 'BuildStrength') {
        if (category.value == 'balanced') {
          mainFocusList.value = [
            {
              'title': 'Bro Split',
              'subtitle': 'Focus on one muscle group per workout'
            },
            {
              'title': 'Full Body',
              'subtitle': 'Work all major muscles every session'
            },
            {
              'title': 'Pull-Push Legs/Upper Lower',
              'subtitle': 'Divide workouts by movements or body system'
            },
          ];
        }
        if (category.value == 'focused') {
          mainFocusList.value = [
            {
              'title': 'Focus Abs',
              'subtitle': 'Strengthen and define your core muscles'
            },
            {
              'title': 'Focus Back & Shoulder',
              'subtitle': 'Enhance posture and upper back definition'
            },
            {
              'title': 'Focus Chest & Arms',
              'subtitle': 'Build upper body strength and tone arms'
            },
            {
              'title': 'Focus Legs',
              'subtitle': 'Develope power and shape in your lower body'
            },
          ];
        }
      }
    } else if (gender.value == 'Female') {
      if (goal.value == 'FullBodyToning') {
        if (category.value == "balanced") {
          mainFocusList.value = [
            {
              'title': 'Full Body',
              'subtitle': 'Work all major muscles every session'
            },
            {
              'title': 'Pull-Push Legs/Upper Lower',
              'subtitle': 'Divide workouts by movements or body system'
            },
          ];
        }
        if (category.value == "focused") {
          mainFocusList.value = [
            {
              'title': 'Focus Abs',
              'subtitle': 'Target abdominal muscles to build core strength'
            },
            {
              'title': 'Focus Glute',
              'subtitle': 'Boost curves, enhance posture'
            },
            {'title': 'Focus Legs', 'subtitle': 'Build lower body strength'},
          ];
        }
      } else if (goal.value == 'Strength') {
        if (category.value == 'focused') {
          mainFocusList.value = [
            {
              'title': 'Focus Abs',
              'subtitle': 'Target abdominal muscles to build core strength'
            },
            {
              'title': 'Focus Glute',
              'subtitle': 'Boost curves, enhance posture'
            },
            {'title': 'Focus Legs', 'subtitle': 'Build lower body strength'},
          ];
        }
        if (category.value == 'balanced') {
          mainFocusList.value = [
            {
              'title': 'Full Body',
              'subtitle': 'Work all major muscles every session'
            },
            {
              'title': 'Pull-Push Legs/Upper Lower',
              'subtitle': 'Divide workouts by movements or body system'
            },
          ];
        }
      }
    }
  }

  Future<void> assignProgramAndUpdateProfile() async {
  try {
    isLoading(true);

    var result1 = await _services.updateProfile(body: {
      "gender": gender.value,
      "weightUnit": unit.value,
      "weight": weightDouble.value
    });

    if (result1["success"] == false) {
      log("Profile Update Failed: ${result1["message"]}", name: "Profile Update");
      isLoading(false);
      showCustomSnackbar("Error", result1["message"] ?? "Profile update failed.");
      return;
    }

    var result2 = await _services1.assignProgram(body: {
      "gender": gender.value,
      "gymGoal": goal.value,
      "workoutPreference": category.value,
      "workoutSplit": mainFocus.value,
      "noOfDays": noOfDays.value,
      "unitPreference": unit.value,
      "bodyWeight": weightDouble.value
    });
    print({
      "gender": gender.value,
      "gymGoal": goal.value,
      "workoutPreference": category.value,
      "workoutSplit": mainFocus.value,
      "noOfDays": noOfDays.value,
      "unitPreference": unit.value,
      "bodyWeight": weightDouble.value
    });


    if (result2["success"] == false) {
      log("Program Assignment Failed: ${result2["message"]}", name: "Assign Program");
      isLoading(false);
      showCustomSnackbar("Error", result2["message"] ?? "Program assignment failed.");
      return;
    }

    isLoading(false);
    showCustomSnackbar("Success", "Profile updated and program assigned successfully!", backgroundColor: kGreenColor1);


  } catch (e) {
    isLoading(false);
    log("Error: $e", name: "assignProgramAndUpdateProfile");
    showCustomSnackbar("Error", "Something went wrong. Please try again.");
  }
}

}
