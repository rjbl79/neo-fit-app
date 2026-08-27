import '../domain/progress_log_model.dart';
import '../domain/load_log_model.dart';

class ProgressRepository {
  final List<ProgressLogModel> _mockWeightLogs = [
    ProgressLogModel(id: 'w1', userId: 'usr_mock_001', date: DateTime.now().subtract(const Duration(days: 60)), weightKg: 83.0),
    ProgressLogModel(id: 'w2', userId: 'usr_mock_001', date: DateTime.now().subtract(const Duration(days: 45)), weightKg: 81.5),
    ProgressLogModel(id: 'w3', userId: 'usr_mock_001', date: DateTime.now().subtract(const Duration(days: 30)), weightKg: 80.2),
    ProgressLogModel(id: 'w4', userId: 'usr_mock_001', date: DateTime.now().subtract(const Duration(days: 15)), weightKg: 79.1),
    ProgressLogModel(id: 'w5', userId: 'usr_mock_001', date: DateTime.now(), weightKg: 78.5),
  ];

  final List<LoadLogModel> _mockLoadLogs = [
    // Press de Banca
    LoadLogModel(id: 'l1', userId: 'usr_mock_001', exerciseName: 'Press de Banca', date: DateTime.now().subtract(const Duration(days: 40)), weightKg: 65.0, reps: 10),
    LoadLogModel(id: 'l2', userId: 'usr_mock_001', exerciseName: 'Press de Banca', date: DateTime.now().subtract(const Duration(days: 25)), weightKg: 72.5, reps: 10),
    LoadLogModel(id: 'l3', userId: 'usr_mock_001', exerciseName: 'Press de Banca', date: DateTime.now().subtract(const Duration(days: 10)), weightKg: 80.0, reps: 10),
    // Sentadilla
    LoadLogModel(id: 'l4', userId: 'usr_mock_001', exerciseName: 'Sentadilla con Barra', date: DateTime.now().subtract(const Duration(days: 40)), weightKg: 80.0, reps: 8),
    LoadLogModel(id: 'l5', userId: 'usr_mock_001', exerciseName: 'Sentadilla con Barra', date: DateTime.now().subtract(const Duration(days: 20)), weightKg: 92.5, reps: 8),
    LoadLogModel(id: 'l6', userId: 'usr_mock_001', exerciseName: 'Sentadilla con Barra', date: DateTime.now(), weightKg: 100.0, reps: 8),
  ];

  Future<List<ProgressLogModel>> getWeightHistory(String userId) async {
    await Future.delayed(const Duration(milliseconds: 300));
    return _mockWeightLogs.where((l) => l.userId == userId || userId == 'usr_mock_001').toList();
  }

  Future<void> addWeightLog(ProgressLogModel log) async {
    await Future.delayed(const Duration(milliseconds: 300));
    _mockWeightLogs.add(log);
  }

  Future<List<LoadLogModel>> getLoadHistory(String userId) async {
    await Future.delayed(const Duration(milliseconds: 300));
    return _mockLoadLogs.where((l) => l.userId == userId || userId == 'usr_mock_001').toList();
  }

  Future<void> addLoadLog(LoadLogModel log) async {
    await Future.delayed(const Duration(milliseconds: 300));
    _mockLoadLogs.add(log);
  }
}
