import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../app/theme/app_colors.dart';
import '../../../../app/theme/app_typography.dart';
import '../../../../core/widgets/glass_card.dart';
import '../../../../core/widgets/metric_card.dart';
import '../../../../core/widgets/custom_button.dart';
import '../../../../core/utils/formatters.dart';
import '../../../auth/presentation/providers/auth_provider.dart';
import '../providers/profile_provider.dart';
import 'edit_profile_screen.dart';

class UserProfileScreen extends ConsumerWidget {
  final String? userId; // If null, loads current authenticated user

  const UserProfileScreen({super.key, this.userId});

  @override
  Widget build(BuildContext context) {
    final authState = ref.watch(authStateProvider);
    final user = authState.user;

    if (user == null) {
      return const Scaffold(
        body: Center(child: Text('Usuario no autenticado')),
      );
    }

    final measurementsAsync = ref.watch(bodyMeasurementsProvider(user.id));

    return Scaffold(
      appBar: AppBar(
        title: const Text('Mi Perfil Fitness'),
        actions: [
          IconButton(
            icon: const Icon(Icons.edit_outlined, color: AppColors.primary),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => EditProfileScreen(user: user)),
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
            // Header Profile Card
            GlassCard(
              padding: const EdgeInsets.all(20),
              child: Row(
                children: [
                  CircleAvatar(
                    radius: 36,
                    backgroundColor: AppColors.primary.withOpacity(0.2),
                    backgroundImage: user.photoUrl != null ? NetworkImage(user.photoUrl!) : null,
                    child: user.photoUrl == null
                        ? Text(
                            user.firstName.isNotEmpty ? user.firstName[0].toUpperCase() : 'U',
                            style: AppTypography.displayMedium.copyWith(color: AppColors.primary),
                          )
                        : null,
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(user.fullName, style: AppTypography.titleLarge),
                        const SizedBox(height: 4),
                        Text(
                          user.email,
                          style: AppTypography.bodyMedium,
                        ),
                        const SizedBox(height: 6),
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                          decoration: BoxDecoration(
                            color: user.role == UserRole.trainer
                                ? AppColors.accent.withOpacity(0.2)
                                : AppColors.primary.withOpacity(0.2),
                            borderRadius: BorderRadius.circular(20),
                          ),
                          child: Text(
                            user.role == UserRole.trainer ? 'ENTRENADOR' : 'ALUMNO',
                            style: AppTypography.labelLarge.copyWith(
                              fontSize: 11,
                              color: user.role == UserRole.trainer
                                  ? AppColors.accent
                                  : AppColors.primary,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16),

            // Key Metrics Grid
            Text('Datos Personales & Físicos', style: AppTypography.titleMedium),
            const SizedBox(height: 12),
            Row(
              children: [
                Expanded(
                  child: MetricCard(
                    label: 'Peso Actual',
                    value: user.currentWeight != null ? user.currentWeight!.toStringAsFixed(1) : '--',
                    unit: 'kg',
                    icon: Icons.monitor_weight_outlined,
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: MetricCard(
                    label: 'Estatura',
                    value: user.height != null ? user.height!.toStringAsFixed(0) : '--',
                    unit: 'cm',
                    icon: Icons.height_rounded,
                    iconColor: AppColors.accent,
                  ),
                ),
              ],
            ),
            Row(
              children: [
                Expanded(
                  child: MetricCard(
                    label: 'Edad',
                    value: user.age != null ? '${user.age}' : '--',
                    unit: 'años',
                    icon: Icons.cake_outlined,
                    iconColor: AppColors.info,
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: MetricCard(
                    label: 'Sexo',
                    value: user.sex ?? '--',
                    icon: Icons.person_outline,
                    iconColor: AppColors.primaryLight,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 20),

            // Body Measurements Section
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text('Medidas Corporales', style: AppTypography.titleMedium),
                TextButton.icon(
                  onPressed: () {
                    _showAddMeasurementDialog(context, ref, user.id);
                  },
                  icon: const Icon(Icons.add, size: 18, color: AppColors.primary),
                  label: const Text('Registrar', style: TextStyle(color: AppColors.primary)),
                ),
              ],
            ),
            const SizedBox(height: 8),

            measurementsAsync.when(
              data: (measurements) {
                if (measurements.isEmpty) {
                  return const GlassCard(
                    child: Center(
                      child: Text('No hay medidas registradas aún.'),
                    ),
                  );
                }
                final latest = measurements.last;
                return GlassCard(
                  child: Column(
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text('Último Registro', style: AppTypography.titleMedium.copyWith(fontSize: 14)),
                          Text(Formatters.formatDate(latest.date), style: AppTypography.bodyMedium),
                        ],
                      ),
                      const Divider(height: 24),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceAround,
                        children: [
                          _MeasurementStat('Cintura', latest.waistCm),
                          _MeasurementStat('Caderas', latest.hipsCm),
                          _MeasurementStat('Brazos', latest.armsCm),
                          _MeasurementStat('Pecho', latest.chestCm),
                          _MeasurementStat('Muslos', latest.thighsCm),
                        ],
                      ),
                    ],
                  ),
                );
              },
              loading: () => const Center(child: CircularProgressIndicator()),
              error: (err, _) => Text('Error al cargar medidas: $err'),
            ),

            const SizedBox(height: 24),
            CustomButton(
              text: 'CERRAR SESIÓN',
              isOutlined: true,
              icon: Icons.logout_rounded,
              onPressed: () {
                ref.read(authStateProvider.notifier).signOut();
              },
            ),
          ],
        ),
      ),
    );
  }

  void _showAddMeasurementDialog(BuildContext context, WidgetRef ref, String userId) {
    final waistController = TextEditingController();
    final chestController = TextEditingController();
    final armsController = TextEditingController();
    final hipsController = TextEditingController();

    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        backgroundColor: AppColors.surfaceCard,
        title: Text('Registrar Medidas (cm)', style: AppTypography.titleLarge),
        content: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(
                controller: waistController,
                keyboardType: TextInputType.number,
                decoration: const InputDecoration(labelText: 'Cintura (cm)'),
              ),
              const SizedBox(height: 10),
              TextField(
                controller: chestController,
                keyboardType: TextInputType.number,
                decoration: const InputDecoration(labelText: 'Pecho (cm)'),
              ),
              const SizedBox(height: 10),
              TextField(
                controller: armsController,
                keyboardType: TextInputType.number,
                decoration: const InputDecoration(labelText: 'Brazos (cm)'),
              ),
              const SizedBox(height: 10),
              TextField(
                controller: hipsController,
                keyboardType: TextInputType.number,
                decoration: const InputDecoration(labelText: 'Caderas (cm)'),
              ),
            ],
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: const Text('Cancelar', style: TextStyle(color: AppColors.textSecondary)),
          ),
          ElevatedButton(
            onPressed: () {
              final measurement = BodyMeasurementModel(
                id: 'm_${DateTime.now().millisecondsSinceEpoch}',
                userId: userId,
                date: DateTime.now(),
                waistCm: double.tryParse(waistController.text),
                chestCm: double.tryParse(chestController.text),
                armsCm: double.tryParse(armsController.text),
                hipsCm: double.tryParse(hipsController.text),
              );
              ref.read(profileNotifierProvider.notifier).addMeasurement(measurement);
              Navigator.pop(ctx);
            },
            child: const Text('Guardar'),
          ),
        ],
      ),
    );
  }
}

class _MeasurementStat extends StatelessWidget {
  final String label;
  final double? value;

  const _MeasurementStat(this.label, this.value);

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(
          value != null ? '${value!.toStringAsFixed(1)}' : '--',
          style: AppTypography.titleLarge.copyWith(color: AppColors.primary, fontSize: 16),
        ),
        const SizedBox(height: 2),
        Text(label, style: AppTypography.statLabel),
      ],
    );
  }
}
