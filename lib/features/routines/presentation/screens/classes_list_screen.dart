import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../app/theme/app_colors.dart';
import '../../../../app/theme/app_typography.dart';
import '../../../../core/widgets/glass_card.dart';
import '../../../../core/widgets/custom_button.dart';
import '../../../../core/utils/formatters.dart';
import '../../../auth/presentation/providers/auth_provider.dart';
import '../domain/class_session_model.dart';
import '../providers/routines_provider.dart';

class ClassesListScreen extends ConsumerWidget {
  const ClassesListScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final authState = ref.watch(authStateProvider);
    final userId = authState.user?.id ?? 'usr_mock_001';
    final classesAsync = ref.watch(userClassesProvider(userId));

    return Scaffold(
      appBar: AppBar(
        title: const Text('Clases Gym & Grupales'),
      ),
      body: classesAsync.when(
        data: (classes) {
          if (classes.isEmpty) {
            return const Center(child: Text('No hay clases programadas.'));
          }

          return ListView.builder(
            padding: const EdgeInsets.all(20),
            itemCount: classes.length,
            itemBuilder: (context, index) {
              final cls = classes[index];
              return GlassCard(
                child: Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: cls.isAttended
                            ? AppColors.primary.withOpacity(0.2)
                            : AppColors.surface,
                        shape: BoxShape.circle,
                      ),
                      child: Icon(
                        cls.isAttended ? Icons.check_circle : Icons.directions_bike_rounded,
                        color: cls.isAttended ? AppColors.primary : AppColors.textSecondary,
                        size: 28,
                      ),
                    ),
                    const SizedBox(width: 14),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(cls.className, style: AppTypography.titleMedium),
                          const SizedBox(height: 2),
                          Text(
                            'Instructor: ${cls.instructor}',
                            style: AppTypography.bodyMedium,
                          ),
                          const SizedBox(height: 4),
                          Row(
                            children: [
                              const Icon(Icons.schedule, size: 14, color: AppColors.accent),
                              const SizedBox(width: 4),
                              Text(
                                '${Formatters.formatDate(cls.dateTime)} • ${cls.durationMinutes} min',
                                style: AppTypography.bodyMedium.copyWith(fontSize: 12),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                    IconButton(
                      icon: Icon(
                        cls.isAttended ? Icons.check_box : Icons.check_box_outline_blank,
                        color: cls.isAttended ? AppColors.primary : AppColors.textMuted,
                      ),
                      onPressed: () {
                        ref.read(routinesNotifierProvider.notifier).toggleClass(cls.id, userId);
                      },
                    ),
                  ],
                ),
              );
            },
          );
        },
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (err, _) => Center(child: Text('Error: $err')),
      ),
      floatingActionButton: FloatingActionButton(
        backgroundColor: AppColors.accent,
        child: const Icon(Icons.add_rounded, color: Colors.white),
        onPressed: () => _showAddClassDialog(context, ref, userId),
      ),
    );
  }

  void _showAddClassDialog(BuildContext context, WidgetRef ref, String userId) {
    final classNameController = TextEditingController();
    final instructorController = TextEditingController();

    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        backgroundColor: AppColors.surfaceCard,
        title: Text('Inscribir a Clase', style: AppTypography.titleLarge),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              controller: classNameController,
              decoration: const InputDecoration(labelText: 'Nombre de Clase (ej. CrossFit, Pilates)'),
            ),
            const SizedBox(height: 10),
            TextField(
              controller: instructorController,
              decoration: const InputDecoration(labelText: 'Nombre del Instructor'),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: const Text('Cancelar', style: TextStyle(color: AppColors.textSecondary)),
          ),
          ElevatedButton(
            onPressed: () {
              if (classNameController.text.trim().isNotEmpty) {
                final newClass = ClassSessionModel(
                  id: 'cls_${DateTime.now().millisecondsSinceEpoch}',
                  userId: userId,
                  className: classNameController.text.trim(),
                  instructor: instructorController.text.trim(),
                  dateTime: DateTime.now().add(const Duration(hours: 24)),
                );
                ref.read(routinesRepositoryProvider).addClassSession(newClass);
                ref.invalidate(userClassesProvider(userId));
                Navigator.pop(ctx);
              }
            },
            child: const Text('Guardar'),
          ),
        ],
      ),
    );
  }
}
