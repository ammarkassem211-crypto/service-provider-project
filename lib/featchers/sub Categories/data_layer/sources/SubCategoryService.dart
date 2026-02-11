import 'package:dio/dio.dart';
import 'package:get_storage/get_storage.dart';
import 'package:service_provider/featchers/sub%20Categories/data_layer/model/SubCategoriesModel.dart';

class Subcategoryservice {
  final Dio _dio = Dio(
    BaseOptions(
      baseUrl: 'http://94.72.98.154:8085/api',
      connectTimeout: const Duration(seconds: 15),
      receiveTimeout: const Duration(seconds: 15),
      headers: {
        'Accept': 'application/json',
        'Content-Type': 'application/json',
      },
      validateStatus: (status) => status != null && status < 500,
    ),
  );
  
   final GetStorage _storage = GetStorage();
   
  Subcategoryservice(){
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

  Future<List<Subcategoriesmodel>> fetchSubCategory({
    String? name,
    int? categoryId,
  }) async {
    try {
      final Map<String, dynamic> queryParameters = {};

      if (name != null && name.isNotEmpty) {
        queryParameters['name'] = name;
      }

      if (categoryId != null) {
        queryParameters['category_ids[]'] = categoryId;
      }

      final response = await _dio.get(
        '/sub-categories',
        queryParameters: queryParameters,
      );

      if (response.statusCode == 200 &&
          response.data != null &&
          response.data['success'] == true) {
        final List data = response.data['data'] ?? [];
        return data
            .map((e) => Subcategoriesmodel.fromJson(e))
            .toList();
      }

      if (response.statusCode == 422) {
        final message =
            response.data?['message'] ?? 'Invalid request data';
        throw message;
      }

      throw 'Unexpected server response';

    } on DioException catch (e) {
      throw _handleError(e);
    }
  }

  String _handleError(DioException e) {
    print('❌ DIO ERROR TYPE: ${e.type}');
    print('❌ MESSAGE: ${e.message}');
    print('❌ RESPONSE: ${e.response?.data}');
    print(
        '❌ FULL PATH: ${e.requestOptions.baseUrl}${e.requestOptions.path}');

    switch (e.type) {
      case DioExceptionType.connectionTimeout:
      case DioExceptionType.sendTimeout:
      case DioExceptionType.receiveTimeout:
        return 'انتهت مهلة الاتصال، حاول مرة أخرى';

      case DioExceptionType.connectionError:
        return 'لا يوجد اتصال بالإنترنت';

      case DioExceptionType.badResponse:
        return e.response?.data?['message'] ??
            'خطأ في الاستجابة من السيرفر';

      default:
        return 'حدث خطأ غير متوقع';
    }
  }
}

