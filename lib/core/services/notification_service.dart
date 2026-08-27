import 'package:flutter/foundation.dart';

class NotificationService {
  static Future<void> initialize() async {
    try {
      debugPrint("NotificationService: Push Messaging listo.");
    } catch (e) {
      debugPrint("NotificationService warning: $e");
    }
  }

  static Future<void> sendMotivationalNotification({
    required String title,
    required String body,
    required String recipientId,
  }) async {
    debugPrint("Sending Push Notification to $recipientId: $title - $body");
  }
}
