import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../app/theme/app_colors.dart';
import '../../../../app/theme/app_typography.dart';
import '../../../../core/widgets/glass_card.dart';
import '../../../../core/widgets/custom_button.dart';
import '../domain/routine_model.dart';
import '../domain/exercise_model.dart';
import '../providers/routines_provider.dart';
import 'exercise_form_screen.dart';

class RoutineDetailScreen extends ConsumerWidget {
  final RoutineModel routine;

  const RoutineDetailScreen({super.key, required this.routine});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(routine.name),
        actions: [
          IconButton(
            icon: const Icon(Icons.add_rounded, color: AppColors.primary),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => ExerciseFormScreen(routine: routine),
                ),
              );
            },
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // Routine Overview Card
            GlassCard(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(routine.name, style: AppTypography.titleLarge),
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                        decoration: BoxDecoration(
                          color: AppColors.primary.withOpacity(0.2),
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Text(
                          routine.dayOfWeek,
                          style: const TextStyle(color: AppColors.primary, fontWeight: FontWeight.bold, fontSize: 12),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 6),
                  Text(routine.description, style: AppTypography.bodyMedium),
                ],
              ),
            ),
            const SizedBox(height: 16),

            Text('Ejercicios de la Sesión', style: AppTypography.titleMedium),
            const SizedBox(height: 12),

            if (routine.exercises.isEmpty)
              const GlassCard(
                child: Center(
                  child: Padding(
                    padding: EdgeInsets.all(16.0),
                    child: Text('No hay ejercicios agregados en esta rutina.'),
                  ),
                ),
              )
            else
              ListView.builder(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                itemCount: routine.exercises.length,
                itemBuilder: (context, index) {
                  final exercise = routine.exercises[index];
                  return GlassCard(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(exercise.name, style: AppTypography.titleMedium),
                            IconButton(
                              icon: const Icon(Icons.edit_outlined, size: 20, color: AppColors.textSecondary),
                              onPressed: () {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (_) => ExerciseFormScreen(routine: routine, exercise: exercise),
                                  ),
                                );
                              },
                            ),
                          ],
                        ),
                        const SizedBox(height: 10),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceAround,
                          children: [
                            _ExerciseStatTile('Series', '${exercise.sets}', Icons.repeat_rounded),
                            _ExerciseStatTile('Reps', '${exercise.reps}', Icons.numbers_rounded),
                            _ExerciseStatTile('Carga', '${exercise.weightKg} kg', Icons.fitness_center_rounded),
                            _ExerciseStatTile('Descanso', '${exercise.restSeconds}s', Icons.timer_outlined),
                          ],
                        ),
                        if (exercise.notes != null && exercise.notes!.isNotEmpty) ...[
                          const SizedBox(height: 12),
                          Container(
                            padding: const EdgeInsets.all(10),
                            decoration: BoxDecoration(
                              color: AppColors.surface,
                              borderRadius: BorderRadius.circular(8),
                            ),
                            child: Row(
                              children: [
                                const Icon(Icons.info_outline, size: 16, color: AppColors.accent),
                                const SizedBox(width: 8),
                                Expanded(
                                  child: Text(
                                    exercise.notes!,
                                    style: AppTypography.bodyMedium.copyWith(fontSize: 12),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ],
                    ),
                  );
                },
              ),

            const SizedBox(height: 20),
            CustomButton(
              text: 'AGREGAR EJERCICIO',
              icon: Icons.add,
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => ExerciseFormScreen(routine: routine),
                  ),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}

class _ExerciseStatTile extends StatelessWidget {
  final String label;
  final String value;
  final IconData icon;

  const _ExerciseStatTile(this.label, this.value, this.icon);

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Icon(icon, size: 18, color: AppColors.primary),
        const SizedBox(height: 4),
        Text(value, style: AppTypography.titleMedium.copyWith(fontSize: 14)),
        Text(label, style: AppTypography.statLabel),
      ],
    );
  }
}
