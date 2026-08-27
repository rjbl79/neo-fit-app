import 'exercise_model.dart';

class RoutineModel {
  final String id;
  final String userId;
  final String name;
  final String description;
  final String dayOfWeek;
  final List<ExerciseModel> exercises;
  final String? createdByRole; // 'user' or 'trainer'

  RoutineModel({
    required this.id,
    required this.userId,
    required this.name,
    required this.description,
    required this.dayOfWeek,
    required this.exercises,
    this.createdByRole = 'user',
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'userId': userId,
      'name': name,
      'description': description,
      'dayOfWeek': dayOfWeek,
      'exercises': exercises.map((e) => e.toMap()).toList(),
      'createdByRole': createdByRole,
    };
  }

  factory RoutineModel.fromMap(Map<String, dynamic> map, String docId) {
    return RoutineModel(
      id: docId,
      userId: map['userId'] ?? '',
      name: map['name'] ?? '',
      description: map['description'] ?? '',
      dayOfWeek: map['dayOfWeek'] ?? 'Lunes',
      exercises: (map['exercises'] as List<dynamic>?)
              ?.map((e) => ExerciseModel.fromMap(e as Map<String, dynamic>, e['id'] ?? ''))
              .toList() ??
          [],
      createdByRole: map['createdByRole'] ?? 'user',
    );
  }
}
