import 'package:dio/dio.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import '../../../../core/services/api_service.dart';
import '../models/notification_model.dart';

part 'notification_remote_data_source.g.dart';

@riverpod
NotificationRemoteDataSource notificationRemoteDataSource(NotificationRemoteDataSourceRef ref) {
  return NotificationRemoteDataSource(ref.watch(dioProvider));
}

class NotificationRemoteDataSource {
  final Dio _dio;
  NotificationRemoteDataSource(this._dio);

  Future<List<NotificationModel>> getMyNotifications() async {
    try {
      final response = await _dio.get('/notifications');
      if (response.statusCode == 200) {
        final List<dynamic> data = response.data;
        return data.map((json) => NotificationModel.fromJson(json)).toList();
      } else {
        throw Exception('Failed to load notifications');
      }
    } on DioException catch (e) {
      throw Exception(_getErrorMessage(e.response?.data));
    }
  }

  Future<void> markAsRead(String id) async {
    try {
      await _dio.put('/notifications/$id/read');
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
