import 'package:riverpod_annotation/riverpod_annotation.dart';
import '../../domain/repositories/auth_repository.dart';
import '../models/user_model.dart';
import '../sources/auth_remote_data_source.dart';

part 'auth_repository_impl.g.dart';

@riverpod
AuthRepository authRepository(AuthRepositoryRef ref) {
  return AuthRepositoryImpl(ref.watch(authRemoteDataSourceProvider));
}

class AuthRepositoryImpl implements AuthRepository {
  final AuthRemoteDataSource _remoteDataSource;
  
  AuthRepositoryImpl(this._remoteDataSource);

  @override
  Future<UserModel> login(String email, String password) {
    return _remoteDataSource.login(email, password);
  }

  @override
  Future<UserModel> register(String name, String email, String password, {String role = 'visitor'}) {
    return _remoteDataSource.register(name, email, password, role: role);
  }

  @override
  Future<UserModel> updateProfile(String name, String email) {
    return _remoteDataSource.updateProfile(name, email);
  }

  @override
  Future<UserModel> getProfile() {
    return _remoteDataSource.getProfile();
  }

  @override
  Future<void> forgotPassword(String email) {
    return _remoteDataSource.forgotPassword(email);
  }

  @override
  Future<void> resetPassword(String email, String otp, String password) {
    return _remoteDataSource.resetPassword(email, otp, password);
  }

  @override
  Future<void> logout() async {
    // Clear tokens etc.
  }
}
