import 'package:bo_sand/models/exercise_model.dart';
import 'package:bo_sand/utils/app_colors.dart';
import 'package:bo_sand/views/custom_widgets/custom_snackbar.dart';
import 'package:bo_sand/web_services/exercise_services.dart';
import 'package:bo_sand/web_services/program_services.dart';
import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';

class CustomProgramController extends GetxController {
  var days = <RxMap<String, dynamic>>[].obs;
  final ExerciseServices _exerciseService = ExerciseServices();
  final ProgramServices _programService = ProgramServices();
  TextEditingController nameController = TextEditingController();
  RxList<ExerciseModel> exercisesList = <ExerciseModel>[].obs;
  

  void addNewDay() {
    days.add({
      'day': 'Day ${days.length + 1}',
      'exercises': <RxMap<String, dynamic>>[].obs,
    }.obs);
  }

  void addExercise(int dayIndex) {
    days[dayIndex]['exercises'].add({
      'id': UniqueKey().toString(),
      'name': '',
      'sets': 3.obs,
      'reps': 10.obs,
    }.obs);
  }

  void removeExercise(int dayIndex, int exIndex) {
    days[dayIndex]['exercises'].removeAt(exIndex);
  }

  void increment(RxInt value) => value.value++;
  void decrement(RxInt value) => value.value > 1 ? value.value-- : null;

  Future<void> fetchExercises() async {
    try {
      var response = await _exerciseService.getExercises();
      exercisesList.clear();
      exercisesList.assignAll(response);
    } catch (e) {
      showCustomSnackbar('Error', 'Failed to load exercises: $e');
    }
  }

  Future<void> createProgram() async {
    if (nameController.text.trim().isEmpty) {
      showCustomSnackbar('Error', 'Program name cannot be empty!');
      return;
    }

    if (days.length < 2) {
      showCustomSnackbar('Error', 'Program should have atleast 2 days!');
      return;
    }

    for (var day in days) {
      if (day['exercises'].isEmpty) {
        showCustomSnackbar(
            'Error', 'Each day must have at least one exercise!');
        return;
      }

      for (var exercise in day['exercises']) {
        if (exercise['name'].trim().isEmpty || exercise['id'].trim().isEmpty) {
          showCustomSnackbar(
              'Error', 'Each exercise must have a valid name and ID!');
          return;
        }
        if (exercise['sets'].value == null ||
            exercise['reps'].value == null ||
            int.tryParse(exercise['sets'].value.toString()) == null ||
            int.tryParse(exercise['reps'].value.toString()) == null) {
          showCustomSnackbar('Error', 'Sets and reps must be valid numbers!');
          return;
        }
      }
      if (int.tryParse(day['day'].replaceAll(RegExp(r'[^0-9]'), '')) == null) {
        showCustomSnackbar('Error', 'Day must be a valid number!');
        return;
      }
    }

    final body = {
      "workoutSplit": nameController.text.trim(),
      "workoutPreference": "custom",
      'gymGoal': "Custom Program",
      'days': days
          .map((day) => {
                'day': int.parse(day['day'].replaceAll(RegExp(r'[^0-9]'), '')),
                'exercises': day['exercises']
                    .map((ex) => {
                          'exercise': ex['id'],
                          'sets': int.parse(ex['sets'].value.toString()),
                          'reps': int.parse(ex['reps'].value.toString()),
                          'plan': ""
                        })
                    .toList(),
              })
          .toList()
    };

    try {
      final response = await _programService.createProgram(body: body);
      if (response != null) {
        showCustomSnackbar('Success', 'Program created successfully!',
            backgroundColor: kGreenColor1);
        print("Pressed");
        nameController.clear();
        days.clear();
        addNewDay();
      } else {
        showCustomSnackbar('Error', 'Failed to create program');
      }
    } catch (e) {
      showCustomSnackbar('Error', 'Failed to create program: $e');
    }
  }

  @override
  void onInit() async {
    super.onInit();
    await fetchExercises();
    addNewDay();
  }
}
