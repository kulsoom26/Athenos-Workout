import 'dart:developer';

import 'package:bo_sand/models/user_model.dart';
import 'package:bo_sand/models/user_program_model.dart';
import 'package:bo_sand/utils/app_colors.dart';
import 'package:bo_sand/utils/app_strings.dart';
import 'package:bo_sand/views/custom_widgets/custom_snackbar.dart';
import 'package:bo_sand/web_services/auth_services.dart';
import 'package:bo_sand/web_services/program_services.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class HomeController extends GetxController {
  final ProgramServices _programServices = ProgramServices();
  Rxn<UserProgramModel> userProgram = Rxn<UserProgramModel>();
  Rx<UserModel> currentUser = Rx<UserModel>(UserModel.empty());
  TextEditingController searchController = TextEditingController();
  RxList<ExerciseDayModel> filteredList = <ExerciseDayModel>[].obs;
  RxList<String> planList = <String>[].obs;
  RxString selectedPlan = ''.obs;
  final AuthService _service = AuthService();

  Future<void> fetchUserProgram() async {
    try {
      var response = await _programServices.getUserAssignedProgram();
      if (response != null) {
        userProgram.value = null;
        userProgram.value = UserProgramModel.fromJson(response.toJson());
        _initializeFilteredList();
      } else {
        showCustomSnackbar("Error", "No program found");
      }
    } catch (e) {
      showCustomSnackbar("Error", e.toString());
    }
  }

  Future<void> startDay() async {
    try {
      var response = await _programServices.startDay();
      log("$response", name: "Start Day Response");
      if (response is String) {
        showCustomSnackbar("Error", response);
        return;
      }

      await fetchUserProgram();

      final inProgressDay = userProgram.value?.days
          .firstWhereOrNull((day) => day.status == 'in-progress');

      if (inProgressDay != null) {
        final index = userProgram.value!.days
            .indexWhere((day) => day.status == 'in-progress');
        print(index);
        Get.toNamed(
          kWorkoutScreenRoute,
          arguments: index,
        );
      } else {
        showCustomSnackbar(
            "Error", "No active day found. Start a new day first!");
      }
    } catch (e) {
      showCustomSnackbar("Error", "Failed to start day: $e");
    }
  }

  void _initializeFilteredList() {
    if (userProgram.value != null && userProgram.value!.days.isNotEmpty) {
      filteredList
          .assignAll(userProgram.value!.days.expand((day) => day.exercises));
      _updatePlanList();
    }
  }

  var isLoading = false.obs;

  Future<void> startOverProgram() async {
    try {
      isLoading(true);

      String result = await _programServices.startOverProgram();

      if (result.contains("✅") ||
          result.contains("Program has been started over")) {
        await fetchUserProgram();
        showCustomSnackbar(
          "Success",
          result,
          backgroundColor: kGreenColor1,
        );
      } else {
        showCustomSnackbar(
          "Error",
          result,
        );
      }
    } catch (e) {
      showCustomSnackbar(
        "Error",
        "Failed to restart program: $e",
      );
    } finally {
      isLoading(false);
    }
  }

  void searchExercises(String query) {
    if (query.isEmpty) {
      _initializeFilteredList();
    } else {
      filteredList.assignAll(
        userProgram.value!.days
            .expand((day) => day.exercises)
            .where((exerciseDay) => exerciseDay.exercise.name
                .toLowerCase()
                .contains(query.toLowerCase()))
            .toList(),
      );
    }
  }

  void _updatePlanList() {
    final plans = userProgram.value?.days
            .map((day) => 'Day ${day.day}')
            .toSet()
            .toList() ??
        [];
    plans.insert(0, 'All Days');
    planList.assignAll(plans);
  }

  void filterByPlan(String plan) {
    selectedPlan.value = plan;
    if (plan == 'All Days' || plan.isEmpty) {
      _initializeFilteredList();
    } else {
      final dayNumber = int.tryParse(plan.replaceAll('Day ', ''));
      if (dayNumber != null) {
        filteredList.assignAll(
          userProgram.value?.days
                  .firstWhereOrNull((day) => day.day == dayNumber)
                  ?.exercises ??
              [],
        );
      } else {
        filteredList.clear();
      }
    }
  }

  @override
  void onInit() async {
    super.onInit();
    _service.getUserFromSession().then((onValue) {
        if (onValue is UserModel) {
          currentUser.value = onValue;
        }
      });
    await fetchUserProgram();
  }
}
