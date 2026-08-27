import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fl_chart/fl_chart.dart';
import '../../../../app/theme/app_colors.dart';
import '../../../../app/theme/app_typography.dart';
import '../../../../core/widgets/glass_card.dart';
import '../../../../core/widgets/custom_button.dart';
import '../../../../core/utils/formatters.dart';
import '../../../auth/presentation/providers/auth_provider.dart';
import '../../../profile/presentation/providers/profile_provider.dart';
import '../domain/progress_log_model.dart';
import '../domain/load_log_model.dart';
import '../providers/progress_provider.dart';

class ProgressChartsScreen extends ConsumerWidget {
  final String? targetUserId;

  const ProgressChartsScreen({super.key, this.targetUserId});

  @override
  Widget build(BuildContext context) {
    final authState = ref.watch(authStateProvider);
    final userId = targetUserId ?? authState.user?.id ?? 'usr_mock_001';

    final weightAsync = ref.watch(weightHistoryProvider(userId));
    final loadAsync = ref.watch(loadHistoryProvider(userId));
    final measurementsAsync = ref.watch(bodyMeasurementsProvider(userId));

    return Scaffold(
      appBar: AppBar(
        title: const Text('Gráficos & Evolución Fitness'),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // 1. Weight evolution chart
            Text('Evolución de Peso Corporal (kg)', style: AppTypography.titleLarge),
            const SizedBox(height: 12),
            GlassCard(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  weightAsync.when(
                    data: (logs) {
                      if (logs.isEmpty) return const Text('Sin registros de peso');
                      return SizedBox(
                        height: 220,
                        child: _WeightLineChart(logs: logs),
                      );
                    },
                    loading: () => const SizedBox(height: 200, child: Center(child: CircularProgressIndicator())),
                    error: (e, _) => Text('Error: $e'),
                  ),
                  const SizedBox(height: 12),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text('¿Nuevo peso corporal?', style: TextStyle(color: AppColors.textSecondary, fontSize: 13)),
                      TextButton.icon(
                        onPressed: () => _showAddWeightDialog(context, ref, userId),
                        icon: const Icon(Icons.add, size: 16, color: AppColors.primary),
                        label: const Text('Registrar', style: TextStyle(color: AppColors.primary, fontWeight: FontWeight.bold)),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            const SizedBox(height: 24),

            // 2. Lifted Load Evolution Chart
            Text('Progresión de Cargas Levantadas (kg)', style: AppTypography.titleLarge),
            const SizedBox(height: 12),
            GlassCard(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  loadAsync.when(
                    data: (logs) {
                      if (logs.isEmpty) return const Text('Sin registros de carga');
                      return SizedBox(
                        height: 220,
                        child: _LoadLineChart(logs: logs),
                      );
                    },
                    loading: () => const SizedBox(height: 200, child: Center(child: CircularProgressIndicator())),
                    error: (e, _) => Text('Error: $e'),
                  ),
                  const SizedBox(height: 12),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text('¿Nuevo récord de carga?', style: TextStyle(color: AppColors.textSecondary, fontSize: 13)),
                      TextButton.icon(
                        onPressed: () => _showAddLoadDialog(context, ref, userId),
                        icon: const Icon(Icons.add, size: 16, color: AppColors.accent),
                        label: const Text('Registrar Carga', style: TextStyle(color: AppColors.accent, fontWeight: FontWeight.bold)),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            const SizedBox(height: 24),

            // 3. Body Measurements Evolution Chart
            Text('Evolución de Medidas Corporales (cm)', style: AppTypography.titleLarge),
            const SizedBox(height: 12),
            GlassCard(
              padding: const EdgeInsets.all(20),
              child: measurementsAsync.when(
                data: (measurements) {
                  if (measurements.isEmpty) return const Text('Sin datos de medidas');
                  return Column(
                    children: measurements.map((m) {
                      return Padding(
                        padding: const EdgeInsets.only(bottom: 12.0),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(Formatters.formatDate(m.date), style: AppTypography.bodyMedium),
                            Row(
                              children: [
                                _Pill('Cintura: ${m.waistCm ?? "--"} cm', AppColors.primary),
                                const SizedBox(width: 6),
                                _Pill('Pecho: ${m.chestCm ?? "--"} cm', AppColors.accent),
                                const SizedBox(width: 6),
                                _Pill('Brazos: ${m.armsCm ?? "--"} cm', AppColors.info),
                              ],
                            ),
                          ],
                        ),
                      );
                    }).toList(),
                  );
                },
                loading: () => const CircularProgressIndicator(),
                error: (e, _) => Text('Error: $e'),
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _showAddWeightDialog(BuildContext context, WidgetRef ref, String userId) {
    final weightController = TextEditingController();
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        backgroundColor: AppColors.surfaceCard,
        title: Text('Registrar Peso Corporal', style: AppTypography.titleLarge),
        content: TextField(
          controller: weightController,
          keyboardType: TextInputType.number,
          decoration: const InputDecoration(labelText: 'Peso en kg (ej. 78.5)'),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: const Text('Cancelar', style: TextStyle(color: AppColors.textSecondary)),
          ),
          ElevatedButton(
            onPressed: () {
              final w = double.tryParse(weightController.text);
              if (w != null) {
                final log = ProgressLogModel(
                  id: 'w_${DateTime.now().millisecondsSinceEpoch}',
                  userId: userId,
                  date: DateTime.now(),
                  weightKg: w,
                );
                ref.read(progressRepositoryProvider).addWeightLog(log);
                ref.invalidate(weightHistoryProvider(userId));
                Navigator.pop(ctx);
              }
            },
            child: const Text('Guardar'),
          ),
        ],
      ),
    );
  }

  void _showAddLoadDialog(BuildContext context, WidgetRef ref, String userId) {
    final nameController = TextEditingController(text: 'Press de Banca');
    final weightController = TextEditingController();
    final repsController = TextEditingController(text: '10');

    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        backgroundColor: AppColors.surfaceCard,
        title: Text('Registrar Carga Levantada', style: AppTypography.titleLarge),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              controller: nameController,
              decoration: const InputDecoration(labelText: 'Nombre del Ejercicio'),
            ),
            const SizedBox(height: 10),
            TextField(
              controller: weightController,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(labelText: 'Peso Levantado (kg)'),
            ),
            const SizedBox(height: 10),
            TextField(
              controller: repsController,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(labelText: 'Repeticiones Logradas'),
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
              final w = double.tryParse(weightController.text);
              final r = int.tryParse(repsController.text) ?? 10;
              if (w != null && nameController.text.isNotEmpty) {
                final log = LoadLogModel(
                  id: 'l_${DateTime.now().millisecondsSinceEpoch}',
                  userId: userId,
                  exerciseName: nameController.text.trim(),
                  date: DateTime.now(),
                  weightKg: w,
                  reps: r,
                );
                ref.read(progressRepositoryProvider).addLoadLog(log);
                ref.invalidate(loadHistoryProvider(userId));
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

class _Pill extends StatelessWidget {
  final String label;
  final Color color;

  const _Pill(this.label, this.color);

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
      decoration: BoxDecoration(
        color: color.withOpacity(0.15),
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: color.withOpacity(0.4)),
      ),
      child: Text(label, style: TextStyle(color: color, fontSize: 11, fontWeight: FontWeight.bold)),
    );
  }
}

class _WeightLineChart extends StatelessWidget {
  final List<ProgressLogModel> logs;

  const _WeightLineChart({required this.logs});

  @override
  Widget build(BuildContext context) {
    final spots = logs.asMap().entries.map((e) {
      return FlSpot(e.key.toDouble(), e.value.weightKg);
    }).toList();

    return LineChart(
      LineChartData(
        gridData: const FlGridData(show: false),
        titlesData: FlTitlesData(
          bottomTitles: AxisTitles(
            sideTitles: SideTitles(
              showTitles: true,
              getTitlesWidget: (val, meta) {
                final idx = val.toInt();
                if (idx >= 0 && idx < logs.length) {
                  return Padding(
                    padding: const EdgeInsets.only(top: 8.0),
                    child: Text(
                      Formatters.formatDateShort(logs[idx].date),
                      style: const TextStyle(color: AppColors.textMuted, fontSize: 10),
                    ),
                  );
                }
                return const Text('');
              },
            ),
          ),
          leftTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
          topTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
          rightTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
        ),
        borderData: FlBorderData(show: false),
        lineBarsData: [
          LineChartBarData(
            spots: spots,
            isCurved: true,
            color: AppColors.primary,
            barWidth: 3,
            isStrokeCapRound: true,
            dotData: const FlDotData(show: true),
            belowBarData: BarAreaData(
              show: true,
              color: AppColors.primary.withOpacity(0.15),
            ),
          ),
        ],
      ),
    );
  }
}

class _LoadLineChart extends StatelessWidget {
  final List<LoadLogModel> logs;

  const _LoadLineChart({required this.logs});

  @override
  Widget build(BuildContext context) {
    final spots = logs.asMap().entries.map((e) {
      return FlSpot(e.key.toDouble(), e.value.weightKg);
    }).toList();

    return LineChart(
      LineChartData(
        gridData: const FlGridData(show: false),
        titlesData: FlTitlesData(
          bottomTitles: AxisTitles(
            sideTitles: SideTitles(
              showTitles: true,
              getTitlesWidget: (val, meta) {
                final idx = val.toInt();
                if (idx >= 0 && idx < logs.length) {
                  return Padding(
                    padding: const EdgeInsets.only(top: 8.0),
                    child: Text(
                      Formatters.formatDateShort(logs[idx].date),
                      style: const TextStyle(color: AppColors.textMuted, fontSize: 10),
                    ),
                  );
                }
                return const Text('');
              },
            ),
          ),
          leftTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
          topTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
          rightTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
        ),
        borderData: FlBorderData(show: false),
        lineBarsData: [
          LineChartBarData(
            spots: spots,
            isCurved: true,
            color: AppColors.accent,
            barWidth: 3,
            isStrokeCapRound: true,
            dotData: const FlDotData(show: true),
            belowBarData: BarAreaData(
              show: true,
              color: AppColors.accent.withOpacity(0.15),
            ),
          ),
        ],
      ),
    );
  }
}
