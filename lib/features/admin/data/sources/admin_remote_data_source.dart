import 'package:dio/dio.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import '../../../../core/services/api_service.dart';
import '../../../authentication/data/models/user_model.dart';
import '../models/system_stats_model.dart';
import '../models/audit_model.dart';
import '../models/log_model.dart';

part 'admin_remote_data_source.g.dart';

@riverpod
AdminRemoteDataSource adminRemoteDataSource(AdminRemoteDataSourceRef ref) {
  return AdminRemoteDataSource(ref.watch(dioProvider));
}

class AdminRemoteDataSource {
  final Dio _dio;
  AdminRemoteDataSource(this._dio);

  Future<SystemStatsModel> getSystemStats() async {
    try {
      final response = await _dio.get('/admin/stats');
      return SystemStatsModel.fromJson(response.data);
    } on DioException catch (e) {
      throw Exception(_getErrorMessage(e.response?.data));
    }
  }

  Future<List<AuditModel>> getAuditFeed() async {
    try {
      final response = await _dio.get('/admin/audit-feed');
      return (response.data as List).map((a) => AuditModel.fromJson(a)).toList();
    } on DioException catch (e) {
      throw Exception(_getErrorMessage(e.response?.data));
    }
  }

  Future<List<LogModel>> getSystemLogs() async {
    try {
      final response = await _dio.get('/admin/logs');
      return (response.data as List).map((l) => LogModel.fromJson(l)).toList();
    } on DioException catch (e) {
      throw Exception(_getErrorMessage(e.response?.data));
    }
  }

  Future<List<UserModel>> getPendingUsers() async {
    try {
      final response = await _dio.get('/users', queryParameters: {'isApproved': 'false'});
      if (response.statusCode == 200) {
        final List<dynamic> data = response.data;
        return data.map((json) => UserModel.fromJson(json)).toList();
      } else {
        throw Exception('Failed to fetch pending users');
      }
    } on DioException catch (e) {
      throw Exception(_getErrorMessage(e.response?.data));
    }
  }

  Future<void> approveUser(String id) async {
    try {
      await _dio.put('/users/$id/approve');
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
