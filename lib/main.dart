
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:service_provider/common/locale/localeController.dart';
import 'package:service_provider/common/locale/locale.dart';
import 'package:service_provider/splashScren.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await GetStorage.init();

  final box = GetStorage();

  
  if (box.read('lang') == null) {
    box.write('lang', Get.deviceLocale?.languageCode ?? 'en');
  }

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
   
    final LocaleController controller = Get.put(LocaleController());

  
    return Obx(() => GetMaterialApp(
          debugShowCheckedModeBanner: false,
          title: 'Flutter Demo',
          theme: ThemeData(
            colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
          ),
          locale: controller.language.value,
          translations: MyLocale(),
          home: SplashScreen(),
        ));
  }
}
