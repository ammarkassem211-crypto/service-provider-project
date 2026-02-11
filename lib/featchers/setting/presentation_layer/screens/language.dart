import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:service_provider/common/locale/localeController.dart';
import 'package:service_provider/core/const/appcolors.dart';

class Language extends StatefulWidget {
  const Language({super.key});

  @override
  State<Language> createState() => _LanguageState();
}

class _LanguageState extends State<Language> {
  LocaleController controller = Get.find();
  @override
  Widget build(BuildContext context) {
   final height = MediaQuery.of(context).size.height;

    return Container(
      height: height * 0.30,
      padding: const EdgeInsets.all(16),
      decoration: const BoxDecoration(
        color:AppColors.ContainerColor ,
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Expanded(
                child: Text(
                  "Language".tr,
                  textAlign: TextAlign.center,
                  style: GoogleFonts.poppins(
                    fontSize: 18,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
              IconButton(
                icon: const Icon(Icons.close),
                onPressed: () => Navigator.pop(context),
              ),
            ]),
            const SizedBox(height: 20),
            TextButton(onPressed: () {
              controller.changeLang("en");
            }, child: Text("English")),
            const SizedBox(height: 15),
            TextButton(onPressed: () {
              controller.changeLang("ar");
            }, child: Text("Arabic"))
        ],
      )
    );
  }
}