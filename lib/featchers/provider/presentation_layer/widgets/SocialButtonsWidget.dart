import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';

import 'package:service_provider/featchers/provider/business_logic_layer/show.dart';
import 'package:service_provider/featchers/provider/data_layer/models/provider_model.dart';

import 'package:url_launcher/url_launcher.dart';
class SocialButtonsWidget extends StatelessWidget {
  final List<SocialLinks> links;
  final ProviderControllersh controller;

  const SocialButtonsWidget({
    Key? key,
    required this.links,
    required this.controller,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    if (links.isEmpty) return const SizedBox.shrink();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          "Contact Details".tr,
          style: const TextStyle(
              fontSize: 18, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 10),
        SizedBox(
  child: GridView.count(
    shrinkWrap: true,
    physics: const NeverScrollableScrollPhysics(),
    crossAxisCount: 2,
    childAspectRatio: 3,
    mainAxisSpacing: 10,
    crossAxisSpacing: 10,
    
          children: links.map((link) {
            Widget icon;
            Color iconColor;
            Color buttonColor;

            switch (link.typeCaseName?.toLowerCase()) {
              case 'phone':
                icon = const Icon(Icons.phone_outlined);
                iconColor = Colors.green;
                buttonColor = Colors.green.withOpacity(0.1);
                break;

              case 'whatsapp':
                icon = SvgPicture.asset("asset/icons/whatsapp 2.svg");
                iconColor = Colors.green;
                buttonColor = Colors.green.withOpacity(0.1);
                break;

              case 'facebook':
                icon = SvgPicture.asset("asset/icons/facebook.svg");
                iconColor = Colors.blue;
                buttonColor = Colors.blue.withOpacity(0.1);
                break;

              case 'instagram':
                icon = SvgPicture.asset("asset/icons/instagram.svg");
                iconColor = Colors.pink;
                buttonColor = Colors.pink.withOpacity(0.1);
                break;

              default:
                icon = const Icon(Icons.link);
                iconColor = Colors.orange;
                buttonColor = Colors.orange.withOpacity(0.1);
            }

            return OutlinedButton.icon(
              onPressed: () => _launchSocial(link),
              icon: icon,
              label: Text(
                link.typeCaseName ?? '',
                style: TextStyle(color: iconColor),
              ),
              style: OutlinedButton.styleFrom(
                backgroundColor: buttonColor,
                side: BorderSide(color: iconColor.withOpacity(0.3)),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
            );
          }).toList()
  ),
)

      ],
    );
  }
}


  Future<void> _launchSocial(SocialLinks link) async {
  final value = link.value;
  if (value == null || value.isEmpty) return;

  String url = value.trim();

  switch (link.typeCaseName?.toLowerCase()) {
    case 'phone':
      url = 'tel:$url';
      break;

    case 'whatsapp':
      final phone = url.replaceAll(RegExp(r'[^0-9+]'), '');
      url = 'https://wa.me/$phone';
      break;

    default:
      if (!url.startsWith('http://') && !url.startsWith('https://')) {
        url = 'https://$url';
      }
  }

  try {
    await launchUrl(
      Uri.parse(url),
      mode: LaunchMode.externalApplication, 
    
    );
  } catch (e) {
    Get.snackbar(
      'خطأ',
      'لا يمكن فتح الرابط',
      snackPosition: SnackPosition.BOTTOM,
      backgroundColor: Colors.redAccent,
      colorText: Colors.white,
    );
  }
}



