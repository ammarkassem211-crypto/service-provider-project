import 'package:dio/dio.dart';
import 'package:get_storage/get_storage.dart';
import 'package:service_provider/featchers/cities&state/data_layer/models/StateModel.dart';
import 'package:service_provider/featchers/cities&state/data_layer/models/citiyModels.dart';

class Services {
  final Dio _dio = Dio(
    BaseOptions(
      baseUrl: 'http://94.72.98.154:8085/api',
      connectTimeout: const Duration(seconds: 15),
      receiveTimeout: const Duration(seconds: 15),
      headers: {'Accept': 'application/json'},
    ),
  );
   final GetStorage _storage = GetStorage();
   
  Services(){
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

   Future<List<StateModel>> fetchState() async {
    try {
      final response = await _dio.get('/states');
      if (response.statusCode == 200 && response.data['success'] == true) {
        final List data = response.data['data'];
        return data.map((e) => StateModel.fromJson(e)).toList();
      }
      return [];
    } on DioException catch (e) {
      throw _handleError(e);
    }
  }

  Future<List<CityModel>> fetchCities({int? state_id}) async {
    try {
      final response = await _dio.get('/cities',
      queryParameters:  
      {
        if(state_id != null) 'state_id':state_id  ,
      },
      );
      if (response.statusCode == 200 && response.data['success'] == true) {
        final List data = response.data['data'];
        return data.map((e) => CityModel.fromJson(e)).toList();
      }
      return [];
    } on DioException catch (e) {
      throw _handleError(e);
    }
  }

  String _handleError(DioException e) {
    
    print("❌ DIO ERROR: ${e.type}");
    print("❌ ERROR MESSAGE: ${e.message}");
    print("❌ SERVER RESPONSE: ${e.response?.data}");
    print("❌ FULL PATH: ${e.requestOptions.baseUrl}${e.requestOptions.path}");
    
    if (e.type == DioExceptionType.connectionTimeout ||e.type == DioExceptionType.sendTimeout ||e.type == DioExceptionType.receiveTimeout) {
      return 'انتهت مهلة الاتصال، حاول مرة أخرى';
    } else if (e.type == DioExceptionType.connectionError) {
      return 'لا يوجد اتصال بالإنترنت';
    }
    
    return e.response?.data['message'] ?? 'حدث خطأ غير متوقع في النظام';
  }
}