import 'package:dio/dio.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import '../../../../core/services/api_service.dart';
import '../../../events/data/models/expo_model.dart';
import '../models/company_model.dart';
import '../models/lead_model.dart';
import '../models/lead_stats_model.dart';
import '../models/product_model.dart';

part 'exhibitor_remote_data_source.g.dart';

@riverpod
ExhibitorRemoteDataSource exhibitorRemoteDataSource(ExhibitorRemoteDataSourceRef ref) {
  return ExhibitorRemoteDataSource(ref.read(dioProvider));
}

class ExhibitorRemoteDataSource {
  final Dio _dio;
  ExhibitorRemoteDataSource(this._dio);

  Future<CompanyModel> getMyCompany() async {
    try {
      final response = await _dio.get('/companies/my');
      return CompanyModel.fromJson(response.data);
    } on DioException catch (e) {
      throw Exception(_getErrorMessage(e.response?.data));
    }
  }

  Future<CompanyModel> getCompanyById(String id) async {
    try {
      final response = await _dio.get('/companies/$id');
      return CompanyModel.fromJson(response.data);
    } on DioException catch (e) {
      throw Exception(_getErrorMessage(e.response?.data));
    }
  }

  Future<CompanyModel> updateCompanyProfile(Map<String, dynamic> data) async {
    try {
      final response = await _dio.put('/companies/my', data: data);
      return CompanyModel.fromJson(response.data);
    } on DioException catch (e) {
      throw Exception(_getErrorMessage(e.response?.data));
    }
  }

  Future<List<ExpoModel>> getAvailableExposForExhibitor() async {
    try {
      final response = await _dio.get('/expos');
      return (response.data as List).map((e) => ExpoModel.fromJson(e)).toList();
    } on DioException catch (e) {
      throw Exception(_getErrorMessage(e.response?.data));
    }
  }

  Future<void> requestEnrollment(String expoId) async {
    try {
      await _dio.post('/companies/my/enroll', data: {'expoId': expoId});
    } on DioException catch (e) {
      throw Exception(_getErrorMessage(e.response?.data));
    }
  }

  Future<List<dynamic>> getEnrollmentRequests() async {
    try {
      final response = await _dio.get('/companies/enrollments');
      return response.data;
    } on DioException catch (e) {
      throw Exception(_getErrorMessage(e.response?.data));
    }
  }

  Future<List<CompanyModel>> getCompaniesByExpo(String expoId) async {
    try {
      final response = await _dio.get('/companies/expo/$expoId');
      return (response.data as List).map((c) => CompanyModel.fromJson(c)).toList();
    } on DioException catch (e) {
      throw Exception(_getErrorMessage(e.response?.data));
    }
  }

  Future<List<LeadModel>> getLeads() async {
    try {
      final response = await _dio.get('/leads');
      return (response.data as List).map((l) => LeadModel.fromJson(l)).toList();
    } on DioException catch (e) {
      throw Exception(_getErrorMessage(e.response?.data));
    }
  }

  Future<LeadModel> addLead(String visitorId, String expoId) async {
    try {
      final response = await _dio.post('/leads', data: {
        'visitorId': visitorId,
        'expoId': expoId,
      });
      return LeadModel.fromJson(response.data);
    } on DioException catch (e) {
      throw Exception(_getErrorMessage(e.response?.data));
    }
  }

  Future<LeadModel> updateLeadStatus(String leadId, LeadStatus status) async {
    try {
      final response = await _dio.put('/leads/$leadId', data: {
        'status': status.name,
      });
      return LeadModel.fromJson(response.data);
    } on DioException catch (e) {
      throw Exception(_getErrorMessage(e.response?.data));
    }
  }

  Future<LeadStatsModel> getLeadStats() async {
    try {
      final response = await _dio.get('/leads/stats');
      return LeadStatsModel.fromJson(response.data);
    } on DioException catch (e) {
      throw Exception(_getErrorMessage(e.response?.data));
    }
  }

  Future<List<ProductModel>> getCatalog() async {
    try {
      final response = await _dio.get('/companies/my');
      final company = CompanyModel.fromJson(response.data);
      return company.products;
    } on DioException catch (e) {
      throw Exception(_getErrorMessage(e.response?.data));
    }
  }

  Future<ProductModel> addProduct(Map<String, dynamic> data) async {
    try {
      final response = await _dio.post('/companies/my/products', data: data);
      return ProductModel.fromJson(response.data);
    } on DioException catch (e) {
      throw Exception(_getErrorMessage(e.response?.data));
    }
  }

  Future<void> removeProduct(String id) async {
    try {
      await _dio.delete('/companies/my/products/$id');
    } on DioException catch (e) {
      throw Exception(_getErrorMessage(e.response?.data));
    }
  }

  String _getErrorMessage(dynamic data) {
    if (data is Map && data.containsKey('message')) {
      return data['message'];
    }
    return 'Operation failed. Please try again.';
  }
}
