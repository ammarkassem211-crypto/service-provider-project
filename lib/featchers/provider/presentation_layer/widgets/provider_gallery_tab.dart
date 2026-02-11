import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_state_manager/src/rx_flutter/rx_obx_widget.dart';
import 'package:service_provider/featchers/provider/business_logic_layer/show.dart';
import 'package:service_provider/featchers/provider/data_layer/models/provider_model.dart';

class GalleryTabWidget extends StatelessWidget {
  final List<Gallery> gallery;
  final ProviderControllersh controller;

  const GalleryTabWidget({
    Key? key,
    required this.gallery,
    required this.controller,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    if (gallery.isEmpty) {
      return Center(
        child: Padding(
          padding: const EdgeInsets.all(20.0),
          child: Text("No Photo in the Gallery".tr),
        ),
      );
    }

    return Column(
      children: [

        CarouselSlider(
          options: CarouselOptions(
            height: 250,
            enlargeCenterPage: true,
            autoPlay: true,
            aspectRatio: 16 / 9,
            viewportFraction: 0.8,
            onPageChanged: (index, reason) {
              controller.updateGalleryIndex(index);
            },
          ),
          items: gallery.map((item) {
            return Container(
              margin: const EdgeInsets.all(5.0),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(15),
                child: item.originalUrl != null
                    ? Image.network(
                        item.originalUrl!,
                        fit: BoxFit.cover,
                        width: 1000,
                        errorBuilder:
                            (context, error, stackTrace) {
                          return Container(
                            color: Colors.grey[200],
                            child: const Center(
                              child: Icon(
                                Icons.broken_image,
                                size: 50,
                              ),
                            ),
                          );
                        },
                      )
                    : Container(
                        color: Colors.grey[200],
                        child: const Center(
                          child: Icon(
                            Icons.image,
                            size: 50,
                          ),
                        ),
                      ),
              ),
            );
          }).toList(),
        ),

        const SizedBox(height: 15),

     
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: gallery.asMap().entries.map((entry) {

            return Obx(() {
              final isActive =
                  controller.currentGalleryIndex.value ==
                      entry.key;

              return Container(
                width: isActive ? 20.0 : 8.0,
                height: 8.0,
                margin: const EdgeInsets.symmetric(horizontal: 4.0),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(5),
                  color: isActive
                      ? Colors.orange
                      : Colors.grey.shade300,
                ),
              );
            });

          }).toList(),
        ),
      ],
    );
  }
}
