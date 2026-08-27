class ProgressLogModel {
  final String id;
  final String userId;
  final DateTime date;
  final double weightKg;
  final String? photoUrl;

  ProgressLogModel({
    required this.id,
    required this.userId,
    required this.date,
    required this.weightKg,
    this.photoUrl,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'userId': userId,
      'date': date.toIso8601String(),
      'weightKg': weightKg,
      'photoUrl': photoUrl,
    };
  }

  factory ProgressLogModel.fromMap(Map<String, dynamic> map, String docId) {
    return ProgressLogModel(
      id: docId,
      userId: map['userId'] ?? '',
      date: map['date'] != null ? DateTime.parse(map['date']) : DateTime.now(),
      weightKg: (map['weightKg'] as num?)?.toDouble() ?? 0.0,
      photoUrl: map['photoUrl'],
    );
  }
}
