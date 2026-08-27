class NotificationModel {
  final String id;
  final String title;
  final String body;
  final String senderName;
  final String recipientId; // 'all' or specific user ID
  final DateTime createdAt;
  final bool isRead;

  NotificationModel({
    required this.id,
    required this.title,
    required this.body,
    required this.senderName,
    required this.recipientId,
    required this.createdAt,
    this.isRead = false,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'title': title,
      'body': body,
      'senderName': senderName,
      'recipientId': recipientId,
      'createdAt': createdAt.toIso8601String(),
      'isRead': isRead,
    };
  }

  factory NotificationModel.fromMap(Map<String, dynamic> map, String docId) {
    return NotificationModel(
      id: docId,
      title: map['title'] ?? '',
      body: map['body'] ?? '',
      senderName: map['senderName'] ?? 'Equipo NEOFIT',
      recipientId: map['recipientId'] ?? 'all',
      createdAt: map['createdAt'] != null ? DateTime.parse(map['createdAt']) : DateTime.now(),
      isRead: map['isRead'] ?? false,
    );
  }
}
