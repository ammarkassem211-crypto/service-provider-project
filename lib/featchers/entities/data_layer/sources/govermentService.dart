import 'dart:developer';

import 'package:dio/dio.dart';
import 'package:get_storage/get_storage.dart';
import 'package:service_provider/featchers/entities/data_layer/model/govermentModel.dart';

class Govermentservice {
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
   
  Govermentservice(){
     _dio.interceptors.add(
      InterceptorsWrapper(
        onRequest: (options, handler) {
          final lang = _storage.read('lang') ?? 'en';
          options.headers['Accept-Language'] = lang;
          handler.next(options);
        },
      ),
    );
  }

  Future<List<Govermentmodel>> getGoverment({String? name}) async {
    try {
      final response = await _dio.get('goverment-entities',
      queryParameters:  
      {
        if(name != null) 'name':name  ,
      },
      
      );
      
      if (response.data is List) {
        final List<dynamic> data = response.data;
        return data.map((item) => Govermentmodel.fromJson(item)).toList();
      } else if (response.data is Map && response.data['data'] != null) {
        final List<dynamic> data = response.data['data'];
        return data.map((item) => Govermentmodel.fromJson(item)).toList();
      }
      
      return [];
    } catch (e) {
      log("Parsing Error: $e");
      throw Exception("Error parsing data: $e");
    }
  }
}
