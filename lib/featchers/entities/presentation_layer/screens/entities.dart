
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:service_provider/core/const/app_image.dart';
import 'package:service_provider/core/const/appcolors.dart';
import 'package:service_provider/featchers/entities/business_logic_layer/govermentController.dart';
import 'package:service_provider/featchers/entities/presentation_layer/widgets/entityCard.dart';
import 'package:service_provider/featchers/notifications/presentation_layer/screens/not.dart';
import 'package:service_provider/featchers/super.dart';

class Entities extends StatefulWidget {
  const Entities({super.key});

  @override
  State<Entities> createState() => _EntitiesState();
}

class _EntitiesState extends State<Entities> {
  Govermentcontroller controller = Get.put(Govermentcontroller());
  final searchController = TextEditingController();

  @override
  void initState() {
    super.initState();
    controller.fetchGoverments(null);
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
              top: 30,
              left: 10,
              right: 10,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  IconButton(
                    onPressed: () => Get.off(SuperScreen()),
                    icon: const Icon(Icons.arrow_back, color: AppColors.blackIcon),
                  ),
                   Text(
                    "Government entities".tr,
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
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
                padding: const EdgeInsets.all(20),
                decoration: const BoxDecoration(
                  color:AppColors.ContainerColor,
                  borderRadius: BorderRadius.vertical(
                    top: Radius.circular(35),
                  ),
                ),
                child:
                 Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const SizedBox(height: 20),
                    TextField(
                      controller: searchController ,
                      decoration: InputDecoration(
                        hintText: "Search..".tr,
                        prefixIcon: IconButton(
                          onPressed: () {
                            final query = searchController.text.trim();
                            controller.fetchGoverments(
                              query.isEmpty ? null : query,);
                              }, 
                           icon:  Icon(Icons.search),
                           ),
                        
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(15),
                        ),
                      ),
                    ),
                    const SizedBox(height: 20),
                    Expanded(
                   child:    Obx(() {
                  if (controller.isLoading.value) {
                    return const Center(child: CircularProgressIndicator());
                    }
                    if (controller.Goverment.isEmpty) {
                       return  Center(child: Text("No Goverment-Entities".tr));
                       }
                      return GridView.builder(
                        itemCount: controller.Goverment.length,
                        padding: const EdgeInsets.symmetric(horizontal: 10),
                        gridDelegate:
                            const SliverGridDelegateWithFixedCrossAxisCount(
                          crossAxisCount: 2,
                          childAspectRatio: 2.1,
                          crossAxisSpacing: 10,
                          mainAxisSpacing: 10,
                        ),
                        itemBuilder: (context, index) {
                          return EntityCard(
                            name: controller.Goverment[index].name ?? '',
                            icon: controller.Goverment[index].svg_image ?? '',
                            socialLinks: controller.Goverment[index].socialLinks ?? [],
                          );
                        },
                      );
   } ),
  
                    )
  
                  ]
                )
                
                
                ),
                
              ),
            
          ],
         )
        );
  

  }
    
  }


// class EntityCard extends StatelessWidget {
//   final String name;
//   final String icon;
//   final List<SocialLinks> socialLinks;

//   const EntityCard({
//     super.key,
//     required this.name,
//     required this.icon,
//     required this.socialLinks,
//   });

//   @override
//   Widget build(BuildContext context) {
//     return 
//     InkWell(
//       onTap: () => showModalBottomSheet(
//         context: context,
//         builder: (context) => E(socialLinks: socialLinks, governmentName: name),
//       ),
//       child: Container(
//         width: 160,
//         padding: const EdgeInsets.all(8),
//         decoration: BoxDecoration(
//           color: Color(0xFF435334),
//           borderRadius: BorderRadius.circular(12),
//         ),
//         child: Row(
//           children: [
//             SvgPicture.string(
//               icon,
//               color: Colors.white,
//               width: 28,
//               height: 28,
//             ),
//             const SizedBox(width: 8),
//             Expanded(
//               child: Text(
//                 name,
//                 maxLines: 2,
//                 overflow: TextOverflow.ellipsis,
//                 style: const TextStyle(
//                   color: Colors.white,
//                   fontSize: 12,
//                   fontWeight: FontWeight.w500,
//                   height: 1.1,
//                 ),
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }
