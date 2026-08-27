import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../domain/student_model.dart';
import '../../data/trainer_repository.dart';
import '../../../auth/domain/user_model.dart';

final trainerRepositoryProvider = Provider<TrainerRepository>((ref) {
  return TrainerRepository();
});

final trainerStudentsProvider = FutureProvider.family<List<StudentModel>, String>((ref, trainerId) async {
  final repo = ref.watch(trainerRepositoryProvider);
  return repo.getStudents(trainerId);
});

class TrainerNotifier extends StateNotifier<AsyncValue<void>> {
  final TrainerRepository _repository;
  final Ref _ref;

  TrainerNotifier(this._repository, this._ref) : super(const AsyncValue.data(null));

  Future<void> addStudent(UserModel user, String trainerId) async {
    state = const AsyncValue.loading();
    try {
      await _repository.addStudent(user);
      _ref.invalidate(trainerStudentsProvider(trainerId));
      state = const AsyncValue.data(null);
    } catch (e, st) {
      state = AsyncValue.error(e, st);
    }
  }

  Future<void> removeStudent(String studentId, String trainerId) async {
    state = const AsyncValue.loading();
    try {
      await _repository.removeStudent(studentId);
      _ref.invalidate(trainerStudentsProvider(trainerId));
      state = const AsyncValue.data(null);
    } catch (e, st) {
      state = AsyncValue.error(e, st);
    }
  }
}

final trainerNotifierProvider = StateNotifierProvider<TrainerNotifier, AsyncValue<void>>((ref) {
  final repo = ref.watch(trainerRepositoryProvider);
  return TrainerNotifier(repo, ref);
});
