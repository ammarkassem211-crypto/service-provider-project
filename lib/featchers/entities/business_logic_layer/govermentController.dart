import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:service_provider/core/const/appcolors.dart';
import 'package:service_provider/featchers/entities/data_layer/model/govermentModel.dart';
import 'package:service_provider/featchers/entities/data_layer/sources/govermentService.dart';
import 'package:url_launcher/url_launcher.dart';

class Govermentcontroller extends GetxController {
  final Govermentservice apiService = Govermentservice();
  var Goverment = <Govermentmodel>[].obs;
  var isLoading = true.obs;

  void fetchGoverments(String? name) async {
    isLoading.value = true; 
    try {
   
      var fetchedData = await apiService.getGoverment(name: name);
    
      if (fetchedData.isNotEmpty) {
        Goverment.assignAll(fetchedData);
   
      }
    } catch (e) {
      Get.snackbar(
        'Error',
        'Fetch Failed: $e',
        backgroundColor:AppColors.snackbarColorErorr,
        colorText:AppColors.textWhite,
        snackPosition: SnackPosition.TOP,
        margin: const EdgeInsets.all(10),
      );
      print("Error fetching providers: $e");
    } finally {
      Goverment.refresh();
      isLoading.value = false; 
    
    }
  }

   // ================= Links =================
  Future<void> launchUniversalLink(String url, String schemePrefix) async {
    if (url.isEmpty) return;

    final Uri nativeUri = Uri.parse("$schemePrefix$url");
    final Uri webUri = Uri.parse(url);

    try {
      final launched = await launchUrl(
        nativeUri,
        mode: LaunchMode.externalNonBrowserApplication,
      );

      if (!launched) {
        await launchUrl(webUri, mode: LaunchMode.externalApplication);
      }
    } catch (_) {
      await launchUrl(webUri, mode: LaunchMode.externalApplication);
    }
  }

  Future<void> launchCaller(String phoneNumber) async {
    final Uri telUri = Uri.parse('tel:$phoneNumber');

    if (await canLaunchUrl(telUri)) {
      await launchUrl(telUri);
    } else {
      showError('لا يمكن فتح سجل المكالمات');
    }
  }

  // ================= Error =================
  void showError(String msg) {
    Get.snackbar(
      'خطأ',
      msg,
      backgroundColor: AppColors.snackbarColorErorr,
      colorText: AppColors.textWhite,
      snackPosition: SnackPosition.BOTTOM,
    );
  }
}
