import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../app/theme/app_colors.dart';
import '../../../../app/theme/app_typography.dart';
import '../../../../core/widgets/glass_card.dart';
import '../../../../core/widgets/custom_button.dart';
import '../../../../core/widgets/metric_card.dart';
import '../../../routines/presentation/screens/routines_list_screen.dart';
import '../../../progress/presentation/screens/progress_charts_screen.dart';
import '../../../notifications/presentation/screens/send_motivation_dialog.dart';
import '../domain/student_model.dart';
import '../providers/trainer_provider.dart';

class StudentDetailScreen extends ConsumerWidget {
  final StudentModel student;

  const StudentDetailScreen({super.key, required this.student});

  @override
  Widget build(BuildContext context) {
    final u = student.user;

    return Scaffold(
      appBar: AppBar(
        title: Text(u.fullName),
        actions: [
          IconButton(
            icon: const Icon(Icons.send_rounded, color: AppColors.accent),
            tooltip: 'Enviar Mensaje Motivacional',
            onPressed: () {
              showDialog(
                context: context,
                builder: (_) => SendMotivationDialog(recipientUser: u),
              );
            },
          ),
          IconButton(
            icon: const Icon(Icons.delete_outline_rounded, color: AppColors.error),
            onPressed: () {
              ref.read(trainerNotifierProvider.notifier).removeStudent(u.id, u.trainerId ?? 'trn_mock_001');
              Navigator.pop(context);
            },
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // Student Banner
            GlassCard(
              padding: const EdgeInsets.all(20),
              child: Row(
                children: [
                  CircleAvatar(
                    radius: 36,
                    backgroundColor: AppColors.primary.withOpacity(0.2),
                    backgroundImage: u.photoUrl != null ? NetworkImage(u.photoUrl!) : null,
                    child: u.photoUrl == null
                        ? Text(
                            u.firstName[0].toUpperCase(),
                            style: AppTypography.displayMedium.copyWith(color: AppColors.primary),
                          )
                        : null,
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(u.fullName, style: AppTypography.titleLarge),
                        const SizedBox(height: 4),
                        Text(u.email, style: AppTypography.bodyMedium),
                        if (u.phoneNumber != null) ...[
                          const SizedBox(height: 2),
                          Text(u.phoneNumber!, style: AppTypography.bodyMedium.copyWith(fontSize: 12)),
                        ],
                      ],
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16),

            // Physical Metrics
            Text('Ficha del Alumno', style: AppTypography.titleMedium),
            const SizedBox(height: 12),
            Row(
              children: [
                Expanded(
                  child: MetricCard(
                    label: 'Peso Inicial/Actual',
                    value: u.currentWeight != null ? '${u.currentWeight}' : '--',
                    unit: 'kg',
                    icon: Icons.monitor_weight_outlined,
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: MetricCard(
                    label: 'Estatura',
                    value: u.height != null ? '${u.height}' : '--',
                    unit: 'cm',
                    icon: Icons.height_rounded,
                    iconColor: AppColors.accent,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 20),

            // Quick Actions for Trainer
            Text('Gestión & Seguimiento', style: AppTypography.titleMedium),
            const SizedBox(height: 12),

            GlassCard(
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => RoutinesListScreen(targetUserId: u.id),
                  ),
                );
              },
              child: const Row(
                children: [
                  Icon(Icons.fitness_center_rounded, color: AppColors.primary, size: 28),
                  SizedBox(width: 14),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('Rutinas & Ejercicios Asignados', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 15)),
                        Text('Crear o modificar entrenamiento de este alumno', style: TextStyle(color: AppColors.textSecondary, fontSize: 12)),
                      ],
                    ),
                  ),
                  Icon(Icons.arrow_forward_ios_rounded, size: 16, color: AppColors.textMuted),
                ],
              ),
            ),

            GlassCard(
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => ProgressChartsScreen(targetUserId: u.id),
                  ),
                );
              },
              child: const Row(
                children: [
                  Icon(Icons.show_chart_rounded, color: AppColors.accent, size: 28),
                  SizedBox(width: 14),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('Gráficos de Progreso Individual', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 15)),
                        Text('Evolución de peso corporal, medidas y cargas', style: TextStyle(color: AppColors.textSecondary, fontSize: 12)),
                      ],
                    ),
                  ),
                  Icon(Icons.arrow_forward_ios_rounded, size: 16, color: AppColors.textMuted),
                ],
              ),
            ),

            const SizedBox(height: 16),
            CustomButton(
              text: 'ENVIAR MENSAJE MOTIVACIONAL',
              icon: Icons.send_rounded,
              backgroundColor: AppColors.accent,
              textColor: Colors.white,
              onPressed: () {
                showDialog(
                  context: context,
                  builder: (_) => SendMotivationDialog(recipientUser: u),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}
