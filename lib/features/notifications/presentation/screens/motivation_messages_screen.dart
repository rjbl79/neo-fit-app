import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../app/theme/app_colors.dart';
import '../../../../app/theme/app_typography.dart';
import '../../../../core/widgets/glass_card.dart';
import '../../../../core/utils/formatters.dart';
import '../../../auth/presentation/providers/auth_provider.dart';
import '../providers/notification_provider.dart';

class MotivationMessagesScreen extends ConsumerWidget {
  const MotivationMessagesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final authState = ref.watch(authStateProvider);
    final userId = authState.user?.id ?? 'usr_mock_001';
    final notificationsAsync = ref.watch(userNotificationsProvider(userId));

    return Scaffold(
      appBar: AppBar(
        title: const Text('Mensajes Motivacionales'),
      ),
      body: notificationsAsync.when(
        data: (messages) {
          if (messages.isEmpty) {
            return const Center(child: Text('No tienes mensajes acumulados.'));
          }

          return ListView.builder(
            padding: const EdgeInsets.all(20),
            itemCount: messages.length,
            itemBuilder: (context, index) {
              final msg = messages[index];
              return GlassCard(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        const Icon(Icons.local_fire_department_rounded, color: AppColors.accent, size: 24),
                        const SizedBox(width: 10),
                        Expanded(
                          child: Text(msg.title, style: AppTypography.titleMedium),
                        ),
                      ],
                    ),
                    const SizedBox(height: 8),
                    Text(msg.body, style: AppTypography.bodyLarge),
                    const SizedBox(height: 12),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          'De: ${msg.senderName}',
                          style: AppTypography.bodyMedium.copyWith(color: AppColors.primary, fontWeight: FontWeight.bold),
                        ),
                        Text(
                          Formatters.formatDate(msg.createdAt),
                          style: AppTypography.bodyMedium.copyWith(fontSize: 11),
                        ),
                      ],
                    ),
                  ],
                ),
              );
            },
          );
        },
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (e, _) => Center(child: Text('Error: $e')),
      ),
    );
  }
}
