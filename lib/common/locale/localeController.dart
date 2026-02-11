import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';

class LocaleController extends GetxController {
  final box = GetStorage();
  final Rx<Locale?> language = Rx<Locale?>(null);

  @override
  void onInit() {
    super.onInit();

    String? langCode = box.read('lang');

    if (langCode == null) {
      language.value = Get.deviceLocale;
      box.write('lang', Get.deviceLocale?.languageCode ?? 'en');
    } else {
      language.value = Locale(langCode);
    }
  }

  void changeLang(String code) {
    final locale = Locale(code);
    language.value = locale;
    box.write('lang', code);
    Get.updateLocale(locale);
  }
}
