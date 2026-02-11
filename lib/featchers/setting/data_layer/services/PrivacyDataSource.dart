
import 'package:dio/dio.dart';

class PrivacyDataSource {
  final Dio _dio = Dio(
    BaseOptions(
      baseUrl: 'http://94.72.98.154:8085/api/',
      headers: {'Accept': 'application/json'},
    ),
  );

  Future<String?> fetchPrivacyContent() async {
    try {
      final response = await _dio.get('pages');
      final List data = response.data['data'];

      final privacy = data.firstWhere(
        (e) => e['title'] == 'privacy',
        orElse: () => null,
      );

      return privacy?['content'];
    } catch (e) {
      return null;
    }
  }
}
