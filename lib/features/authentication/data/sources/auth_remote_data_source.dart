import 'package:dio/dio.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import '../../../../core/services/api_service.dart';
import '../../../../core/constants/user_role.dart';
import '../models/user_model.dart';

part 'auth_remote_data_source.g.dart';

@riverpod
AuthRemoteDataSource authRemoteDataSource(AuthRemoteDataSourceRef ref) {
  return AuthRemoteDataSource(ref.watch(dioProvider));
}

class AuthRemoteDataSource {
  final Dio _dio;
  AuthRemoteDataSource(this._dio);

  Future<UserModel> login(String email, String password) async {
    try {
      print('Attempting login for: $email');
      final response = await _dio.post('/auth/login', data: {
        'email': email,
        'password': password,
      });

      print('Login response: ${response.data}');

      if (response.statusCode == 200) {
        return UserModel.fromJson(response.data);
      } else {
        throw Exception(_getErrorMessage(response.data));
      }
    } on DioException catch (e) {
      throw Exception(_getErrorMessage(e.response?.data));
    }
  }

  Future<UserModel> register(String name, String email, String password, {String role = 'visitor'}) async {
    try {
      final response = await _dio.post('/auth/register', data: {
        'name': name,
        'email': email,
        'password': password,
        'role': role,
      });

      if (response.statusCode == 201) {
        if (response.data['requiresApproval'] == true) {
          throw Exception(response.data['message']);
        }
        return UserModel.fromJson(response.data);
      } else {
        throw Exception(_getErrorMessage(response.data));
      }
    } on DioException catch (e) {
      throw Exception(_getErrorMessage(e.response?.data));
    }
  }

  Future<UserModel> updateProfile(String name, String email) async {
    try {
      final response = await _dio.put('/users/profile', data: {
        'name': name,
        'email': email,
      });
      if (response.statusCode == 200) {
        return UserModel.fromJson(response.data);
      } else {
        throw Exception('Failed to update profile');
      }
    } on DioException catch (e) {
      throw Exception(_getErrorMessage(e.response?.data));
    }
  }

  Future<UserModel> getProfile() async {
    try {
      final response = await _dio.get('/auth/profile');
      if (response.statusCode == 200) {
        return UserModel.fromJson(response.data);
      } else {
        throw Exception('Failed to fetch profile');
      }
    } on DioException catch (e) {
      throw Exception(_getErrorMessage(e.response?.data));
    }
  }

  Future<void> forgotPassword(String email) async {
    try {
      await _dio.post('/auth/forgot-password', data: {'email': email});
    } on DioException catch (e) {
      throw Exception(_getErrorMessage(e.response?.data));
    }
  }

  Future<void> resetPassword(String email, String otp, String password) async {
    try {
      await _dio.post('/auth/reset-password', data: {
        'email': email,
        'otp': otp,
        'password': password,
      });
    } on DioException catch (e) {
      throw Exception(_getErrorMessage(e.response?.data));
    }
  }

  String _getErrorMessage(dynamic data) {
    if (data is Map && data.containsKey('message')) {
      return data['message'] ?? 'An error occurred';
    }
    if (data is String) return data;
    return 'Network error occurred';
  }
}
