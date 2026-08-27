import '../../auth/domain/user_model.dart';
import '../domain/student_model.dart';

class TrainerRepository {
  final List<StudentModel> _mockStudents = [
    StudentModel(
      user: UserModel(
        id: 'usr_mock_001',
        email: 'carlos.gomez@neofit.com',
        firstName: 'Carlos',
        lastName: 'Gómez',
        role: UserRole.user,
        phoneNumber: '+54 9 11 4567-8901',
        birthDate: DateTime(1996, 5, 14),
        currentWeight: 78.5,
        height: 178,
        sex: 'Masculino',
        photoUrl: 'https://images.unsplash.com/photo-1534528741775-53994a69daeb?auto=format&fit=crop&q=80&w=300',
      ),
    ),
    StudentModel(
      user: UserModel(
        id: 'usr_mock_002',
        email: 'sofia.martinez@neofit.com',
        firstName: 'Sofía',
        lastName: 'Martínez',
        role: UserRole.user,
        phoneNumber: '+54 9 11 8877-6655',
        birthDate: DateTime(1998, 11, 22),
        currentWeight: 62.0,
        height: 165,
        sex: 'Femenino',
        photoUrl: 'https://images.unsplash.com/photo-1494790108377-be9c29b29330?auto=format&fit=crop&q=80&w=300',
      ),
    ),
    StudentModel(
      user: UserModel(
        id: 'usr_mock_003',
        email: 'diego.alvarez@neofit.com',
        firstName: 'Diego',
        lastName: 'Álvarez',
        role: UserRole.user,
        phoneNumber: '+54 9 11 3322-1100',
        birthDate: DateTime(1992, 3, 8),
        currentWeight: 85.0,
        height: 182,
        sex: 'Masculino',
      ),
    ),
  ];

  Future<List<StudentModel>> getStudents(String trainerId) async {
    await Future.delayed(const Duration(milliseconds: 400));
    return List.from(_mockStudents);
  }

  Future<void> addStudent(UserModel studentUser) async {
    await Future.delayed(const Duration(milliseconds: 500));
    _mockStudents.add(StudentModel(user: studentUser));
  }

  Future<void> removeStudent(String studentId) async {
    await Future.delayed(const Duration(milliseconds: 300));
    _mockStudents.removeWhere((s) => s.user.id == studentId);
  }
}
