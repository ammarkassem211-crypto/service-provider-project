
import 'package:get/get.dart';
import 'package:service_provider/core/const/appcolors.dart';
import 'package:service_provider/featchers/home/data_layer/homeService.dart';
import 'package:service_provider/featchers/home/data_layer/sliderModel.dart';

class Homecontroller extends GetxController{
  var SlidersList = <Slidermodel>[].obs ;
  var isLoading = true.obs ;
  final Homeservice apiService = Homeservice() ;

  void fetchSliders() async {
    isLoading.value = true;
    try {
      SlidersList.assignAll(await apiService.getSlider());
      
    } catch (e) {
      Get.snackbar(
        'cart',
        'fetch Failed: $e',
        backgroundColor:AppColors.snackbarColorErorr,
        colorText: AppColors.textWhite,
      );
      print(e);
    } finally {

      SlidersList.refresh();
      isLoading.value = false;
    }
  }
  @override
void onInit() {
  fetchSliders();
  super.onInit();
}

}