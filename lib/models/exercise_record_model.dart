class ExerciseRecordModel {
  String id;
  String user;
  String exercise;
  double best1RM;
  double maxWeight;
  double maxVolume;
  double maxDistance;
  double maxTime;
  double maxPace;
  double maxTUT;
  List<ExerciseSet> sets;

  ExerciseRecordModel({
    this.id = "",
    required this.user,
    required this.exercise,
    this.best1RM = 0.0,
    this.maxWeight = 0.0,
    this.maxVolume = 0.0,
    this.maxDistance = 0.0,
    this.maxTime = 0.0,
    this.maxPace = 0.0,
    this.maxTUT = 0.0,
    this.sets = const [],
  });

  ExerciseRecordModel.empty()
      : id = "",
        user = "",
        exercise = "",
        best1RM = 0.0,
        maxWeight = 0.0,
        maxVolume = 0.0,
        maxDistance = 0.0,
        maxTime = 0.0,
        maxPace = 0.0,
        maxTUT = 0.0,
        sets = [];

  ExerciseRecordModel copyWith({
    String? id,
    String? user,
    String? exercise,
    double? best1RM,
    double? maxWeight,
    double? maxVolume,
    double? maxDistance,
    double? maxTime,
    double? maxPace,
    double? maxTUT,
    List<ExerciseSet>? sets,
  }) {
    return ExerciseRecordModel(
      id: id ?? this.id,
      user: user ?? this.user,
      exercise: exercise ?? this.exercise,
      best1RM: best1RM ?? this.best1RM,
      maxWeight: maxWeight ?? this.maxWeight,
      maxVolume: maxVolume ?? this.maxVolume,
      maxDistance: maxDistance ?? this.maxDistance,
      maxTime: maxTime ?? this.maxTime,
      maxPace: maxPace ?? this.maxPace,
      maxTUT: maxTUT ?? this.maxTUT,
      sets: sets ?? this.sets,
    );
  }

  factory ExerciseRecordModel.fromJson(Map<String, dynamic> json) {
    return ExerciseRecordModel(
      id: json['_id'] ?? "",
      user: json['user'] ?? "",
      exercise: json['exercise'] ?? "",
      best1RM: (json['best1RM'] ?? 0.0).toDouble(),
      maxWeight: (json['maxWeight'] ?? 0.0).toDouble(),
      maxVolume: (json['maxVolume'] ?? 0.0).toDouble(),
      maxDistance: (json['maxDistance'] ?? 0.0).toDouble(),
      maxTime: (json['maxTime'] ?? 0.0).toDouble(),
      maxPace: (json['maxPace'] ?? 0.0).toDouble(),
      maxTUT: (json['maxTUT'] ?? 0.0).toDouble(),
      sets: (json['sets'] as List<dynamic>? ?? [])
          .map((e) => ExerciseSet.fromJson(e))
          .toList(),
    );
  }

  Map<String, dynamic> toJson() => {
        '_id': id,
        'user': user,
        'exercise': exercise,
        'best1RM': best1RM,
        'maxWeight': maxWeight,
        'maxVolume': maxVolume,
        'maxDistance': maxDistance,
        'maxTime': maxTime,
        'maxPace': maxPace,
        'maxTUT': maxTUT,
        'sets': sets.map((e) => e.toJson()).toList(),
      };

  @override
  String toString() {
    return 'ExerciseRecordModel(id: $id, user: $user, exercise: $exercise, best1RM: $best1RM, maxWeight: $maxWeight, maxVolume: $maxVolume, maxDistance: $maxDistance, maxTime: $maxTime, maxPace: $maxPace, maxTUT: $maxTUT, sets: $sets)';
  }
}

class ExerciseSet {
  DateTime date;
  double? oneRM;
  double? volume;
  double? weight;
  int? min;
  int? reps;
  double? distance;
  double? tut;

  ExerciseSet({
    DateTime? date,
    this.oneRM,
    this.volume,
    this.weight,
    this.min,
    this.reps,
    this.distance,
    this.tut,
  }) : date = date ?? DateTime.now();

  factory ExerciseSet.fromJson(Map<String, dynamic> json) {
    return ExerciseSet(
      date: DateTime.parse(json['date']),
      oneRM: json['oneRM']?.toDouble(),
      volume: json['volume']?.toDouble(),
      weight: json['weight']?.toDouble(),
      min: json['min']?.toInt(),
      reps: json['reps']?.toInt(),
      distance: json['distance']?.toDouble(),
      tut: json['tut']?.toDouble(),
    );
  }

  Map<String, dynamic> toJson() => {
        'date': date.toIso8601String(),
        'oneRM': oneRM,
        'volume': volume,
        'weight': weight,
        'min': min,
        'reps': reps,
        'distance': distance,
        'tut': tut,
      };

  @override
  String toString() {
    return 'ExerciseSet(date: $date, oneRM: $oneRM, volume: $volume, weight: $weight, min: $min, reps: $reps, distance: $distance, tut: $tut)';
  }
}

