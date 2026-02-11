import 'package:get/get.dart';
import 'package:service_provider/featchers/categories/data_layer/model/catrgoriesModel.dart';
import 'package:service_provider/featchers/categories/data_layer/sources/categoryService.dart';
import 'package:service_provider/featchers/sub%20Categories/business_logic_layer/SubCategoryController.dart';


class Catrgorycontroller extends GetxController {
  final Categoryservice servicesApi = Categoryservice();

  final RxList<Catrgoriesmodel> catrgories = <Catrgoriesmodel>[].obs;
   final Rx<Catrgoriesmodel?> selectedCatrgories = Rx<Catrgoriesmodel?>(null);
  final Rx<Catrgoriesmodel?> selectedCategory = Rx<Catrgoriesmodel?>(null);
  final RxBool isLoading = false.obs;

  @override
  void onInit() {
    super.onInit();
    loadCategory(null);
  }

  Future<void> loadCategory(String? name) async {
  //  if (catrgories.isNotEmpty) return;

    isLoading.value = true;
    try {
      final result = await servicesApi.fetchCategory(name: name);
      catrgories.assignAll(result);
    } catch (e) {
      Get.snackbar('خطأ', e.toString());
    } finally {
      isLoading.value = false;
    }
  }

  void ONCategorySelected(Catrgoriesmodel category) {
    selectedCategory.value = category;

  }
   void onCategoySelected(Catrgoriesmodel? category) {
    selectedCatrgories.value = category;

    if (category == null) return;

    final subController = Get.find<Subcategorycontroller>();
    subController.loadSubCategory(categoryId: category.id!);
  }
}
