import 'package:dio/dio.dart';
import 'package:get_storage/get_storage.dart';
import 'package:service_provider/featchers/offers/data_layer/model/offferModel.dart';


class OffersService {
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
    OffersService(){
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

  Future<List<OfferModel>> getOffers({String? name}) async {
    try {
      final response = await _dio.get('offers',
      queryParameters:  
      {
        if(name != null) 'name':name  ,
      },
      
      );

      if (response.statusCode == 200) {
        final data = response.data;
        final List<dynamic> items = data is Map<String , dynamic> ? data['data'] ?? [] : data is List ? data : [];
        return OfferModel.listFromJson(items);
      } else {
        throw Exception(' Fetching Failed: ${response.statusCode}');
      }
    } catch (e) {
      throw Exception('An Error occurred while connecting to the server :  $e');
    }
}
}
