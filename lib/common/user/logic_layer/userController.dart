import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:service_provider/common/user/data_layer/user.dart' show User;
import 'package:service_provider/common/user/data_layer/userService.dart';


class Usercontroller extends GetxController {
  var u = Rxn<User>(); 
  var isLoading = true.obs;
  final Userservice apiService = Userservice();

  void fetchUser() async {
    isLoading.value = true;
    try {
     
      u.value = await apiService.getUser();
    } catch (e) {
      Get.snackbar(
        'user',
        'Fetch Failed: $e',
        backgroundColor: Colors.red,
        colorText: Colors.white,
      );
      print(e);
    } finally {
      isLoading.value = false;
    }
  }
}
