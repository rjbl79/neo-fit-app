class LoadLogModel {
  final String id;
  final String userId;
  final String exerciseName;
  final DateTime date;
  final double weightKg;
  final int reps;

  LoadLogModel({
    required this.id,
    required this.userId,
    required this.exerciseName,
    required this.date,
    required this.weightKg,
    required this.reps,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'userId': userId,
      'exerciseName': exerciseName,
      'date': date.toIso8601String(),
      'weightKg': weightKg,
      'reps': reps,
    };
  }

  factory LoadLogModel.fromMap(Map<String, dynamic> map, String docId) {
    return LoadLogModel(
      id: docId,
      userId: map['userId'] ?? '',
      exerciseName: map['exerciseName'] ?? '',
      date: map['date'] != null ? DateTime.parse(map['date']) : DateTime.now(),
      weightKg: (map['weightKg'] as num?)?.toDouble() ?? 0.0,
      reps: map['reps'] ?? 10,
    );
  }
}
