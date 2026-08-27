import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../domain/routine_model.dart';
import '../domain/class_session_model.dart';
import '../data/routines_repository.dart';

final routinesRepositoryProvider = Provider<RoutinesRepository>((ref) {
  return RoutinesRepository();
});

final userRoutinesProvider = FutureProvider.family<List<RoutineModel>, String>((ref, userId) async {
  final repo = ref.watch(routinesRepositoryProvider);
  return repo.getRoutines(userId);
});

final userClassesProvider = FutureProvider.family<List<ClassSessionModel>, String>((ref, userId) async {
  final repo = ref.watch(routinesRepositoryProvider);
  return repo.getClasses(userId);
});

class RoutinesNotifier extends StateNotifier<AsyncValue<void>> {
  final RoutinesRepository _repository;
  final Ref _ref;

  RoutinesNotifier(this._repository, this._ref) : super(const AsyncValue.data(null));

  Future<void> saveRoutine(RoutineModel routine) async {
    state = const AsyncValue.loading();
    try {
      await _repository.saveRoutine(routine);
      _ref.invalidate(userRoutinesProvider(routine.userId));
      state = const AsyncValue.data(null);
    } catch (e, st) {
      state = AsyncValue.error(e, st);
    }
  }

  Future<void> deleteRoutine(String routineId, String userId) async {
    state = const AsyncValue.loading();
    try {
      await _repository.deleteRoutine(routineId);
      _ref.invalidate(userRoutinesProvider(userId));
      state = const AsyncValue.data(null);
    } catch (e, st) {
      state = AsyncValue.error(e, st);
    }
  }

  Future<void> toggleClass(String classId, String userId) async {
    await _repository.toggleClassAttendance(classId);
    _ref.invalidate(userClassesProvider(userId));
  }
}

final routinesNotifierProvider = StateNotifierProvider<RoutinesNotifier, AsyncValue<void>>((ref) {
  final repo = ref.watch(routinesRepositoryProvider);
  return RoutinesNotifier(repo, ref);
});
