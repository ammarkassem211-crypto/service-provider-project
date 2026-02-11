import 'package:dio/dio.dart';
import 'package:get_storage/get_storage.dart';
import 'package:service_provider/featchers/provider/data_layer/models/provider_model.dart';

class ProviderService {
  final GetStorage _storage = GetStorage();
  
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
   final GetStorage _storagee = GetStorage();
   
  ProviderService(){
     _dio.interceptors.add(
      InterceptorsWrapper(
        onRequest: (options, handler) {
          final lang = _storagee.read('lang') ;
          options.headers['Accept-Language'] = lang;
          handler.next(options);
        },
      ),
    );
  }

  String? get _token => _storage.read("token");
  Future<ProviderModel> getProviderById({required int serviceProvider}) async {
    try {
      final response = await _dio.get(
        'service-providers/$serviceProvider',
        options: Options(
          headers: _token != null ? {'Authorization': 'Bearer $_token'} : null,
        ),
      );

      if (response.statusCode == 200 && 
          response.data != null && 
          response.data['data'] != null) {
        return ProviderModel.fromJson(response.data['data'] as Map<String, dynamic>);
      } else {
        throw 'لم يتم العثور على بيانات لهذا المزود';
      }
    } on DioException catch (e) {
      throw _handleDioError(e);
    }
  }

  String _handleDioError(DioException e) {
    if (e.type == DioExceptionType.connectionTimeout) return "انتهت مهلة الاتصال بالخادم";
    if (e.type == DioExceptionType.receiveTimeout) return "الخادم استغرق وقتاً طويلاً للرد";

    if (e.response?.data != null && e.response!.data is Map && e.response!.data['message'] != null) {
      return e.response!.data['message'];
    }
    return "حدث خطأ غير متوقع: ${e.message}";
  }
}
