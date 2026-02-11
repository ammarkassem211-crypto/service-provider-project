import 'dart:io';

import 'package:dio/dio.dart';
import 'package:get_storage/get_storage.dart';
import 'package:service_provider/featchers/auth/data_layer/model/authModel.dart';
class Settingservice {
  final String? token = GetStorage().read("token");
  final Dio _dio = Dio(
    BaseOptions(
      baseUrl: 'http://94.72.98.154:8085/api/',
      connectTimeout: const Duration(seconds: 15),
      receiveTimeout: const Duration(seconds: 15),
      headers: {'Accept': 'application/json'},
    ),
  );

  final GetStorage _storage = GetStorage();

  Settingservice() {
    _dio.interceptors.add(
      InterceptorsWrapper(
        onRequest: (options, handler) {
          final lang = _storage.read('lang') ?? 'ar';
          options.headers['Accept-Language'] = lang;
          handler.next(options);
        },
      ),
    );
  }

  Future<AuthResponse> ContactUs({
    required String firstName,
    required String lastName,
    required String message,
    required String phone,
  }) async {
    try {
      final response = await _dio.post(
        'contacts',
        data: {
          "first_name": firstName,
          "last_name": lastName,
          "message": message,
          "phone": phone,
        },
        options: Options(
          headers: {'Authorization': 'Bearer $token'},
        ),
      );

      return AuthResponse.fromJson(response.data);
    } on DioException catch (e) {
      throw _handleError(e);
    }
  }

  Future<void> changePassword({
    required String oldPassword,
    required String newPassword,
    required String confirmPassword,
  }) async {
    try {
      await _dio.post(
        'auth/change-password',
        data: {
          "old_password": oldPassword,
          "new_password": newPassword,
          "new_password_confirmation": confirmPassword,
        },
        options: Options(
          headers: {'Authorization': 'Bearer $token'},
        ),
      );
      _storage.remove('token') ;
    } on DioException catch (e) {
      throw _handleError(e);
    }
  }

  Future<void> updateProfile({
    required String firstName,
    required String lastName,
    required String phone,
    required String cityId,
    File? image,
  }) async {
    final formData = FormData.fromMap({
      'first_name': firstName,
      'last_name': lastName,
      'phone': phone,
      'city_id': cityId,
      if (image != null)
        'image': await MultipartFile.fromFile(
          image.path,
          filename: image.path.split('/').last,
        ),
    });

    try {
      await _dio.post(
        'auth/update-profile',
        data: formData,
        options: Options(
          headers: {'Authorization': 'Bearer $token'},
        ),
      );
    } on DioException catch (e) {
      throw _handleError(e);
    }
  }

  Future<Map<String, dynamic>?> fetchAbout() async {
    try {
      final response = await _dio.get('pages');
      final List data = response.data['data'];

      return data.firstWhere(
        (e) => e['title'] == 'about',
        orElse: () => null,
      );
    } catch (e) {
      return null;
    }
  }

  String _handleError(DioException e) {
    print("❌ DIO ERROR: ${e.type}");
    print("❌ MESSAGE: ${e.message}");
    print("❌ RESPONSE: ${e.response?.data}");
    print("❌ PATH: ${e.requestOptions.uri}");

    if (e.type == DioExceptionType.connectionTimeout ||
        e.type == DioExceptionType.sendTimeout ||
        e.type == DioExceptionType.receiveTimeout) {
      return 'انتهت مهلة الاتصال، حاول مرة أخرى';
    } else if (e.type == DioExceptionType.connectionError) {
      return 'لا يوجد اتصال بالإنترنت';
    }

    return e.response?.data['message'] ?? 'حدث خطأ غير متوقع';
  }
}
