
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:service_provider/common/widgets/FilterBottomSheet.dart';
import 'package:service_provider/core/const/app_image.dart';
import 'package:service_provider/core/const/appcolors.dart';
import 'package:service_provider/featchers/notifications/presentation_layer/screens/not.dart';
import 'package:service_provider/featchers/provider/business_logic_layer/providersController.dart';
import 'package:service_provider/featchers/provider/data_layer/models/provider_model.dart';
import 'package:service_provider/featchers/provider/presentation_layer/screens/ServiceDetailsPage.dart';
import 'package:service_provider/featchers/provider/presentation_layer/widgets/provider_card.dart';


class ServiceProvidersScreen extends StatefulWidget {
  const ServiceProvidersScreen({super.key});

  @override
  State<ServiceProvidersScreen> createState() => _ServiceProvidersScreenState();
}

class _ServiceProvidersScreenState extends State<ServiceProvidersScreen> {
  
  final ProviderController controller = Get.put(ProviderController());
  final searchController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.of(context).size.height;

    return Scaffold(
      body: Stack(
        children: [
          
          Positioned(
            top: 0,
            left: 0,
            right: 0,
            height: height * 0.35,
            child: Container(
              color: Colors.blueAccent, 
               child: Image.asset(AppImage().headerBackGround, fit: BoxFit.cover),
            ),
          ),

         
          Positioned(
            top: 40,
            left: 20,
            right: 20,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                IconButton(
                  onPressed: () => Get.back(),
                  icon: const Icon(Icons.arrow_back, color:AppColors.blackIcon),
                  
                ),
                 Text(
                  "Service Provider".tr,
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    color:AppColors.textDark,
                  ),
                ),
               InkWell(onTap: () {
               Navigator.push(context, MaterialPageRoute(builder: (context) => NotificationsPage(),));
            },
            child:SvgPicture.asset("asset/icons/bell-notification-social-media (3) 1 (1).svg")  ,
            ),
              ],
            ),
          ),

         
          Align(
            alignment: Alignment.bottomCenter,
            child: Container(
              height: height * 0.85, 
             
              padding: const EdgeInsets.only(top: 20, left: 20, right: 20),
              decoration: const BoxDecoration(
                color: AppColors.ContainerColor,
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(35),
                  topRight: Radius.circular(35),
                ),
              ),
              child: Column(
                children: [
                
                  Container(
                    height: 50,
                    decoration: BoxDecoration(
                      color: AppColors.ContainerColor,
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(color: Colors.grey.shade300),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.05),
                          blurRadius: 10,
                          offset: const Offset(0, 5),
                        ),
                      ],
                    ),
                    child:
                     TextField(
                      controller: searchController,
                      decoration: InputDecoration(
                        hintText: "Search..".tr,
                        hintStyle: TextStyle(color:AppColors.IconSearch),
                        prefixIcon: IconButton(
                          icon: Icon(Icons.search, color: AppColors.hintSearch),
                         onPressed: () {
                          final query = searchController.text.trim();
                          controller.fetchProviders(name: query.isEmpty ? null : query,);
                          },

                              ),
                        //Icon(Icons.search, color: Colors.grey.shade400),
                        suffixIcon: IconButton(
                            icon: const Icon(Icons.tune,
                                color: Colors.grey),
                            onPressed: () {
                              showModalBottomSheet(
                                              context: context,
                                              builder: (context) => FilterBottomSheet(),
                                 );
                            },
                          ),
                      
                        border: InputBorder.none,
                        contentPadding: const EdgeInsets.symmetric(vertical: 15),
                      ),
                    ),
                  ),

                  const SizedBox(height: 20),

               
                  Expanded(
                    child: Obx(() {
                   
                      if (controller.isLoading.value) {
                        return const Center(
                          child: CircularProgressIndicator(color:AppColors.primaryOrange),
                        );
                      }

                   
                      if (controller.providers.isEmpty) {
                         return Column(
                           mainAxisAlignment: MainAxisAlignment.center,
                           children: [
                             Icon(Icons.search_off, size: 50, color: AppColors.IconSearch),
                              Text("No providers found".tr),
                           ],
                         );
                      }

                     
                      return ListView.builder(
                        padding: const EdgeInsets.only(bottom: 20),
                        itemCount: controller.providers.length,
                        itemBuilder: (context, index) {
                          final ProviderModel provider = controller.providers[index];
                          return ProviderCard(
                            provider: provider,
                            onTap: () {
                              Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (_) =>
                                        ServiceDetailsPage(
                                          id: provider.id,
                                          
                                    ),
                                  ),
                                );
                            },
                          );
                        },
                      );
                    }),
                  ),
                  SizedBox(height: 50,)
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}