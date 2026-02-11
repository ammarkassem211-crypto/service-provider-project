
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:service_provider/core/const/appcolors.dart';
import 'package:service_provider/featchers/setting/business_logic_layer/AboutController.dart';
import 'package:service_provider/featchers/setting/presentation_layer/widgets/contactButton.dart';
import 'package:url_launcher/url_launcher.dart';


class Aboutus extends StatelessWidget {
  Aboutus({super.key});

  final controller = Get.put(AboutController());

  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.of(context).size.height;

    return Container(
      height: height * 0.42,
      padding: const EdgeInsets.all(16),
      decoration: const BoxDecoration(
        color: AppColors.ContainerColor ,
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      child: Obx(() {
        if (controller.isLoading.value) {
          return const Center(child: CircularProgressIndicator());
        }

        return 
         SingleChildScrollView(
          child: 
        Column(
          children: [
            Row(children: [
              Expanded(
                child: Text(
                  "About Us".tr,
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
            Obx(() {
  return RichText(
    text: TextSpan(
      style: const TextStyle(
        color:AppColors.textDark ,
        fontSize: 12,
      ),
      children: [
        TextSpan(
          text: controller.isExpanded.value
              ? controller.description.value
              : controller.shortDescription,
        ),

        if (!controller.isExpanded.value)
          WidgetSpan(
            alignment: PlaceholderAlignment.middle,
            child: GestureDetector(
              onTap: () => controller.isExpanded.value = true,
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 4),
                child: Text(
                  ' more',
                  style: TextStyle(
                    color: AppColors.primaryOrange ,
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ),
          ),
      ],
    ),
  );
}),

            const SizedBox(height: 25),

            Column(children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  ContactButton(
                    svgPath: "asset/icons/facebook.svg",
                    label: 'Facebook',
                    onTap: () => _open(controller.facebook.value),
                  ),
                  ContactButton(
                    svgPath:"asset/icons/instagram.svg",
                    label: 'Instagram',
                    onTap: () => _open(controller.instagram.value),
                  ),
                  ContactButton(
                    svgPath: "asset/icons/whatsapp 2.svg",
                    label: "WhatsApp",
                    onTap: () => _open(controller.whatsapp.value),
                  ),
                ],
              ),
              const SizedBox(height: 10),
              ContactButton(
                svgPath: "asset/icons/phone-call-01.svg",
                label: "Phone",
                onTap: () => _open('tel:${controller.phone.value}'),
              ),
            ])
          ],
        )
        );

      }),
    );
  }

  void _open(String url) async {
    if (url.isEmpty) return;
    final uri = Uri.parse(url);
    await launchUrl(uri, mode: LaunchMode.externalApplication);
  }
}
