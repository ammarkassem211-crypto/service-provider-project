import 'package:dio/dio.dart';
import 'package:get_storage/get_storage.dart';
import 'package:service_provider/featchers/notifications/data_layer/model/NotificationModel.dart';


class NotificationsService {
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
  
  NotificationsService(){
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


  Future<List<NotificationModel>> getNotifications() async {
    try {
      final response = await _dio.get('/notifications'
      , options: Options(
          headers: {
            'Authorization': 'Bearer $token',
          },
        ),);

      final List notifications = response.data['data'];

      return notifications.map((e) => NotificationModel.fromJson(e)).toList();
    } catch (e) {
      throw Exception('Failed to load notifications');
    }
  }
}
