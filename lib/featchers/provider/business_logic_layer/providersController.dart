
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:service_provider/core/const/appcolors.dart';
import 'package:service_provider/featchers/provider/data_layer/service/providerService.dart';
import 'package:service_provider/featchers/provider/data_layer/models/provider_model.dart';

class ProviderController extends GetxController {
  final ProviderService apiService = ProviderService();

  var providers = <ProviderModel>[].obs;
  var provider = Rxn<ProviderModel>();

  var isLoading = false.obs;
  

  var selectedTab = 0.obs;
  var currentGalleryIndex = 0.obs;
  
  Future<void> fetchProviders({
    int? categoryId,
    int? subCategoryId,
    int? cityId,
    int? tagId,
    String? name,
  }) async {
    try {
      isLoading.value = true;
      providers.clear(); 

      final fetchedData = await apiService.getProvider(
        categoryId: categoryId,
        subCategoryId: subCategoryId,
        cityId: cityId,
        tagId: tagId,
        name: name,
      );

      providers.assignAll(fetchedData);
    } catch (e) {
      Get.snackbar(
        'Error',
        'Fetch Failed: $e',
        backgroundColor: AppColors.snackbarColorErorr,
        colorText: AppColors.textWhite,
        snackPosition: SnackPosition.BOTTOM,
        margin: const EdgeInsets.all(10),
      );
    } finally {
      isLoading.value = false;
    }
  }
  
  @override
  void onInit() {
    fetchProviders();
    super.onInit();
  }
}
