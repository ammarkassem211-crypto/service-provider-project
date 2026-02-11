
import 'package:dio/dio.dart';
import 'package:get_storage/get_storage.dart';
import 'package:service_provider/featchers/categories/data_layer/model/catrgoriesModel.dart';

class Categoryservice {
  final Dio _dio = Dio(
    BaseOptions(
      baseUrl: 'http://94.72.98.154:8085/api',
      connectTimeout: const Duration(seconds: 15),
      receiveTimeout: const Duration(seconds: 15),
      responseType: ResponseType.json,
      headers: {'Accept': 'application/json'},
    ),
  );

  final GetStorage _storage = GetStorage();

  Categoryservice() {
    _dio.interceptors.add(
      InterceptorsWrapper(
        onRequest: (options, handler) {
          final lang = _storage.read('lang');
          options.headers['Accept-Language'] = lang;
          handler.next(options);
        },
      ),
    );
  }

  Future<List<Catrgoriesmodel>> fetchCategory({String? name}) async {
    try {
      final response = await _dio.get(
        '/categories',
        queryParameters: {if (name != null) 'name': name},
      );

      if (response.statusCode == 200 && response.data['success'] == true) {
        final List data = response.data['data'];
        return data.map((e) => Catrgoriesmodel.fromJson(e)).toList();
      }
      return [];
    } on DioException catch (e) {
      throw _handleError(e);
    }
  }

  String _handleError(DioException e) {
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
