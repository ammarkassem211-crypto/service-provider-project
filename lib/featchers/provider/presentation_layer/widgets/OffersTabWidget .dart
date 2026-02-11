import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:service_provider/featchers/offers/business_logic_layer/offersControllers.dart';

class OffersTabWidget extends StatelessWidget {
  final Offerscontrollers controller = Get.put(Offerscontrollers());

   OffersTabWidget({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      if (controller.isLoading.value) {
        return const Center(child: CircularProgressIndicator());
      }

      if (controller.offersList.isEmpty) {
        return Center(
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: Text(
              "No offers available".tr,
              style: const TextStyle(fontSize: 16, color: Colors.grey),
            ),
          ),
        );
      }

      return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
        
          const SizedBox(height: 15),
          SizedBox(
            height: 160,
            child: ListView.separated(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              scrollDirection: Axis.horizontal,
              itemCount: controller.offersList.length,
              separatorBuilder: (_, __) => const SizedBox(width: 15),
              itemBuilder: (context, index) {
                final offer = controller.offersList[index];

                return Container(
                  width: 160,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(15),
                    color: Colors.blue.shade100,
                    image: offer.imageUrl != null && offer.imageUrl.isNotEmpty
                        ? DecorationImage(
                            image: NetworkImage(offer.imageUrl),
                            fit: BoxFit.cover,
                          )
                        : null,
                  ),
                  alignment: Alignment.bottomLeft,
                  padding: const EdgeInsets.all(8),
                );
              },
            ),
          ),
        ],
      );
    });
  }
}
