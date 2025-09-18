import 'package:bo_sand/utils/app_strings.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';

class ToolsController extends GetxController {
  RxList<Map<String, dynamic>> toolsList = <Map<String, dynamic>>[
    {
      'title': '1RM Calculator',
      'subtitle': 'Basic 1RM Calculator based on reps and weight',
      'onTap': () {
        Get.toNamed(kRMCalculatorScreenRoute);
      }
    },
    {
      'title': 'RPE Chart',
      'subtitle': 'Estimated weight based on your max and RPE',
      'onTap': () {
        Get.toNamed(kRPECalculatorScreenRoute);
      }
    },
    {
      'title': 'Warmup Planner',
      'subtitle': 'Plan your warmup with reps and weight',
      'onTap': () {
        Get.toNamed(kWarmUpPlannerScreenRoute);
      }
    },
    {
      'title': 'Protein Calculator',
      'subtitle': 'Calculate your estimated daily protein intake',
      'onTap': () {
        Get.toNamed(kProteinCalculatorScreenRoute);
      }
    },
  ].obs;
  TextEditingController weightrm = TextEditingController();
  TextEditingController reps = TextEditingController();
  TextEditingController estimatedRm = TextEditingController();
  TextEditingController repsRpe = TextEditingController();
  TextEditingController targetWeight = TextEditingController();
  TextEditingController days = TextEditingController();
  TextEditingController height = TextEditingController();
  var warmupSets = [
    {'weight': '50 kg', 'reps': '6 reps'},
    {'weight': '70 kg', 'reps': '4 reps'},
    {'weight': '90 kg', 'reps': '2 reps'},
  ].obs;
  var isDone = <bool>[].obs;
  @override
  void onInit() {
    super.onInit();
    isDone.addAll(List<bool>.filled(warmupSets.length, false));
  }

  void updateWeights() {
    warmupSets.refresh();
  }

  void toggleDone(int index) {
    isDone[index] = !isDone[index];
  }

  void removeSet(int index) {
    warmupSets.removeAt(index);
  }

  RxString ansKg = '0 '.obs;
  RxString ansLbs = '0 lbs'.obs;
  RxString ans = '0 grams'.obs;
  void calculateProteinIntake() {
    try {
      int workoutDays = int.tryParse(days.text) ?? 0;

      if (workoutDays < 1 || workoutDays > 6) {
        ans.value = "Invalid workout days";
        return;
      }

      double heightInCm;
      if (selectedHeightUnit.value == 'cm') {
        heightInCm = double.tryParse(height.text.trim()) ?? 0;
        if (heightInCm <= 0) {
          ans.value = "Invalid height in cm";
          return;
        }
      } else if (selectedHeightUnit.value == 'ft.in') {
        List<String> heightParts = height.text.trim().split(' ');

        if (heightParts.length != 2 || !heightParts[0].contains("'")) {
          ans.value = "Invalid height format. Use format like '5' 10\"'.";
          return;
        }
        String feetPart = heightParts[0].replaceAll("'", "").trim();
        String inchesPart = heightParts[1].replaceAll("\"", "").trim();

        int feet = int.tryParse(feetPart) ?? -1;
        int inches = int.tryParse(inchesPart) ?? -1;

        if (feet <= 0 || inches < 0 || inches >= 12) {
          ans.value =
              "Invalid height values. Ensure inches are between 0 and 11.";
          return;
        }
        heightInCm = (feet * 30.48) + (inches * 2.54);
      } else {
        ans.value = "Invalid unit";
        return;
      }

      double multiplier;
      switch (workoutDays) {
        case 2:
          multiplier = 1.3;
          break;
        case 3:
          multiplier = 1.5;
          break;
        case 4:
          multiplier = 1.6;
          break;
        case 5:
          multiplier = 1.7;
          break;
        case 6:
          multiplier = 1.8;
          break;
        default:
          ans.value = "Invalid workout days";
          return;
      }
      double proteinIntake =
          (27 * heightInCm * heightInCm * multiplier) / 10000;
      ans.value = "${proteinIntake.toInt()} grams";
    } catch (e) {
      ans.value = "Invalid input: ${e.toString()}";
    }
  }

  void calculate1RM() {
    double weight = double.tryParse(weightrm.text) ?? 0;
    int repetitions = selectedReps.value;
    double oneRepMaxKg = weight * (1 + (repetitions / 30));
    double oneRepMaxLbs = oneRepMaxKg * 2.20462;

    String unit = GetStorage().read('unit') ?? 'kg';

    if (unit == 'kg') {
      double roundedKg = (oneRepMaxKg / 2.5).round() * 2.5;
      ansKg.value = '${roundedKg.toStringAsFixed(1)} kg';
    } else {
      double roundedLbs = (oneRepMaxLbs / 5).round() * 5;
      ansKg.value = '${roundedLbs.toStringAsFixed(0)} lbs';
    }
  }

