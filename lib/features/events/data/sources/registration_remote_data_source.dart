import 'package:dio/dio.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import '../../../../core/services/api_service.dart';
import '../models/registration_model.dart';

part 'registration_remote_data_source.g.dart';

@riverpod
RegistrationRemoteDataSource registrationRemoteDataSource(RegistrationRemoteDataSourceRef ref) {
  return RegistrationRemoteDataSource(ref.watch(dioProvider));
}

class RegistrationRemoteDataSource {
  final Dio _dio;
  RegistrationRemoteDataSource(this._dio);

  Future<List<RegistrationModel>> getMyRegistrations() async {
    try {
      final response = await _dio.get('/registrations');
      if (response.statusCode == 200) {
        final List<dynamic> data = response.data;
        return data.map((json) => RegistrationModel.fromJson(json)).toList();
      } else {
        throw Exception('Failed to load registrations');
      }
    } on DioException catch (e) {
      throw Exception(_getErrorMessage(e.response?.data));
    }
  }

  Future<RegistrationModel> registerForExpo(String expoId) async {
    try {
      final response = await _dio.post('/registrations', data: {'expoId': expoId});
      if (response.statusCode == 201) {
        return RegistrationModel.fromJson(response.data);
      } else {
        throw Exception('Failed to register');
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
