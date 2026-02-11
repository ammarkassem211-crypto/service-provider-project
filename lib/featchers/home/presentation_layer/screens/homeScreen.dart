import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:service_provider/common/user/logic_layer/userController.dart';
import 'package:service_provider/core/const/app_image.dart';
import 'package:service_provider/core/const/appcolors.dart';
import 'package:service_provider/featchers/categories/presentation_layer/allCategory.dart';
import 'package:service_provider/featchers/home/business_logic_layer/homeController.dart';
import 'package:service_provider/featchers/home/presentation_layer/widgets/best_offers_section.dart';
import 'package:service_provider/featchers/provider/presentation_layer/screens/providerScreen.dart';
import '../widgets/banner.dart';
import '../widgets/categories_section.dart';
import '../widgets/homeHeader.dart';
import '../widgets/ministries_section.dart';
import '../widgets/searchSection.dart';
import '../widgets/service_providers_section.dart';

class Homescreen extends StatefulWidget {
  
   Homescreen({super.key});
  
  
  @override
  State<Homescreen> createState() => _HomescreenState();
}
class _HomescreenState extends State<Homescreen> {
  final Homecontroller controller = Get.put(Homecontroller());
  final user = Usercontroller().u.value ;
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
            child: Image.asset(
              AppImage().headerBackGround,
              fit: BoxFit.cover,
            ),
          ),
          Positioned(
            top: 20,
            left: 10,
            right: 10,
            child: HomeHeader(),
          ),

          Align(
            alignment: Alignment.bottomCenter,
            child: Container(
              height: height * 0.88, 
              padding: EdgeInsets.all(20),
              decoration: BoxDecoration(

                color:AppColors.ContainerColor,
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(35),
                  topRight: Radius.circular(35),
                ),
              ),

                child: SingleChildScrollView(
                    
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const SizedBox(height: 20),
                             SearchSection(
                             
                            ),
                            const SizedBox(height: 20),
                            Obx(() {
                              if (controller.isLoading.value) {
                                return const Center(child: CircularProgressIndicator());
                                }
                                return PromoBanner(
                                  images: controller.SlidersList.map((slider) => slider.imageUrl).toList(),
                                  autoPlayInterval: const Duration(seconds: 4),
                                  );
                                  }),
                            const SizedBox(height: 25),
                            CategoriesSection(
                                onShowAll: () {
                                       Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => CategoriesScreen(),
          ),
        );
                                   },
                              ),
                            const SizedBox(height: 20),
                            
                            MinistriesSection(), 
                            const SizedBox(height: 20),                           
                            BestOffersSection(),
                            const SizedBox(height: 20),
                            ServiceProvidersSection(
                            
                                     onShowAll: () {
                                         print("Show all service providers clicked");
                                         Get.to(ServiceProvidersScreen());
                                               },
                                       ),
                                       SizedBox(height: 75,)
                      ],
                      ),
                      ),
                      ),       
                     )
                    ]
                     )
                      );
  }
}
