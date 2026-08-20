import 'package:dio/dio.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import '../../../../core/services/api_service.dart';
import '../models/entry_log_model.dart';

part 'staff_remote_data_source.g.dart';

@riverpod
StaffRemoteDataSource staffRemoteDataSource(StaffRemoteDataSourceRef ref) {
  return StaffRemoteDataSource(ref.watch(dioProvider));
}

class StaffRemoteDataSource {
  final Dio _dio;
  StaffRemoteDataSource(this._dio);

  Future<List<EntryLogModel>> getDailyLogs() async {
    try {
      final response = await _dio.get('/registrations/staff/stats');
      if (response.statusCode == 200) {
        final List<dynamic> data = response.data['recentEntries'];
        return data.map((json) => EntryLogModel.fromJson(json)).toList();
      }
      return [];
    } on DioException catch (e) {
      throw Exception(_getErrorMessage(e.response?.data));
    }
  }

  Future<int> getTodayCount() async {
    try {
      final response = await _dio.get('/registrations/staff/stats');
      return response.data['totalEntriesToday'] ?? 0;
    } catch (_) {
      return 0;
    }
  }

  Future<EntryLogModel> verifyVisitor(String qrData) async {
    try {
      final response = await _dio.post('/registrations/verify', data: {'qrCode': qrData});
      
      if (response.statusCode == 200) {
        return EntryLogModel(
          id: DateTime.now().millisecondsSinceEpoch.toString(),
          visitorName: response.data['visitorName'],
          expoTitle: response.data['expoTitle'] ?? 'Current Expo',
          entryTime: DateTime.parse(response.data['entryTime']),
        );
      } else {
        throw Exception(response.data['message'] ?? 'Verification failed');
      }
    } on DioException catch (e) {
      throw Exception(_getErrorMessage(e.response?.data));
    }
  }

  Future<void> requestAssignment(String expoId) async {
    try {
      await _dio.post('/registrations/staff/enroll', data: {'expoId': expoId});
    } on DioException catch (e) {
      throw Exception(_getErrorMessage(e.response?.data));
    }
  }

  Future<List<dynamic>> getAssignments() async {
    try {
      final response = await _dio.get('/registrations/staff/assignments');
      return response.data;
    } on DioException catch (e) {
      throw Exception(_getErrorMessage(e.response?.data));
    }
  }

  Future<List<dynamic>> searchRegistration(String query) async {
    try {
      final response = await _dio.get('/registrations/staff/search', queryParameters: {'query': query});
      return response.data;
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
