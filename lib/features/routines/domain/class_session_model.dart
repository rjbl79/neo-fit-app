class ClassSessionModel {
  final String id;
  final String userId;
  final String className;
  final String instructor;
  final DateTime dateTime;
  final int durationMinutes;
  final bool isAttended;

  ClassSessionModel({
    required this.id,
    required this.userId,
    required this.className,
    required this.instructor,
    required this.dateTime,
    this.durationMinutes = 50,
    this.isAttended = false,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'userId': userId,
      'className': className,
      'instructor': instructor,
      'dateTime': dateTime.toIso8601String(),
      'durationMinutes': durationMinutes,
      'isAttended': isAttended,
    };
  }

  factory ClassSessionModel.fromMap(Map<String, dynamic> map, String docId) {
    return ClassSessionModel(
      id: docId,
      userId: map['userId'] ?? '',
      className: map['className'] ?? '',
      instructor: map['instructor'] ?? '',
      dateTime: map['dateTime'] != null ? DateTime.parse(map['dateTime']) : DateTime.now(),
      durationMinutes: map['durationMinutes'] ?? 50,
      isAttended: map['isAttended'] ?? false,
    );
  }
}
