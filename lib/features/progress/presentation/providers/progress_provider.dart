import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../domain/progress_log_model.dart';
import '../domain/load_log_model.dart';
import '../data/progress_repository.dart';

final progressRepositoryProvider = Provider<ProgressRepository>((ref) {
  return ProgressRepository();
});

final weightHistoryProvider = FutureProvider.family<List<ProgressLogModel>, String>((ref, userId) async {
  final repo = ref.watch(progressRepositoryProvider);
  return repo.getWeightHistory(userId);
});

final loadHistoryProvider = FutureProvider.family<List<LoadLogModel>, String>((ref, userId) async {
  final repo = ref.watch(progressRepositoryProvider);
  return repo.getLoadHistory(userId);
});
