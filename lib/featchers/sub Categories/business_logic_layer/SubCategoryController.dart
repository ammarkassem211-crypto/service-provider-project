import 'package:get/get.dart';
import 'package:service_provider/featchers/sub%20Categories/data_layer/model/SubCategoriesModel.dart';
import 'package:service_provider/featchers/sub%20Categories/data_layer/sources/SubCategoryService.dart';


class Subcategorycontroller extends GetxController {
  final Subcategoryservice servicesApi = Subcategoryservice();

  final RxList<Subcategoriesmodel> Subcatrgories = <Subcategoriesmodel>[].obs;
  final Rx<Subcategoriesmodel?> selectedSubCatrgories =Rx<Subcategoriesmodel?>(null);

Future<void> loadSubCategory({ int? categoryId}) async {
  try {
    selectedSubCatrgories.value = null;
    Subcatrgories.clear();

    final result = await servicesApi.fetchSubCategory(
      categoryId: categoryId,
    );

    Subcatrgories.assignAll(result);
  } catch (e) {
    Get.snackbar("Error", e.toString());
  }
}
  void onSubCategotySelected(Subcategoriesmodel? sub) {
    selectedSubCatrgories.value = sub;
  }
  @override
  void onInit() {
    loadSubCategory(categoryId: null);

    super.onInit();
  }
}
