

import 'package:get/get.dart';
import 'package:service_provider/featchers/setting/data_layer/services/PrivacyDataSource.dart';

class PrivacyController extends GetxController {
  final privacyList = <Map<String, String>>[].obs;
  final PrivacyDataSource SettingService = PrivacyDataSource() ;
  final isLoading = false.obs;

  @override
  void onInit() {
    fetchPrivacy();
    super.onInit();
  }

  Future<void> fetchPrivacy() async {
    isLoading.value = true;

    final html = await SettingService.fetchPrivacyContent();
    if (html != null) {
      privacyList.value = _parsePrivacyHtml(html);
    }

    isLoading.value = false;
  }

  List<Map<String, String>> _parsePrivacyHtml(String html) {
    final List<Map<String, String>> list = [];

    final titleReg = RegExp(r'<h3>(.*?)<\/h3>');
    final descReg = RegExp(r'<p>(.*?)<\/p>');

    final titles = titleReg.allMatches(html).toList();
    final descriptions = descReg.allMatches(html).toList();

    for (int i = 0; i < titles.length; i++) {
      list.add({
        "title": _clean(titles[i].group(1)!),
        "description": i < descriptions.length
            ? _clean(descriptions[i].group(1)!)
            : '',
      });
    }

    return list;
  }

  String _clean(String text) {
    return text.replaceAll(RegExp(r'<[^>]*>'), '').trim();
  }
}