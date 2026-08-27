import '../domain/notification_model.dart';

class NotificationRepository {
  final List<NotificationModel> _mockNotifications = [
    NotificationModel(
      id: 'n1',
      title: '🔥 ¡A darlo todo hoy!',
      body: 'Recuerda que cada repetición te acerca a tus metas. ¡Nos vemos en el entrenamiento!',
      senderName: 'Coach Marcos',
      recipientId: 'all',
      createdAt: DateTime.now().subtract(const Duration(hours: 2)),
    ),
    NotificationModel(
      id: 'n2',
      title: '💪 Excelente progreso en sentadillas',
      body: 'Carlos, vi tus registros de peso de esta semana. ¡Sigue con esa constancia!',
      senderName: 'Coach Marcos',
      recipientId: 'usr_mock_001',
      createdAt: DateTime.now().subtract(const Duration(days: 1)),
    ),
  ];

  Future<List<NotificationModel>> getNotifications(String userId) async {
    await Future.delayed(const Duration(milliseconds: 300));
    return _mockNotifications
        .where((n) => n.recipientId == 'all' || n.recipientId == userId)
        .toList();
  }

  Future<void> sendNotification(NotificationModel notification) async {
    await Future.delayed(const Duration(milliseconds: 300));
    _mockNotifications.insert(0, notification);
  }
}
