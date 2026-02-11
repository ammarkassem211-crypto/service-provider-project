import 'package:dio/dio.dart';
import 'package:service_provider/featchers/home/data_layer/sliderModel.dart';

class Homeservice {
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

  Future<List<Slidermodel>> getSlider() async {
    try {
      final response = await _dio.get('sliders');
    if (response.statusCode == 200) {
        final data = response.data;
        final List<dynamic> items = data is Map<String , dynamic> ? data['data'] ?? [] : data is List ? data : [];
        return Slidermodel.listFromJson(items);
      } else {
        throw Exception(' Fetching Failed: ${response.statusCode}');
      }
    } catch (e) {
      throw Exception('An Error occurred while connecting to the server :  $e');
    }
}
}