import 'package:get/get.dart';

class FilterController extends GetxController {
  var category = 'None'.obs;
  var subCategory = 'None'.obs;
  var state = 'None'.obs;
  var city = 'None'.obs;
  var tag = 'None'.obs;

  void resetFilters() {
    category.value = 'None';
    subCategory.value = 'None';
    state.value = 'None';
    city.value = 'None';
    tag.value = 'None';
  }
}
