import '../../data/models/user_model.dart';

abstract class AuthRepository {
  Future<UserModel> login(String email, String password);
  Future<UserModel> register(String name, String email, String password, {String role = 'visitor'});
  Future<UserModel> updateProfile(String name, String email);
  Future<UserModel> getProfile();
  Future<void> forgotPassword(String email);
  Future<void> resetPassword(String email, String otp, String password);
  Future<void> logout();
}
