class WorkoutSummaryModel {
  String userId;
  double totalWeightLifted;
  double totalDistanceCovered;
  double totalCaloriesBurned;
  double totalDuration;
  int noOfPRBreak;
  double lastPRWeight;
  double strengthGained;

  WorkoutSummaryModel({
    required this.userId,
    this.totalWeightLifted = 0,
    this.totalDistanceCovered = 0, 
    this.totalCaloriesBurned = 0,
    this.totalDuration = 0,
    this.noOfPRBreak = 0,
    this.lastPRWeight = 0,
    this.strengthGained = 0,
  });

  WorkoutSummaryModel.fromJson(Map<String, dynamic> json)
      : userId = json['user'],
        totalWeightLifted = (json['totalWeightLifted'] ?? 0).toDouble(),
        totalDistanceCovered = (json['totalDistanceCovered'] ?? 0).toDouble(), // ✅ Added
        totalCaloriesBurned = (json['totalCaloriesBurned'] ?? 0).toDouble(),
        totalDuration = (json['totalDuration'] ?? 0).toDouble(),
        noOfPRBreak = json['noOfPRBreak'] ?? 0,
        lastPRWeight = (json['lastPRWeight'] ?? 0).toDouble(),
        strengthGained = (json['strengthGained'] ?? 0).toDouble();

  Map<String, dynamic> toJson() {
    return {
      'user': userId,
      'totalWeightLifted': totalWeightLifted,
      'totalDistanceCovered': totalDistanceCovered, 
      'totalCaloriesBurned': totalCaloriesBurned,
      'totalDuration': totalDuration,
      'noOfPRBreak': noOfPRBreak,
      'lastPRWeight': lastPRWeight,
      'strengthGained': strengthGained,
    };
  }

  @override
  String toString() {
    return 'WorkoutSummaryModel(userId: $userId, totalWeightLifted: $totalWeightLifted, totalDistanceCovered: $totalDistanceCovered, totalCaloriesBurned: $totalCaloriesBurned, totalDuration: $totalDuration, noOfPRBreak: $noOfPRBreak, lastPRWeight: $lastPRWeight, strengthGained: $strengthGained)';
  }
}
