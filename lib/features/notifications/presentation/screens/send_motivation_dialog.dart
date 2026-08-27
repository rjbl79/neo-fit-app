import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../app/theme/app_colors.dart';
import '../../../../app/theme/app_typography.dart';
import '../../../../core/widgets/custom_button.dart';
import '../../../../core/widgets/custom_text_field.dart';
import '../../../auth/domain/user_model.dart';
import '../../../auth/presentation/providers/auth_provider.dart';
import '../domain/notification_model.dart';
import '../providers/notification_provider.dart';

class SendMotivationDialog extends ConsumerStatefulWidget {
  final UserModel? recipientUser; // If null, sends to all students

  const SendMotivationDialog({super.key, this.recipientUser});

  @override
  ConsumerState<SendMotivationDialog> createState() => _SendMotivationDialogState();
}

class _SendMotivationDialogState extends ConsumerState<SendMotivationDialog> {
  final _titleController = TextEditingController(text: '🔥 ¡A darlo todo hoy!');
  final _bodyController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    final sender = ref.watch(authStateProvider).user;
    final senderName = sender != null ? sender.fullName : 'Entrenador';

    return AlertDialog(
      backgroundColor: AppColors.surfaceCard,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      title: Text(
        widget.recipientUser != null
            ? 'Enviar Mensaje a ${widget.recipientUser!.firstName}'
            : 'Enviar Mensaje Motivacional Grupal',
        style: AppTypography.titleLarge,
      ),
      content: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            CustomTextField(
              label: 'Título del Mensaje',
              controller: _titleController,
              prefixIcon: Icons.title_rounded,
            ),
            CustomTextField(
              label: 'Cuerpo del Mensaje',
              hint: 'Escribe palabras de ánimo, objetivos de la semana...',
              controller: _bodyController,
              maxLines: 3,
              prefixIcon: Icons.message_outlined,
            ),
          ],
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: const Text('Cancelar', style: TextStyle(color: AppColors.textSecondary)),
        ),
        ElevatedButton(
          style: ElevatedButton.styleFrom(backgroundColor: AppColors.accent, foregroundColor: Colors.white),
          onPressed: () {
            if (_bodyController.text.trim().isNotEmpty) {
              final notification = NotificationModel(
                id: 'n_${DateTime.now().millisecondsSinceEpoch}',
                title: _titleController.text.trim(),
                body: _bodyController.text.trim(),
                senderName: senderName,
                recipientId: widget.recipientUser?.id ?? 'all',
                createdAt: DateTime.now(),
              );

              ref.read(notificationNotifierProvider.notifier).sendMotivation(notification);

              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  content: Text('Notificación motivacional enviada.'),
                  backgroundColor: AppColors.success,
                ),
              );
              Navigator.pop(context);
            }
          },
          child: const Text('ENVIAR NOTIFICACIÓN'),
        ),
      ],
    );
  }
}
