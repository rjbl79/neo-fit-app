import 'dart:async';
import '../domain/user_model.dart';
import '../domain/auth_repository.dart';

class AuthRepositoryImpl implements AuthRepository {
  UserModel? _mockCurrentUser;

  AuthRepositoryImpl() {
    // Initial mock user for immediate testing (Alumno predeterminado)
    _mockCurrentUser = UserModel(
      id: 'usr_mock_001',
      email: 'alumno@neofit.com',
      firstName: 'Carlos',
      lastName: 'Gómez',
      role: UserRole.user,
      phoneNumber: '+54 9 11 4567-8901',
      birthDate: DateTime(1996, 5, 14),
      currentWeight: 78.5,
      height: 178,
      sex: 'Masculino',
      photoUrl: 'https://images.unsplash.com/photo-1534528741775-53994a69daeb?auto=format&fit=crop&q=80&w=300',
    );
  }

  @override
  Future<UserModel?> getCurrentUser() async {
    await Future.delayed(const Duration(milliseconds: 300));
    return _mockCurrentUser;
  }

  @override
  Future<UserModel> loginWithEmail(String email, String password) async {
    await Future.delayed(const Duration(milliseconds: 600));
    if (email.contains('entrenador') || email.contains('trainer')) {
      _mockCurrentUser = UserModel(
        id: 'trn_mock_001',
        email: email,
        firstName: 'Marcos',
        lastName: 'Fitness',
        role: UserRole.trainer,
        phoneNumber: '+54 9 11 9988-7766',
        photoUrl: 'https://images.unsplash.com/photo-1567013127542-490d757e51fc?auto=format&fit=crop&q=80&w=300',
      );
    } else {
      _mockCurrentUser = UserModel(
        id: 'usr_mock_001',
        email: email,
        firstName: 'Carlos',
        lastName: 'Gómez',
        role: UserRole.user,
        phoneNumber: '+54 9 11 4567-8901',
        birthDate: DateTime(1996, 5, 14),
        currentWeight: 78.5,
        height: 178,
        sex: 'Masculino',
      );
    }
    return _mockCurrentUser!;
  }

  @override
  Future<UserModel> registerWithEmail({
    required String email,
    required String password,
    required String firstName,
    required String lastName,
    required UserRole role,
  }) async {
    await Future.delayed(const Duration(milliseconds: 700));
    _mockCurrentUser = UserModel(
      id: 'usr_${DateTime.now().millisecondsSinceEpoch}',
      email: email,
      firstName: firstName,
      lastName: lastName,
      role: role,
    );
    return _mockCurrentUser!;
  }

  @override
  Future<void> signOut() async {
    await Future.delayed(const Duration(milliseconds: 300));
    _mockCurrentUser = null;
  }
}
