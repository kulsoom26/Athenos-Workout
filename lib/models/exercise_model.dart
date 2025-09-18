class ExerciseModel {
  String id;
  String type;
  String name;
  String description;
  double? weightInc;
  String equipment;
  String category;
  List<String> targetMuscleGroup;
  List<String>? synergistMuscleGroup;
  String? force;
  String? mechanics;
  double? met;
  String? gvid;
  String? gvideo;
  String? setup;
  String? startingPosition;
  String? execution;
  String? returnPhase;
  String? tips;
  String? unitsType;
  String? addedBy;
  String? note; 

  ExerciseModel({
    this.id = "",
    required this.type,
    required this.name,
    this.description = "",
    this.weightInc,
    required this.equipment,
    required this.category,
    this.targetMuscleGroup = const [],
    this.synergistMuscleGroup,
    this.force,
    this.mechanics,
    this.met,
    this.gvid,
    this.gvideo,
    this.setup,
    this.startingPosition,
    this.execution,
    this.returnPhase,
    this.tips,
    this.unitsType,
    this.addedBy,
    this.note,
  });

  ExerciseModel.empty()
      : id = "",
        type = "",
        name = "UnNamed",
        description = "",
        equipment = "",
        category = "",
        targetMuscleGroup = [],
        note = "";

  ExerciseModel copyWith({
    String? id,
    String? type,
    String? name,
    String? description,
    double? weightInc,
    String? equipment,
    String? category,
    List<String>? targetMuscleGroup,
    List<String>? synergistMuscleGroup,
    String? force,
    String? mechanics,
    double? met,
    String? gvid,
    String? gvideo,
    String? setup,
    String? startingPosition,
    String? execution,
    String? returnPhase,
    String? tips,
    String? unitsType,
    String? addedBy,
    String? note, 
  }) {
    return ExerciseModel(
      id: id ?? this.id,
      type: type ?? this.type,
      name: name ?? this.name,
      description: description ?? this.description,
      weightInc: weightInc ?? this.weightInc,
      equipment: equipment ?? this.equipment,
      category: category ?? this.category,
      targetMuscleGroup: targetMuscleGroup ?? this.targetMuscleGroup,
      synergistMuscleGroup: synergistMuscleGroup ?? this.synergistMuscleGroup,
      force: force ?? this.force,
      mechanics: mechanics ?? this.mechanics,
      met: met ?? this.met,
      gvid: gvid ?? this.gvid,
      gvideo: gvideo ??  this.gvideo,
      setup: setup ?? this.setup,
      startingPosition: startingPosition ?? this.startingPosition,
      execution: execution ?? this.execution,
      returnPhase: returnPhase ?? this.returnPhase,
      tips: tips ?? this.tips,
      unitsType: unitsType?? this.unitsType,
      addedBy: addedBy ?? this.addedBy,
      note: note ?? this.note, 
    );
  }

  ExerciseModel.fromJson(Map<String, dynamic> json)
      : id = json['_id'] ?? "",
        type = json['type'] ?? "",
        name = json['name'] ?? "UnNamed",
        description = json['description'] ?? "",
        weightInc = json['weightInc']?.toDouble(),
        equipment = json['equipment'] ?? "",
        category = json['category'] ?? "",
        targetMuscleGroup = List<String>.from(json['targetMuscleGroup'] ?? []),
        synergistMuscleGroup = json['synergistMuscleGroup'] != null
            ? List<String>.from(json['synergistMuscleGroup'])
            : null,
        force = json['force'],
        mechanics = json['mechanics'],
        met = json['met']?.toDouble(),
        gvid = json['gvid'] ?? "",
        gvideo = json['gvideo'] ?? "",
        setup = json['setup'],
        startingPosition = json['startingPosition'],
        execution = json['execution'],
        returnPhase = json['return'],
        unitsType = json['unitsType'] ?? "",
        tips = json['tips'],
        addedBy = json['addedBy'],
        note = json['note'];

  Map<String, dynamic> toJson() => {
        '_id': id,
        'type': type,
        'name': name,
        'description': description,
        'weightInc': weightInc,
        'equipment': equipment,
        'category': category,
        'targetMuscleGroup': targetMuscleGroup,
        'synergistMuscleGroup': synergistMuscleGroup,
        'force': force,
        'mechanics': mechanics,
        'met': met,
        'gvid': gvid,
        'gvideo':gvideo,
        'setup': setup,
        'startingPosition': startingPosition,
        'execution': execution,
        'return': returnPhase,
        'tips': tips,
        'addedBy': addedBy,
        'unitsType': unitsType,
        'note': note,
      };

  @override
  String toString() {
    return 'ExerciseModel(id: $id, type: $type, name: $name, description: $description, equipment: $equipment, category: $category, note: $note)';
  }
}