
import 'package:get/get.dart';
import 'package:service_provider/featchers/setting/data_layer/services/settingService.dart';

class AboutController extends GetxController {
  final isLoading = false.obs;
  final isExpanded = false.obs;


  final RxString description = ''.obs;
  final RxString phone = ''.obs;
  final RxString facebook = ''.obs;
  final RxString instagram = ''.obs;
  final RxString whatsapp = ''.obs;

  @override
  void onInit() {
    fetchAbout();
    super.onInit();
  }

String get shortDescription {
  final text = description.value;
  final index = text.indexOf('tutoring');
  if (index == -1) return text;
  return text.substring(0, index + 'tutoring'.length);
}

String get remainingDescription {
  final text = description.value;
  final index = text.indexOf('tutoring');
  if (index == -1) return '';
  return text.substring(index + 'tutoring'.length);
}

  Future<void> fetchAbout() async {
    isLoading.value = true;

    final data = await Settingservice().fetchAbout();

    if (data != null) {
      final content = data['content'] as String;

      description.value = _removeHtml(content);
      phone.value = _extractPhone(content);
      facebook.value = _extractLink(content, 'facebook');
     
      instagram.value = _extractLink(content, 'instagram');
      whatsapp.value = _extractLink(content, 'whatsapp');
    }

    isLoading.value = false;
  }

  String _removeHtml(String html) {
    return html.replaceAll(RegExp(r'<[^>]*>'), '');
  }

  String _extractPhone(String text) {
    final reg = RegExp(r'\+?\d[\d\s]{6,}');
    return reg.firstMatch(text)?.group(0) ?? '';
  }

  String _extractLink(String html, String key) {
  final reg = RegExp('href="([^"]*${key}[^"]*)"');
  return reg.firstMatch(html)?.group(1) ?? '';
}
}
