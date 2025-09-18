import 'dart:async';
import 'dart:developer';
import 'package:bo_sand/models/exercise_model.dart';
import 'package:bo_sand/models/exercise_record_model.dart';
import 'package:bo_sand/models/user_model.dart';
import 'package:bo_sand/models/user_program_model.dart';
import 'package:bo_sand/models/workout_summary_model.dart';
import 'package:bo_sand/utils/app_colors.dart';
import 'package:bo_sand/utils/app_images.dart';
import 'package:bo_sand/utils/app_styles.dart';
import 'package:bo_sand/views/custom_widgets/custom_button.dart';
import 'package:bo_sand/views/custom_widgets/custom_snackbar.dart';
import 'package:bo_sand/views/screens/home/controller/home_controller.dart';
import 'package:bo_sand/web_services/auth_services.dart';
import 'package:bo_sand/web_services/exercise_services.dart';
import 'package:bo_sand/web_services/program_services.dart';
import 'package:bo_sand/web_services/statistics_services.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:just_audio/just_audio.dart';

class WorkoutController extends GetxController {
  var isLoading = false.obs;
  Rx<UserModel> currentUser = Rx<UserModel>(UserModel.empty());

  final AuthService _service = AuthService();
  final _audioPlayer = AudioPlayer();
  HomeController cont = Get.put(HomeController());
  Rxn<UserProgramModel> userProgram = Rxn<UserProgramModel>();
  final ProgramServices _programServices = ProgramServices();
  final StatisticsServices _statisticService = StatisticsServices();
  final ExerciseServices _exerciseService = ExerciseServices();
  Future<void> fetchUserProgram() async {
    try {
      var response = await _programServices.getUserAssignedProgram();
      if (response != null) {
        userProgram.value = UserProgramModel.fromJson(response.toJson());
      } else {
        showCustomSnackbar("Error", "No program found");
      }
    } catch (e) {
      showCustomSnackbar("Error", e.toString());
    }
  }

  RxList<ExerciseDayModel> incompleteExercises = <ExerciseDayModel>[].obs;
  RxList<Map<String, dynamic>> incompleteExercisesWithIndex =
      <Map<String, dynamic>>[].obs;
  int day = 0;
  int indexPassed = 0;

  Future<void> setIncompleteExercisesAtIndex(int index) async {
    try {
      isLoading(true);
      indexPassed = index;
      userProgram.value = null;
      incompleteExercises.clear();
      incompleteExercisesWithIndex.clear();
      await fetchUserProgram();

      if (userProgram.value != null && userProgram.value!.days.isNotEmpty) {
        DayModel selectedDay = userProgram.value!.days[index];
        day = selectedDay.day;
        incompleteExercises.value = selectedDay.exercises;

        await initializeControllers(incompleteExercises);

        incompleteExercisesWithIndex.value = selectedDay.exercises
            .asMap()
            .entries
            .map((entry) => {
                  'index': entry.key,
                  'exercise': entry.value,
                })
            .toList();

        final firstIncomplete = selectedDay.exercises.firstWhere(
          (exercise) => !exercise.completed,
          orElse: () => selectedDay.exercises.first,
        );

        String mechanics = firstIncomplete.exercise.mechanics ?? "Compound";
        print(mechanics);

        startCountdown(mechanics);
        initSelectedTabs();
        initCollapseTab();
        isLoading(false);
      } else {
        isLoading(false);
        showCustomSnackbar("Error", "No program or exercises found");
      }
    } catch (e) {
      isLoading(false);
      showCustomSnackbar("Error", e.toString());
    }
  }

  Future<void> completeSet({
    required int dayIndex,
    required int exerciseIndex,
    required int setIndex,
    double? weight,
    int? reps,
    int? min,
    double? distance,
    required List<dynamic> allSets,
  }) async {
    try {
      Get.dialog(
        const Center(child: CircularProgressIndicator()),
        barrierDismissible: false,
      );

      final response = await _programServices.completeSet(
        dayIndex: dayIndex,
        exerciseIndex: exerciseIndex,
        setIndex: setIndex,
        weight: weight,
        reps: reps,
        min: min,
        distance: distance,
      );

      if (response is String && response.contains('Failed')) {
        Get.back();
        showCustomSnackbar('Error', response);
      } else {
        setIncompleteExercisesAtIndex(indexPassed);
        cont.fetchUserProgram();
        Get.back();
      }
    } catch (e) {
      log('🚨 Error in completeSet: $e');
      Get.back();
      showCustomSnackbar('Error', 'Something went wrong. Please try again.');
    }
  }

