
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:get/get.dart';
import 'package:service_provider/featchers/provider/business_logic_layer/show.dart';
import 'package:service_provider/featchers/provider/presentation_layer/widgets/TabContentWidget.dart';
import 'package:service_provider/featchers/provider/presentation_layer/widgets/customTabWidget.dart';
import 'package:service_provider/featchers/provider/presentation_layer/widgets/info_row.dart';

class ServiceDetailsPage extends StatefulWidget {
  final int id;

  const ServiceDetailsPage({Key? key, required this.id}) : super(key: key);

  @override
  State<ServiceDetailsPage> createState() => _ServiceDetailsPageState();
}

class _ServiceDetailsPageState extends State<ServiceDetailsPage> {

  final ProviderControllersh controller = Get.put(ProviderControllersh());

  @override
  void initState() {
    super.initState();

    
    controller.getProvider(id: widget.id);
  }

  @override
  void dispose() {
    Get.delete<ProviderControllersh>();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Obx(() {

        if (controller.isLoading.value) {
          return const Center(
            child: CircularProgressIndicator(),
          );
        }

        final service = controller.provider.value;

        if (service == null) {
          return Center(
            child: Text(
              "No data is available".tr,
              style: const TextStyle(fontSize: 18),
            ),
          );
        }

        return ListView(
          padding: EdgeInsets.zero,
          children: [

            /// Header Image
            Stack(
              children: [
                SizedBox(
                  height: 250,
                  width: double.infinity,
                  child: service.mainImage?.originalUrl != null
                      ? Image.network(
                          service.mainImage!.originalUrl!,
                          fit: BoxFit.cover,
                        )
                      : const Icon(Icons.image, size: 50),
                ),

                SafeArea(
                  child: IconButton(
                    icon: const Icon(Icons.arrow_back),
                    onPressed: () => Get.back(),
                  ),
                ),
              ],
            ),

            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [

                  const SizedBox(height: 20),

                  Row(
                    children: [
                      Text(
                        service.providerName ?? "",
                        style: const TextStyle(
                          fontSize: 24,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      Spacer(),
                      Text(service.subCategory?.name ?? "", style: TextStyle(color: Colors.grey),) ,
                    ],
                  ),

                  const SizedBox(height: 10),

                  InfoRowWidget(
                    icon: Icons.location_city_outlined,
                    text: service.address ?? "",
                  ),

                  const SizedBox(height: 25),
                  Row(
                        children: [
                          CustomTabWidget(
                            title: "Details".tr,
                            index: 0,
                            controller: controller,
                          ),
                          const SizedBox(width: 10),
                          CustomTabWidget(
                            title: "Gallery".tr,
                            index: 1,
                            controller: controller,
                          ),
                          const SizedBox(width: 10),
                          CustomTabWidget(
                            title: "Offers".tr,
                            index: 2,
                            controller: controller,
                          ),
                        ],
                        ),
                    

                  const SizedBox(height: 25),

                
                 TabContentWidget(
                        service: service,
                        controller: controller,
                 ),
                     

                  const SizedBox(height: 50),
                ],
              ),
            ),
          ],
        );
      }),
    );
  }
}
