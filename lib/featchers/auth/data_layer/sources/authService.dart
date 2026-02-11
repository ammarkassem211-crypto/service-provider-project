
import 'dart:developer';
import 'dart:io';
import 'package:dio/dio.dart';
import 'package:get_storage/get_storage.dart';
import 'package:service_provider/featchers/auth/data_layer/model/authModel.dart';
import 'package:service_provider/featchers/cities&state/data_layer/models/citiyModels.dart';

class AuthService {
  final box = GetStorage();
  final String? token = GetStorage().read("token");
  
  final Dio _dio = Dio(
    BaseOptions(
      baseUrl: 'http://94.72.98.154:8085/api',
      connectTimeout: const Duration(seconds: 15),
      receiveTimeout: const Duration(seconds: 15),
      headers: {'Accept': 'application/json'},
    ),
  );

  Future<List<CityModel>> fetchCities() async {
    try {
      final response = await _dio.get('/cities');
      if (response.statusCode == 200 && response.data['success'] == true) {
        final List data = response.data['data'];
        return data.map((e) => CityModel.fromJson(e)).toList();
      }
      return [];
    } on DioException catch (e) {
      throw _handleError(e);
    }
  }

  Future<AuthResponse> login({
    required String phone,
    required String password,
  }) async {
    try {
      final response = await _dio.post(
        '/auth/login',
        data: {'phone': phone, 'password': password},
      );
      if (response.statusCode == 200 && response.data != null && response.data['data']?['token'] != null) {
        final token = response.data['data']['token'];
        await box.write('token', token);
        print('Token saved: ${box.read('token')}');
      }
      return AuthResponse.fromJson(response.data);
    } on DioException catch (e) {
      throw _handleError(e);
    }
  }

  Future<AuthResponse> register({
    required String firstName,
    required String lastName,
    required String phone,
    required String password,
    required String passwordConfirmation,
    required int cityId,
  }) async {
    try {
      final response = await _dio.post(
        '/auth/register',
        data: {
          "first_name": firstName,
          "last_name": lastName,
          "phone": phone,
          "password": password,
          "password_confirmation": passwordConfirmation,
          "city_id": cityId,
        },
        
      );
      
        
      return AuthResponse.fromJson(response.data);
    } on DioException catch (e) {
      throw _handleError(e);
    }
  }

  Future<void> verifyOtp({
    required String phone,
    required int code,
    required int forVerifyAccount,
  }) async {
    try {
      final response = await _dio.post(
        '/auth/verify-code',
        data: {
          "phone": phone,
          "code": code,
          "for_verifiy_account": forVerifyAccount,
        },
      );
      if (response.statusCode == 200 && response.data != null && response.data['data']?['token'] != null) {
        final token = response.data['data']['token'];
        await box.write('token', token);
        print('Token saved: ${box.read('token')}');
      }
      if (response.data['success'] != true) {
        throw response.data['message'] ?? 'فشل التحقق من الكود';
      }
    } on DioException catch (e) {
      throw _handleError(e);
    }
  }

  Future<void> resendOtp({required String phone}) async {
    try {
      final response = await _dio.post(
        '/auth/resend-code',
        data: {"phone": phone},
      );
      if (response.data['success'] != true) {
        throw response.data['message'] ?? 'فشل إعادة إرسال الكود';
      }
    } on DioException catch (e) {
      throw _handleError(e);
    }
  }

  Future<Map<String, dynamic>> sendResetPasswordCode({required String phone}) async {
    try {
      final response = await _dio.post(
        '/auth/forget-password',
        data: {"phone": phone},
      );
      return response.data;
    } on DioException catch (e) {
      throw _handleError(e);
    }
    
  }

  Future<AuthResponse> resetPassword({
    required String phone,
    required String code ,
    required String password,
    required String password_confirmation
  }) async {
    try {
      print("Sending Phone: $phone");
      print("Sending Code: $code");
      print("Sending Password: $password");
      final response = await _dio.post(
        '/auth/reset-password',
        data: {
          'phone': phone, 
          'code' : code ,
          'password': password ,
          'password_confirmation' : password_confirmation
          },
      );
      log("Response Data : ${response.data}");
      return AuthResponse.fromJson(response.data);
    } on DioException catch (e) {
      throw _handleError(e);
    }
    }

 Future<void> BecameProvider({
    required String provider_name,
    required String shop_name,
    required String sub_category_id,
    required String cityId,
    required String description,
    required List<Map<dynamic, dynamic>> social_links, 
    File? image,
  }) async {
    
    final Map<String, dynamic> formDataMap = {
      'provider_name': provider_name,
      'shop_name[ar]': shop_name, 
      'shop_name[en]': shop_name,
      'sub_category_id': sub_category_id,
      'city_id': cityId,
      'description[en]': description,
      'description[ar]' : description
    };

    
    for (var i = 0; i < social_links.length; i++) {
    
      formDataMap['social_links[$i][type]'] = social_links[i]['type'] ?? ''; 
      formDataMap['social_links[$i][value]'] = social_links[i]['value'] ?? ''; 
    }

    
    if (image != null) {
      formDataMap['image'] = await MultipartFile.fromFile(
        image.path,
        filename: image.path.split('/').last,
      );
    }

   
    final formData = FormData.fromMap(formDataMap);

    try {
      await _dio.post(
        '/service-providers',
        data: formData,
        options: Options(
          headers: {
            'Authorization': 'Bearer ${box.read('token')}',
          },
        ),
      );
    } on DioException catch (e) {
      print(e.response!.data);
      print(e.response!.statusCode);
      print("❌ Dio Error: ${e.message}");
      throw e.message.toString();
    }
  }

Future<bool> logout()async{
  try{
    final response = await _dio.delete('/auth/logout', options: Options(
      headers: {
        'Authorization': 'Bearer ${box.read('token')}',
      }
    ));
    if(response.statusCode == 200 || response.statusCode == 204){
      box.remove('token') ;
      return true ;
    }else{
      return false ;
    }
  }on DioException catch (e) {
      throw _handleError(e);
    }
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
 