  void handleSetCompletion({
    required int dayIndex,
    required int exerciseIndex,
    required int setIndex,
    required int additionalIndex,
    required List<dynamic> allSets,
    required String unitType,
    required Map<String, TextEditingController> textControllers,
    required List<ExerciseDayModel> incompleteExercises,
  }) async {
    try {
      print('📦 Unit Type: $unitType');

      final weightText = textControllers['$additionalIndex-$setIndex-weight']
          ?.text
          .replaceAll(' kg', '')
          .replaceAll(' km', '')
          .trim();
      final repsOrMinsText = textControllers['$additionalIndex-$setIndex-reps']
          ?.text
          .replaceAll(' Reps', '')
          .replaceAll(' Mins', '')
          .trim();

      final weightValue = double.tryParse(weightText ?? "0") ?? 0.0;
      final repsOrMinsValue = int.tryParse(repsOrMinsText ?? "0") ?? 0;

      int reps = 0;
      int mins = 0;
      double distance = 0;

      switch (unitType) {
        case 'WR':
          reps = repsOrMinsValue;
          break;
        case 'WT':
          mins = repsOrMinsValue;
          break;
        case 'DT':
          mins = repsOrMinsValue;
          distance = weightValue;
          break;
        default:
          break;
      }

      log('🚀 Parsed repsOrMinsText: $repsOrMinsText');
      log('🚀 reps: $reps | mins: $mins | distance: $distance');
      log('🏋️ Weight Value: $weightValue');
      log('👉 Set Index: $setIndex');
      log('🔥 Exercise Index: $exerciseIndex');
      log('📅 Day Index: $dayIndex');
      log('✅ All Sets Length: ${allSets.length}');
      log('🏁 All Sets Data: ${allSets.toString()}');

      await completeSet(
        dayIndex: dayIndex - 1,
        exerciseIndex: exerciseIndex,
        setIndex: setIndex,
        weight: unitType == "DT" ? 0 : weightValue,
        reps: reps,
        min: mins,
        distance: unitType == "DT" ? weightValue : distance,
        allSets: allSets,
      );
    } catch (e) {
      log('🚨 Error in handleSetCompletion: $e');
    }
  }

  RxList<RxString> selectedTabs = <RxString>[].obs;
  void initSelectedTabs() {
    selectedTabs.value =
        List.generate(incompleteExercises.length, (_) => 'CALVES'.obs);
    log(selectedTabs.value.toString());
  }

  RxList<RxBool> collapseTab = <RxBool>[].obs;
  void initCollapseTab() {
    collapseTab.value =
        List.generate(incompleteExercises.length, (_) => false.obs);
    log(collapseTab.value.toString());
  }

  TextEditingController searchController = TextEditingController();
  RxString selected2 = 'All'.obs;
  RxInt elapsedSeconds = 0.obs;
  Timer? _timer;

  void startCountdown(String mechanicsType) {
    _timer?.cancel();

    print(mechanicsType);

    if (mechanicsType == 'Compound') {
      elapsedSeconds.value = 165;
    } else if (mechanicsType == 'Isolation') {
      elapsedSeconds.value = 75;
    } else {
      elapsedSeconds.value = 60;
    }

    _timer = Timer.periodic(const Duration(seconds: 1), (timer) async {
      if (elapsedSeconds.value > 0) {
        elapsedSeconds.value--;

        if (elapsedSeconds.value == 7) {
          await playCountdownAudio();
        }
      } else {
        timer.cancel();
        onCountdownComplete();
      }
    });
  }

  void stopTimer() {
    _timer?.cancel();
  }

  void onCountdownComplete() {
    print("Countdown completed!");
  }

  String get timerText {
    final minutes = (elapsedSeconds.value ~/ 60).toString().padLeft(2, '0');
    final seconds = (elapsedSeconds.value % 60).toString().padLeft(2, '0');
    return '$minutes:$seconds';
  }

  Future<void> playCountdownAudio() async {
    try {
      await _audioPlayer.setAsset('assets/countdown_audio.mp3');
      await _audioPlayer.play();
    } catch (e) {
      print("Audio play error: $e");
    }
  }

