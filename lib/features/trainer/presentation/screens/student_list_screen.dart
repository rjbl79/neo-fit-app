import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../app/theme/app_colors.dart';
import '../../../../app/theme/app_typography.dart';
import '../../../../core/widgets/glass_card.dart';
import '../../../../core/widgets/custom_button.dart';
import '../../../auth/presentation/providers/auth_provider.dart';
import '../providers/trainer_provider.dart';
import 'student_detail_screen.dart';
import 'add_student_screen.dart';

class StudentListScreen extends ConsumerStatefulWidget {
  const StudentListScreen({super.key});

  @override
  ConsumerState<StudentListScreen> createState() => _StudentListScreenState();
}

class _StudentListScreenState extends ConsumerState<StudentListScreen> {
  String _searchQuery = '';

  @override
  Widget build(BuildContext context) {
    final authState = ref.watch(authStateProvider);
    final trainerId = authState.user?.id ?? 'trn_mock_001';
    final studentsAsync = ref.watch(trainerStudentsProvider(trainerId));

    return Scaffold(
      appBar: AppBar(
        title: const Text('Panel de Entrenador - Alumnos'),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // Search Bar
            TextField(
              decoration: InputDecoration(
                hintText: 'Buscar alumno por nombre o email...',
                prefixIcon: const Icon(Icons.search, color: AppColors.textSecondary),
                fillColor: AppColors.surfaceCard,
              ),
              onChanged: (val) {
                setState(() => _searchQuery = val.toLowerCase());
              },
            ),
            const SizedBox(height: 16),

            // Students List
            studentsAsync.when(
              data: (students) {
                final filtered = students.where((s) {
                  final name = s.user.fullName.toLowerCase();
                  final email = s.user.email.toLowerCase();
                  return name.contains(_searchQuery) || email.contains(_searchQuery);
                }).toList();

                if (filtered.isEmpty) {
                  return const GlassCard(
                    child: Center(
                      child: Text('No se encontraron alumnos con ese criterio.'),
                    ),
                  );
                }

                return ListView.builder(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  itemCount: filtered.length,
                  itemBuilder: (context, index) {
                    final student = filtered[index];
                    final u = student.user;

                    return GlassCard(
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) => StudentDetailScreen(student: student),
                          ),
                        );
                      },
                      child: Row(
                        children: [
                          CircleAvatar(
                            radius: 28,
                            backgroundColor: AppColors.accent.withOpacity(0.2),
                            backgroundImage: u.photoUrl != null ? NetworkImage(u.photoUrl!) : null,
                            child: u.photoUrl == null
                                ? Text(
                                    u.firstName.isNotEmpty ? u.firstName[0].toUpperCase() : 'A',
                                    style: AppTypography.titleLarge.copyWith(color: AppColors.accent),
                                  )
                                : null,
                          ),
                          const SizedBox(width: 14),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(u.fullName, style: AppTypography.titleMedium),
                                const SizedBox(height: 2),
                                Text(u.email, style: AppTypography.bodyMedium),
                                const SizedBox(height: 6),
                                Row(
                                  children: [
                                    _Badge('Peso: ${u.currentWeight ?? "--"} kg', AppColors.primary),
                                    const SizedBox(width: 6),
                                    _Badge('Edad: ${u.age ?? "--"} años', AppColors.info),
                                  ],
                                ),
                              ],
                            ),
                          ),
                          const Icon(Icons.arrow_forward_ios_rounded, size: 16, color: AppColors.textMuted),
                        ],
                      ),
                    );
                  },
                );
              },
              loading: () => const Center(child: CircularProgressIndicator()),
              error: (err, _) => Center(child: Text('Error: $err')),
            ),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton.extended(
        backgroundColor: AppColors.accent,
        foregroundColor: Colors.white,
        icon: const Icon(Icons.person_add_alt_1_rounded),
        label: const Text('ALTA DE ALUMNO', style: TextStyle(fontWeight: FontWeight.bold)),
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => AddStudentScreen(trainerId: trainerId)),
          );
        },
      ),
    );
  }
}

class _Badge extends StatelessWidget {
  final String label;
  final Color color;

  const _Badge(this.label, this.color);

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
      decoration: BoxDecoration(
        color: color.withOpacity(0.15),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Text(
        label,
        style: TextStyle(color: color, fontSize: 11, fontWeight: FontWeight.bold),
      ),
    );
  }
}
