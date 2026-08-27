class BodyMeasurementModel {
  final String id;
  final String userId;
  final DateTime date;
  final double? waistCm;
  final double? hipsCm;
  final double? armsCm;
  final double? chestCm;
  final double? thighsCm;
  final String? notes;

  BodyMeasurementModel({
    required this.id,
    required this.userId,
    required this.date,
    this.waistCm,
    this.hipsCm,
    this.armsCm,
    this.chestCm,
    this.thighsCm,
    this.notes,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'userId': userId,
      'date': date.toIso8601String(),
      'waistCm': waistCm,
      'hipsCm': hipsCm,
      'armsCm': armsCm,
      'chestCm': chestCm,
      'thighsCm': thighsCm,
      'notes': notes,
    };
  }

  factory BodyMeasurementModel.fromMap(Map<String, dynamic> map, String docId) {
    return BodyMeasurementModel(
      id: docId,
      userId: map['userId'] ?? '',
      date: map['date'] != null ? DateTime.parse(map['date']) : DateTime.now(),
      waistCm: (map['waistCm'] as num?)?.toDouble(),
      hipsCm: (map['hipsCm'] as num?)?.toDouble(),
      armsCm: (map['armsCm'] as num?)?.toDouble(),
      chestCm: (map['chestCm'] as num?)?.toDouble(),
      thighsCm: (map['thighsCm'] as num?)?.toDouble(),
      notes: map['notes'],
    );
  }
}
