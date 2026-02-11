import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:service_provider/featchers/entities/business_logic_layer/govermentController.dart';
import 'package:service_provider/featchers/setting/presentation_layer/widgets/contactButton.dart';

class BuildLinkButton extends StatelessWidget {
  final BuildContext context;
  final dynamic link;

   BuildLinkButton({
    Key? key,
    required this.context,
    required this.link,
  }) : super(key: key);
final controller = Get.find<Govermentcontroller>();
  @override
  Widget build(BuildContext _) {

    final type = link.type_case_name ?? '';
    final value = link.value ?? '';

    switch (type) {
      case 'PHONE':
        return ContactButton(
          svgPath: "asset/icons/phone-call-01.svg",
          label: 'Phone Number',
          onTap: () => controller.launchCaller(value),
        );

      case 'FACEBOOK':
        return ContactButton(
          svgPath: "asset/icons/facebook.svg",
          label: 'Facebook',
          onTap: () => controller.launchUniversalLink(
            
            value,
            "fb://facewebmodal/f?href=",
          ),
        );

      case 'INSTAGRAM':
        return ContactButton(
          svgPath: "asset/icons/instagram.svg",
          label: 'Instagram',
          onTap: () => controller.launchUniversalLink(
            
            value,
            "instagram://tag?name=",
          ),
        );

      default:
        return const SizedBox();
    }
  }
}
