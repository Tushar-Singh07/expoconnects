import 'package:dio/dio.dart';
import 'package:image_picker/image_picker.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'api_service.dart';

part 'upload_service.g.dart';

@riverpod
UploadService uploadService(UploadServiceRef ref) {
  return UploadService(ref.watch(dioProvider));
}

class UploadService {
  final Dio _dio;
  UploadService(this._dio);

  Future<String> uploadImage(XFile image) async {
    try {
      final fileName = image.name;
      final formData = FormData.fromMap({
        'image': MultipartFile.fromBytes(
          await image.readAsBytes(),
          filename: fileName,
        ),
      });

      final response = await _dio.post('/upload', data: formData);

      if (response.statusCode == 200) {
        return response.data['url'];
      } else {
        throw Exception('Failed to upload image');
      }
    } on DioException catch (e) {
      throw Exception(e.response?.data['message'] ?? 'Network error occurred during upload');
    }
  }
}
