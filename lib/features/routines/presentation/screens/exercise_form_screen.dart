import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../app/theme/app_colors.dart';
import '../../../../app/theme/app_typography.dart';
import '../../../../core/widgets/custom_button.dart';
import '../../../../core/widgets/custom_text_field.dart';
import '../../../../core/widgets/glass_card.dart';
import '../domain/routine_model.dart';
import '../domain/exercise_model.dart';
import '../providers/routines_provider.dart';

class ExerciseFormScreen extends ConsumerStatefulWidget {
  final RoutineModel routine;
  final ExerciseModel? exercise;

  const ExerciseFormScreen({
    super.key,
    required this.routine,
    this.exercise,
  });

  @override
  ConsumerState<ExerciseFormScreen> createState() => _ExerciseFormScreenState();
}

class _ExerciseFormScreenState extends ConsumerState<ExerciseFormScreen> {
  final _formKey = GlobalKey<FormState>();
  late TextEditingController _nameController;
  late TextEditingController _setsController;
  late TextEditingController _repsController;
  late TextEditingController _weightController;
  late TextEditingController _restController;
  late TextEditingController _notesController;

  @override
  void initState() {
    super.initState();
    _nameController = TextEditingController(text: widget.exercise?.name ?? '');
    _setsController = TextEditingController(text: (widget.exercise?.sets ?? 3).toString());
    _repsController = TextEditingController(text: (widget.exercise?.reps ?? 10).toString());
    _weightController = TextEditingController(text: (widget.exercise?.weightKg ?? 20.0).toString());
    _restController = TextEditingController(text: (widget.exercise?.restSeconds ?? 60).toString());
    _notesController = TextEditingController(text: widget.exercise?.notes ?? '');
  }

  void _save() {
    if (_formKey.currentState?.validate() ?? false) {
      final newExercise = ExerciseModel(
        id: widget.exercise?.id ?? 'ex_${DateTime.now().millisecondsSinceEpoch}',
        name: _nameController.text.trim(),
        sets: int.parse(_setsController.text.trim()),
        reps: int.parse(_repsController.text.trim()),
        weightKg: double.parse(_weightController.text.trim()),
        restSeconds: int.parse(_restController.text.trim()),
        notes: _notesController.text.trim(),
      );

      final updatedExercises = List<ExerciseModel>.from(widget.routine.exercises);
      if (widget.exercise != null) {
        final idx = updatedExercises.indexWhere((e) => e.id == widget.exercise!.id);
        if (idx >= 0) updatedExercises[idx] = newExercise;
      } else {
        updatedExercises.add(newExercise);
      }

      final updatedRoutine = RoutineModel(
        id: widget.routine.id,
        userId: widget.routine.userId,
        name: widget.routine.name,
        description: widget.routine.description,
        dayOfWeek: widget.routine.dayOfWeek,
        exercises: updatedExercises,
      );

      ref.read(routinesNotifierProvider.notifier).saveRoutine(updatedRoutine);
      Navigator.pop(context);
    }
  }

  @override
  Widget build(BuildContext context) {
    final isEditing = widget.exercise != null;

    return Scaffold(
      appBar: AppBar(
        title: Text(isEditing ? 'Editar Ejercicio' : 'Agregar Ejercicio'),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Form(
          key: _formKey,
          child: GlassCard(
            padding: const EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                CustomTextField(
                  label: 'Nombre del Ejercicio',
                  hint: 'ej. Press de Banca Plano, Sentadilla...',
                  controller: _nameController,
                  prefixIcon: Icons.fitness_center_rounded,
                ),
                Row(
                  children: [
                    Expanded(
                      child: CustomTextField(
                        label: 'Series (Sets)',
                        controller: _setsController,
                        keyboardType: TextInputType.number,
                        prefixIcon: Icons.repeat_rounded,
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: CustomTextField(
                        label: 'Repeticiones',
                        controller: _repsController,
                        keyboardType: TextInputType.number,
                        prefixIcon: Icons.numbers_rounded,
                      ),
                    ),
                  ],
                ),
                Row(
                  children: [
                    Expanded(
                      child: CustomTextField(
                        label: 'Peso / Carga (kg)',
                        controller: _weightController,
                        keyboardType: TextInputType.number,
                        prefixIcon: Icons.monitor_weight_outlined,
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: CustomTextField(
                        label: 'Descanso (seg)',
                        controller: _restController,
                        keyboardType: TextInputType.number,
                        prefixIcon: Icons.timer_outlined,
                      ),
                    ),
                  ],
                ),
                CustomTextField(
                  label: 'Notas Técnicas / Instrucciones',
                  hint: 'ej. RPE 8, Mantener codos a 45°...',
                  controller: _notesController,
                  maxLines: 2,
                  prefixIcon: Icons.note_alt_outlined,
                ),
                const SizedBox(height: 16),
                CustomButton(
                  text: isEditing ? 'GUARDAR CAMBIOS' : 'AGREGAR A LA RUTINA',
                  onPressed: _save,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
