import 'package:dio/dio.dart';
import 'package:get_storage/get_storage.dart';
import 'package:service_provider/common/user/data_layer/user.dart';


class Userservice {
  final String? token = GetStorage().read("token");
  final Dio _dio = Dio(
    BaseOptions(
      baseUrl: 'http://94.72.98.154:8085/api/',
      connectTimeout: const Duration(seconds: 15),
      receiveTimeout: const Duration(seconds: 15),
      headers: {
        'Accept': 'application/json',
      },
    ),
  );
  
   final GetStorage _storage = GetStorage();
   
  Userservice(){
     _dio.interceptors.add(
      InterceptorsWrapper(
        onRequest: (options, handler) {
          final lang = _storage.read('lang') ;
          options.headers['Accept-Language'] = lang;
          handler.next(options);
        },
      ),
    );
  }

 
  Future<User> getUser() async {
    try {
      final response = await _dio.get(
        'auth/profile',
        options: Options(
          headers: {
            'Authorization': 'Bearer $token',
          },
        ),
      );
      if (response.statusCode == 200) {
      
        return User.fromJson(response.data['data']);
      } else {
        throw Exception('Failed to load user data');
      }
    } on DioException catch (e) {
      throw _handleError(e);
    }
  }

  String _handleError(DioException e) {
    print("❌ DIO ERROR: ${e.type}");
    print("❌ ERROR MESSAGE: ${e.message}");
    print("❌ SERVER RESPONSE: ${e.response?.data}");
    print("❌ FULL PATH: ${e.requestOptions.baseUrl}${e.requestOptions.path}");

    if (e.type == DioExceptionType.connectionTimeout ||
        e.type == DioExceptionType.sendTimeout ||
        e.type == DioExceptionType.receiveTimeout) {
      return 'انتهت مهلة الاتصال، حاول مرة أخرى';
    } else if (e.type == DioExceptionType.connectionError) {
      return 'لا يوجد اتصال بالإنترنت';
    }

    return e.response?.data['message'] ?? 'حدث خطأ غير متوقع في النظام';
  }
}