  var textControllers = <String, TextEditingController>{}.obs;
  Future<void> initializeControllers(List<ExerciseDayModel> exercises) async {
    showNotesList.clear();
    notesControllers.clear();

    for (var j = 0; j < exercises.length; j++) {
      final exercise = exercises[j].exercise;
      final sets = exercises[j].sets;
      final unitType = exercise.unitsType;

      showNotesList.add(false.obs);
      notesControllers.add(
        TextEditingController(text: exercise.note ?? ""),
      );

      for (var i = 0; i < sets.length; i++) {
        final set = sets[i];
        final weightKey = '$j-$i-weight';
        final repsKey = '$j-$i-reps';

        switch (unitType) {
          case "WR":
            textControllers[weightKey] = TextEditingController(
              text: '${(set.weight ?? 0).toInt()} kg',
            );
            textControllers[repsKey] = TextEditingController(
              text: '${set.reps ?? 0} Reps',
            );
            break;

          case "WT":
            textControllers[weightKey] = TextEditingController(
              text: '${(set.weight ?? 0).toInt()} kg',
            );
            textControllers[repsKey] = TextEditingController(
              text: '${set.min ?? 0} Mins',
            );
            break;

          case "DT":
            textControllers[weightKey] = TextEditingController(
              text: '${(set.distance ?? 0).toInt()} km',
            );
            textControllers[repsKey] = TextEditingController(
              text: '${set.min ?? 0} Mins',
            );
            break;

          default:
            textControllers[weightKey] = TextEditingController(text: '');
            textControllers[repsKey] = TextEditingController(text: '');
        }
      }
    }
  }

  Future<void> handleAddSet(int dayIndex, int exerciseIndex) async {
    try {
      var response = await _programServices.addSet(
          dayIndex: dayIndex, exerciseIndex: exerciseIndex);
      if (response is String && response.contains("Failed")) {
        showCustomSnackbar("Error", response);
      } else {
        showCustomSnackbar("Success", "Set added successfully!",
            backgroundColor: kGreenColor1);
        setIncompleteExercisesAtIndex(indexPassed);
      }
    } catch (e) {
      showCustomSnackbar("Error", "Unexpected error: $e");
    }
  }

  Future<void> handleRemoveSet(int dayIndex, int exerciseIndex) async {
    try {
      var response = await _programServices.removeSet(
          dayIndex: dayIndex, exerciseIndex: exerciseIndex);
      if (response is String && response.contains("Failed")) {
        showCustomSnackbar("Error", response);
      } else {
        showCustomSnackbar("Success", "Set removed successfully!",
            backgroundColor: kGreenColor1);
        setIncompleteExercisesAtIndex(indexPassed);
      }
    } catch (e) {
      showCustomSnackbar("Error", "Unexpected error: $e");
    }
  }

  Future<void> handleRemoveExercise(int dayIndex, int exerciseIndex) async {
    try {
      var response = await _exerciseService.removeExercise(
          dayIndex: dayIndex, exerciseIndex: exerciseIndex);
      if (response is String && response.contains("Failed")) {
        showCustomSnackbar("Error", response);
      } else {
        showCustomSnackbar("Success", "Exercise removed successfully!",
            backgroundColor: kGreenColor1);
        setIncompleteExercisesAtIndex(indexPassed);
        cont.fetchUserProgram();
      }
    } catch (e) {
      showCustomSnackbar("Error", "Unexpected error: $e");
    }
  }

  Future<void> handleCompleteDay(int dayIndex, BuildContext context) async {
    try {
      var response = await _programServices.completeDay(dayIndex: dayIndex);
      if (response is String && response.contains("Failed")) {
        showCustomSnackbar("Error", response);
      } else {
        cont.fetchUserProgram();
        fetchWorkoutSummary(context);
      }
    } catch (e) {
      showCustomSnackbar("Error", "Unexpected error: $e");
    }
  }

  RxList<WorkoutSummaryModel> workoutSummaryList = <WorkoutSummaryModel>[].obs;

  Future<void> fetchWorkoutSummary(BuildContext context) async {
    try {
      var response = await _statisticService.getWorkoutSummary();

      log(response.toString());
      if (response != null && response['workoutSummary'] != true) {
        var summaryData = response['workoutSummary'];

        workoutSummaryList.clear();
        workoutSummaryList.add(
          WorkoutSummaryModel.fromJson(summaryData),
        );

        log(summaryData.toString());
        summary(context);
      } else {
        showCustomSnackbar("Error", "Failed to fetch workout summary");
      }
    } catch (e) {
      showCustomSnackbar("Error", "Failed to fetch data: $e");
    }
  }

