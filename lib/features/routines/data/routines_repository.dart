import '../domain/routine_model.dart';
import '../domain/exercise_model.dart';
import '../domain/class_session_model.dart';

class RoutinesRepository {
  final List<RoutineModel> _mockRoutines = [
    RoutineModel(
      id: 'rt_1',
      userId: 'usr_mock_001',
      name: 'Pecho y Tríceps Hipertrofia',
      description: 'Enfoque en fuerza y ganancia muscular',
      dayOfWeek: 'Lunes',
      exercises: [
        ExerciseModel(id: 'ex_1', name: 'Press de Banca Plano', sets: 4, reps: 10, weightKg: 80.0, restSeconds: 90, notes: 'Mantener retracción escapular'),
        ExerciseModel(id: 'ex_2', name: 'Press Inclinado con Mancuernas', sets: 3, reps: 12, weightKg: 28.0, restSeconds: 60),
        ExerciseModel(id: 'ex_3', name: 'Fondos en Paralelas', sets: 3, reps: 12, weightKg: 0.0, restSeconds: 60),
        ExerciseModel(id: 'ex_4', name: 'Extensiones de Tríceps Polea', sets: 4, reps: 15, weightKg: 35.0, restSeconds: 45),
      ],
    ),
    RoutineModel(
      id: 'rt_2',
      userId: 'usr_mock_001',
      name: 'Pierna Completa & Core',
      description: 'Día de cuádriceps, isquios y abdomen',
      dayOfWeek: 'Miércoles',
      exercises: [
        ExerciseModel(id: 'ex_5', name: 'Sentadilla con Barra', sets: 4, reps: 8, weightKg: 100.0, restSeconds: 120),
        ExerciseModel(id: 'ex_6', name: 'Prensa 45 Grados', sets: 4, reps: 12, weightKg: 180.0, restSeconds: 90),
        ExerciseModel(id: 'ex_7', name: 'Peso Muerto Rumano', sets: 3, reps: 10, weightKg: 70.0, restSeconds: 90),
      ],
    ),
  ];

  final List<ClassSessionModel> _mockClasses = [
    ClassSessionModel(
      id: 'cls_1',
      userId: 'usr_mock_001',
      className: 'Spinning High Intensity',
      instructor: 'Profe Lucía',
      dateTime: DateTime.now().add(const Duration(hours: 18)),
      isAttended: false,
    ),
    ClassSessionModel(
      id: 'cls_2',
      userId: 'usr_mock_001',
      className: 'CrossFit WOD Power',
      instructor: 'Coach Marcos',
      dateTime: DateTime.now().subtract(const Duration(days: 1)),
      isAttended: true,
    ),
  ];

  Future<List<RoutineModel>> getRoutines(String userId) async {
    await Future.delayed(const Duration(milliseconds: 300));
    return _mockRoutines.where((r) => r.userId == userId || userId == 'usr_mock_001').toList();
  }

  Future<void> saveRoutine(RoutineModel routine) async {
    await Future.delayed(const Duration(milliseconds: 400));
    final index = _mockRoutines.indexWhere((r) => r.id == routine.id);
    if (index >= 0) {
      _mockRoutines[index] = routine;
    } else {
      _mockRoutines.add(routine);
    }
  }

  Future<void> deleteRoutine(String routineId) async {
    await Future.delayed(const Duration(milliseconds: 300));
    _mockRoutines.removeWhere((r) => r.id == routineId);
  }

  Future<List<ClassSessionModel>> getClasses(String userId) async {
    await Future.delayed(const Duration(milliseconds: 300));
    return _mockClasses.where((c) => c.userId == userId || userId == 'usr_mock_001').toList();
  }

  Future<void> addClassSession(ClassSessionModel classSession) async {
    await Future.delayed(const Duration(milliseconds: 300));
    _mockClasses.add(classSession);
  }

  Future<void> toggleClassAttendance(String classId) async {
    final index = _mockClasses.indexWhere((c) => c.id == classId);
    if (index >= 0) {
      final current = _mockClasses[index];
      _mockClasses[index] = ClassSessionModel(
        id: current.id,
        userId: current.userId,
        className: current.className,
        instructor: current.instructor,
        dateTime: current.dateTime,
        durationMinutes: current.durationMinutes,
        isAttended: !current.isAttended,
      );
    }
  }
}
