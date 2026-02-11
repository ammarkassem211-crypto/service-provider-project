
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:service_provider/core/const/app_image.dart';
import 'package:service_provider/core/const/appcolors.dart';
import 'package:service_provider/featchers/notifications/presentation_layer/screens/not.dart';
import 'package:service_provider/featchers/offers/business_logic_layer/offersControllers.dart';
import 'package:service_provider/featchers/super.dart';
import '../widgets/offer_card.dart';

class OffersScreen extends StatefulWidget {
  OffersScreen({super.key});

  @override
  State<OffersScreen> createState() => _OffersScreenState();
}

class _OffersScreenState extends State<OffersScreen> {
  final Offerscontrollers controller = Get.put(Offerscontrollers());
  final searchController = TextEditingController();
  
  @override
  void initState() {
    super.initState();
    controller.fetchOffers(null);
  }
   @override
  void dispose() {
    searchController.dispose(); 
    super.dispose();
  }


  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.of(context).size.height;
    return Scaffold(
      body: 
      Stack(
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
            top: 40,
            left: 20,
            right: 20,
            child:  Row(
                       mainAxisAlignment: MainAxisAlignment.spaceBetween,
                       crossAxisAlignment: CrossAxisAlignment.start,
                       children: [
                         IconButton(onPressed: () {
                           Get.off(SuperScreen());
                         }, icon: Icon(Icons.arrow_back , color:AppColors.blackIcon,)),
                          Text(
                           "Offers List".tr,
                           style: TextStyle(
                             fontSize: 22, 
                             fontWeight: FontWeight.bold, 
                             color:AppColors.textDark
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
              height: height * 0.88,
                
              padding: EdgeInsets.all(5),
              decoration: BoxDecoration(
                border: Border.all(color: Colors.grey),

                color: AppColors.ContainerColor,
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(35),
                  topRight: Radius.circular(35),
                ),
              ),

                child: SingleChildScrollView(
                    
                    child: Column(
                      children: [

                        Container(
                 // margin: const EdgeInsets.symmetric(horizontal: 20),
                  height: 50,
                  decoration: BoxDecoration(
                    color:AppColors.ContainerColor,
                    borderRadius: BorderRadius.circular(15),

                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.08),
                        blurRadius: 10,
                        offset: const Offset(0, 4),
                      ),
                    ],
                  ),
                  child: 
                  TextField(
  controller: searchController,
  decoration: InputDecoration(
    hintText: "Search..".tr,
    hintStyle: TextStyle(color:AppColors.hintSearch),
    prefixIcon: IconButton(
        icon:  Icon(Icons.search, color:AppColors.IconSearch),
        onPressed: () {
          final query = searchController.text.trim();
          controller.fetchOffers(
            query.isEmpty ? null : query,
          );
        },
    ),
    border: InputBorder.none,
    contentPadding: const EdgeInsets.symmetric(vertical: 14),
  ),
),

                ),
                
              
              SizedBox(height: 20),
                SizedBox(
                  height: MediaQuery.of(context).size.height * 0.6,
                
                  child: Obx(() {
                    if (controller.isLoading.value) {
                      return const Center(child: CircularProgressIndicator());
                      }
                      if (controller.offersList.isEmpty) {
                        return  Center(child: Text("No offers available".tr));
                        }
                        return GridView.builder(
                          padding: const EdgeInsets.only(left: 20, right: 20, bottom: 100),
                          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                            crossAxisCount: 2,
                            crossAxisSpacing: 15,
                            mainAxisSpacing: 15,
                            childAspectRatio: 0.85,
                            ),
                            itemCount: controller.offersList.length,
                            itemBuilder: (context, index) {
                              return OfferCard.fromModel(controller.offersList[index]);
                              },
                              );
                              }),
                              ),
                      ],
                    ),
                ),
            )
          )
        ]
      )
            );
  }
}
