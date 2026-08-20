import 'package:dio/dio.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import '../../../../core/services/api_service.dart';
import '../models/expo_model.dart';

part 'events_remote_data_source.g.dart';

@riverpod
EventsRemoteDataSource eventsRemoteDataSource(EventsRemoteDataSourceRef ref) {
  return EventsRemoteDataSource(ref.watch(dioProvider));
}

class EventsRemoteDataSource {
  final Dio _dio;
  EventsRemoteDataSource(this._dio);

  Future<List<ExpoModel>> getExpos() async {
    try {
      final response = await _dio.get('/expos');
      
      if (response.statusCode == 200) {
        final List<dynamic> data = response.data;
        return data.map((json) => ExpoModel.fromJson(json)).toList();
      } else {
        throw Exception('Failed to load expos');
      }
    } on DioException catch (e) {
      throw Exception(_getErrorMessage(e.response?.data));
    }
  }

  Future<ExpoModel> createExpo(Map<String, dynamic> data) async {
    try {
      final response = await _dio.post('/expos', data: data);
      if (response.statusCode == 201) {
        return ExpoModel.fromJson(response.data);
      } else {
        throw Exception('Failed to create expo');
      }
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