  void summary(BuildContext context) {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (BuildContext context) {
        return AlertDialog(
          backgroundColor: kSecondaryColor,
          contentPadding: EdgeInsets.symmetric(
              horizontal: getWidth(15), vertical: getHeight(20)),
          icon: Row(
            children: [
              const Spacer(),
              Text(
                'Workout Summary',
                style: AppStyles.normalTextStyle()
                    .copyWith(fontSize: 15.sp, fontWeight: FontWeight.w600),
              ),
              const Spacer(),
              GestureDetector(
                onTap: () {
                  Get.close(3);
                },
                child: Container(
                  width: getWidth(20),
                  height: getHeight(20),
                  decoration: BoxDecoration(
                    color: kWhiteColor,
                    borderRadius: BorderRadius.circular(11),
                  ),
                  child: Center(
                    child: Icon(
                      Icons.close,
                      color: kSecondaryColor,
                      size: 15.sp,
                    ),
                  ),
                ),
              ),
            ],
          ),
          content: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                const Divider(
                  color: kWhiteColor,
                ),
                SizedBox(
                  height: getHeight(20),
                ),
                Container(
                  width: getWidth(340),
                  padding: const EdgeInsets.all(18),
                  decoration: BoxDecoration(
                      color: kScaffoldColor,
                      borderRadius: BorderRadius.circular(14)),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.start,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Column(
                            mainAxisAlignment: MainAxisAlignment.start,
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'Total Weight',
                                style: AppStyles.normalTextStyle().copyWith(
                                  fontWeight: FontWeight.w600,
                                  fontSize: 14.sp,
                                  color: kWhiteColor,
                                ),
                              ),
                              SizedBox(
                                height: getHeight(7),
                              ),
                              Text(
                                "${workoutSummaryList[0].totalWeightLifted.toInt()} Kg",
                                style: AppStyles.normalTextStyle().copyWith(
                                  fontWeight: FontWeight.w600,
                                  fontSize: 16.sp,
                                  color: kPrimaryColor,
                                ),
                              ),
                            ],
                          ),
                          Image.asset(
                            kSummaryIcon,
                            width: getHeight(30),
                          )
                        ],
                      ),
                      SizedBox(height: getHeight(10)),
                      Text(
                        'Calories Burned',
                        style: AppStyles.normalTextStyle().copyWith(
                          fontWeight: FontWeight.w600,
                          fontSize: 14.sp,
                          color: kWhiteColor,
                        ),
                      ),
                      SizedBox(
                        height: getHeight(7),
                      ),
                      Text(
                        '${workoutSummaryList[0].totalCaloriesBurned.toInt()} kcal',
                        style: AppStyles.normalTextStyle().copyWith(
                          fontWeight: FontWeight.w600,
                          fontSize: 16.sp,
                          color: kPrimaryColor,
                        ),
                      ),
                      SizedBox(height: getHeight(10)),
                      Text(
                        'Workout Duration',
                        style: AppStyles.normalTextStyle().copyWith(
                          fontWeight: FontWeight.w600,
                          fontSize: 14.sp,
                          color: kWhiteColor,
                        ),
                      ),
                      SizedBox(
                        height: getHeight(7),
                      ),
                      Text(
                        '${workoutSummaryList[0].totalDuration.toInt()} minutes',
                        style: AppStyles.normalTextStyle().copyWith(
                          fontWeight: FontWeight.w600,
                          fontSize: 16.sp,
                          color: kPrimaryColor,
                        ),
                      ),
                    ],
                  ),
                ),
                SizedBox(
                  height: getHeight(20),
                ),
                Container(
                  width: getWidth(340),
                  padding: const EdgeInsets.all(18),
                  decoration: BoxDecoration(
                      color: kScaffoldColor,
                      borderRadius: BorderRadius.circular(14)),
                  child: Column(
                    children: [
                      Text(
                        'Personal Records',
                        style: AppStyles.normalTextStyle().copyWith(
                          fontWeight: FontWeight.w600,
                          fontSize: 16.sp,
                          color: kWhiteColor,
                        ),
                      ),
                      SizedBox(
                        height: getHeight(10),
                      ),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Container(
                            width: getWidth(120),
                            padding:
                                EdgeInsets.symmetric(vertical: getHeight(10)),
                            decoration: BoxDecoration(
                              color: kSecondaryColor,
                              borderRadius: BorderRadius.circular(14),
                            ),
                            child: Column(
                              children: [
                                Text(
                                  '${workoutSummaryList[0].noOfPRBreak}',
                                  style: AppStyles.normalTextStyle().copyWith(
                                    fontWeight: FontWeight.w600,
                                    fontSize: 16.sp,
                                    color: kPrimaryColor,
                                  ),
                                ),
                                Text(
                                  'New PRs set',
                                  style: AppStyles.normalTextStyle().copyWith(
                                    fontWeight: FontWeight.w600,
                                    fontSize: 16.sp,
                                    color: kWhiteColor,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          Container(
                            width: getWidth(120),
                            padding:
                                EdgeInsets.symmetric(vertical: getHeight(10)),
                            decoration: BoxDecoration(
                              color: kSecondaryColor,
                              borderRadius: BorderRadius.circular(14),
                            ),
                            child: Column(
                              children: [
                                Text(
                                  '${workoutSummaryList[0].strengthGained}%',
                                  style: AppStyles.normalTextStyle().copyWith(
                                    fontWeight: FontWeight.w600,
                                    fontSize: 16.sp,
                                    color: kWhiteColor,
                                  ),
                                ),
                                Text(
                                  'Strength Gain',
                                  style: AppStyles.normalTextStyle().copyWith(
                                    fontWeight: FontWeight.w600,
                                    fontSize: 16.sp,
                                    color: kWhiteColor,
                                  ),
                                ),
                              ],
                            ),
                          )
                        ],
                      ),
                    ],
                  ),
                ),
                SizedBox(
                  height: getHeight(20),
                ),
                GestureDetector(
                  onTap: () async {
                    Get.close(3);
                  },
                  child: GradientButton(
                    image: "",
                    backgroundColor: kPrimaryColor,
                    borderColor: kPrimaryColor,
                    width: double.infinity,
                    showIcon: false,
                    useSpace: false,
                    height: 44.h,
                    margin: EdgeInsets.symmetric(horizontal: 12.w),
                    useWithExpanded: false,
                    fontStyle: AppStyles.buttonTextStyle(),
                    text: "Finish Workout",
                    borderRadius: 19,
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  @override
  void onClose() {
    stopTimer();
    for (var controller in textControllers.values) {
      controller.dispose();
    }
    for (var controller in notesControllers) {
      controller.dispose();
    }
    super.onClose();
  }

  RxList<ExerciseModel> exercisesList = <ExerciseModel>[].obs;
  RxList<ExerciseModel> filteredList = <ExerciseModel>[].obs;

  Future<void> fetchExercises() async {
    try {
      var response = await _exerciseService.getExercises();
      exercisesList.clear();
      filteredList.clear();
      exercisesList.assignAll(response);
    } catch (e) {
      showCustomSnackbar('Error', 'Failed to load exercises: $e');
    }
  }

  RxList<String> targetMuscles = <String>[
    'All',
    'Chest',
    'Shoulders',
    'Lats',
    'Core',
    'Back',
    'Triceps',
    'Quads',
    'Biceps',
    'Glutes',
    'Forearms',
    'Hamstrings',
    'Traps',
    'Plyometric',
    'Cardio',
    'Calves',
    'Plyo/flex'
  ].obs;

  @override
  void onInit() async {
    super.onInit();
    _service.getUserFromSession().then((onValue) {
      if (onValue is UserModel) {
        currentUser.value = onValue;
      }
    });
    await fetchExercises();
    filterByTargetMuscle('All');
  }

  void filterByTargetMuscle(String targetMuscle) {
    selected2.value = targetMuscle;
    if (targetMuscle == 'All') {
      filteredList.value = exercisesList;
    } else {
      filteredList.value = exercisesList
          .where((exercise) => exercise.category == targetMuscle)
          .toList();
    }
  }

  void searchExercises(String query) {
    if (query.isEmpty) {
      filteredList.value = exercisesList;
    } else {
      filteredList.value = exercisesList
          .where((exercise) =>
              exercise.name.toLowerCase().contains(query.toLowerCase()))
          .toList();
    }
  }

  Future<void> handleAddExercise(
      String name, 
      // String equip,
      String cat, String target) async {
    try {
      Get.dialog(
        const Center(child: CircularProgressIndicator()),
        barrierDismissible: false,
      );
      var response = await _exerciseService.addExercise(
          name: name,
          category: cat,
          // equipment: equip,
          targetMuscleGroup: target);
      if (response is String && response.contains("Failed")) {
        Get.back();
        showCustomSnackbar("Error", response);
      } else {
        Get.back();
        showCustomSnackbar("Success", "Exercise added successfully!",
            backgroundColor: kGreenColor1);

        await fetchExercises();
        selected2.value = "All";
        filteredList();
        exerciseName.clear();
        equipment.value = '';
        targetMuscle.value = '';
        category.value = '';
        Get.close(1);
      }
    } catch (e) {
      Get.back();
      showCustomSnackbar("Error", "Unexpected error: $e");
    }
  }

  Future<void> swapExercise(
      int swapDay, int swapExIndex, String swapExId) async {
    try {
      var response = await _exerciseService.swapExercise(
          dayIndex: swapDay, exerciseIndex: swapExIndex, exerciseId: swapExId);
      if (response is String && response.contains("Failed")) {
        showCustomSnackbar("Error", response);
      } else {
        showCustomSnackbar("Success", "Exercise swapped successfully!",
            backgroundColor: kGreenColor1);

        setIncompleteExercisesAtIndex(indexPassed);
        cont.fetchUserProgram();
        Get.close(1);
      }
    } catch (e) {
      showCustomSnackbar("Error", "Unexpected error: $e");
    }
  }

  RxBool showNotes = false.obs;
  RxList<RxBool> showNotesList = <RxBool>[].obs;
  RxList<TextEditingController> notesControllers =
      <TextEditingController>[].obs;

  TextEditingController exerciseName = TextEditingController();
  RxString targetMuscle = ''.obs;
  RxString category = ''.obs;
  RxString equipment = ''.obs;
  RxString swappingExerciseId = ''.obs;
  RxInt swapDayIndex = 0.obs;
  RxInt swapExerciseIndex = 0.obs;
  RxBool isCustom = false.obs;
  RxInt customDayIndex = 0.obs;
  RxInt customExIndex = 0.obs;

  void setSwapExerciseArguments() {
    final args = Get.arguments;

    if (args != null) {
      if (args.containsKey('dayIndex')) {
        swapDayIndex.value = args['dayIndex'];
      }
      if (args.containsKey('exerciseIndex')) {
        swapExerciseIndex.value = args['exerciseIndex'];
      }
      if (args.containsKey('isCustom')) {
        isCustom.value = args['isCustom'];
      }
      if (args.containsKey('customDayIndex')) {
        customDayIndex.value = args['customDayIndex'];
      }
      if (args.containsKey('customExIndex')) {
        customExIndex.value = args['customExIndex'];
      }
    }
  }

  var exerciseRecord = ExerciseRecordModel.empty().obs;
  var isLoading1 = false.obs;

  Future<void> fetchExerciseRecord(String exerciseId) async {
    try {
      isLoading(true);
      ExerciseRecordModel record =
          await _exerciseService.getExerciseRecord(exerciseId);
      exerciseRecord.value = record;
    } catch (e) {
      showCustomSnackbar("Error", "Failed to fetch exercise record: $e");
    } finally {
      isLoading(false);
    }
  }

  var exerciseInfo = ExerciseModel.empty().obs;
  var isLoadingExercise = false.obs;

  Future<void> fetchExerciseInfo(String exerciseId) async {
    try {
      isLoadingExercise(true);
      ExerciseModel exercise =
          await _exerciseService.getSpecificExercise(exerciseId);
      exerciseInfo.value = exercise;
    } catch (e) {
      showCustomSnackbar("Error", "Failed to fetch exercise info: $e");
    } finally {
      isLoadingExercise(false);
    }
  }

  TextEditingController note = TextEditingController();
  Future<void> handleAddExerciseNote(String exerciseId, String noteAdd) async {
    try {
      Get.dialog(
        const Center(child: CircularProgressIndicator()),
        barrierDismissible: false,
      );
      var response = await _exerciseService.addNoteForExercise(
          exerciseId: exerciseId, note: noteAdd);
      if (response is String) {
        Get.back();
        showCustomSnackbar("Error", response);
      } else {
        Get.back();
        showCustomSnackbar("Success", "Exercise Note added successfully!",
            backgroundColor: kGreenColor1);
      }
    } catch (e) {
      Get.back();
      showCustomSnackbar("Error", "Unexpected error: $e");
    }
  }
}
