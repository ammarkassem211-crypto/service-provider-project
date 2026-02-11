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

  Future<List<ProviderModel>> getProvider({
    int? categoryId,
    int? subCategoryId,
    int? cityId,
    int? tagId,
    String? name,
  }) async {
   
    final queryParameters = <String, dynamic>{
      'category_id': categoryId,
      'sub_category_id': subCategoryId,
      'city_id': cityId,
      'name': name,
    }..removeWhere((key, value) => value == null);

    if (tagId != null) {
      queryParameters['tags[0]'] = tagId;
    }

    try {
   
      final response = await _dio.get(
        'service-providers',
        queryParameters: queryParameters,
        options: Options(
          headers: _token != null ? {'Authorization': 'Bearer $_token'} : null,
        ),
      );

      if (response.statusCode == 200) {
        final data = response.data;
        
      
        final List<dynamic> items = (data is Map && data.containsKey('data')) 
            ? data['data'] 
            : (data is List ? data : []);

        return ProviderModel.listFromJson(items);
      } else {
        throw 'حدث خطأ في جلب البيانات: ${response.statusCode}';
      }
    } on DioException catch (e) {
      
      throw _handleDioError(e);
    }
  }

  String _handleDioError(DioException e) {
    if (e.type == DioExceptionType.connectionTimeout) return "انتهت مهلة الاتصال بالخادم";
    if (e.type == DioExceptionType.receiveTimeout) return "الخادم استغرق وقتاً طويلاً للرد";
    return e.response?.data['message'] ?? "حدث خطأ غير متوقع";
  }
}