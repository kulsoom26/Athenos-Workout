import 'package:bo_sand/models/exercise_model.dart';

class UserProgramModel {
  String userId;
  String? gender;
  String? gymGoal;
  String? workoutPreference;
  String? workoutSplit;
  int noOfDays;
  List<DayModel> days;

  UserProgramModel({
    required this.userId,
    this.gender,
    this.gymGoal,
    this.workoutPreference,
    this.workoutSplit,
    required this.noOfDays,
    this.days = const [],
  });

  UserProgramModel.empty()
      : userId = "",
        gender = null,
        gymGoal = null,
        workoutPreference = null,
        workoutSplit = null,
        noOfDays = 0,
        days = [];

  UserProgramModel.fromJson(Map<String, dynamic> json)
      : userId = json['user'] ?? "",
        gender = json['gender'],
        gymGoal = json['gymGoal'],
        workoutPreference = json['workoutPreference'],
        workoutSplit = json['workoutSplit'],
        noOfDays = json['noOfDays'] ?? 0,
        days = (json['days'] as List?)?.map((e) => DayModel.fromJson(e)).toList() ?? [];

  Map<String, dynamic> toJson() => {
        'user': userId,
        'gender': gender,
        'gymGoal': gymGoal,
        'workoutPreference': workoutPreference,
        'workoutSplit': workoutSplit,
        'noOfDays': noOfDays,
        'days': days.map((day) => day.toJson()).toList(),
      };
}

class DayModel {
  int day;
  String status;
  List<ExerciseDayModel> exercises;

  DayModel({
    required this.day,
    this.status = "not-started",
    this.exercises = const [],
  });

  DayModel.fromJson(Map<String, dynamic> json)
      : day = json['day'] ?? 0,
        status = json['status'] ?? "not-started",
        exercises = (json['exercises'] as List?)?.map((e) => ExerciseDayModel.fromJson(e)).toList() ?? [];

  Map<String, dynamic> toJson() => {
        'day': day,
        'status': status,
        'exercises': exercises.map((e) => e.toJson()).toList(),
      };
}

class ExerciseDayModel {
  ExerciseModel exercise; 
  bool completed;
  List<SetModel> sets;
  String? plan;
  String? note;

  ExerciseDayModel({
    required this.exercise,
    this.completed = false,
    this.sets = const [],
    this.plan,
    this.note,
  });

  ExerciseDayModel.fromJson(Map<String, dynamic> json)
      : exercise = ExerciseModel.fromJson(json['exercise']), 
        completed = json['completed'] ?? false,
        sets = (json['sets'] as List?)?.map((e) => SetModel.fromJson(e)).toList() ?? [],
        plan = json['plan'],
        note = json['note'];

  Map<String, dynamic> toJson() => {
        'exercise': exercise.toJson(),
        'completed': completed,
        'sets': sets.map((set) => set.toJson()).toList(),
        'plan': plan,
        'note': note,
      };
}

class SetModel {
  double? weight;
  int? reps;
  int? min;
  double? distance;
  bool completed;
  bool recordBreaking;

  SetModel({
    this.weight,
    this.reps,
    this.min,
    this.distance,
    this.completed = false,
    this.recordBreaking = false,
  });

  SetModel.fromJson(Map<String, dynamic> json)
      : weight = (json['weight'] as num?)?.toDouble(),
        reps = json['reps'],
        min = json['min'],
        distance = (json['distance'] as num?)?.toDouble(),
        completed = json['completed'] ?? false,
        recordBreaking = json['recordBreaking'] ?? false;

  Map<String, dynamic> toJson() => {
        'weight': weight,
        'reps': reps,
        'min': min,
        'distance': distance,
        'completed': completed,
        'recordBreaking': recordBreaking,
      };
}
