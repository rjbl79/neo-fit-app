import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../app/theme/app_colors.dart';
import '../../../../app/theme/app_typography.dart';
import '../../../../core/widgets/glass_card.dart';
import '../../../../core/widgets/custom_button.dart';
import '../../../auth/presentation/providers/auth_provider.dart';
import '../domain/routine_model.dart';
import '../providers/routines_provider.dart';
import 'routine_detail_screen.dart';

class RoutinesListScreen extends ConsumerWidget {
  final String? targetUserId;

  const RoutinesListScreen({super.key, this.targetUserId});

  @override
  Widget build(BuildContext context) {
    final authState = ref.watch(authStateProvider);
    final userId = targetUserId ?? authState.user?.id ?? 'usr_mock_001';
    final routinesAsync = ref.watch(userRoutinesProvider(userId));

    return Scaffold(
      appBar: AppBar(
        title: const Text('Mis Rutinas & Entrenamientos'),
      ),
      body: routinesAsync.when(
        data: (routines) {
          if (routines.isEmpty) {
            return Center(
              child: Padding(
                padding: const EdgeInsets.all(24.0),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(Icons.fitness_center_rounded, size: 64, color: AppColors.textMuted),
                    const SizedBox(height: 16),
                    Text('No hay rutinas creadas', style: AppTypography.titleLarge),
                    const SizedBox(height: 8),
                    Text(
                      'Comienza agregando tu primera rutina de ejercicios.',
                      textAlign: TextAlign.center,
                      style: AppTypography.bodyMedium,
                    ),
                    const SizedBox(height: 20),
                    CustomButton(
                      text: 'CREAR RUTINA',
                      icon: Icons.add,
                      onPressed: () => _openRoutineForm(context, ref, userId, null),
                    ),
                  ],
                ),
              ),
            );
          }

          return ListView.builder(
            padding: const EdgeInsets.all(20),
            itemCount: routines.length,
            itemBuilder: (context, index) {
              final routine = routines[index];
              return GlassCard(
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => RoutineDetailScreen(routine: routine),
                    ),
                  );
                },
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                          decoration: BoxDecoration(
                            color: AppColors.primary.withOpacity(0.15),
                            borderRadius: BorderRadius.circular(12),
                            border: Border.all(color: AppColors.primary.withOpacity(0.4)),
                          ),
                          child: Text(
                            routine.dayOfWeek.toUpperCase(),
                            style: AppTypography.labelLarge.copyWith(
                              fontSize: 11,
                              color: AppColors.primary,
                            ),
                          ),
                        ),
                        PopupMenuButton<String>(
                          icon: const Icon(Icons.more_vert, color: AppColors.textSecondary),
                          color: AppColors.surfaceCard,
                          onSelected: (val) {
                            if (val == 'edit') {
                              _openRoutineForm(context, ref, userId, routine);
                            } else if (val == 'delete') {
                              ref.read(routinesNotifierProvider.notifier).deleteRoutine(routine.id, userId);
                            }
                          },
                          itemBuilder: (ctx) => [
                            const PopupMenuItem(value: 'edit', child: Text('Editar Rutina')),
                            const PopupMenuItem(value: 'delete', child: Text('Eliminar', style: TextStyle(color: AppColors.error))),
                          ],
                        ),
                      ],
                    ),
                    const SizedBox(height: 10),
                    Text(routine.name, style: AppTypography.titleLarge),
                    const SizedBox(height: 4),
                    Text(routine.description, style: AppTypography.bodyMedium),
                    const SizedBox(height: 14),
                    Row(
                      children: [
                        const Icon(Icons.format_list_bulleted, size: 18, color: AppColors.accent),
                        const SizedBox(width: 6),
                        Text(
                          '${routine.exercises.length} Ejercicios',
                          style: AppTypography.bodyMedium.copyWith(color: AppColors.textPrimary, fontWeight: FontWeight.w600),
                        ),
                        const Spacer(),
                        const Text('Ver detalle →', style: TextStyle(color: AppColors.primary, fontWeight: FontWeight.bold, fontSize: 13)),
                      ],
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
      floatingActionButton: FloatingActionButton.extended(
        backgroundColor: AppColors.primary,
        foregroundColor: Colors.black,
        icon: const Icon(Icons.add_rounded),
        label: const Text('NUEVA RUTINA', style: TextStyle(fontWeight: FontWeight.bold)),
        onPressed: () => _openRoutineForm(context, ref, userId, null),
      ),
    );
  }

  void _openRoutineForm(BuildContext context, WidgetRef ref, String userId, RoutineModel? existing) {
    final nameController = TextEditingController(text: existing?.name ?? '');
    final descController = TextEditingController(text: existing?.description ?? '');
    String selectedDay = existing?.dayOfWeek ?? 'Lunes';

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: AppColors.surfaceCard,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (ctx) => Padding(
        padding: EdgeInsets.only(
          left: 20,
          right: 20,
          top: 24,
          bottom: MediaQuery.of(ctx).viewInsets.bottom + 24,
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(existing != null ? 'Editar Rutina' : 'Crear Nueva Rutina', style: AppTypography.titleLarge),
            const SizedBox(height: 16),
            TextField(
              controller: nameController,
              decoration: const InputDecoration(labelText: 'Nombre de la Rutina (ej. Torso Power)'),
            ),
            const SizedBox(height: 12),
            TextField(
              controller: descController,
              decoration: const InputDecoration(labelText: 'Descripción / Objetivo'),
            ),
            const SizedBox(height: 12),
            DropdownButtonFormField<String>(
              value: selectedDay,
              items: ['Lunes', 'Martes', 'Miércoles', 'Jueves', 'Viernes', 'Sábado', 'Domingo']
                  .map((d) => DropdownMenuItem(value: d, child: Text(d)))
                  .toList(),
              onChanged: (val) {
                if (val != null) selectedDay = val;
              },
              decoration: const InputDecoration(labelText: 'Día de la semana'),
            ),
            const SizedBox(height: 20),
            CustomButton(
              text: 'GUARDAR RUTINA',
              onPressed: () {
                if (nameController.text.trim().isNotEmpty) {
                  final newRoutine = RoutineModel(
                    id: existing?.id ?? 'rt_${DateTime.now().millisecondsSinceEpoch}',
                    userId: userId,
                    name: nameController.text.trim(),
                    description: descController.text.trim(),
                    dayOfWeek: selectedDay,
                    exercises: existing?.exercises ?? [],
                  );
                  ref.read(routinesNotifierProvider.notifier).saveRoutine(newRoutine);
                  Navigator.pop(ctx);
                }
              },
            ),
          ],
        ),
      ),
    );
  }
}
