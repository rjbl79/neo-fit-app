import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../app/theme/app_colors.dart';
import '../../../../app/theme/app_typography.dart';
import '../../../../core/widgets/custom_button.dart';
import '../../../../core/widgets/custom_text_field.dart';
import '../../../../core/widgets/glass_card.dart';
import '../../../../core/utils/validators.dart';
import '../../../auth/domain/user_model.dart';
import '../providers/trainer_provider.dart';

class AddStudentScreen extends ConsumerStatefulWidget {
  final String trainerId;

  const AddStudentScreen({super.key, required this.trainerId});

  @override
  ConsumerState<AddStudentScreen> createState() => _AddStudentScreenState();
}

class _AddStudentScreenState extends ConsumerState<AddStudentScreen> {
  final _formKey = GlobalKey<FormState>();
  final _firstNameController = TextEditingController();
  final _lastNameController = TextEditingController();
  final _emailController = TextEditingController();
  final _phoneController = TextEditingController();
  final _weightController = TextEditingController();
  final _heightController = TextEditingController();
  String _sex = 'Masculino';

  void _save() {
    if (_formKey.currentState?.validate() ?? false) {
      final newUser = UserModel(
        id: 'usr_${DateTime.now().millisecondsSinceEpoch}',
        email: _emailController.text.trim(),
        firstName: _firstNameController.text.trim(),
        lastName: _lastNameController.text.trim(),
        role: UserRole.user,
        phoneNumber: _phoneController.text.trim(),
        currentWeight: double.tryParse(_weightController.text),
        height: double.tryParse(_heightController.text),
        sex: _sex,
        trainerId: widget.trainerId,
      );

      ref.read(trainerNotifierProvider.notifier).addStudent(newUser, widget.trainerId);
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Alumno registrado exitosamente.'),
          backgroundColor: AppColors.success,
        ),
      );
      Navigator.pop(context);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Cargar Nuevo Alumno'),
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
                Text('Datos Personales', style: AppTypography.titleLarge),
                const SizedBox(height: 16),
                CustomTextField(
                  label: 'Nombre',
                  controller: _firstNameController,
                  validator: Validators.required,
                  prefixIcon: Icons.person_outline,
                ),
                CustomTextField(
                  label: 'Apellido',
                  controller: _lastNameController,
                  validator: Validators.required,
                  prefixIcon: Icons.person_outline,
                ),
                CustomTextField(
                  label: 'Correo Electrónico',
                  controller: _emailController,
                  validator: Validators.email,
                  keyboardType: TextInputType.emailAddress,
                  prefixIcon: Icons.email_outlined,
                ),
                CustomTextField(
                  label: 'Teléfono de Contacto',
                  controller: _phoneController,
                  keyboardType: TextInputType.phone,
                  prefixIcon: Icons.phone_outlined,
                ),
                Row(
                  children: [
                    Expanded(
                      child: CustomTextField(
                        label: 'Peso Inicial (kg)',
                        controller: _weightController,
                        keyboardType: TextInputType.number,
                        prefixIcon: Icons.monitor_weight_outlined,
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: CustomTextField(
                        label: 'Estatura (cm)',
                        controller: _heightController,
                        keyboardType: TextInputType.number,
                        prefixIcon: Icons.height_rounded,
                      ),
                    ),
                  ],
                ),
                Text('Sexo:', style: AppTypography.titleMedium.copyWith(fontSize: 13, color: AppColors.textSecondary)),
                const SizedBox(height: 6),
                DropdownButtonFormField<String>(
                  value: _sex,
                  items: const [
                    DropdownMenuItem(value: 'Masculino', child: Text('Masculino')),
                    DropdownMenuItem(value: 'Femenino', child: Text('Femenino')),
                    DropdownMenuItem(value: 'Otro', child: Text('Otro')),
                  ],
                  onChanged: (val) {
                    if (val != null) setState(() => _sex = val);
                  },
                  decoration: const InputDecoration(
                    prefixIcon: Icon(Icons.wc_rounded, color: AppColors.textSecondary),
                  ),
                ),
                const SizedBox(height: 24),
                CustomButton(
                  text: 'DAR DE ALTA ALUMNO',
                  backgroundColor: AppColors.accent,
                  textColor: Colors.white,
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
