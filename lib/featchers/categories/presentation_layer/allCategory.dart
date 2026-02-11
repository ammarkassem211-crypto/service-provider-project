import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:service_provider/core/const/app_image.dart';
import 'package:service_provider/core/const/appcolors.dart';
import 'package:service_provider/featchers/categories/business_logic_layer/catrgoryController.dart';
import 'package:service_provider/featchers/categories/presentation_layer/ne.dart';
import 'package:service_provider/featchers/notifications/presentation_layer/screens/not.dart';

class CategoriesScreen extends StatefulWidget {
  const CategoriesScreen({super.key});

  @override
  State<CategoriesScreen> createState() => _CategoriesScreenState();
}

class _CategoriesScreenState extends State<CategoriesScreen> {
  @override
  Widget build(BuildContext context) {
    final Catrgorycontroller controller = Get.put(Catrgorycontroller());
    final searchController = TextEditingController();
    final height = MediaQuery.of(context).size.height;

    return Scaffold(
      body: Stack(
        children: [
       
          Positioned(
            top: 0,
            left: -3,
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
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                IconButton(
                  onPressed: () {
                  
                    Get.back();
                  },
                  icon: const Icon(Icons.arrow_back, color: Colors.black),
                ),
                const SizedBox(width: 10),
                Text(
                  "All Categories".tr,
                  style: const TextStyle(
                    color: AppColors.textDark,
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                ),
          
                InkWell(
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => NotificationsPage(),
                      ),
                    );
                  },
                  child: SvgPicture.asset(
                    "asset/icons/bell-notification-social-media (3) 1 (1).svg",
                    height: 22,
                  ),
                ),
              ],
            ),
          ),

       
          Align(
            alignment: Alignment.bottomCenter,
            child: Container(
              height: height * 0.85,
              decoration: const BoxDecoration(
                color:AppColors.ContainerColor ,
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(35),
                  topRight: Radius.circular(35),
                ),
              ),
              child: Padding(
                padding: const EdgeInsets.all(15.0),
                child: Column(
                  children: [
                     Container(
                      padding: EdgeInsets.all(10),
                      margin: EdgeInsets.all(8),
                      decoration: BoxDecoration(
                        color:AppColors.ContainerColor ,
                         borderRadius: BorderRadius.circular(15),
                          border: Border.all(color: Colors.grey.shade300),
                           boxShadow: [
                              BoxShadow(
                                  color: Colors.grey.withOpacity(0.1),
                                    blurRadius: 10,
                                      offset: const Offset(0, 5),
                                        )
                                         ],
                                         ),
                       child: TextField(
                          controller: searchController,
                          decoration: InputDecoration(
                            border: InputBorder.none,
                            hintText: "Search..".tr,
                            hintStyle: TextStyle(color: AppColors.hintSearch),
                            prefixIcon: IconButton(
                              icon: Icon(Icons.search, color:AppColors.IconSearch),
                             onPressed: () {
                              final query = searchController.text.trim();
                              controller.loadCategory( query.isEmpty ? null : query);
                              },
                       
                                  ),
                          )
                       ),
                     ),
               
                
                    Expanded(
                      child: Obx(() {
                        if (controller.isLoading.value) {
                          return const Center(
                            child: CircularProgressIndicator(),
                          );
                        }
                
                        if (controller.catrgories.isEmpty) {
                          return Center(
                            child: Text("No Categories".tr),
                          );
                        }
                
                        return GridView.builder(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 20, vertical: 10),
                          gridDelegate:
                              const SliverGridDelegateWithFixedCrossAxisCount(
                            crossAxisCount: 4,
                            childAspectRatio: 0.75,
                            crossAxisSpacing: 10,
                            mainAxisSpacing: 15,
                          ),
                          itemCount: controller.catrgories.length,
                          itemBuilder: (context, index) {
                            final cat = controller.catrgories[index];
                            final isSelected =
                                controller.selectedCategory.value?.id ==
                                    cat.id;
                            return InkWell(
                              onTap: () {
                                controller.ONCategorySelected(cat);
                                  Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                      builder: (_) =>
                                          Ne( 
                                            categoryId: cat.id! , 
                                            Name: cat.name!,
                                          ),
                                    ),
                                  );
                           
                              },
                              child: Column(
                                children: [
                                  AnimatedContainer(
                                    duration:
                                        const Duration(milliseconds: 250),
                                    curve: Curves.easeInOut,
                                    height: 60,
                                    width: 60,
                                    decoration: BoxDecoration(
                                      shape: BoxShape.circle,
                                      color: isSelected
                                          ? const Color(0xFFFFF4EC)
                                          : Colors.grey.shade50,
                                      border: Border.all(
                                        color: isSelected
                                            ? AppColors.accentOrange
                                            : Colors.transparent,
                                        width: 2,
                                      ),
                                    ),
                                    child: Center(
                                      child: cat.svgImage != null
                                          ? SvgPicture.string(
                                              cat.svgImage!,
                                              width: 30,
                                              height: 30,
                                              colorFilter:
                                                  ColorFilter.mode(
                                                isSelected
                                                    ? AppColors.accentOrange
                                                    : AppColors.hintSearch,
                                                BlendMode.srcIn,
                                              ),
                                            )
                                          : Icon(
                                              Icons.category,
                                              color: isSelected
                                                  ? AppColors.accentOrange
                                                  : AppColors.hintSearch,
                                              size: 28,
                                            ),
                                    ),
                                  ),
                                  const SizedBox(height: 8),
                                  Text(
                                    cat.name ?? '',
                                    textAlign: TextAlign.center,
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
                                    style: TextStyle(
                                      fontSize: 12,
                                      color: isSelected
                                          ? AppColors.accentOrange
                                          : Colors.grey,
                                      fontWeight: isSelected
                                          ? FontWeight.bold
                                          : FontWeight.normal,
                                    ),
                                  ),
                                ],
                              ),
                            );
                          },
                        );
                      }),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
