import 'package:bo_sand/models/exercise_model.dart';

class ProgramModel {
  String programId = "";
  String gender = "";
  String gymGoal = "";
  String workoutPreference = "";
  String workoutSplit = "";
  int noOfDays = 0;
  String addedBy = "";
  String name = "Unknown Program";
  String description = "";
  int durationWeeks = 0;
  List<WorkoutModel> workouts = [];

  ProgramModel.empty();

  ProgramModel({
    required this.programId,
    required this.gender,
    required this.gymGoal,
    required this.workoutPreference,
    required this.workoutSplit,
    required this.noOfDays,
    required this.addedBy,
    required this.name,
    required this.description,
    required this.durationWeeks,
    required this.workouts,
  });

  ProgramModel copyWith({
    String? programId,
    String? gender,
    String? gymGoal,
    String? workoutPreference,
    String? workoutSplit,
    int? noOfDays,
    String? addedBy,
    String? name,
    String? description,
    int? durationWeeks,
    List<WorkoutModel>? workouts,
  }) {
    return ProgramModel(
      programId: programId ?? this.programId,
      gender: gender ?? this.gender,
      gymGoal: gymGoal ?? this.gymGoal,
      workoutPreference: workoutPreference ?? this.workoutPreference,
      workoutSplit: workoutSplit ?? this.workoutSplit,
      noOfDays: noOfDays ?? this.noOfDays,
      addedBy: addedBy ?? this.addedBy,
      name: name ?? this.name,
      description: description ?? this.description,
      durationWeeks: durationWeeks ?? this.durationWeeks,
      workouts: workouts ?? this.workouts,
    );
  }

  ProgramModel.fromJson(Map<String, dynamic> json) {
    programId = json['_id'] ?? json['programId'] ?? programId;
    gender = json['gender'] ?? gender;
    gymGoal = json['gymGoal'] ?? gymGoal;
    workoutPreference = json['workoutPreference'] ?? workoutPreference;
    workoutSplit = json['workoutSplit'] ?? workoutSplit;
    noOfDays = json['noOfDays'] ?? noOfDays;
    addedBy = json['addedBy'] ?? addedBy;
    name = json['name'] ?? name;
    description = json['description'] ?? description;
    durationWeeks = json['durationWeeks'] ?? durationWeeks;
    if (json['days'] != null) {
      workouts = (json['days'] as List)
          .map((e) => WorkoutModel.fromJson(e))
          .toList();
    }
  }

  Map<String, dynamic> toJson() {
    return {
      '_id': programId,
      'gender': gender,
      'gymGoal': gymGoal,
      'workoutPreference': workoutPreference,
      'workoutSplit': workoutSplit,
      'noOfDays': noOfDays,
      'addedBy': addedBy,
      'name': name,
      'description': description,
      'durationWeeks': durationWeeks,
      'days': workouts.map((e) => e.toJson()).toList(),
    };
  }

  @override
  String toString() {
    return 'ProgramModel{programId: $programId, gender: $gender, gymGoal: $gymGoal, workoutPreference: $workoutPreference, workoutSplit: $workoutSplit, noOfDays: $noOfDays, addedBy: $addedBy, name: $name, description: $description, durationWeeks: $durationWeeks, workouts: $workouts}';
  }
}

class WorkoutModel {
  int day = 0;
  List<ExerciseModel> exercises = [];

  WorkoutModel.empty();

  WorkoutModel({
    required this.day,
    required this.exercises,
  });

  WorkoutModel.fromJson(Map<String, dynamic> json) {
    day = json['day'] ?? day;
    if (json['exercises'] != null) {
      exercises = (json['exercises'] as List)
          .map((e) => ExerciseModel.fromJson(e))
          .toList();
    }
  }

  Map<String, dynamic> toJson() {
    return {
      'day': day,
      'exercises': exercises.map((e) => e.toJson()).toList(),
    };
  }
}
