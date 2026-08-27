import '../../auth/domain/user_model.dart';

class StudentModel {
  final UserModel user;
  final String status; // 'activo', 'inactivo', 'pendiente'
  final DateTime assignedAt;

  StudentModel({
    required this.user,
    this.status = 'activo',
    DateTime? assignedAt,
  }) : assignedAt = assignedAt ?? DateTime.now();
}