  RxInt daysSelected = 0.obs;
  RxInt repsChartSelected = 1.obs;
  final Map<int, Map<double, double>> rpeChart = {
    1: {
      10.0: 100,
      9.5: 98,
      9.0: 96,
      8.5: 94,
      8.0: 92,
      7.5: 90,
      7.0: 88,
      6.5: 86,
      6.0: 84
    },
    2: {
      10.0: 97,
      9.5: 96,
      9.0: 94,
      8.5: 92,
      8.0: 90,
      7.5: 88,
      7.0: 86,
      6.5: 84,
      6.0: 82
    },
    3: {
      10.0: 95,
      9.5: 94,
      9.0: 92,
      8.5: 90,
      8.0: 88,
      7.5: 86,
      7.0: 84,
      6.5: 82,
      6.0: 80
    },
    4: {
      10.0: 93,
      9.5: 92,
      9.0: 90,
      8.5: 88,
      8.0: 86,
      7.5: 84,
      7.0: 82,
      6.5: 80,
      6.0: 78
    },
    5: {
      10.0: 91,
      9.5: 90,
      9.0: 88,
      8.5: 86,
      8.0: 84,
      7.5: 82,
      7.0: 80,
      6.5: 78,
      6.0: 76
    },
    6: {
      10.0: 89,
      9.5: 88,
      9.0: 86,
      8.5: 84,
      8.0: 82,
      7.5: 80,
      7.0: 78,
      6.5: 76,
      6.0: 74
    },
    7: {
      10.0: 87,
      9.5: 86,
      9.0: 84,
      8.5: 82,
      8.0: 80,
      7.5: 78,
      7.0: 76,
      6.5: 74,
      6.0: 72
    },
    8: {
      10.0: 85,
      9.5: 84,
      9.0: 82,
      8.5: 80,
      8.0: 78,
      7.5: 76,
      7.0: 74,
      6.5: 72,
      6.0: 70
    },
    9: {
      10.0: 83,
      9.5: 82,
      9.0: 80,
      8.5: 78,
      8.0: 76,
      7.5: 74,
      7.0: 72,
      6.5: 70,
      6.0: 68
    },
    10: {
      10.0: 81,
      9.5: 80,
      9.0: 78,
      8.5: 76,
      8.0: 74,
      7.5: 72,
      7.0: 70,
      6.5: 68,
      6.0: 66
    },
    11: {
      10.0: 79,
      9.5: 78,
      9.0: 76,
      8.5: 74,
      8.0: 72,
      7.5: 70,
      7.0: 68,
      6.5: 66,
      6.0: 64
    },
    12: {
      10.0: 77,
      9.5: 76,
      9.0: 74,
      8.5: 72,
      8.0: 70,
      7.5: 68,
      7.0: 66,
      6.5: 64,
      6.0: 62
    },
    13: {
      10.0: 75,
      9.5: 74,
      9.0: 72,
      8.5: 70,
      8.0: 68,
      7.5: 66,
      7.0: 64,
      6.5: 62,
      6.0: 60
    },
    14: {
      10.0: 73,
      9.5: 72,
      9.0: 70,
      8.5: 68,
      8.0: 66,
      7.5: 64,
      7.0: 62,
      6.5: 60,
      6.0: 58
    },
    15: {
      10.0: 71,
      9.5: 70,
      9.0: 68,
      8.5: 66,
      8.0: 64,
      7.5: 62,
      7.0: 60,
      6.5: 58,
      6.0: 56
    },
    16: {
      10.0: 69,
      9.5: 68,
      9.0: 66,
      8.5: 64,
      8.0: 62,
      7.5: 60,
      7.0: 58,
      6.5: 56,
      6.0: 54
    },
    17: {
      10.0: 67,
      9.5: 66,
      9.0: 64,
      8.5: 62,
      8.0: 60,
      7.5: 58,
      7.0: 56,
      6.5: 54,
      6.0: 52
    },
    18: {
      10.0: 65,
      9.5: 64,
      9.0: 62,
      8.5: 60,
      8.0: 58,
      7.5: 56,
      7.0: 54,
      6.5: 52,
      6.0: 50
    },
    19: {
      10.0: 63,
      9.5: 62,
      9.0: 60,
      8.5: 58,
      8.0: 56,
      7.5: 54,
      7.0: 52,
      6.5: 50,
      6.0: 48
    },
    20: {
      10.0: 61,
      9.5: 60,
      9.0: 58,
      8.5: 56,
      8.0: 54,
      7.5: 52,
      7.0: 50,
      6.5: 48,
      6.0: 46
    },
  };
  void updateRpeData(String rm, String reps) {
    estimatedRm1.value = rm;
    repsRpe1.value = reps;
  }

  var estimatedRm1 = ''.obs;
  var repsRpe1 = ''.obs;

  RxString rpeValue = '10.0'.obs;
  RxString maxPercentage = '0%'.obs;
  RxString calculatedLoad = '0kg'.obs;
  RxInt selectedReps = 0.obs;
  RxList<int> ft = List<int>.generate(9, (index) => index).obs;
  RxList<int> inch = List<int>.generate(12, (index) => index).obs;
  RxList<int> cm = List<int>.generate(274, (index) => index).obs;
  RxString selectedHeightUnit = "ft.in".obs;

  double calculatePercentage(int reps, double rpe) {
    if (rpeChart.containsKey(reps) && rpeChart[reps]!.containsKey(rpe)) {
      return rpeChart[reps]![rpe]!;
    }
    return 0.0;
  }

  double calculateLoad(double percentage, double estimated1RM) {
    return (percentage / 100) * estimated1RM;
  }
}
