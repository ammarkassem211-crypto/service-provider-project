import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:service_provider/featchers/provider/business_logic_layer/show.dart';
import 'package:service_provider/featchers/provider/data_layer/models/provider_model.dart';
import 'package:service_provider/featchers/provider/presentation_layer/widgets/OffersTabWidget%20.dart';
import 'package:service_provider/featchers/provider/presentation_layer/widgets/provider_details_tab.dart';
import 'package:service_provider/featchers/provider/presentation_layer/widgets/provider_gallery_tab.dart';

class TabContentWidget extends StatelessWidget {
  final ProviderModel service;
  final ProviderControllersh controller;

  const TabContentWidget({
    Key? key,
    required this.service,
    required this.controller,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Obx(() {

      if (controller.selectedTab.value == 0) {
        return DetailsTabWidget(
          service: service,
          controller: controller,
        );
      } else if (controller.selectedTab.value == 1) {
        return GalleryTabWidget(
          gallery: service.gallery ?? [],
          controller: controller,
        );
      } else {
        return OffersTabWidget();
       
      }
    });
  }
}
