
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:service_provider/featchers/provider/data_layer/models/provider_model.dart';
import 'package:service_provider/featchers/provider/data_layer/service/show.dart';

class ProviderControllersh extends GetxController {
  final ProviderService apiService = ProviderService();

  var providers = <ProviderModel>[].obs;
  var provider = Rxn<ProviderModel>();
  var isLoading = false.obs;
  var selectedTab = 0.obs;
  var currentGalleryIndex = 0.obs;
  
  Future<void> getProvider({required int id}) async {
    try {
      isLoading.value = true;
      provider.value = await apiService.getProviderById(serviceProvider: id);
    } catch (e) {
      Get.snackbar(
        'خطأ',
        'فشل في جلب البيانات: $e',
        backgroundColor: Colors.redAccent,
        colorText: Colors.white,
        snackPosition: SnackPosition.BOTTOM,
        margin: const EdgeInsets.all(10),

      );
    } finally {
      isLoading.value = false;
    }
  }
  void changeTab(int index) => selectedTab.value = index;
  void updateGalleryIndex(int index) => currentGalleryIndex.value = index;
}
