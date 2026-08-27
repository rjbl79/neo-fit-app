import 'user_model.dart';

abstract class AuthRepository {
  Future<UserModel?> getCurrentUser();
  Future<UserModel> loginWithEmail(String email, String password);
  Future<UserModel> registerWithEmail({
    required String email,
    required String password,
    required String firstName,
    required String lastName,
    required UserRole role,
  });
  Future<void> signOut();
}
