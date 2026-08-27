import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../app/theme/app_colors.dart';
import '../../../../app/theme/app_typography.dart';
import '../../../../core/widgets/custom_button.dart';
import '../../../../core/widgets/custom_text_field.dart';
import '../../../../core/widgets/glass_card.dart';
import '../../../auth/domain/user_model.dart';
import '../../../auth/presentation/providers/auth_provider.dart';

class EditProfileScreen extends ConsumerStatefulWidget {
  final UserModel user;

  const EditProfileScreen({super.key, required this.user});

  @override
  ConsumerState<EditProfileScreen> createState() => _EditProfileScreenState();
}

class _EditProfileScreenState extends ConsumerState<EditProfileScreen> {
  late TextEditingController _firstNameController;
  late TextEditingController _lastNameController;
  late TextEditingController _phoneController;
  late TextEditingController _weightController;
  late TextEditingController _heightController;
  late String _sex;

  @override
  void initState() {
    super.initState();
    _firstNameController = TextEditingController(text: widget.user.firstName);
    _lastNameController = TextEditingController(text: widget.user.lastName);
    _phoneController = TextEditingController(text: widget.user.phoneNumber ?? '');
    _weightController = TextEditingController(
        text: widget.user.currentWeight != null ? widget.user.currentWeight.toString() : '');
    _heightController = TextEditingController(
        text: widget.user.height != null ? widget.user.height.toString() : '');
    _sex = widget.user.sex ?? 'Masculino';
  }

  void _save() {
    final updated = widget.user.copyWith(
      firstName: _firstNameController.text.trim(),
      lastName: _lastNameController.text.trim(),
      phoneNumber: _phoneController.text.trim(),
      currentWeight: double.tryParse(_weightController.text),
      height: double.tryParse(_heightController.text),
      sex: _sex,
    );

    ref.read(authStateProvider.notifier).state =
        ref.read(authStateProvider).copyWith(user: updated);

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Perfil actualizado correctamente.'),
        backgroundColor: AppColors.success,
      ),
    );
    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Editar Perfil'),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: GlassCard(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              CustomTextField(
                label: 'Nombre',
                controller: _firstNameController,
                prefixIcon: Icons.person_outline,
              ),
              CustomTextField(
                label: 'Apellido',
                controller: _lastNameController,
                prefixIcon: Icons.person_outline,
              ),
              CustomTextField(
                label: 'Teléfono de Contacto',
                controller: _phoneController,
                keyboardType: TextInputType.phone,
                prefixIcon: Icons.phone_outlined,
              ),
              CustomTextField(
                label: 'Peso Actual (kg)',
                controller: _weightController,
                keyboardType: TextInputType.number,
                prefixIcon: Icons.monitor_weight_outlined,
              ),
              CustomTextField(
                label: 'Estatura (cm)',
                controller: _heightController,
                keyboardType: TextInputType.number,
                prefixIcon: Icons.height_rounded,
              ),
              const SizedBox(height: 8),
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
                text: 'GUARDAR CAMBIOS',
                onPressed: _save,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
