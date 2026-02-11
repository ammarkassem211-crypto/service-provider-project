import 'package:get/get.dart';
import 'package:service_provider/featchers/tags/data_layer/sources/TagService.dart';
import 'package:service_provider/featchers/tags/data_layer/model/tagsModel.dart';

class Tagscontroller extends GetxController{
  final Tagservice servicesApi = Tagservice();

  final RxList<Tagsmodel> Tags = <Tagsmodel>[].obs;
  final Rx<Tagsmodel?> selectedTags = Rx<Tagsmodel?>(null);
  final RxBool isLoading = false.obs;

  
  @override
  void onInit() {
    super.onInit();
    loadTags();
  }

  Future<void> loadTags() async {
    if (Tags.isNotEmpty) return;

    isLoading.value = true;
    try {
      final result = await servicesApi.fetchTags();
      Tags.assignAll(result);
    } catch (e) {
      Get.snackbar('خطأ', e.toString());
    } finally {
      isLoading.value = false;
    }
  }

  void ONTagsSelected(Tagsmodel? tag) {
    selectedTags.value = tag;
    if(tag == null) return ;

  }
}