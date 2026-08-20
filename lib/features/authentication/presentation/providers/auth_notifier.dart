import 'dart:convert';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import '../../../../core/services/storage_service.dart';
import '../../data/models/user_model.dart';
import '../../data/repositories/auth_repository_impl.dart';

part 'auth_notifier.g.dart';

enum AuthStatus { initial, loading, authenticated, unauthenticated, error }

class AuthState {
  final AuthStatus status;
  final UserModel? user;
  final String? errorMessage;

  AuthState({
    required this.status,
    this.user,
    this.errorMessage,
  });

  AuthState.initial() : status = AuthStatus.initial, user = null, errorMessage = null;
  AuthState.loading() : status = AuthStatus.loading, user = null, errorMessage = null;
  AuthState.authenticated(UserModel user) : status = AuthStatus.authenticated, user = user, errorMessage = null;
  AuthState.unauthenticated() : status = AuthStatus.unauthenticated, user = null, errorMessage = null;
  AuthState.error(String message) : status = AuthStatus.error, user = null, errorMessage = message;
}

@riverpod
class AuthNotifier extends _$AuthNotifier {
  static const _userKey = 'persisted_user';

  @override
  AuthState build() {
    _init();
    return AuthState.initial();
  }

  Future<void> _init() async {
    final storage = ref.read(storageServiceProvider);
    final token = await storage.getToken();
    
    if (token != null) {
      // 1. Try to load user from local storage for instant transition
      final cachedUserJson = await storage.getData(_userKey);
      if (cachedUserJson != null) {
        try {
          final user = UserModel.fromJson(jsonDecode(cachedUserJson));
          state = AuthState.authenticated(user);
        } catch (_) {}
      }

      // 2. Always refresh from server to ensure token is valid and data is fresh
      try {
        final user = await ref.read(authRepositoryProvider).getProfile();
        await storage.saveData(_userKey, jsonEncode(user.toJson()));
        state = AuthState.authenticated(user);
      } catch (e) {
        // If refresh fails (e.g. token expired), logout
        await logout();
      }
    } else {
      state = AuthState.unauthenticated();
    }
  }

  Future<void> login(String email, String password) async {
    state = AuthState.loading();
    try {
      final user = await ref.read(authRepositoryProvider).login(email, password);
      if (user.token != null) {
        await ref.read(storageServiceProvider).saveToken(user.token!);
      }
      // Persist user data
      await ref.read(storageServiceProvider).saveData(_userKey, jsonEncode(user.toJson()));
      state = AuthState.authenticated(user);
    } catch (e) {
      state = AuthState.error(e.toString());
    }
  }

  Future<void> register(String name, String email, String password, {String role = 'visitor'}) async {
    state = AuthState.loading();
    try {
      final user = await ref.read(authRepositoryProvider).register(name, email, password, role: role);
      if (user.token != null) {
        await ref.read(storageServiceProvider).saveToken(user.token!);
      }
      // Persist user data
      await ref.read(storageServiceProvider).saveData(_userKey, jsonEncode(user.toJson()));
      state = AuthState.authenticated(user);
    } catch (e) {
      state = AuthState.error(e.toString());
    }
  }

  Future<void> logout() async {
    await ref.read(storageServiceProvider).deleteToken();
    await ref.read(storageServiceProvider).deleteData(_userKey);
    state = AuthState.unauthenticated();
  }

  Future<void> forgotPassword(String email) async {
    state = AuthState.loading();
    try {
      await ref.read(authRepositoryProvider).forgotPassword(email);
      state = AuthState.unauthenticated();
    } catch (e) {
      state = AuthState.error(e.toString());
      rethrow;
    }
  }

  Future<void> resetPassword(String email, String otp, String password) async {
    state = AuthState.loading();
    try {
      await ref.read(authRepositoryProvider).resetPassword(email, otp, password);
      state = AuthState.unauthenticated();
    } catch (e) {
      state = AuthState.error(e.toString());
      rethrow;
    }
  }

  Future<void> updateProfile(String name, String email) async {
    try {
      final updatedUser = await ref.read(authRepositoryProvider).updateProfile(name, email);
      state = AuthState.authenticated(updatedUser);
    } catch (e) {
      // Handle error
    }
  }
}
