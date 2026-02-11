import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:service_provider/core/const/appcolors.dart';
import 'package:service_provider/featchers/offers/business_logic_layer/offersControllers.dart';



class BestOffersSection extends StatefulWidget {
   BestOffersSection({super.key,});

  @override
  State<BestOffersSection> createState() => _BestOffersSectionState();
}

class _BestOffersSectionState extends State<BestOffersSection> {
   final controller = Get.put(Offerscontrollers());
  @override
  void initState() {
    super.initState();
    controller.fetchOffers(null);
  }

  @override
  Widget build(BuildContext context) {
    return  Obx(() {
  
  if (controller.isLoading.value) {
  
    return const Center(
      child: CircularProgressIndicator(),
    );
  }

  if (controller.offersList.isEmpty) {
   
    return  Center(
      child: Text(
        "No offers available".tr,
        style: TextStyle(fontSize: 16, color: Colors.grey),
      ),
    );
  }

  return Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20),
        child: RichText(
          text:  TextSpan(
            style: TextStyle(fontSize: 18, color: AppColors.textDark),
            children: [
              TextSpan(text: "Best".tr),
              TextSpan(
                text: "Offers".tr,
                style: TextStyle(
                  color: AppColors.accentOrange,
                  fontWeight: FontWeight.bold,
                ),
              ),
              TextSpan(text: "just for you".tr),
            ],
          ),
        ),
      ),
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
               
                image: offer.imageUrl != null && offer.imageUrl.isNotEmpty ? DecorationImage(
                        image: NetworkImage(offer.imageUrl),
                        fit: BoxFit.cover,
                        opacity: 1.0, 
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
