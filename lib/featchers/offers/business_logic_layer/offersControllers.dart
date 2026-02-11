
import 'package:get/get.dart';
import 'package:service_provider/core/const/appcolors.dart';
import 'package:service_provider/featchers/offers/data_layer/model/offferModel.dart';
import 'package:service_provider/featchers/offers/data_layer/sources/offersService.dart';

class Offerscontrollers extends GetxController{
  var offersList = <OfferModel>[].obs ;
  var isLoading = true.obs ;
  final OffersService apiService = OffersService() ;

  void fetchOffers(String? name) async {
    isLoading.value = true;
    try {
      offersList.assignAll(await apiService.getOffers(name: name));
    } catch (e) {
      Get.snackbar(
        'offer',
        'fetch Failed: $e',
        backgroundColor:AppColors.snackbarColorErorr ,
        colorText:AppColors.textWhite,
      );
      print(e);
    } finally {

      offersList.refresh();
      isLoading.value = false;
    }
  }
}