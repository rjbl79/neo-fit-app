import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../domain/body_measurement_model.dart';
import '../../data/profile_repository.dart';
import '../../../auth/presentation/providers/auth_provider.dart';

final profileRepositoryProvider = Provider<ProfileRepository>((ref) {
  return ProfileRepository();
});

final bodyMeasurementsProvider = FutureProvider.family<List<BodyMeasurementModel>, String>((ref, userId) async {
  final repo = ref.watch(profileRepositoryProvider);
  return repo.getBodyMeasurements(userId);
});

class ProfileNotifier extends StateNotifier<AsyncValue<void>> {
  final ProfileRepository _repository;
  final Ref _ref;

  ProfileNotifier(this._repository, this._ref) : super(const AsyncValue.data(null));

  Future<bool> addMeasurement(BodyMeasurementModel measurement) async {
    state = const AsyncValue.loading();
    try {
      await _repository.addBodyMeasurement(measurement);
      _ref.invalidate(bodyMeasurementsProvider(measurement.userId));
      state = const AsyncValue.data(null);
      return true;
    } catch (e, stack) {
      state = AsyncValue.error(e, stack);
      return false;
    }
  }
}

final profileNotifierProvider = StateNotifierProvider<ProfileNotifier, AsyncValue<void>>((ref) {
  final repo = ref.watch(profileRepositoryProvider);
  return ProfileNotifier(repo, ref);
});
