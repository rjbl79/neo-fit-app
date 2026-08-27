class ExerciseModel {
  final String id;
  final String name;
  final int sets;
  final int reps;
  final double weightKg;
  final int restSeconds;
  final String? notes;

  ExerciseModel({
    required this.id,
    required this.name,
    required this.sets,
    required this.reps,
    required this.weightKg,
    this.restSeconds = 60,
    this.notes,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'name': name,
      'sets': sets,
      'reps': reps,
      'weightKg': weightKg,
      'restSeconds': restSeconds,
      'notes': notes,
    };
  }

  factory ExerciseModel.fromMap(Map<String, dynamic> map, String id) {
    return ExerciseModel(
      id: id,
      name: map['name'] ?? '',
      sets: map['sets'] ?? 3,
      reps: map['reps'] ?? 10,
      weightKg: (map['weightKg'] as num?)?.toDouble() ?? 0.0,
      restSeconds: map['restSeconds'] ?? 60,
      notes: map['notes'],
    );
  }

  ExerciseModel copyWith({
    String? name,
    int? sets,
    int? reps,
    double? weightKg,
    int? restSeconds,
    String? notes,
  }) {
    return ExerciseModel(
      id: id,
      name: name ?? this.name,
      sets: sets ?? this.sets,
      reps: reps ?? this.reps,
      weightKg: weightKg ?? this.weightKg,
      restSeconds: restSeconds ?? this.restSeconds,
      notes: notes ?? this.notes,
    );
  }
}
